import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart' as html;
import 'package:riviere/utils/api_urls.dart';
import 'package:riviere/Modules/Head Cashier/model/BankTransferModel.dart';
import 'package:riviere/Modules/Head Cashier/model/PaymentLinkModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/models/credit_settlement_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart';

import '../../../Services/firestore_logger.dart';
import 'package:riviere/Modules/Head Cashier/Services/bank_transfer/head_cashier_bank_transfer_excel.dart';
import 'package:riviere/Modules/Head Cashier/Services/payment_link/head_cashier_payment_link_excel.dart';
import '../model/StaffNameModel.dart';

class HeadCashierProvider with ChangeNotifier {
  HeadCashierProvider() {
    setDefaultTodayDateCredit();
  }

  /// tab for CorporateCustomers
  final FirebaseFirestore db = FirebaseFirestore.instance;
  bool isLoadingSettlements = false;
  bool _isDownloadingCreditSettlementExcel = false;
  bool get isDownloadingCreditSettlementExcel =>
      _isDownloadingCreditSettlementExcel;
  double _creditSettlementExcelProgress = 0.0;
  double get creditSettlementExcelProgress => _creditSettlementExcelProgress;
  TextEditingController searchController = TextEditingController();
  TextEditingController recivedAmountController = TextEditingController();
  String selectedDate = '';
  double pendingAmount = 0.0;
  String selectedSalesmanId = '';
  double selectedSalesmanCredit = 0.0;
  String _selectedTab = 'All';

  // --- Region Filter State ---
  String? selectedRegionId;
  String? selectedRegionName;

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  ///view less / view more
  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///paymentMethod
  int _selectedIndex = -1;

  int get selectedIndex => _selectedIndex;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool isSelected(int index) {
    return _selectedIndex == index;
  }

  List<Map<String, dynamic>> salesmanList = [];
  bool isLoadingSalesmen = false;

