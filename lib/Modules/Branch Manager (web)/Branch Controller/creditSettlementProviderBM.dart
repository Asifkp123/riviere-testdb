import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;

import '../../Cashier(Web)/models/credit_settlement_model.dart';

class CreditSettlementProviderBM with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  List<CreditSettlementModel> creditSettlements = [];
  List<CreditSettlementModel> filteredSettlements = [];
  bool isLoadingSettlements = false;

  final TextEditingController creditSearchController = TextEditingController();
  DateTime? filterStartDate;
  DateTime? filterEndDate;

  String selectedRouteNo = "";
  List<String> routeByRegionList = [];

  // Card Totals
  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;
  double todayCreditAmountOneDayBack = 0.0;
  double totalCreditAmountForStaff = 0.0;
  double excessAmountSub = 0.0;
  double dbExcessAmount = 0.0;

  // Pagination
  int _currentPage = 1;
  int _itemsPerPage = 10;
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalPages => (filteredSettlements.isEmpty)
      ? 1
      : ((filteredSettlements.length / _itemsPerPage).ceil());

  List<CreditSettlementModel> get paginatedSettlements {
    if (filteredSettlements.isEmpty) return [];

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex =
        min(startIndex + _itemsPerPage, filteredSettlements.length);

    if (startIndex >= filteredSettlements.length) {
      _currentPage = 1;
      return paginatedSettlements;
    }

    return filteredSettlements.sublist(startIndex, endIndex);
  }

  void setPage(int page) {
    if (page < 1 || page > totalPages) return;
    _currentPage = page;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void prevPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  void filterSettlements() {
    final searchText = creditSearchController.text.toLowerCase().trim();

    filteredSettlements = creditSettlements.where((e) {
      final cashierName = e.addedByName.toLowerCase();
      final salesmanName = e.salesmanName.toLowerCase();
      final routeNo = e.salesmanRoute.toLowerCase();
      final salesmanId = e.salesmanId.toLowerCase();
      final date = e.addedByDate;

      // Search by cashier name, salesman name, route, or salesman ID
      final matchesName = searchText.isEmpty ||
          cashierName.contains(searchText) ||
          salesmanName.contains(searchText) ||
          routeNo.contains(searchText) ||
          salesmanId.contains(searchText);

      // Route dropdown filter
      final matchesRoute = selectedRouteNo == "" ||
          selectedRouteNo.isEmpty ||
          e.salesmanRoute == selectedRouteNo;

      DateTime dateOnly = DateTime(date.year, date.month, date.day);

      DateTime? startDate = filterStartDate != null
          ? DateTime(filterStartDate!.year, filterStartDate!.month,
              filterStartDate!.day)
          : null;

      DateTime? endDate = filterEndDate != null
          ? DateTime(
              filterEndDate!.year, filterEndDate!.month, filterEndDate!.day)
          : null;
      final matchesDate =
          (startDate == null || !dateOnly.isBefore(startDate)) &&
              (endDate == null || !dateOnly.isAfter(endDate));
      return matchesName && matchesRoute && matchesDate;
    }).toList();

    _currentPage = 1;
    getCreditSettlementCardTotalsBM(
      fromDate: filterStartDate,
      toDate: filterEndDate,
    );
    notifyListeners();
  }
 
  void filterSettlementsForCredit() {
    final searchTerm = creditSearchController.text.toLowerCase().trim();

    if (searchTerm.isEmpty && filterStartDate == null) {
      filteredSettlements = List.from(creditSettlements);
    } else {
      filteredSettlements = creditSettlements.where((settlement) {
        bool matchesSearch = searchTerm.isEmpty ||
            settlement.salesmanName.toLowerCase().contains(searchTerm) ||
            settlement.salesmanRoute.toLowerCase().contains(searchTerm) ||
            settlement.salesmanId.toLowerCase().contains(searchTerm) ||
            settlement.addedByName.toLowerCase().contains(searchTerm);

        DateTime dateOnly = DateTime(
          settlement.addedByDate.year,
          settlement.addedByDate.month,
          settlement.addedByDate.day,
        );

        DateTime? startDate = filterStartDate != null
            ? DateTime(filterStartDate!.year, filterStartDate!.month,
                filterStartDate!.day)
            : null;

        DateTime? endDate = filterEndDate != null
            ? DateTime(
                filterEndDate!.year, filterEndDate!.month, filterEndDate!.day)
            : null;

        bool matchesDateRange =
            (startDate == null || !dateOnly.isBefore(startDate)) &&
                (endDate == null || !dateOnly.isAfter(endDate));

        return matchesSearch && matchesDateRange;
      }).toList();
    }

    _currentPage = 1;
    getCreditSettlementCardTotals();
    notifyListeners();
  }

  void setDateFilter(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('regionId') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region);
    filterSettlements();
  }

  void setDateFilterBM(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('regionId') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region, role: 'BM');
    filterSettlements();
  }

  void setDefaultTodayDateCredit() {
    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    notifyListeners();
  }

  void clearFilters() {
    creditSearchController.clear();
    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    filterSettlements();
    getCreditSettlementCardTotals(
      fromDate: filterStartDate,
      toDate: filterEndDate,
    );
  }

  void clearFiltersBM([String? regionId]) async {
    creditSearchController.clear();
    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    filterSettlements();
    final prefs = await SharedPreferences.getInstance();
    final region = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : (prefs.getString('regionId') ?? '');
    getCreditSettlementReport(region, role: 'BM');
    getCreditSettlementCardTotalsBM(
      fromDate: filterStartDate,
      toDate: filterEndDate,
      regionId: region,
    );
  }

  void clearFiltersForCredit() {
    creditSearchController.clear();
    selectedRouteNo = "Select Route";
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    getCreditSettlementCardTotals(
      fromDate: filterStartDate,
      toDate: filterEndDate,
    );
    notifyListeners();
  }

  void clearFiltersForCreditBM([String? regionId]) async {
    creditSearchController.clear();
    selectedRouteNo = "Select Route";
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    final prefs = await SharedPreferences.getInstance();
    final region = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : (prefs.getString('regionId') ?? '');
    getCreditSettlementCardTotalsBM(
      fromDate: filterStartDate,
      toDate: filterEndDate,
      regionId: region,
    );
    notifyListeners();
  }

  void setSelectedRouteNo(String? routeNo) {
    selectedRouteNo = routeNo ?? "Select Route";
    filterSettlements();
    notifyListeners();
  }

  Future<void> setToRouteList({String? regionId}) async {
    String userRegion = regionId ?? '';
    if (userRegion.isEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegion = prefs.getString('regionId') ?? '';
    }
    routeByRegionList = await getRouteNumbersByRegion(userRegion);
    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      final QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  Future<void> getCreditSettlementReport(String regionId, {String? role}) async {
    try {
      isLoadingSettlements = true;
      notifyListeners();
      final prefs = await SharedPreferences.getInstance();
      final region = regionId.isNotEmpty ? regionId : (prefs.getString('regionId') ?? '');
      
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      List<QueryDocumentSnapshot> allDocs = [];

      if (filterStartDate != null && filterEndDate != null) {
        DateTime start = DateTime(
            filterStartDate!.year, filterStartDate!.month, filterStartDate!.day);
        DateTime end = DateTime(filterEndDate!.year, filterEndDate!.month,
            filterEndDate!.day, 23, 59, 59);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        print("Querying from: $startStr to $endStr");

        // Query 1: ADDED_BY_DATE stored as String
        Query stringQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        // Query 2: ADDED_BY_DATE stored as Timestamp
        Query timestampQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        if (region.isNotEmpty) {
          stringQuery = stringQuery.where('REGION_ID', isEqualTo: region);
          timestampQuery =
              timestampQuery.where('REGION_ID', isEqualTo: region);
        }

        stringQuery = stringQuery.limit(50);
        timestampQuery = timestampQuery.limit(50);

        final results = await Future.wait([
          stringQuery.get(),
          timestampQuery.get(),
        ]);

        allDocs = [...results[0].docs, ...results[1].docs];
        print(
            "String-type docs: ${results[0].docs.length}, Timestamp-type docs: ${results[1].docs.length}");
      } else {
        print("No date filter applied - fetching all");
        Query query = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED");
        if (region.isNotEmpty) {
          query = query.where('REGION_ID', isEqualTo: region);
        }
        query = query.limit(50);
        final snapshot = await query.get();
        allDocs = snapshot.docs;
      }

      print("Total docs fetched: ${allDocs.length}");

      creditSettlements = allDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        DateTime parsedAddedByDate;
        final rawDate = data['ADDED_BY_DATE'];
        if (rawDate is Timestamp) {
          parsedAddedByDate = rawDate.toDate();
        } else if (rawDate is String && rawDate.isNotEmpty) {
          try {
            parsedAddedByDate = formatter.parse(rawDate);
          } catch (_) {
            parsedAddedByDate = DateTime.now();
          }
        } else {
          parsedAddedByDate = DateTime.now();
        }

        return CreditSettlementModel(
          id: doc.id,
          salesmanId: data['STAFF_ID'] ?? '',
          settlementDate: data['SETTLEMENT_DATE'] != null
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
          receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
          pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
          addedByDate: parsedAddedByDate,
          addedByName: data['ADDED_BY_NAME'] ?? '',
          employeeId: data['EMPLOYEE_ID'] ?? '',
          cashierId: data['CASHIER_ID'] ?? '',
          cashierPhone: data['CASHIER_PHONE'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          salesmanName: data['STAFF_NAME'] ?? '',
          salesmanRoute: data['STAFF_ROUTE'] ?? '',
          staffType: data['STAFF_JOB_ROLE'] ?? '',
          excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      // Sort client-side
      creditSettlements
          .sort((a, b) => b.addedByDate.compareTo(a.addedByDate));

      filteredSettlements = List.from(creditSettlements);

      if (role == "BM") {
        await getCreditSettlementCardTotalsBM(
          fromDate: filterStartDate,
          toDate: filterEndDate,
          regionId: region,
        );
      } else {
        await getCreditSettlementCardTotals(
          fromDate: filterStartDate,
          toDate: filterEndDate,
        );
      }

      notifyListeners();
    } catch (e, stack) {
      print('Error fetching credit settlements: $e');
      print('Stack: $stack');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  Future<void> getSelectedStaffCreditSettlementReport(String staffId) async {
    try {
      isLoadingSettlements = true;
      notifyListeners();

      final snapshot = await db
          .collection('CREDIT_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('TYPE', isEqualTo: "SETTLED")
          .orderBy('ADDED_BY_DATE', descending: true)
          .limit(50)
          .get();

      creditSettlements = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CreditSettlementModel(
          id: doc.id,
          salesmanId: data['STAFF_ID'] ?? staffId,
          settlementDate: data['SETTLEMENT_DATE'] != null
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
          receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
          pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
          addedByDate: data['ADDED_BY_DATE'] != null
              ? (data['ADDED_BY_DATE'] is Timestamp
                  ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
                  : DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ??
                      DateTime.now())
              : DateTime.now(),
          addedByName: data['ADDED_BY_NAME'] ?? '',
          employeeId: data['EMPLOYEE_ID'] ?? '',
          cashierId: data['CASHIER_ID'] ?? '',
          cashierPhone: data['CASHIER_PHONE'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          salesmanName: data['STAFF_NAME'] ?? '',
          salesmanRoute: data['STAFF_ROUTE'] ?? '',
          staffType: data['STAFF_JOB_ROLE'] ?? '',
          excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      filteredSettlements = List.from(creditSettlements);
      await getCreditSettlementCardTotals();

      notifyListeners();
    } catch (e) {
      print('Error fetching credit settlements: $e');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  void calculateTotals() {
    totalCreditAmount = 0.0;
    totalReceivedAmount = 0.0;
    totalPendingAmount = 0.0;

    for (var settlement in filteredSettlements) {
      totalCreditAmount += settlement.totalCredit;
      totalReceivedAmount += settlement.receivedAmount;
      totalPendingAmount += settlement.pendingAmount;
    }
    notifyListeners();
  }

  Future<void> getCreditSettlementCardTotals({
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cashierId = prefs.getString('userId') ?? "Unknown";

      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Card 1 & Today Credit
      Query creditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 2 (Amount Paid)
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      // Today Credit — one day before selected start date
      Query todayCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      Query cashierSettlementQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 3 Balance
      Query balanceCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        todayCreditQuery = todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: prevDayEndStr);

        Timestamp getUAETimestamp() {
          final now = DateTime.now().toUtc();
          final uaeTime = DateTime(
            now.year,
            now.month,
            now.day,
            now.hour + 4,
            now.minute,
            now.second,
            0,
            0,
          );
          return Timestamp.fromMillisecondsSinceEpoch(
            uaeTime.millisecondsSinceEpoch,
          );
        }

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();

        String uaeTodayDateStr =
            "${uaeDate.year}-${uaeDate.month.toString().padLeft(2, '0')}-${uaeDate.day.toString().padLeft(2, '0')}";

        String startDateStr =
            "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          balanceCreditQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);

          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId)
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

          balanceCashierQuery = db
              .collection("CASHIER_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);
        } else {
          balanceCreditQuery = balanceCreditQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceSettledQuery = balanceSettledQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceCashierQuery = balanceCashierQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
        }
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        todayCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        cashierSettlementQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
        balanceCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        balanceSettledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        balanceCashierQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
      ]);

      final totalCreditQuerySnap = results[0] as AggregateQuerySnapshot;
      final totalCashQuerySnap = results[1] as AggregateQuerySnapshot;
      final totalTodayCreditQuerySnap = results[2] as AggregateQuerySnapshot;
      final totalCashierSettlementQuerySnap =
          results[3] as AggregateQuerySnapshot;

      final balanceCreditResult = results[4] as AggregateQuerySnapshot;
      final balanceSettledResult = results[5] as AggregateQuerySnapshot;
      final balanceCashierResult = results[6] as AggregateQuerySnapshot;

      double fetchedCreditAmt =
          totalCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount =
          totalCashQuerySnap.getSum('RECEIVED_AMOUNT') ?? 0;
      double fetchedTodayCredit =
          totalTodayCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double cashierSettlementAmt =
          totalCashierSettlementQuerySnap.getSum('CREDIT_SETTLEMENT_AMOUNT') ??
              0;

      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      totalCreditAmount = fetchedCreditAmt;
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;
      totalPendingAmount = (balanceCreditAmt -
              balanceSettledAmt -
              balanceCashierAmt)
          .clamp(0, double.infinity);

      todayCreditAmountOneDayBack = fetchedTodayCredit;

      notifyListeners();
    } catch (e, stack) {
      print('Error in getCreditSettlementCardTotals: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

  Future<void> getCreditSettlementCardTotalsBM({
    DateTime? fromDate,
    DateTime? toDate,
    String? regionId,
  }) async {
    try {
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final prefs = await SharedPreferences.getInstance();
      final region = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ?? '');

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      Query creditQuery = db.collection("CREDIT_SETTLEMENT");

      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query todayCreditQuery = db.collection("CREDIT_SETTLEMENT");

      Query cashierSettlementQuery = db.collection("CASHIER_SETTLEMENT");

      Query balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

      if (region.isNotEmpty) {
        creditQuery = creditQuery.where('REGION_ID', isEqualTo: region);
        settledQuery = settledQuery.where('REGION_ID', isEqualTo: region);
        todayCreditQuery =
            todayCreditQuery.where('REGION_ID', isEqualTo: region);
        cashierSettlementQuery =
            cashierSettlementQuery.where('REGION_ID', isEqualTo: region);
        balanceCreditQuery =
            balanceCreditQuery.where('REGION_ID', isEqualTo: region);
        balanceSettledQuery =
            balanceSettledQuery.where('REGION_ID', isEqualTo: region);
        balanceCashierQuery =
            balanceCashierQuery.where('REGION_ID', isEqualTo: region);
      }

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        todayCreditQuery = todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: prevDayEndStr);

        Timestamp getUAETimestamp() {
          final now = DateTime.now().toUtc();
          final uaeTime = DateTime(
            now.year,
            now.month,
            now.day,
            now.hour + 4,
            now.minute,
            now.second,
            0,
            0,
          );
          return Timestamp.fromMillisecondsSinceEpoch(
            uaeTime.millisecondsSinceEpoch,
          );
        }

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();

        String uaeTodayDateStr =
            "${uaeDate.year}-${uaeDate.month.toString().padLeft(2, '0')}-${uaeDate.day.toString().padLeft(2, '0')}";

        String startDateStr =
            "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");

          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

          balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

          if (region.isNotEmpty) {
            balanceCreditQuery =
                balanceCreditQuery.where('REGION_ID', isEqualTo: region);
            balanceSettledQuery =
                balanceSettledQuery.where('REGION_ID', isEqualTo: region);
            balanceCashierQuery =
                balanceCashierQuery.where('REGION_ID', isEqualTo: region);
          }
        } else {
          balanceCreditQuery = balanceCreditQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceSettledQuery = balanceSettledQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceCashierQuery = balanceCashierQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
        }
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        todayCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        cashierSettlementQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
        balanceCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        balanceSettledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        balanceCashierQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
      ]);

      final totalCreditQuerySnap = results[0] as AggregateQuerySnapshot;
      final totalCashQuerySnap = results[1] as AggregateQuerySnapshot;
      final totalTodayCreditQuerySnap = results[2] as AggregateQuerySnapshot;
      final totalCashierSettlementQuerySnap =
          results[3] as AggregateQuerySnapshot;

      final balanceCreditResult = results[4] as AggregateQuerySnapshot;
      final balanceSettledResult = results[5] as AggregateQuerySnapshot;
      final balanceCashierResult = results[6] as AggregateQuerySnapshot;

      double fetchedCreditAmt =
          totalCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount =
          totalCashQuerySnap.getSum('RECEIVED_AMOUNT') ?? 0;
      double fetchedTodayCredit =
          totalTodayCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double cashierSettlementAmt =
          totalCashierSettlementQuerySnap.getSum('CREDIT_SETTLEMENT_AMOUNT') ??
              0;

      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      totalCreditAmount = fetchedCreditAmt;
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;
      totalPendingAmount = (balanceCreditAmt -
              balanceSettledAmt -
              balanceCashierAmt)
          .clamp(0, double.infinity);

      todayCreditAmountOneDayBack = fetchedTodayCredit;

      notifyListeners();
    } catch (e, stack) {
      print('Error in getCreditSettlementCardTotalsBM: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

  Future<void> downloadFilteredSettlementsAsPDF() async {
    final pdf = pw.Document();

    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4.landscape,
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Credit Settlement Report',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
              filterStartDate != null
                  ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
                  : 'All Dates',
              style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 15),
          pw.Table(
            border: pw.TableBorder.all(),
            columnWidths: {
              0: const pw.FlexColumnWidth(0.8), // Sl No
              1: const pw.FlexColumnWidth(1.5), // Date
              2: const pw.FlexColumnWidth(1.2), // Time
              3: const pw.FlexColumnWidth(1.5), // Cashier
              4: const pw.FlexColumnWidth(0.8), // Route
              5: const pw.FlexColumnWidth(1.5), // Salesman
              6: const pw.FlexColumnWidth(1.2), // Staff Type
              7: const pw.FlexColumnWidth(1.8), // Credit Amount
              8: const pw.FlexColumnWidth(1.8), // Amount Paid
              9: const pw.FlexColumnWidth(1.8), // Credit Balance
            },
            children: [
              pw.TableRow(
                children: [
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Sl No',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Date',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Time',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Cashier',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Route',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Salesman',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Staff Type',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Amount',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Amount Paid',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Balance',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                ],
              ),
              ...filteredSettlements.asMap().entries.map((entry) {
                int index = entry.key;
                var settlement = entry.value;
                return pw.TableRow(
                  children: [
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('${index + 1}',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('dd/MM/yyyy')
                              .format(settlement.settlementDate),
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('hh:mm a')
                              .format(settlement.settlementDate),
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.addedByName,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanRoute,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanName,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.staffType,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                  ],
                );
              }).toList(),
            ],
          ),
        ]);
      },
    ));

    try {
      final bytes = await pdf.save();
      if (kIsWeb) {
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download",
              "CreditSettlement_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        await Printing.sharePdf(
            bytes: bytes, filename: 'CreditSettlement.pdf');
      }
    } catch (e) {
      print('Error generating PDF: $e');
    }
  }

  Future<void> downloadFilteredSettlementsAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Credit Settlement Report';

    // Date filter row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = filterStartDate != null
        ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
        : 'All Dates';

    // Header row
    final headers = [
      'Date',
      'Time',
      'Cashier',
      'Route',
      'Salesman',
      'Staff Type',
      'Credit Amount',
      'Amount Paid',
      'Balance'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    for (var settlement in filteredSettlements) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.settlementDate);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = DateFormat('hh:mm a').format(settlement.settlementDate);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.salesmanRoute;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.salesmanName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.staffType;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download",
              "Credit_Settlement_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }
}

typedef CreditSettlementProvider = CreditSettlementProviderBM;