  Future<void> fetchSalesExecutives(String regionId, String query) async {
    try {
      isLoadingSalesmen = true;
      notifyListeners();

      final querySnapshot = await db
          .collection("CREDIT_SETTLEMENT")
          .where("REGION_ID", isEqualTo: regionId)
          .where("SEARCH_TYPE", isEqualTo: "Sales Executive")
          .get();

      Map<String, Map<String, dynamic>> uniqueSalesmen = {};

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final salesmanId = data['STAFF_ID'] ?? '';
        final salesmanName = data['STAFF_NAME'] ?? '';
        final route = data['ROUTE_NUMBER'] ?? '';

        if (salesmanName.toLowerCase().contains(query.toLowerCase())) {
          if (!uniqueSalesmen.containsKey(salesmanId)) {
            uniqueSalesmen[salesmanId] = {
              'id': salesmanId,
              'name': salesmanName,
              'route': route,
              'creditAmount': 0.0,
            };
          }
        }
      }
      selectedSalesmanId = uniqueSalesmen.values.first['id'];
      salesmanList = uniqueSalesmen.values.toList();
      print("Salesman List: $salesmanList");
      calculateSalesmanCredits();
      notifyListeners();
    } catch (e) {
      print('Error fetching sales executives: $e');
      salesmanList.clear();
    } finally {
      isLoadingSalesmen = false;
      notifyListeners();
    }
  }

  void calculatePendingAmount() {
    pendingAmount =
        selectedSalesmanCredit - (double.parse(recivedAmountController.text));
    notifyListeners();
  }

  Future<void> calculateSalesmanCredits() async {
    try {
      for (var salesman in salesmanList) {
        final results = await Future.wait([
          db
              .collection("CREDIT_SETTLEMENT")
              .where('TYPE', isEqualTo: "CREDIT")
              .where('STAFF_ID', isEqualTo: salesman['id'])
              .aggregate(sum('CREDIT_AMOUNT'))
              .get(),
          db
              .collection("CREDIT_SETTLEMENT")
              .where('TYPE', isEqualTo: "SETTLED")
              .where('STAFF_ID', isEqualTo: salesman['id'])
              .aggregate(sum('RECEIVED_AMOUNT'))
              .get(),
        ]);

        final totalCreditQuery = results[0];
        final totalSettledQuery = results[1];

        double totalCreditAmount =
            totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
        double totalSettleAmount =
            totalSettledQuery.getSum('RECEIVED_AMOUNT') ?? 0;
        print('Total Credit Amount: $totalCreditAmount');
        print('Total Settle Amount: $totalSettleAmount');
        salesman['creditAmount'] = totalCreditAmount - totalSettleAmount;
        selectedSalesmanCredit = salesman['creditAmount'];
        print(selectedSalesmanCredit);
      }

      notifyListeners();
    } catch (e) {}
  }

  Future<void> addCreditsettlementReport() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      print(selectedSalesmanId);
      // Ensure selectedSalesmanId exists in salesmanList
      final salesman = salesmanList.firstWhere(
        (element) => element['id'] == selectedSalesmanId,
        orElse: () => {}, // Handle case where salesman is not found
      );

      if (salesman == null) {
        print('Error: Salesman not found in the list.');
        return;
      }

      final settlement = CreditSettlementModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        salesmanId: selectedSalesmanId,
        settlementDate: DateTime.now(),
        totalCredit: selectedSalesmanCredit,
        receivedAmount: double.parse(recivedAmountController.text),
        pendingAmount: pendingAmount,
        addedByDate: DateTime.now(),
        addedByName: prefs.getString('userName') ?? '',
        employeeId: prefs.getString('employeeId') ?? '',
        cashierId: prefs.getString('userId') ?? '',
        cashierPhone: prefs.getString('phoneNumber') ?? '',
        region: prefs.getString('region') ?? '',
        regionId: prefs.getString('regionId') ?? '',
        salesmanName: salesmanList.firstWhere(
            (element) => element['id'] == selectedSalesmanId)['name'],
        salesmanRoute: (salesmanList.firstWhere(
                    (element) => element['id'] == selectedSalesmanId)['route']
                as List<dynamic>)
            .join(', '),
        staffType: '',
        excessAmount:  0.0,// Ensure route is stored as a string
      );

      await db
          .collection('CREDIT_SETTLEMENT')
          .doc(settlement.id)
          .set(settlement.toJson());

      // Update credit settlement status in bills
      await updateCreditSettlementStatus(
        prefs.getString('regionId') ?? '',
        selectedSalesmanId,
      );

      // Clear controllers after successful addition
      recivedAmountController.clear();
      selectedSalesmanId = '';
      selectedSalesmanCredit = 0.0;
      pendingAmount = 0.0;

      notifyListeners();
    } catch (e) {
      print('Error adding credit settlement: $e');
    }
  }

  Future<void> updateCreditSettlementStatus(
      String regionId, String salesmanId) async {
    try {
      final querySnapshot = await db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_BY_ID', isEqualTo: salesmanId)
          .where("CREDIT_SETTLEMENT_STATUS", isEqualTo: "Pending")
          .get();

      final batch = db.batch();
      for (var doc in querySnapshot.docs) {
        batch.update(doc.reference, {'CREDIT_SETTLEMENT_STATUS': 'Completed'});
      }
      await batch.commit();
    } catch (e) {
      print('Error updating credit settlement status: $e');
    }
  }

  List<CreditSettlementModel> creditSettlements = [];

  TextEditingController creditSearchController = TextEditingController();
  DateTime? filterStartDate;
  DateTime? filterEndDate;
  DateTime? startCreditHeadDate;
  DateTime? endCreditHeadDate;
  List<CreditSettlementModel> filteredSettlements = [];

  void filterSettlements() {
    if (creditSearchController.text.isEmpty && filterStartDate == null) {
      filteredSettlements = List.from(creditSettlements);
      notifyListeners();
      return;
    }

    filteredSettlements = creditSettlements.where((settlement) {
      bool matchesSearch = true;
      bool matchesDate = true;

      // Search by name, route, or employee ID
      if (creditSearchController.text.isNotEmpty) {
        String searchTerm = creditSearchController.text.toLowerCase();
        matchesSearch =
            settlement.addedByName.toLowerCase().contains(searchTerm) ||
                settlement.cashierPhone.toLowerCase().contains(searchTerm) ||
                settlement.salesmanName.toLowerCase().contains(searchTerm) ||
                settlement.salesmanRoute.toLowerCase().contains(searchTerm) ||
                settlement.employeeId.toLowerCase().contains(searchTerm);
      }

      // Date filter
      if (filterStartDate != null && filterEndDate != null) {
        matchesDate = settlement.settlementDate.isAfter(filterStartDate!) &&
            settlement.settlementDate
                .isBefore(filterEndDate!.add(Duration(days: 1)));
      }

      return matchesSearch && matchesDate;
    }).toList();

    getCreditSettlementCardTotals(
      fromDate: startCreditHeadDate,
      toDate: endCreditHeadDate,
      regionId: selectedRegionId,
    ); // Add this line after filtering
    notifyListeners();
  }

  void setDateFilter(DateTime? start, DateTime? end) {
    filterStartDate = start;
    filterEndDate = end;
    filterSettlements();
  }

  void clearFilters([String? regionId]) {
    creditSearchController.clear();
    setDefaultTodayDateCredit();
    _selectedRouteNo = null;
    selectedStaffId = null;
    _selectedStaffName = null;
    filterSelectedStaffType = null;
    _selectedMonth = null;
    selectedMonth = null;
    selectedStaffType = ValueNotifier<String?>(null);
    _hasSearched = false;
    _staffList.clear();
    final effectiveRegion = regionId ?? selectedRegionId;
    if (effectiveRegion != null && effectiveRegion.isNotEmpty) {
      refreshSettlements(effectiveRegion);
    } else {
      filterSettlements();
      getCreditSettlementCardTotals(
        fromDate: startCreditHeadDate,
        toDate: endCreditHeadDate,
        regionId: selectedRegionId,
      );
    }
  }

  Future<void> getCreditSettlementReport(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCreditSettlementReport',
    );
    print("🔥 [HC Telemetry] getCreditSettlementReport started (regionId=$regionId)");
    try {
      isLoadingSettlements = true;
      notifyListeners();

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Shared base filters applied to every query variant
      Query buildBaseQuery() {
        Query q = db
            .collection('CREDIT_SETTLEMENT')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TYPE', isEqualTo: "SETTLED");

        if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
          final routeInt = int.tryParse(_selectedRouteNo!);
          q = q.where('ROUTE_NUMBER',
              whereIn: [
                routeInt,
                _selectedRouteNo,
                [_selectedRouteNo],
                routeInt != null ? [routeInt] : null,
              ].whereType<Object>().toList());
        }

        if (filterSelectedStaffType != null &&
            filterSelectedStaffType!.isNotEmpty &&
            filterSelectedStaffType != 'All' &&
            filterSelectedStaffType != 'Staff Type') {
          if (filterSelectedStaffType == "Cashier") {
            if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
              q = q.where('CASHIER_ID', isEqualTo: selectedStaffId);
            }
          } else {
            String jobRole = (filterSelectedStaffType == "Sales Executive")
                ? "Sales Executive"
                : filterSelectedStaffType!;
            q = q.where('STAFF_JOB_ROLE', isEqualTo: jobRole);
          }
        } else if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
          q = q.where('STAFF_ID', isEqualTo: selectedStaffId);
        }

        return q;
      }

      DateTime? rangeStart;
      DateTime? rangeEnd;

      if (startCreditHeadDate != null && endCreditHeadDate != null) {
        print("date filter");
        rangeStart = DateTime(startCreditHeadDate!.year,
            startCreditHeadDate!.month, startCreditHeadDate!.day, 0, 0, 0);
        rangeEnd = DateTime(endCreditHeadDate!.year, endCreditHeadDate!.month,
            endCreditHeadDate!.day, 23, 59, 59);
      } else if (_selectedMonth != null) {
        print("month filter");
        rangeStart =
            DateTime(_selectedMonth!.year, _selectedMonth!.month, 1, 0, 0, 0);
        rangeEnd = DateTime(
            _selectedMonth!.year, _selectedMonth!.month + 1, 0, 23, 59, 59);
      }

      List<QueryDocumentSnapshot> allDocs = [];

      if (rangeStart != null && rangeEnd != null) {
        // Query 1: ADDED_BY_DATE stored as Timestamp
        // NOTE: orderBy removed â€” Firestore forbids ordering by a different
        // field than the one you're range-filtering on. We sort client-side.
        Query timestampQuery = buildBaseQuery()
            .where('ADDED_BY_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(rangeStart))
            .where('ADDED_BY_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(rangeEnd));

        // Query 2: ADDED_BY_DATE stored as String
        String startStr = formatter.format(rangeStart);
        String endStr = formatter.format(rangeEnd);
        Query stringQuery = buildBaseQuery()
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        final results = await Future.wait([
          timestampQuery.get(),
          stringQuery.get(),
        ]);

        print(
            "Timestamp-type docs: ${results[0].docs.length}, String-type docs: ${results[1].docs.length}");

        allDocs = [...results[0].docs, ...results[1].docs];
      } else {
        final snapshot =
        await buildBaseQuery().orderBy('SETTLEMENT_DATE', descending: true).get();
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

      // Deduplicate in case a doc somehow matched both variant queries
      final seenIds = <String>{};
      creditSettlements =
          creditSettlements.where((s) => seenIds.add(s.id)).toList();

      // Client-side sort by SETTLEMENT_DATE since Firestore orderBy was dropped
      // for the range-filter path
      creditSettlements.sort((a, b) => b.settlementDate.compareTo(a.settlementDate));

      filteredSettlements = List.from(creditSettlements);
      print(filteredSettlements.length);
      for (CreditSettlementModel i in filteredSettlements) {
        print(i.salesmanRoute);
        print("i.salesmanRoute");
      }

      getCreditSettlementCardTotals(
        fromDate: startCreditHeadDate,
        toDate: endCreditHeadDate,
        regionId: regionId,
      );

      print("✅ [HC Telemetry] getCreditSettlementReport completed: ${filteredSettlements.length} records");
      notifyListeners();
    } catch (e, stack) {
      session.trackError(e.toString(), stack);
      print('❌ [HC Telemetry] Error fetching credit settlements: $e');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
      session.end();
    }
  }

  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;
  double todayCreditAmountOneDayBack = 0.0;

  void setDefaultTodayDateCredit() {
    final today = DateTime.now();
    startCreditHeadDate = DateTime(today.year, today.month, today.day);
    endCreditHeadDate = DateTime(today.year, today.month, today.day);
    filterStartDate = startCreditHeadDate;
    filterEndDate = endCreditHeadDate;
  }

  Future<void> getCreditSettlementCardTotals({
    DateTime? fromDate,
    DateTime? toDate,
    String? regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCreditSettlementCardTotals',
    );
    print("🔥 [HC Telemetry] getCreditSettlementCardTotals started");
    try {
      final prefs = await SharedPreferences.getInstance();
      final effectiveRegionId = regionId ?? selectedRegionId ?? prefs.getString('staffRegionId') ?? "Unknown";

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Card 1
      Query creditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId);

      // Card 2
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      // Today Credit
      Query todayCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId);

      // cashierSettlement
      Query cashierSettlementQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId);

      // Balance queries
      Query balanceCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId);

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('REGION_ID', isEqualTo: effectiveRegionId);

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        DateTime prevDayEnd = DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        todayCreditQuery = todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: prevDayEndStr);

        cashierSettlementQuery = cashierSettlementQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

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

        // isToday check
        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();
        String uaeTodayDateStr = "${uaeDate.year}-"
            "${uaeDate.month.toString().padLeft(2, '0')}-"
            "${uaeDate.day.toString().padLeft(2, '0')}";
        String startDateStr = "${start.year}-"
            "${start.month.toString().padLeft(2, '0')}-"
            "${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          balanceCreditQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('REGION_ID', isEqualTo: effectiveRegionId);
          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('REGION_ID', isEqualTo: effectiveRegionId)
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");
          balanceCashierQuery = db
              .collection("CASHIER_SETTLEMENT")
              .where('REGION_ID', isEqualTo: effectiveRegionId);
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
      } else {
        final now = DateTime.now();
        final todayStart = DateTime(now.year, now.month, now.day);
        final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
        String todayStartStr = formatter.format(todayStart);
        String todayEndStr = formatter.format(todayEnd);

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: todayStartStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: todayEndStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: todayStartStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: todayEndStr);

        cashierSettlementQuery = cashierSettlementQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: todayStartStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: todayEndStr);
      }

      session.trackQuery('CREDIT_SETTLEMENT', 'aggregateCards, regionId: $effectiveRegionId');
      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        todayCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        cashierSettlementQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
        balanceCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        balanceSettledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        balanceCashierQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
      ]);

      final totalCreditQuery = results[0] as AggregateQuerySnapshot;
      final totalCashQuery = results[1] as AggregateQuerySnapshot;
      final totalTodayCreditQuery = results[2] as AggregateQuerySnapshot;
      final totalCashierSettlementQuery = results[3] as AggregateQuerySnapshot;
      final balanceCreditResult = results[4] as AggregateQuerySnapshot;
      final balanceSettledResult = results[5] as AggregateQuerySnapshot;
      final balanceCashierResult = results[6] as AggregateQuerySnapshot;

      double fetchedCreditAmt = totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount = totalCashQuery.getSum('RECEIVED_AMOUNT') ?? 0;
      double fetchedTodayCredit = totalTodayCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double cashierSettlementAmt = totalCashierSettlementQuery.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;
      double balanceCreditAmt = balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt = balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt = balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      // Card 1
      totalCreditAmount = fetchedCreditAmt;

      // Card 2
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;

      // Card 3
      totalPendingAmount = (balanceCreditAmt - balanceSettledAmt - balanceCashierAmt)
          .clamp(0, double.infinity);

      // Today Credit
      todayCreditAmountOneDayBack = fetchedTodayCredit;

      print("✅ [HC Telemetry] getCreditSettlementCardTotals completed");
      notifyListeners();
    } catch (e, stack) {
      session.trackError(e.toString(), stack);
      print('❌ [HC Telemetry] Error in getCreditSettlementCardTotals: $e');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      todayCreditAmountOneDayBack = 0.0;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> downloadFilteredSettlementsAsPDF() async {
    final pdf = pw.Document();

    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Credit Settlement Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          pw.Text(filterStartDate != null
              ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
              : 'All Dates'),
          pw.SizedBox(height: 20),
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              pw.TableRow(
                children: [
                  pw.Text('Date'),
                  pw.Text('Cashier'),
                  pw.Text('Route'),
                  pw.Text('Salesman'),
                  pw.Text('Credit Amount'),
                  pw.Text('Amount Paid'),
                  pw.Text('Balance'),
                ],
              ),
              ...filteredSettlements.map((settlement) => pw.TableRow(
                    children: [
                      pw.Text(DateFormat('dd/MM/yyyy')
                          .format(settlement.settlementDate)),
                      pw.Text(settlement.addedByName),
                      pw.Text(settlement.salesmanRoute),
                      pw.Text(settlement.salesmanName),
                      pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED'),
                      pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED'),
                      pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED'),
                    ],
                  )),
            ],
          ),
        ]);
      },
    ));

    try {
      final bytes = await pdf.save();
      // Save and download logic for web
      // final blob = html.Blob([bytes], 'application/pdf');
      // final url = html.Url.createObjectUrlFromBlob(blob);
      // final anchor = html.AnchorElement(href: url)
      //   ..setAttribute("download", "credit_settlements_${DateTime.now().toString()}.pdf")
      //   ..click();
      // html.Url.revokeObjectUrl(url);
    } catch (e) {
      print('Error generating PDF: $e');
    }
  }

  Future<void> downloadCreditSettlementReportExcel(
    BuildContext context, [
    String? regionId,
  ]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCreditSettlementReportExcel',
    );
    print("🔥 [HC Telemetry] downloadCreditSettlementReportExcel started (regionId=$regionId)");
    if (_isDownloadingCreditSettlementExcel) {
      session.end();
      return;
    }

    _isDownloadingCreditSettlementExcel = true;
    _creditSettlementExcelProgress = 0.0;
    notifyListeners();

    http.Client? client;

    try {
      final queryParams = <String, String>{};

      String effectiveRegion = (regionId != null &&
              regionId.isNotEmpty &&
              regionId != 'All' &&
              regionId != 'Region')
          ? regionId
          : (selectedRegionId ?? '');

      if (effectiveRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        effectiveRegion = prefs.getString('staffRegionId') ??
            prefs.getString('regionId') ??
            prefs.getString('region') ??
            '';
      }

      if (effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        queryParams['regionId'] = effectiveRegion;
      }

      if (_selectedRouteNo != null &&
          _selectedRouteNo!.isNotEmpty &&
          _selectedRouteNo != 'All' &&
          _selectedRouteNo != 'Route' &&
          _selectedRouteNo != 'Select Route' &&
          _selectedRouteNo != 'Select Routes') {
        queryParams['routeNo'] = _selectedRouteNo!;
      }

      if (filterSelectedStaffType != null &&
          filterSelectedStaffType!.isNotEmpty &&
          filterSelectedStaffType != 'All' &&
          filterSelectedStaffType != 'Staff Type') {
        String jobRole = (filterSelectedStaffType == "Sales Executive")
            ? "Sales Executive"
            : filterSelectedStaffType!;
        queryParams['staffJobRole'] = jobRole;
      }

      if (selectedStaffId != null &&
          selectedStaffId!.isNotEmpty &&
          selectedStaffId != 'All' &&
          selectedStaffId != 'Select Staff') {
        queryParams['staffId'] = selectedStaffId!;
      }

      if (_selectedStaffName != null &&
          _selectedStaffName!.isNotEmpty &&
          _selectedStaffName != 'All' &&
          _selectedStaffName != 'Staff' &&
          _selectedStaffName != 'Select Staff...') {
        queryParams['staffName'] = _selectedStaffName!;
      }

      if (startCreditHeadDate != null && endCreditHeadDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(startCreditHeadDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(endCreditHeadDate!);
      } else if (startCreditHeadDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(startCreditHeadDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(startCreditHeadDate!);
      } else if (endCreditHeadDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(endCreditHeadDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(endCreditHeadDate!);
      } else if (filterStartDate != null && filterEndDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(filterStartDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(filterEndDate!);
      } else if (_selectedMonth != null) {
        queryParams['selectedMonth'] =
            DateFormat('yyyy-MM-dd').format(_selectedMonth!);
      }

      if (creditSearchController.text.trim().isNotEmpty) {
        queryParams['searchText'] = creditSearchController.text.trim();
      }

      queryParams['reportTitle'] = 'Head Cashier Credit Settlement Report';

      final uri = Uri.parse(
              '$backendUrl/api/head-cashier/credit-settlement-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Head Cashier Credit Settlement Report Excel: $uri");

      client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'Head Cashier Credit Settlement Report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _creditSettlementExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _creditSettlementExcelProgress =
              (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        String fileName =
            "credit_settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        final contentDisposition =
            streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match =
              RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text("Credit Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
      print("✅ [HC Telemetry] downloadCreditSettlementReportExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint('❌ [HC Telemetry] downloadCreditSettlementReportExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      client?.close();
      _isDownloadingCreditSettlementExcel = false;
      _creditSettlementExcelProgress = 0.0;
      notifyListeners();
      session.end();
    }
  }

  Future<void> downloadCreditSettlementExcel(
    BuildContext context, [
    String? regionId,
  ]) async {
    await downloadCreditSettlementReportExcel(context, regionId);
  }

  Future<void> downloadFilteredSettlementsAsExcel([
    BuildContext? context,
    String? regionId,
  ]) async {
    if (context != null) {
      await downloadCreditSettlementReportExcel(context, regionId);
    }
  }

  ///paymentMethod
  int _selectedIndexForPayment = 0;

  int get selectedIndexForPayment => _selectedIndexForPayment;

  void updateSelectedIndexForPaymnet(int index) {
    _selectedIndexForPayment = index;
    notifyListeners();
  }

  bool isSelectedForPayment(int index) {
    return _selectedIndexForPayment == index;
  }

  String getSelectedPaymentMethod() {
    switch (_selectedIndexForPayment) {
      case 0:
        return 'Check';
      case 1:
        return 'Bank Transfer';
      default:
        return '';
    }
  }

  bool isUpdatingPayment = false;
  final TextEditingController checkNumberController = TextEditingController();
  Future<void> updatePaymentFunction(
    String customerId,
    BuildContext context,
    double amount,
    String staffId,
    String staffJobRole,
    String customerName,
    String customerPhone,
    String customerRegion,
    String customerRegionId,
    String customerRouteNumber,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updatePaymentFunction',
    );
    print("🔥 [HC Telemetry] updatePaymentFunction started (customerId=$customerId, amount=$amount)");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffJobRoleC = prefs.getString('staffJobRole');
      isUpdatingPayment = true;
      notifyListeners();

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      Map<String, dynamic> paymentUpdateData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'CUSTOMER_PHONE': customerPhone,
        "REGION": customerRegion,
        "REGION_ID": customerRegionId,
        "ROUTE_NUMBER": customerRouteNumber,
        'PAYMENT_METHOD': getSelectedPaymentMethod(),
        'PAYMENT_STATUS': 'Paid',
        'AMOUNT': amount,
        'PAYMENT_UPDATED_DATE': DateTime.now(),
        'UPDATED_BY_NAME': staffJobRoleC,
        'UPDATED_BY_ID': staffId,
      };

      if (_selectedIndexForPayment == 0 &&
          checkNumberController.text.isNotEmpty) {
        paymentUpdateData['CHECK_NUMBER'] = checkNumberController.text.trim();
      }

      session.trackWrite('BILLS', 'set billId: $id');
      await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(id)
          .set(paymentUpdateData);
      checkNumberController.clear();
      _selectedIndexForPayment = 0;
      print("✅ [HC Telemetry] updatePaymentFunction completed successfully (billId=$id)");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error adding payment: $e');
    } finally {
      isUpdatingPayment = false;
      notifyListeners();
      session.end();
    }
  }

  String? _selectedRouteNo;
  void setSelectedRouteNo(String? routeNo) {
    _selectedRouteNo = routeNo;
    notifyListeners();
  }

  List<Map<String, dynamic>> _routes = [];
  String? get selectedRouteNo => _selectedRouteNo;
  List<Map<String, dynamic>> get routes => _routes;

  Future<void> fetchRoutes(String regionId, {DateTime? startDate, DateTime? endDate}) async {
    try {
      DateTime? start = startDate ?? startCreditHeadDate;
      DateTime? end = endDate ?? endCreditHeadDate;

      Map<String, Map<String, dynamic>> uniqueRoutes = {};

      if (start != null && end != null) {
        DateTime rangeStart = DateTime(start.year, start.month, start.day, 0, 0, 0);
        DateTime rangeEnd = DateTime(end.year, end.month, end.day, 23, 59, 59);
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

        Query timestampQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(rangeStart))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(rangeEnd));

        Query stringQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: formatter.format(rangeStart))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: formatter.format(rangeEnd));

        final results = await Future.wait([
          timestampQuery.get(),
          stringQuery.get(),
        ]);

        for (var snap in results) {
          for (var doc in snap.docs) {
            final data = doc.data() as Map<String, dynamic>;
            String? routeNo = data['STAFF_ROUTE']?.toString() ?? data['ROUTE_NUMBER']?.toString();
            if (routeNo != null && routeNo.trim().isNotEmpty) {
              uniqueRoutes[routeNo.trim()] = {
                'ROUTE_NO': routeNo.trim(),
              };
            }
          }
        }
      }

      if (uniqueRoutes.isEmpty) {
        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection('ROUTES')
            .where('REGION_ID', isEqualTo: regionId)
            .get();

        for (var doc in snapshot.docs) {
          String routeNo = doc['ROUTE_NO'] as String;
          uniqueRoutes[routeNo] = {
            'ROUTE_NO': routeNo,
          };
        }
      }

      _routes = uniqueRoutes.values.toList();
      _routes.sort((a, b) {
        final aNum = int.tryParse(a['ROUTE_NO'] ?? '');
        final bNum = int.tryParse(b['ROUTE_NO'] ?? '');
        if (aNum != null && bNum != null) {
          return aNum.compareTo(bNum);
        }
        return (a['ROUTE_NO'] ?? '').toString().compareTo((b['ROUTE_NO'] ?? '').toString());
      });

      if (_selectedRouteNo != null &&
          !uniqueRoutes.containsKey(_selectedRouteNo)) {
        _selectedRouteNo = null;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
      _routes = [];
      _selectedRouteNo = null;
      notifyListeners();
    }
  }

  ValueNotifier<String?> selectedStaffType = ValueNotifier<String?>(null);
  String? filterSelectedStaffType;

  TextEditingController staffName = TextEditingController();
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

  List<StaffNameModel> _staffList = [];
  List<StaffNameModel> get staffList => _staffList;

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;
  set selectedStaffName(String? value) {
    _selectedStaffName = value;
    notifyListeners();
  }

  Future<void> getStaff(String from, String regionID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStaff',
      customTag: from,
    );
    print("🔥 [HC Telemetry] getStaff started (from=$from, regionID=$regionID)");
    try {
      _staffList.clear();
      _selectedStaffName = null;
      notifyListeners();
      String searchType;
      if (from == "Sales Executive") {
        searchType = "Sales Executive";
      } else if (from == "Driver") {
        searchType = "Driver";
      } else if (from == "Cashier") {
        searchType = "Cashier";
      } else {
        searchType = "Salesman";
      }

      session.trackQuery('STAFF_DETAILS', 'regionId: $regionID, jobRole: $searchType');
      final QuerySnapshot adminSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionID)
          .where("STAFF_JOB_ROLE", isEqualTo: searchType)
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();
      for (var doc in adminSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        StaffNameModel staff = StaffNameModel(
          data["STAFF_ID"] ?? "",
          data["STAFF_NAME"] ?? "",
          data["STAFF_JOB_ROLE"] ?? "",
          data["STAFF_REGION_ID"] ?? "",
          data["STAFF_REGION"] ?? "",
        );

        _staffList.add(staff);
      }

      _hasSearched = true;
      print("✅ [HC Telemetry] getStaff completed: ${_staffList.length} staff members");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching staff: $e");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  String? selectedStaffId;
  void setSelectedStaff(String name, String id) {
    _selectedStaffName = name;
    selectedStaffId = id;
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date, DateTime date2) {
    selectedsettlementdate = date;
    selectedFilterDate = date2;
    notifyListeners();
  }

  DateTime? selectedFilterDate;

  DateTime? _selectedMonth;
  String? selectedMonth;
  DateTime? get selectedMonthDate => _selectedMonth;
  var outputMonthFormat = DateFormat('MMMM yyyy');

  Future<void> selectMonth(BuildContext context, String regionID) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      selectedMonth = outputMonthFormat.format(pickedDate);
      startCreditHeadDate = DateTime(pickedDate.year, pickedDate.month, 1);
      endCreditHeadDate = DateTime(pickedDate.year, pickedDate.month + 1, 0);
      getCreditSettlementReport(regionID);
      fetchRoutes(regionID, startDate: startCreditHeadDate, endDate: endCreditHeadDate);
      notifyListeners();

      // Call fetchSettlements with refresh to apply month filter
      // await fetchSettlements(isRefresh: true);
    }
  }

  Future<void> refreshSettlements(String regionId) async {
    selectedRegionId = regionId;
    // Reset filters (default date is today)
    setDefaultTodayDateCredit();
    _selectedRouteNo = null;
    selectedStaffId = null;
    _selectedStaffName = null;
    _staffList.clear();
    _hasSearched = false;
    selectedFilterDate = null;
    selectedsettlementdate = '';
    selectedStaffType = ValueNotifier<String?>(null);
    _selectedMonth = null;
    selectedMonth = null;
    filterSelectedStaffType = null;
    creditSearchController.clear();

    notifyListeners();

    // Fetch data with default today date filter
    await getCreditSettlementReport(regionId);
    await fetchRoutes(regionId, startDate: startCreditHeadDate, endDate: endCreditHeadDate);
  }

  Future<void> setRegionFilter(String regionId, String regionName) async {
    selectedRegionId = regionId;
    selectedRegionName = regionName;
    _selectedRouteNo = null;
    selectedStaffId = null;
    _selectedStaffName = null;
    _staffList.clear();
    _hasSearched = false;
    selectedStaffType = ValueNotifier<String?>(null);
    filterSelectedStaffType = null;
    creditSearchController.clear();
    notifyListeners();

    await fetchRoutes(regionId, startDate: startCreditHeadDate, endDate: endCreditHeadDate);
    await getCreditSettlementReport(regionId);
  }

 
  List<BankTransferModel> _bankTransfers = [];
  List<BankTransferModel> get bankTransfers => _bankTransfers;

  bool _isLoadingBankTransfers = false;
  bool get isLoadingBankTransfers => _isLoadingBankTransfers;

  bool _isExportingBankTransferExcel = false;
  bool get isExportingBankTransferExcel => _isExportingBankTransferExcel;

  bool _hasFetchedBankTransfers = false;
  bool get hasFetchedBankTransfers => _hasFetchedBankTransfers;

  int _bankTransferSelectedTab = 0;
  int get bankTransferSelectedTab => _bankTransferSelectedTab;

  String _bankTransferSearchQuery = '';
  String get bankTransferSearchQuery => _bankTransferSearchQuery;

  String? _bankTransferSelectedRoute;
  String? get bankTransferSelectedRoute => _bankTransferSelectedRoute;

  String? _bankTransferSelectedRegion;
  String? get bankTransferSelectedRegion => _bankTransferSelectedRegion;

  String? _bankTransferSelectedRegionId;
  String? get bankTransferSelectedRegionId => _bankTransferSelectedRegionId;

  List<String> get bankTransferRegions => _paymentLinkRegions;
  List<String> get bankTransferRegionIds => _paymentLinkRegionIds;
  Map<String, String> get bankTransferRegionNameToId => _paymentLinkRegionNameToId;

  DateTime? _bankTransferStartDate;
  DateTime? get bankTransferStartDate => _bankTransferStartDate;

  DateTime? _bankTransferEndDate;
  DateTime? get bankTransferEndDate => _bankTransferEndDate;

  void setBankTransferTab(int index) {
    _bankTransferSelectedTab = index;
    notifyListeners();
  }

  void setBankTransferSearchQuery(String query) {
    _bankTransferSearchQuery = query.toLowerCase().trim();
    notifyListeners();
  }

  void setBankTransferRoute(String? route) {
    _bankTransferSelectedRoute = route;
    notifyListeners();
  }

  void setBankTransferRegion(String? region) {
    _bankTransferSelectedRegion = region;
    _bankTransferSelectedRegionId = region != null ? _paymentLinkRegionNameToId[region] : null;
    _bankTransferSelectedRoute = null;

    if (region == null || region.trim().isEmpty || region == 'All' || region == 'All Regions' || region == '__all__') {
      _bankTransferRoutes = [];
      notifyListeners();
    } else {
      fetchBankTransferRoutesByRegion(region, regionId: _bankTransferSelectedRegionId);
    }
  }

  void setBankTransferDates(DateTime? start, DateTime? end) {
    _bankTransferStartDate = start;
    _bankTransferEndDate = end;
    fetchBankTransfers();
  }

  void clearBankTransferFilters() {
    _bankTransferSearchQuery = '';
    _bankTransferSelectedRoute = null;
    _bankTransferSelectedRegion = null;
    _bankTransferSelectedRegionId = null;
    _bankTransferRoutes = [];
    _bankTransferStartDate = null;
    _bankTransferEndDate = null;
    _bankTransferSelectedTab = 0;
    fetchBankTransfers();
    notifyListeners();
  }

  List<BankTransferModel> get filteredBankTransfers {
    final statuses = ['PENDING', 'APPROVED', 'REJECTED'];
    final status = statuses[_bankTransferSelectedTab];

    return _bankTransfers.where((e) {
      if (e.status != status) return false;
      if (_bankTransferSelectedRegion != null) {
        final targetId = _bankTransferSelectedRegionId ?? _bankTransferSelectedRegion;
        final targetName = _bankTransferSelectedRegion!.toLowerCase();
        final matchesRegion = (targetId != null && targetId.isNotEmpty &&
                (e.assignedRegionId == targetId || e.regionId == targetId)) ||
            (e.assignedRegion.isNotEmpty && e.assignedRegion.toLowerCase() == targetName) ||
            (e.assignedRegionId.isNotEmpty && e.assignedRegionId.toLowerCase() == targetName) ||
            (e.region.isNotEmpty && e.region.toLowerCase() == targetName);
        if (!matchesRegion) return false;
      }
      if (_bankTransferSelectedRoute != null &&
          e.route.trim() != _bankTransferSelectedRoute!.trim()) {
        return false;
      }
      if (_bankTransferStartDate != null && e.date.isBefore(_bankTransferStartDate!)) return false;
      if (_bankTransferEndDate != null &&
          e.date.isAfter(_bankTransferEndDate!.add(const Duration(days: 1)))) return false;
      if (_bankTransferSearchQuery.isNotEmpty) {
        return e.customerName.toLowerCase().contains(_bankTransferSearchQuery) ||
            e.referenceNo.toLowerCase().contains(_bankTransferSearchQuery) ||
            e.bankName.toLowerCase().contains(_bankTransferSearchQuery) ||
            e.customerPhone.toLowerCase().contains(_bankTransferSearchQuery) ||
            e.customerId.toLowerCase().contains(_bankTransferSearchQuery);
      }
      return true;
    }).toList();
  }

  List<String> _bankTransferRoutes = [];
  List<String> get bankTransferRoutes => _bankTransferRoutes;
  bool _isLoadingBankTransferRoutes = false;
  bool get isLoadingBankTransferRoutes => _isLoadingBankTransferRoutes;
  final Map<String, List<String>> _cachedBankTransferRoutesByRegion = {};

  void clearBankTransferRoutesCache() {
    _cachedBankTransferRoutesByRegion.clear();
  }

  Future<void> fetchBankTransferRoutesByRegion(String regionName, {String? regionId}) async {
    final trimmedRegion = regionName.trim();
    if (trimmedRegion.isEmpty || trimmedRegion == 'All' || trimmedRegion == 'All Regions' || trimmedRegion == '__all__') {
      _bankTransferRoutes = [];
      _bankTransferSelectedRoute = null;
      notifyListeners();
      return;
    }

    if (_cachedBankTransferRoutesByRegion.containsKey(trimmedRegion)) {
      _bankTransferRoutes = List<String>.from(_cachedBankTransferRoutesByRegion[trimmedRegion]!);
      if (_bankTransferSelectedRoute != null && !_bankTransferRoutes.contains(_bankTransferSelectedRoute)) {
        _bankTransferSelectedRoute = null;
      }
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBankTransferRoutesByRegion',
      customTag: trimmedRegion,
    );
    _isLoadingBankTransferRoutes = true;
    notifyListeners();

    try {
      session.trackQuery('ROUTES', 'regionName: $trimmedRegion');
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: trimmedRegion)
          .get();

      // If no routes found by region name, and regionId is provided, fallback to query by REGION_ID
      if (querySnapshot.docs.isEmpty && regionId != null && regionId.trim().isNotEmpty && regionId.trim() != trimmedRegion) {
        session.trackQuery('ROUTES', 'regionId: $regionId');
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId.trim())
            .get();
      }

      final Set<String> routesSet = {};
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        final routeNo = (data?["ROUTE_NO"] ?? data?["ROUTE_NUMBER"] ?? "").toString().trim();
        if (routeNo.isNotEmpty) {
          routesSet.add(routeNo);
        }
      }

      final routesList = routesSet.toList();
      routesList.sort((a, b) {
        final aNum = int.tryParse(a);
        final bNum = int.tryParse(b);
        if (aNum != null && bNum != null) {
          return aNum.compareTo(bNum);
        }
        return a.compareTo(b);
      });

      _cachedBankTransferRoutesByRegion[trimmedRegion] = List<String>.from(routesList);
      _bankTransferRoutes = routesList;
      if (_bankTransferSelectedRoute != null && !_bankTransferRoutes.contains(_bankTransferSelectedRoute)) {
        _bankTransferSelectedRoute = null;
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ Error fetching bank transfer routes for region $trimmedRegion: $e");
      _bankTransferRoutes = [];
    } finally {
      _isLoadingBankTransferRoutes = false;
      notifyListeners();
      session.end();
    }
  }

  void updateBankTransferStatusInList(String customerId, String status) {
    int index = _bankTransfers.indexWhere((element) => element.customerId == customerId);
    if (index != -1) {
      _bankTransfers[index].status = status;
      notifyListeners();
    }
  }

  BankTransferModel _parseTransferDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    DateTime docDate = DateTime.now();
    if (data['ADDED_DATE'] != null) {
      if (data['ADDED_DATE'] is Timestamp) {
        docDate = (data['ADDED_DATE'] as Timestamp).toDate();
      } else {
        docDate = DateTime.tryParse(data['ADDED_DATE'].toString()) ?? DateTime.now();
      }
    }
    String refCode = (data['REFERENCE_CODE'] ?? data['PAYMENT_REFERENCE'] ?? data['REFERENCE_NO'] ?? data['referenceCode'] ?? '').toString().trim();
    if (refCode.toLowerCase() == 'unknown' || refCode.toLowerCase() == 'null') {
      refCode = '';
    }

    return BankTransferModel(
      doc.id,
      data['EMAIL']?.toString() ?? '',
      data['STAFF_ID']?.toString() ?? '',
      data['STAFF_NAME']?.toString() ?? '',
      data['STAFF_PHONE']?.toString() ?? data['STAFF_PHONE_NUMBER']?.toString() ?? '',
      data['ADDED_DATE']?.toString() ?? '',
      data['ADDED_BY_ADMIN_TYPE']?.toString() ?? '',
      data['DESIGNATION']?.toString() ?? '',
      data['AUTHORITY_NAME']?.toString() ?? '',
      data['CUSTOMER_STATUS']?.toString() ?? '',
      data['CUSTOMER_NAME']?.toString() ?? 'Unknown',
      data['CUSTOMER_PHONE']?.toString() ?? '',
      data['CUSTOMER_CATEGORY']?.toString() ?? '',
      data['CUSTOMER_CODE']?.toString() ?? '',
      data['DSR']?.toString() ?? '',
      data['BUILDING_NAME']?.toString() ?? '',
      data['BUILDING_NUMBER']?.toString() ?? '',
      docDate,
      [],
      data['EMAIL_ID']?.toString() ?? '',
      data['BACHELOR']?.toString() ?? '',
      data['EXISTING_CUSTOMER']?.toString() ?? '',
      data['WHATSAPP_NUMBER']?.toString() ?? '',
      data['REGION']?.toString() ?? '',
      data['REGION_ID']?.toString() ?? '',
      data['ROUTE_NUMBER']?.toString() ?? data['ROUTE']?.toString() ?? 'Unknown',
      data['STREET_NAME']?.toString() ?? '',
      data['MAIN_ROAD']?.toString() ?? '',
      data['LANDMARK']?.toString() ?? '',
      data['FLOOR']?.toString() ?? '',
      data['ROOM_NUMBER']?.toString() ?? '',
      data['DND_STATUS']?.toString() ?? '',
      data['REMARKS']?.toString() ?? '',
      data['DELIVERY_DAY']?.toString() ?? '',
      data['LOCATION']?.toString() ?? '',
      double.tryParse(data['CUSTOMER_PRICE']?.toString() ?? '0') ?? 0.0,
      double.tryParse(data['TOTAL_PRICE']?.toString() ?? '0') ?? 0.0,
      double.tryParse(data['CURRENT_WEEKLY_CONSUMPTION']?.toString() ?? '0') ?? 0.0,
      double.tryParse(data['CURRENT_PRIZE']?.toString() ?? '0') ?? 0.0,
      double.tryParse(data['LATITUDE']?.toString() ?? '0') ?? 0.0,
      double.tryParse(data['LONGITUDE']?.toString() ?? '0') ?? 0.0,
      data['BUILDING_LOCATION']?.toString() ?? '',
      data['CURRENT_SUPPLIER']?.toString() ?? '',
      data['FOLLOW_UP_DATE'] != null
          ? (data['FOLLOW_UP_DATE'] is Timestamp
          ? (data['FOLLOW_UP_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['FOLLOW_UP_DATE'].toString()))
          : null,
      double.tryParse(data['TOTAL_AMOUNT']?.toString() ?? data['AMOUNT']?.toString() ?? '0') ?? 0.0,
      data['CUSTOMER_ID']?.toString() ?? '',
      data['PAYMENT_STATUS']?.toString() ?? data['PAYMENT_LINK_STATUS']?.toString() ?? data['BANK_TRANSFER_STATUS']?.toString() ?? 'PENDING',
      data['PAYMENT_UPDATED_DATE'] != null ? (data['PAYMENT_UPDATED_DATE'] is Timestamp ? (data['PAYMENT_UPDATED_DATE'] as Timestamp).toDate() : DateTime.tryParse(data['PAYMENT_UPDATED_DATE'].toString())) : null,
      data['PAYMENT_METHOD']?.toString() ?? '',
      double.tryParse(data['GRAND_TOTAL']?.toString() ?? '0') ?? 0.0,
      int.tryParse(data['DSR_BOTTLES']?.toString() ?? '0') ?? 0,
      data['LAST_SERVICE_DATE'] != null ? (data['LAST_SERVICE_DATE'] is Timestamp ? (data['LAST_SERVICE_DATE'] as Timestamp).toDate() : DateTime.tryParse(data['LAST_SERVICE_DATE'].toString())) : null,
      data['DUE_DATE']?.toString() ?? '',
      data['ROUTE_ID']?.toString() ?? '',
      data['PO_NUMBER']?.toString() ?? '',
      data['PAYMENT_TERM']?.toString() ?? '',
      data['ROUTE']?.toString() ?? 'Unknown',
      data['BANK_NAME']?.toString() ?? 'Unknown',
      refCode,
      double.tryParse(((data['PAYMENT_TYPE']?.toString().trim().toUpperCase() == 'PAYMENT LINK' || data['PAYMENT_TYPE']?.toString().trim().toUpperCase() == 'PAYMENT_LINK') ? data['PAYMENT_LINK_AMOUNT'] : data['BANK_TRANSFER_AMOUNT'])?.toString() ?? data['PAYMENT_LINK_AMOUNT']?.toString() ?? data['BANK_TRANSFER_AMOUNT']?.toString() ?? data['TOTAL_AMOUNT']?.toString() ?? data['AMOUNT']?.toString() ?? data['GRAND_TOTAL']?.toString() ?? '0') ?? 0.0,
      docDate,
      ((data['PAYMENT_TYPE']?.toString().trim().toUpperCase() == 'PAYMENT LINK' || data['PAYMENT_TYPE']?.toString().trim().toUpperCase() == 'PAYMENT_LINK') ? data['PAYMENT_LINK_STATUS'] : data['BANK_TRANSFER_STATUS'])?.toString() ?? data['PAYMENT_LINK_STATUS']?.toString() ?? data['BANK_TRANSFER_STATUS']?.toString() ?? 'PENDING',
      data['TRANSACTION_IMAGE'],
      data['ASSIGNED_TO']?.toString() ?? '',
      data['ADDED_BY_NAME']?.toString() ?? data['STAFF_NAME']?.toString() ?? '',
      data['ASSIGNED_REGION_ID']?.toString() ?? data['REGION_ID']?.toString() ?? '',
      data['ASSIGNED_REGION']?.toString() ?? data['REGION']?.toString() ?? '',
      data['CONFIRMED_REFERENCE_CODE']?.toString() ?? '',
      data['CONFIRMED_IMAGE'] ?? data['CONFIRMED_IMAGE_URL'],
    );
  }

  Future<List<BankTransferModel>> _fetchTransferRecords({
    required String paymentType,
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final regionId = prefs.getString('staffRegionId') ?? prefs.getString('regionId') ?? '';

    Query query = db
        .collection('CUSTOMER_CARE_LOGS')
        .where('PAYMENT_TYPE', isEqualTo: paymentType)
        .where('CALL_TYPE', isEqualTo: 'PHONEORDER');

    if (paymentType != 'Payment Link' && paymentType != 'Bank Transfer') {
      if (regionId.isNotEmpty && !regionId.contains(',')) {
        query = query.where('REGION_ID', isEqualTo: regionId);
      }
    }

    final querySnapshot = await query.get();

    List<BankTransferModel> temp = [];
    for (var doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      if (data['ADDED_DATE'] != null) {
        final model = _parseTransferDoc(doc);
        if (startDate != null && model.date.isBefore(startDate)) continue;
        if (endDate != null && model.date.isAfter(endDate.add(const Duration(days: 1)))) continue;

        if (_paymentLinkRegionIds.isNotEmpty) {
          final docAssignedRegionId = model.assignedRegionId.isNotEmpty ? model.assignedRegionId : model.regionId;
          final docAssignedRegion = model.assignedRegion.isNotEmpty ? model.assignedRegion : model.region;
          bool isAccessible = _paymentLinkRegionIds.contains(docAssignedRegionId) ||
              _paymentLinkRegions.any((r) =>
                  r.toLowerCase() == docAssignedRegion.toLowerCase() ||
                  r.toLowerCase() == docAssignedRegionId.toLowerCase());
          if (!isAccessible) continue;
        }

        temp.add(model);
      }
    }
    return temp;
  }

  Future<void> fetchBankTransfers() async {
    if (_isLoadingBankTransfers) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBankTransfers',
    );
    print("🔥 [HC Telemetry] fetchBankTransfers started");
    _isLoadingBankTransfers = true;
    notifyListeners();

    try {
      if (_paymentLinkRegions.isEmpty) {
        await fetchPaymentLinkStaffRegions();
      }

      if (_bankTransferStartDate == null && _bankTransferEndDate == null) {
        final now = DateTime.now();
        _bankTransferStartDate = DateTime(now.year, now.month, now.day);
        _bankTransferEndDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
      }

      session.trackQuery('CUSTOMER_CARE_LOGS', 'Bank Transfer');
      _bankTransfers = await _fetchTransferRecords(
        paymentType: 'Bank Transfer',
        startDate: _bankTransferStartDate,
        endDate: _bankTransferEndDate,
      );
      print("✅ [HC Telemetry] fetchBankTransfers completed: ${_bankTransfers.length} records");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching bank transfers: $e");
    } finally {
      _hasFetchedBankTransfers = true;
      _isLoadingBankTransfers = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> exportBankTransfersToExcel(BuildContext context) async {
    final rows = filteredBankTransfers;
    if (rows.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No bank transfer records to export'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    if (_isExportingBankTransferExcel) return;
    _isExportingBankTransferExcel = true;
    notifyListeners();

    try {
      final statuses = ['Pending', 'Approved', 'Rejected'];
      final status = statuses[_bankTransferSelectedTab];
      await HeadCashierBankTransferExcelService.exportBankTransfers(
        records: rows,
        status: status,
        region: _bankTransferSelectedRegion,
        route: _bankTransferSelectedRoute,
        startDate: _bankTransferStartDate,
        endDate: _bankTransferEndDate,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Bank Transfer Excel downloaded successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e, st) {
      print("❌ Error exporting bank transfer excel: $e\n$st");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to export Excel: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isExportingBankTransferExcel = false;
      notifyListeners();
    }
  }

  // ——————————————————————————————————————————————————————————————————————————————
  // Payment Link Logic & State
  // ——————————————————————————————————————————————————————————————————————————————
  List<PaymentLinkModel> _paymentLinks = [];
  List<PaymentLinkModel> get paymentLinks => _paymentLinks;

  bool _isLoadingPaymentLinks = false;
  bool get isLoadingPaymentLinks => _isLoadingPaymentLinks;

  bool _isExportingPaymentLinkExcel = false;
  bool get isExportingPaymentLinkExcel => _isExportingPaymentLinkExcel;

  bool _hasFetchedPaymentLinks = false;
  bool get hasFetchedPaymentLinks => _hasFetchedPaymentLinks;

  int _paymentLinkSelectedTab = 0;
  int get paymentLinkSelectedTab => _paymentLinkSelectedTab;

  String _paymentLinkSearchQuery = '';
  String get paymentLinkSearchQuery => _paymentLinkSearchQuery;

  String? _paymentLinkSelectedRoute;
  String? get paymentLinkSelectedRoute => _paymentLinkSelectedRoute;

  String? _paymentLinkSelectedRegion;
  String? get paymentLinkSelectedRegion => _paymentLinkSelectedRegion;

  String? _paymentLinkSelectedRegionId;
  String? get paymentLinkSelectedRegionId => _paymentLinkSelectedRegionId;

  List<String> _paymentLinkRegions = [];
  List<String> get paymentLinkRegions => _paymentLinkRegions;

  List<String> _paymentLinkRegionIds = [];
  List<String> get paymentLinkRegionIds => _paymentLinkRegionIds;

  final Map<String, String> _paymentLinkRegionNameToId = {};
  Map<String, String> get paymentLinkRegionNameToId => _paymentLinkRegionNameToId;

  DateTime? _paymentLinkStartDate;
  DateTime? get paymentLinkStartDate => _paymentLinkStartDate;

  DateTime? _paymentLinkEndDate;
  DateTime? get paymentLinkEndDate => _paymentLinkEndDate;

  void setPaymentLinkTab(int index) {
    _paymentLinkSelectedTab = index;
    notifyListeners();
  }

  void setPaymentLinkSearchQuery(String query) {
    _paymentLinkSearchQuery = query.toLowerCase().trim();
    notifyListeners();
  }

  void setPaymentLinkRoute(String? route) {
    _paymentLinkSelectedRoute = route;
    notifyListeners();
  }

  void setPaymentLinkRegion(String? region) {
    _paymentLinkSelectedRegion = region;
    _paymentLinkSelectedRegionId = region != null ? _paymentLinkRegionNameToId[region] : null;
    _paymentLinkSelectedRoute = null;

    if (region == null || region.trim().isEmpty || region == 'All' || region == 'All Regions' || region == '__all__') {
      _paymentLinkRoutes = [];
      notifyListeners();
    } else {
      fetchPaymentLinkRoutesByRegion(region, regionId: _paymentLinkSelectedRegionId);
    }
  }

  Future<void> fetchPaymentLinkStaffRegions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedPhone = prefs.getString('staffPhoneNumber') ??
          prefs.getString('phoneNumber') ??
          prefs.getString('phone') ??
          '';

      if (savedPhone.isNotEmpty) {
        final snap = await db
            .collection("STAFF_DETAILS")
            .where("STAFF_PHONE_NUMBER", isEqualTo: savedPhone)
            .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
            .get();

        if (snap.docs.isNotEmpty) {
          final data = snap.docs.first.data();
          List<String> staffRegionList = [];
          if (data["STAFF_REGION"] is List) {
            staffRegionList = List<String>.from(
                (data["STAFF_REGION"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
          } else if (data["STAFF_REGION"] is String &&
              (data["STAFF_REGION"] as String).trim().isNotEmpty) {
            staffRegionList = [data["STAFF_REGION"].toString().trim()];
          }

          List<String> staffRegionIdList = [];
          if (data["STAFF_REGION_ID"] is List) {
            staffRegionIdList = List<String>.from(
                (data["STAFF_REGION_ID"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
          } else if (data["STAFF_REGION_ID"] is String &&
              (data["STAFF_REGION_ID"] as String).trim().isNotEmpty) {
            staffRegionIdList = [data["STAFF_REGION_ID"].toString().trim()];
          }

          // Fallback: If region IDs are missing, query REGIONS collection by name
          if (staffRegionList.isNotEmpty &&
              (staffRegionIdList.isEmpty || staffRegionIdList.length != staffRegionList.length)) {
            try {
              final regSnap = await db.collection("REGIONS").get();
              Map<String, String> nameToId = {};
              for (var doc in regSnap.docs) {
                final d = doc.data();
                final name = (d['REGION_NAME'] ?? doc.id).toString().trim().toLowerCase();
                final id = (d['REGION_ID'] ?? doc.id).toString().trim();
                nameToId[name] = id;
              }
              staffRegionIdList = staffRegionList
                  .map((name) => nameToId[name.toLowerCase()] ?? name)
                  .toList();
            } catch (e) {
              print("Error mapping regions in payment link: $e");
            }
          }

          _paymentLinkRegions = staffRegionList;
          _paymentLinkRegionIds = staffRegionIdList;
          _paymentLinkRegionNameToId.clear();
          for (int i = 0; i < staffRegionList.length; i++) {
            _paymentLinkRegionNameToId[staffRegionList[i]] =
                i < staffRegionIdList.length ? staffRegionIdList[i] : staffRegionList[i];
          }
          notifyListeners();
        }
      }

      if (_paymentLinkRegions.isEmpty) {
        final cached = prefs.getStringList('staffRegionList') ?? [];
        final cachedIds = prefs.getStringList('staffRegionIdList') ?? [];
        if (cached.isNotEmpty) {
          _paymentLinkRegions = cached;
          _paymentLinkRegionIds = cachedIds;
          for (int i = 0; i < cached.length; i++) {
            _paymentLinkRegionNameToId[cached[i]] =
                i < cachedIds.length ? cachedIds[i] : cached[i];
          }
          notifyListeners();
        }
      }
    } catch (e) {
      print("Error fetching head cashier staff regions: $e");
    }
  }

  void setPaymentLinkDates(DateTime? start, DateTime? end) {
    _paymentLinkStartDate = start;
    _paymentLinkEndDate = end;
    fetchPaymentLinks();
  }

  void clearPaymentLinkFilters() {
    _paymentLinkSearchQuery = '';
    _paymentLinkSelectedRoute = null;
    _paymentLinkSelectedRegion = null;
    _paymentLinkSelectedRegionId = null;
    _paymentLinkRoutes = [];
    _paymentLinkStartDate = null;
    _paymentLinkEndDate = null;
    _paymentLinkSelectedTab = 0;
    fetchPaymentLinks();
    notifyListeners();
  }

  List<PaymentLinkModel> get filteredPaymentLinks {
    final statuses = ['PENDING', 'APPROVED', 'REJECTED'];
    final status = statuses[_paymentLinkSelectedTab];

    return _paymentLinks.where((e) {
      if (e.status != status) return false;
      if (_paymentLinkSelectedRegion != null) {
        final targetId = _paymentLinkSelectedRegionId ?? _paymentLinkSelectedRegion;
        final targetName = _paymentLinkSelectedRegion!.toLowerCase();
        final matchesRegion = (targetId != null && targetId.isNotEmpty &&
                (e.assignedRegionId == targetId || e.regionId == targetId)) ||
            (e.assignedRegion.isNotEmpty && e.assignedRegion.toLowerCase() == targetName) ||
            (e.assignedRegionId.isNotEmpty && e.assignedRegionId.toLowerCase() == targetName) ||
            (e.region.isNotEmpty && e.region.toLowerCase() == targetName);
        if (!matchesRegion) return false;
      }
      if (_paymentLinkSelectedRoute != null && e.route != _paymentLinkSelectedRoute) return false;
      if (_paymentLinkStartDate != null && e.date.isBefore(_paymentLinkStartDate!)) return false;
      if (_paymentLinkEndDate != null &&
          e.date.isAfter(_paymentLinkEndDate!.add(const Duration(days: 1)))) return false;
      if (_paymentLinkSearchQuery.isNotEmpty) {
        return e.customerName.toLowerCase().contains(_paymentLinkSearchQuery) ||
            e.referenceNo.toLowerCase().contains(_paymentLinkSearchQuery) ||
            e.bankName.toLowerCase().contains(_paymentLinkSearchQuery) ||
            e.customerPhone.toLowerCase().contains(_paymentLinkSearchQuery) ||
            e.customerId.toLowerCase().contains(_paymentLinkSearchQuery);
      }
      return true;
    }).toList();
  }

  List<String> _paymentLinkRoutes = [];
  List<String> get paymentLinkRoutes => _paymentLinkRoutes;
  bool _isLoadingPaymentLinkRoutes = false;
  bool get isLoadingPaymentLinkRoutes => _isLoadingPaymentLinkRoutes;
  final Map<String, List<String>> _cachedPaymentLinkRoutesByRegion = {};

  void clearPaymentLinkRoutesCache() {
    _cachedPaymentLinkRoutesByRegion.clear();
  }

  Future<void> fetchPaymentLinkRoutesByRegion(String regionName, {String? regionId}) async {
    final trimmedRegion = regionName.trim();
    if (trimmedRegion.isEmpty || trimmedRegion == 'All' || trimmedRegion == 'All Regions' || trimmedRegion == '__all__') {
      _paymentLinkRoutes = [];
      _paymentLinkSelectedRoute = null;
      notifyListeners();
      return;
    }

    if (_cachedPaymentLinkRoutesByRegion.containsKey(trimmedRegion)) {
      _paymentLinkRoutes = List<String>.from(_cachedPaymentLinkRoutesByRegion[trimmedRegion]!);
      if (_paymentLinkSelectedRoute != null && !_paymentLinkRoutes.contains(_paymentLinkSelectedRoute)) {
        _paymentLinkSelectedRoute = null;
      }
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPaymentLinkRoutesByRegion',
      customTag: trimmedRegion,
    );
    _isLoadingPaymentLinkRoutes = true;
    notifyListeners();

    try {
      session.trackQuery('ROUTES', 'regionName: $trimmedRegion');
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: trimmedRegion)
          .get();

      // If no routes found by region name, and regionId is provided, fallback to query by REGION_ID
      if (querySnapshot.docs.isEmpty && regionId != null && regionId.trim().isNotEmpty && regionId.trim() != trimmedRegion) {
        session.trackQuery('ROUTES', 'regionId: $regionId');
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId.trim())
            .get();
      }

      final Set<String> routesSet = {};
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        final routeNo = (data?["ROUTE_NO"] ?? data?["ROUTE_NUMBER"] ?? "").toString().trim();
        if (routeNo.isNotEmpty) {
          routesSet.add(routeNo);
        }
      }

      final routesList = routesSet.toList();
      routesList.sort((a, b) {
        final aNum = int.tryParse(a);
        final bNum = int.tryParse(b);
        if (aNum != null && bNum != null) {
          return aNum.compareTo(bNum);
        }
        return a.compareTo(b);
      });

      _cachedPaymentLinkRoutesByRegion[trimmedRegion] = List<String>.from(routesList);
      _paymentLinkRoutes = routesList;
      if (_paymentLinkSelectedRoute != null && !_paymentLinkRoutes.contains(_paymentLinkSelectedRoute)) {
        _paymentLinkSelectedRoute = null;
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ Error fetching payment link routes for region $trimmedRegion: $e");
      _paymentLinkRoutes = [];
    } finally {
      _isLoadingPaymentLinkRoutes = false;
      notifyListeners();
      session.end();
    }
  }

  void updatePaymentLinkStatusInList(String customerId, String status) {
    int index = _paymentLinks.indexWhere((element) => element.customerId == customerId);
    if (index != -1) {
      _paymentLinks[index].status = status;
      notifyListeners();
    }
  }

  Future<void> fetchPaymentLinks() async {
    if (_isLoadingPaymentLinks) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPaymentLinks',
    );
    print("🔥 [HC Telemetry] fetchPaymentLinks started");
    _isLoadingPaymentLinks = true;
    notifyListeners();

    try {
      if (_paymentLinkRegions.isEmpty) {
        await fetchPaymentLinkStaffRegions();
      }

      if (_paymentLinkStartDate == null && _paymentLinkEndDate == null) {
        final now = DateTime.now();
        _paymentLinkStartDate = DateTime(now.year, now.month, now.day);
        _paymentLinkEndDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
      }

      session.trackQuery('CUSTOMER_CARE_LOGS', 'Payment Link');
      _paymentLinks = await _fetchTransferRecords(
        paymentType: 'Payment Link',
        startDate: _paymentLinkStartDate,
        endDate: _paymentLinkEndDate,
      );
      print("✅ [HC Telemetry] fetchPaymentLinks completed: ${_paymentLinks.length} records");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching payment links: $e");
    } finally {
      _hasFetchedPaymentLinks = true;
      _isLoadingPaymentLinks = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> exportPaymentLinksToExcel(BuildContext context) async {
    final rows = filteredPaymentLinks;
    if (rows.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No payment link records to export'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    if (_isExportingPaymentLinkExcel) return;
    _isExportingPaymentLinkExcel = true;
    notifyListeners();

    try {
      final statuses = ['Pending', 'Approved', 'Rejected'];
      final status = statuses[_paymentLinkSelectedTab];
      await HeadCashierPaymentLinkExcelService.exportPaymentLinks(
        records: rows,
        status: status,
        region: _paymentLinkSelectedRegion,
        route: _paymentLinkSelectedRoute,
        startDate: _paymentLinkStartDate,
        endDate: _paymentLinkEndDate,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment Link Excel downloaded successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e, st) {
      print("❌ Error exporting payment link excel: $e\n$st");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to export Excel: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isExportingPaymentLinkExcel = false;
      notifyListeners();
    }
  }
}


