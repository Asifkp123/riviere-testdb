import 'package:riviere/Services/firestore_logger.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:excel/excel.dart' as excelLib;
import 'package:universal_html/html.dart' as html;
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;
import 'package:riviere/utils/api_urls.dart';

import '../../../../../Models/productModel.dart';
import '../../../Branch Controller/branchProvider.dart';
import '../../../Providers/branch_manager_provider.dart';
import '../Sales Executives/models/BranchExecutiveModel.dart';
import '../Sales Men/models/BranchSalesManModel.dart';
import '../Sales Men/models/NewCustomerModel.dart';

class BranchManagerSalesProvider extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  List<BranchSalesManModel> activeBranchWiseSalesManList = [];
  List<BranchSalesManModel> filterActiveBranchWiseSalesManList = [];
  List<BranchSalesManModel> vacationBranchWiseSalesManList = [];
  List<BranchSalesManModel> filterVacationBranchWiseSalesManList = [];
  List<BranchSalesManModel> inactiveBranchWiseSalesManList = [];
  List<BranchSalesManModel> filterInactiveBranchWiseSalesManList = [];

  List<BranchSalesManModel> get branchWiseSalesManList => activeBranchWiseSalesManList;
  set branchWiseSalesManList(List<BranchSalesManModel> val) => activeBranchWiseSalesManList = val;
  List<BranchSalesManModel> get filterBranchWiseSalesManList => filterActiveBranchWiseSalesManList;
  set filterBranchWiseSalesManList(List<BranchSalesManModel> val) => filterActiveBranchWiseSalesManList = val;

  bool _isStaffOnVacation(Map<String, dynamic> map) {
    DateTime? parseRobust(dynamic val) {
      if (val == null) return null;
      if (val is Timestamp) {
        final d = val.toDate();
        return DateTime(d.year, d.month, d.day);
      }
      if (val is String) {
        final cleanStr = val.trim();
        if (cleanStr.isEmpty) return null;
        try {
          final parsed = DateTime.tryParse(cleanStr);
          if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
          
          final datePart = cleanStr.split(' ')[0];
          final separators = ['-', '/'];
          for (var sep in separators) {
            if (datePart.contains(sep)) {
              final parts = datePart.split(sep);
              if (parts.length == 3) {
                final year = int.tryParse(parts[0].length == 4 ? parts[0] : parts[2]);
                final month = int.tryParse(parts[1]);
                final day = int.tryParse(parts[0].length == 4 ? parts[2] : parts[0]);
                if (year != null && month != null && day != null) {
                  return DateTime(year, month, day);
                }
              }
            }
          }
        } catch (_) {}
      }
      return null;
    }

    final fromDate = parseRobust(map['VACATION_FROM']);
    final toDate = parseRobust(map['VACATION_TO']);

    if (fromDate != null && toDate != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      return (today.isAfter(fromDate) || today.isAtSameMomentAs(fromDate)) &&
          (today.isBefore(toDate) || today.isAtSameMomentAs(toDate));
    }

    final vacationStatus = (map['VACATION_STATUS'] ?? map['STATUS'] ?? '').toString().toUpperCase();
    if (vacationStatus == 'ON VACATION' || vacationStatus == 'VACATION' || vacationStatus == 'ON_VACATION') {
      return true;
    }

    return false;
  }

  String _getVacationString(Map<String, dynamic> map, String key) {
    final val = map[key];
    if (val == null) return '';
    if (val is Timestamp) {
      return DateFormat('dd-MM-yyyy').format(val.toDate());
    }
    return val.toString();
  }

  bool loaderBool = false;
  Future<void> fetchBranchWiseSalesMan(String status, {String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBranchWiseSalesMan',
    );
    activeBranchWiseSalesManList.clear();
    filterActiveBranchWiseSalesManList.clear();
    vacationBranchWiseSalesManList.clear();
    filterVacationBranchWiseSalesManList.clear();
    inactiveBranchWiseSalesManList.clear();
    filterInactiveBranchWiseSalesManList.clear();

    loaderBool = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : prefs.getString('regionId').toString();
    String region = prefs.getString('region').toString();

    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where("STAFF_REGION_ID", isEqualTo: regionID)
        .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman')
        .get();
    session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

    int active = 0;
    int vacation = 0;
    int inactive = 0;

    if (querySnapshot.docs.isNotEmpty) {
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        bool isDeactivated = _isStaffDeactivated(map);
        bool onVacation = !isDeactivated && _isStaffOnVacation(map);
        bool isSpare = _isStaffSpare(map);

        if (isDeactivated) {
          inactive++;
        } else if (onVacation) {
          vacation++;
        } else {
          active++;
        }

        List<String> routes = [];
        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        } else if (map["STAFF_ROUTE"] != null) {
          routes = [map["STAFF_ROUTE"].toString()];
        }

        List<String> routeIds = [];
        if (map["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
        } else if (map["STAFF_ROUTE_ID"] != null) {
          routeIds = [map["STAFF_ROUTE_ID"].toString()];
        }

        String? base64Image = map["STAFF_IMAGE_BASE64"];

        final model = BranchSalesManModel(
          element.id,
          map["STAFF_ID"] ?? "",
          map["STAFF_NAME"] ?? "",
          map["STAFF_PHONE_NUMBER"] ?? "",
          routes,
          routeIds,
          map["STAFF_REGION"] ?? "",
          map["STAFF_REGION_ID"] ?? "",
          false,
          (map["CREDIT_LIMIT"] ?? 0).toDouble(),
          map["STAFF_JOB_ROLE"] ?? "",
          map["STAFF_EMPLOYEE_ID"] ?? "",
          map["STAFF_EMIRATES_ID"] ?? "",
          map["SECTION"] ?? "",
          base64Image: base64Image,
          vacationFrom: _getVacationString(map, 'VACATION_FROM'),
          vacationTo: _getVacationString(map, 'VACATION_TO'),
          isSpareStaff: isSpare,
          isDeactivated: isDeactivated,
          status: map['STATUS'] ?? '',
        );

        if (isDeactivated) {
          inactiveBranchWiseSalesManList.add(model);
        } else if (onVacation) {
          vacationBranchWiseSalesManList.add(model);
        } else {
          activeBranchWiseSalesManList.add(model);
        }
      }

      filterActiveBranchWiseSalesManList = List.from(activeBranchWiseSalesManList);
      filterVacationBranchWiseSalesManList = List.from(vacationBranchWiseSalesManList);
      filterInactiveBranchWiseSalesManList = List.from(inactiveBranchWiseSalesManList);

      countMap['ACTIVE'] = active;
      countMap['VACATION'] = vacation;
      countMap['INACTIVE'] = inactive;

      loaderBool = false;
      notifyListeners();
    } else {
      countMap['ACTIVE'] = 0;
      countMap['VACATION'] = 0;
      countMap['INACTIVE'] = 0;
      loaderBool = false;
      notifyListeners();
    }
    session.end();
  }

  bool isLoadingMoreSalesmen = false;
  bool hasMoreSalesmen = true;
  DocumentSnapshot? _lastSalesmanDoc;
  int salesmenLimit = 8;
  String salesManSearchQuery = '';
  final TextEditingController salesManSearchController = TextEditingController();
  String selectedRegionIdForSalesMan = 'all';
  String selectedRegionNameForSalesMan = 'All';

  void selectRegionForSalesManGM(
      String regionName, String regionId, String currentStatus) {
    selectedRegionNameForSalesMan = regionName;
    selectedRegionIdForSalesMan = regionId;
    salesManSearchQuery = '';
    salesManSearchController.clear();
    activeBranchWiseSalesManList.clear();
    filterActiveBranchWiseSalesManList.clear();
    vacationBranchWiseSalesManList.clear();
    filterVacationBranchWiseSalesManList.clear();
    inactiveBranchWiseSalesManList.clear();
    filterInactiveBranchWiseSalesManList.clear();
    notifyListeners();
    getSalesManCountGM();
    fetchBranchWiseSalesManGM(currentStatus);
  }

  Future<void> fetchBranchWiseSalesManGM(
    String status, {
    bool isLoadMore = false,
  }) async {
    if (isLoadMore && (!hasMoreSalesmen || _lastSalesmanDoc == null)) {
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBranchWiseSalesManGM',
    );
    try {
      if (isLoadMore) {
        isLoadingMoreSalesmen = true;
      } else {
        _lastSalesmanDoc = null;
        hasMoreSalesmen = true;
        loaderBool = true;
        activeBranchWiseSalesManList.clear();
        vacationBranchWiseSalesManList.clear();
        inactiveBranchWiseSalesManList.clear();
        filterActiveBranchWiseSalesManList.clear();
        filterVacationBranchWiseSalesManList.clear();
        filterInactiveBranchWiseSalesManList.clear();
      }
      notifyListeners();

      Query currentQuery = db
          .collection('STAFF_DETAILS')
          .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman');

      if (selectedRegionIdForSalesMan.isNotEmpty &&
          selectedRegionIdForSalesMan != 'all') {
        currentQuery = currentQuery.where('STAFF_REGION_ID',
            isEqualTo: selectedRegionIdForSalesMan);
      }

      currentQuery = currentQuery.limit(salesmenLimit);

      if (isLoadMore && _lastSalesmanDoc != null) {
        currentQuery = currentQuery.startAfterDocument(_lastSalesmanDoc!);
      }

      final querySnapshot = await currentQuery.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        _lastSalesmanDoc = querySnapshot.docs.last;

        if (querySnapshot.docs.length < salesmenLimit) {
          hasMoreSalesmen = false;
        }

        for (var element in querySnapshot.docs) {
          final map = element.data() as Map<String, dynamic>;

          bool isDeactivated = _isStaffDeactivated(map);
          bool onVacation = !isDeactivated && _isStaffOnVacation(map);
          bool isSpare = _isStaffSpare(map);

          List<String> routes = [];
          if (map["STAFF_ROUTE"] is List) {
            routes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            routes = [map["STAFF_ROUTE"].toString()];
          }

          List<String> routeIds = [];
          if (map["STAFF_ROUTE_ID"] is List) {
            routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
          } else if (map["STAFF_ROUTE_ID"] != null) {
            routeIds = [map["STAFF_ROUTE_ID"].toString()];
          }

          final model = BranchSalesManModel(
            element.id,
            map["STAFF_ID"] ?? "",
            map["STAFF_NAME"] ?? "",
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
            (map["CREDIT_LIMIT"] ?? 0).toDouble(),
            map["STAFF_JOB_ROLE"] ?? "",
            map["STAFF_EMPLOYEE_ID"] ?? "",
            map["STAFF_EMIRATES_ID"] ?? "",
            map["SECTION"] ?? "",
            base64Image: map["STAFF_IMAGE_BASE64"],
            vacationFrom: _getVacationString(map, 'VACATION_FROM'),
            vacationTo: _getVacationString(map, 'VACATION_TO'),
            isSpareStaff: isSpare,
            isDeactivated: isDeactivated,
            status: map['STATUS'] ?? '',
          );

          if (isDeactivated) {
            inactiveBranchWiseSalesManList.add(model);
          } else if (onVacation) {
            vacationBranchWiseSalesManList.add(model);
          } else {
            activeBranchWiseSalesManList.add(model);
          }
        }

        filterActiveBranchWiseSalesManList =
            List.from(activeBranchWiseSalesManList);
        filterVacationBranchWiseSalesManList =
            List.from(vacationBranchWiseSalesManList);
        filterInactiveBranchWiseSalesManList =
            List.from(inactiveBranchWiseSalesManList);
      } else {
        hasMoreSalesmen = false;
      }

      isLoadingMoreSalesmen = false;
      loaderBool = false;
      notifyListeners();
    } catch (e) {
      isLoadingMoreSalesmen = false;
      loaderBool = false;
      notifyListeners();
      print("Salesman fetch error: $e");
    } finally {
      session.end();
    }
  }

  Future<void> searchBranchSalesManGM(String query) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchBranchSalesManGM',
    );
    try {
      salesManSearchQuery = query;

      if (query.isEmpty) {
        filterActiveBranchWiseSalesManList = List.from(activeBranchWiseSalesManList);
        filterVacationBranchWiseSalesManList = List.from(vacationBranchWiseSalesManList);
        filterInactiveBranchWiseSalesManList = List.from(inactiveBranchWiseSalesManList);
        filterBranchWiseSalesManList = List.from(activeBranchWiseSalesManList);
        notifyListeners();
        return;
      }

      loaderBool = true;
      notifyListeners();

      Query searchQuery = db
          .collection('STAFF_DETAILS')
          .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman')
          .orderBy("STAFF_NAME")
          .startAt([query]).endAt([query + '\uf8ff']);

      final snapshot = await searchQuery.get();
      session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);
      List<BranchSalesManModel> searchResults = [];

      for (var doc in snapshot.docs) {
        final map = doc.data() as Map<String, dynamic>;
        bool isDeactivated = _isStaffDeactivated(map);
        bool onVacation = !isDeactivated && _isStaffOnVacation(map);
        bool isSpare = _isStaffSpare(map);

        List<String> routes = [];
        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        } else if (map["STAFF_ROUTE"] != null) {
          routes = [map["STAFF_ROUTE"].toString()];
        }

        List<String> routeIds = [];
        if (map["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
        } else if (map["STAFF_ROUTE_ID"] != null) {
          routeIds = [map["STAFF_ROUTE_ID"].toString()];
        }

        searchResults.add(
          BranchSalesManModel(
            doc.id,
            map["STAFF_ID"] ?? "",
            map["STAFF_NAME"] ?? "",
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
            (map["CREDIT_LIMIT"] ?? 0).toDouble(),
            map["STAFF_JOB_ROLE"] ?? "",
            map["STAFF_EMPLOYEE_ID"] ?? "",
            map["STAFF_EMIRATES_ID"] ?? "",
            map["SECTION"] ?? "",
            base64Image: map["STAFF_IMAGE_BASE64"],
            vacationFrom: _getVacationString(map, 'VACATION_FROM'),
            vacationTo: _getVacationString(map, 'VACATION_TO'),
            isSpareStaff: isSpare,
            isDeactivated: isDeactivated,
            status: map['STATUS'] ?? '',
          ),
        );
      }
      if (selectedRegionIdForSalesMan.isNotEmpty &&
          selectedRegionIdForSalesMan != 'all') {
        searchResults = searchResults
            .where((e) => e.regionId == selectedRegionIdForSalesMan)
            .toList();
      }
      filterActiveBranchWiseSalesManList = searchResults.where((e) => !e.isDeactivated && e.vacationFrom.isEmpty).toList();
      filterVacationBranchWiseSalesManList = searchResults.where((e) => !e.isDeactivated && e.vacationFrom.isNotEmpty).toList();
      filterInactiveBranchWiseSalesManList = searchResults.where((e) => e.isDeactivated).toList();
      filterBranchWiseSalesManList = filterActiveBranchWiseSalesManList;

      loaderBool = false;
      notifyListeners();
    } catch (e) {
      loaderBool = false;
      notifyListeners();
      print("Salesman search error: $e");
    } finally {
      session.end();
    }
  }

  void searchBranchSalesMan(String query) {
    query = query.toLowerCase().trim();
    if (query.isEmpty) {
      filterActiveBranchWiseSalesManList = List.from(activeBranchWiseSalesManList);
      filterVacationBranchWiseSalesManList = List.from(vacationBranchWiseSalesManList);
      filterInactiveBranchWiseSalesManList = List.from(inactiveBranchWiseSalesManList);
      filterBranchWiseSalesManList = List.from(activeBranchWiseSalesManList);
    } else {
      bool matches(BranchSalesManModel salesman) {
        final name = salesman.staffName.toLowerCase();
        final id = salesman.staffId.toLowerCase();
        final phone = salesman.staffPhone.toLowerCase();
        final empID = salesman.empID.toLowerCase();
        final routes =
            salesman.routeNumber.map((r) => r.toLowerCase()).join(" ");

        return name.contains(query) ||
            id.contains(query) ||
            phone.contains(query) ||
            empID.contains(query) ||
            routes.contains(query);
      }

      filterActiveBranchWiseSalesManList = activeBranchWiseSalesManList.where(matches).toList();
      filterVacationBranchWiseSalesManList = vacationBranchWiseSalesManList.where(matches).toList();
      filterInactiveBranchWiseSalesManList = inactiveBranchWiseSalesManList.where(matches).toList();
      filterBranchWiseSalesManList = filterActiveBranchWiseSalesManList;
    }
    notifyListeners();
  }

  Map<String, int> countMap = {
    'ACTIVE': 0,
    'VACATION': 0,
    'INACTIVE': 0,
    'LEAVE': 0,
  };

  Future<void> getSalesManCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesManCount',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId') ?? '';

    // Active Salesmen count
    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where("STAFF_REGION_ID", isEqualTo: regionID)
        .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman')
        .get();
    session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

    int active = 0;
    int vacation = 0;
    int inactive = 0;
    for (var element in querySnapshot.docs) {
      final map = element.data() as Map<String, dynamic>;
      if (_isStaffDeactivated(map)) {
        inactive++;
      } else if (_isStaffOnVacation(map)) {
        vacation++;
      } else {
        active++;
      }
    }
    countMap['ACTIVE'] = active;
    countMap['VACATION'] = vacation;
    countMap['INACTIVE'] = inactive;

    notifyListeners();

    print(countMap); // For debugging
    session.end();
  }

  Future<void> getSalesManCountGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesManCountGM',
    );
    try {
      Query countQuery = db
          .collection('STAFF_DETAILS')
          .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman');

      if (selectedRegionIdForSalesMan.isNotEmpty &&
          selectedRegionIdForSalesMan != 'all') {
        countQuery = countQuery.where('STAFF_REGION_ID',
            isEqualTo: selectedRegionIdForSalesMan);
      }

      final countSnapshot = await countQuery.count().get();
      session.trackRead('STAFF_DETAILS', 'count', 1);

      countMap['ACTIVE'] = countSnapshot.count ?? 0;
      countMap['VACATION'] = 0;
      countMap['INACTIVE'] = 0;

      notifyListeners();

      print(countMap); // For debugging
    } catch (e) {
      print("Error in getSalesManCountGM : $e");
    } finally {
      session.end();
    }
  }

  late BranchSalesManModel salesmanDetails;

  void setSalesManDetails(BranchSalesManModel details) {
    salesmanDetails = details;
    notifyListeners();
  }

  double totalCreditAmount = 0.0;
  bool isLoadingCreditAmount = false;

  Future<void> fetchCreditAmount(String staffId, String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmount',
    );
    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    totalCreditAmount = 0.0;

    print(regionId.toString() + ' iIEIFRF ' + routeNo.toString());
    try {
      final query = db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver']).where(
              'ROUTE_NUMBER',
              arrayContains: routeNo);
      // .where('STAFF_ID', isEqualTo: staffId);

      final aggregateSnapshot =
          await query.aggregate(sum('PENDING_AMOUNT')).get();
      session.trackRead('CASHIER_SETTLEMENT', 'query', 1);

      totalCreditAmount = aggregateSnapshot.getSum('PENDING_AMOUNT') ?? 0.0;

      print("Total Credit Amount: ooooo $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
      session.end();
    }
  }

  double totalCreditPaidAmount = 0.0;
  Future<void> fetchTotalPaidCreditAmount(String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalPaidCreditAmount',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');

    totalCreditPaidAmount = 0.0;

    print(regionId.toString() + ' KRFRKF ' + routeNo);
    try {
      final totalBottleQuery = db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver']);

      final aggregateQuery = totalBottleQuery
          .aggregate(sum('RECEIVED_AMOUNT')); // Correct aggregation syntax

      final snapshot =
          await aggregateQuery.get(); // Get the AggregateQuerySnapshot
      session.trackRead('CREDIT_SETTLEMENT', 'query', 1);

      totalCreditPaidAmount = snapshot.getSum('RECEIVED_AMOUNT') ??
          0.0; // Use getSum to retrieve the sum

      print("Total Credit Amount: $totalCreditPaidAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
      totalCreditPaidAmount = 0.0; // Reset on error
    } finally {
      session.end();
    }

    notifyListeners();
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }

  void setDateRange(DateTime? start, DateTime? end) {
    _selectedFromDate = start;
    _selectedToDate = end;
    notifyListeners();
  }

  bool isExportingExcel = false;
  double _customerExcelProgress = 0.0;
  double get customerExcelProgress => _customerExcelProgress;

  /// Download New Customers Report as Excel following downloadExcelPriceReport pattern
  Future<void> exportNewCustomersExcel({
    BuildContext? context,
    String? region,
    String? regionId,
    String? routeNo,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? from,
    String? screenType,
  }) async {
    if (isExportingExcel) return;

    try {
      isExportingExcel = true;
      _customerExcelProgress = 0.0;
      notifyListeners();

      String effRegion = (region ?? selectedRegionIdForCustomer).trim();
      String effRegionId = (regionId ?? '').trim();

      if ((effRegion.isEmpty || effRegion == 'Region' || effRegion == 'All') &&
          (effRegionId.isEmpty || effRegionId == 'all')) {
        final prefs = await SharedPreferences.getInstance();
        final storedRegion = prefs.getString('region');
        final storedRegionId = prefs.getString('regionId');
        if (storedRegionId != null && storedRegionId.trim().isNotEmpty && storedRegionId != 'all') {
          effRegionId = storedRegionId.trim();
        }
        if (storedRegion != null && storedRegion.trim().isNotEmpty && storedRegion != 'All' && storedRegion != 'Region') {
          effRegion = storedRegion.trim();
        }
      }

      final Map<String, String> queryParams = {};

      if (effRegionId.isNotEmpty && effRegionId != 'all') {
        queryParams['regionId'] = effRegionId;
      }
      if (effRegion.isNotEmpty && effRegion != 'All' && effRegion != 'Region') {
        queryParams['region'] = effRegion;
        queryParams['regionName'] = effRegion;
      }

      final effRoute = (routeNo ?? selectedActivityRoutee ?? routeNoSelected).trim();
      if (effRoute.isNotEmpty && effRoute != 'All' && effRoute != 'Route') {
        queryParams['route'] = effRoute;
        queryParams['routeNumber'] = effRoute;
      }

      final effStaffType = (staffType ?? filterSelectedCategory ?? '').trim();
      if (effStaffType.isNotEmpty && effStaffType != 'All' && effStaffType != 'Select Added Type') {
        queryParams['staffType'] = effStaffType;
        queryParams['addedAdminType'] = effStaffType;
      }

      final effFrom = fromDate ?? _selectedFromDate;
      final effTo = toDate ?? _selectedToDate;
      if (effFrom != null) {
        queryParams['fromDate'] = effFrom.toIso8601String();
        queryParams['startDate'] =
            "${effFrom.year}-${effFrom.month.toString().padLeft(2, '0')}-${effFrom.day.toString().padLeft(2, '0')}";
      }
      if (effTo != null) {
        queryParams['toDate'] = DateTime(effTo.year, effTo.month, effTo.day, 23, 59, 59).toIso8601String();
        queryParams['endDate'] =
            "${effTo.year}-${effTo.month.toString().padLeft(2, '0')}-${effTo.day.toString().padLeft(2, '0')}";
      }

      if (from != null && from.trim().isNotEmpty) {
        queryParams['from'] = from.trim();
      }
      if (screenType != null && screenType.trim().isNotEmpty) {
        queryParams['screenType'] = screenType.trim();
      }

      final bigQueryUri = Uri.parse('$backendUrl/api/branch-manager/new-customers-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/branch-manager/new-customers/excel-direct')
          .replace(queryParameters: queryParams);

      final client = http.Client();
      http.Request request = http.Request('GET', bigQueryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint("⚠️ BigQuery excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'BM New Customers report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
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
          _customerExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _customerExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (bytes.isEmpty) {
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("No customer data found for selected filters."),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      final dateStr = DateFormat('dd-MM-yyyy').format(DateTime.now());
      String fileName = "new_customers_report_$dateStr.xlsx";

      final contentDisposition = streamedResponse.headers['content-disposition'];
      if (contentDisposition != null) {
        final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
        if (match != null && match.group(1) != null) {
          fileName = match.group(1)!;
        }
      }

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel report downloaded successfully"),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        final XFile xFile = XFile.fromData(
          bytes,
          name: fileName,
          mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        await Share.shareXFiles([xFile]);
      }
    } catch (e) {
      debugPrint('exportNewCustomersExcel error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isExportingExcel = false;
      notifyListeners();
    }
  }

  // Backward compatibility alias for newCustomerScreen.dart
  Future<void> exportNewCustomersToExcel({
    required String screenType,
    required String from,
    required String routeNo,
    String? region,
    String? regionId,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    BuildContext? context,
  }) async {
    await exportNewCustomersExcel(
      context: context,
      screenType: screenType,
      from: from,
      routeNo: routeNo,
      region: region,
      regionId: regionId,
      staffType: staffType,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  List<NewCustomerModel> branchWiseNewCustomersList = [];
  List<NewCustomerModel> filterBranchWiseNewCustomersList = [];

  int limit = 10;

  int customerCurrentPageIndex = 0;
  int customerDocCount = 0;

  List<List<DocumentSnapshot>> customerPages = [];
  DocumentSnapshot? customerLastDocument;

  bool isFetchingPage = false;
  bool isProcessingCustomers = false;
  String? selectedBmCustomerRegionId;
  String? selectedBmCustomerRegionName;

  bool isBackendServerNotFound = false;
  String? backendServerErrorMessage;

  Future<void> fetchNewCustomersBigQuery({
    BuildContext? context,
    required String from,
    String? routeNo,
    String? regionId,
    String? regionName,
    int page = 0,
    int? pageSize,
  }) async {
    isFetchingPage = true;
    loaderBool = true;
    isBackendServerNotFound = false;
    backendServerErrorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String regId = regionId != null
          ? regionId
          : ((selectedBmCustomerRegionId != null && selectedBmCustomerRegionId!.isNotEmpty)
              ? selectedBmCustomerRegionId!
              : (prefs.getString('regionId') ?? ''));

      String regName = regionName != null
          ? regionName
          : ((selectedBmCustomerRegionName != null && selectedBmCustomerRegionName!.isNotEmpty)
              ? selectedBmCustomerRegionName!
              : (prefs.getString('region') ?? ''));

      final uri = Uri.parse('$backendUrl/api/branch-manager/new-customers-bigquery');

      final effRoute = (routeNo != null && routeNo.isNotEmpty)
          ? routeNo
          : (selectedActivityRoutee ?? '');

      final effStaffType = (filterSelectedCategory ?? '').trim();

      String? fromDateStr;
      String? toDateStr;
      if (_selectedFromDate != null) {
        fromDateStr = "${_selectedFromDate!.year}-${_selectedFromDate!.month.toString().padLeft(2, '0')}-${_selectedFromDate!.day.toString().padLeft(2, '0')}";
      }
      if (_selectedToDate != null) {
        toDateStr = "${_selectedToDate!.year}-${_selectedToDate!.month.toString().padLeft(2, '0')}-${_selectedToDate!.day.toString().padLeft(2, '0')}";
      }

      final pageLimit = pageSize ?? limit;

      final body = {
        'regionId': regId,
        'region': regName,
        'route': effRoute,
        'staffType': effStaffType,
        'startDate': fromDateStr,
        'endDate': toDateStr,
        'page': page,
        'pageSize': pageLimit,
      };

      http.Response response;
      try {
        response = await http.post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        ).timeout(const Duration(seconds: 30));
      } catch (netErr) {
        isBackendServerNotFound = true;
        backendServerErrorMessage = "Backend server not reachable";
        branchWiseNewCustomersList.clear();
        filterBranchWiseNewCustomersList.clear();
        customerDocCount = 0;
        loaderBool = false;
        isFetchingPage = false;
        notifyListeners();
        return;
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final List<dynamic> rows = decoded['data'] ?? [];
        final int totalCount = decoded['total'] ?? decoded['totalCount'] ?? 0;

        customerDocCount = totalCount;
        customerCurrentPageIndex = page;

        branchWiseNewCustomersList.clear();
        for (int i = 0; i < rows.length; i++) {
          final r = rows[i] as Map<String, dynamic>;
          branchWiseNewCustomersList.add(
            NewCustomerModel(
              (r['slNo'] is int) ? r['slNo'] : (page * pageLimit + i + 1),
              r['customerID']?.toString() ?? '',
              r['name']?.toString() ?? '-',
              r['route']?.toString() ?? '-',
              _parseJoinDate(r['joinDate']),
              r['addedByStaff']?.toString() ?? '-',
              int.tryParse(r['initialBottles'].toString()) ?? 0,
              int.tryParse(r['dsrBottles'].toString()) ?? 0,
              r['thisWeek']?.toString() ?? '0',
              r['lastWeek']?.toString() ?? '0',
              r['secondLastWeek']?.toString() ?? '0',
              r['region']?.toString() ?? '-',
              r['customerCategory']?.toString() ?? '-',
              r['customerType']?.toString() ?? '-',
              r['addedByType']?.toString() ?? '-',
              (r['customerCode'] ?? r['CUSTOMER_CODE'])?.toString() ?? '',
            ),
          );
        }

        filterBranchWiseNewCustomersList = List.from(branchWiseNewCustomersList);
      } else {
        debugPrint("❌ Failed to fetch BigQuery new customers: ${response.statusCode} ${response.body}");
        branchWiseNewCustomersList.clear();
        filterBranchWiseNewCustomersList.clear();
        customerDocCount = 0;
      }
    } catch (e, st) {
      debugPrint("❌ Error in fetchNewCustomersBigQuery: $e\n$st");
      branchWiseNewCustomersList.clear();
      filterBranchWiseNewCustomersList.clear();
      customerDocCount = 0;
    } finally {
      loaderBool = false;
      isFetchingPage = false;
      notifyListeners();
    }
  }

  Future<void> getBranchAllNewCustomers(String from, String routeNo, {String? regionId, String? regionName}) async {
    if (regionId != null && regionId.isNotEmpty) {
      selectedBmCustomerRegionId = regionId;
    }
    if (regionName != null && regionName.isNotEmpty) {
      selectedBmCustomerRegionName = regionName;
    }
    await fetchNewCustomersBigQuery(
      from: from,
      routeNo: routeNo,
      regionId: regionId,
      regionName: regionName,
      page: 0,
      pageSize: limit,
    );
  }

  int gmLimit = 30; // Limit for GM screen infinite scroll
  bool isLoadingMoreCustomers = false;
  bool hasMoreCustomers = true;

  Future<void> getBranchAllNewCustomersGM(
      String from, String routeNo, String regionID) async {
    await fetchNewCustomersBigQuery(
      from: from,
      routeNo: routeNo,
      regionId: regionID,
      page: 0,
      pageSize: gmLimit,
    );
  }

  Future<void> loadMoreCustomersGM(
      String from, String routeNo, String regionID) async {
    if (isLoadingMoreCustomers ||
        !hasMoreCustomers ||
        customerLastDocument == null) return;

    isLoadingMoreCustomers = true;
    loaderBool = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'loadMoreCustomersGM',
    );

    try {
      Query query = _baseCustomerQuery(regionID, from, routeNo)
          .orderBy('ADDED_DATE', descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(gmLimit);

      final snap = await query.get();
      session.trackRead('QUERY', 'query', snap.docs.length);

      if (snap.docs.isNotEmpty) {
        customerPages.add(snap.docs);
        customerLastDocument = snap.docs.last;
        if (snap.docs.length < gmLimit) {
          hasMoreCustomers = false;
        }
        // Append new customers to the existing list instead of replacing
        await _appendCustomers(snap.docs);
      } else {
        hasMoreCustomers = false;
      }
    } catch (e) {
      debugPrint("Load more error: $e");
    } finally {
      session.end();
    }

    isLoadingMoreCustomers = false;
    loaderBool = false;
    notifyListeners();
  }

  String selectedRegionNameForCustomer = "All Regions";
  String selectedRegionIdForCustomer = "all";
  void selectRegionForCustomer(String regionName, String regionId,
      {BuildContext? context}) {
    selectedRegionNameForCustomer = regionName;
    selectedRegionIdForCustomer = regionId;
    selectedActivityRoute.value = null;
    selectedActivityRoutee = null;

    notifyListeners();

    fetchRoutesByRegionGMHome(regionId: regionId);

    getBranchAllNewCustomersGMHome('HOME', '', context: context);
  }

  Future<void> getBranchAllNewCustomersGMHome(
    String from,
    String routeNo, {
    BuildContext? context,
  }) async {
    customerCurrentPageIndex = 0;
    await fetchNewCustomersBigQuery(
      context: context,
      from: from,
      routeNo: routeNo.isNotEmpty ? routeNo : (selectedActivityRoutee ?? ''),
      regionId: (selectedRegionIdForCustomer.isNotEmpty &&
              selectedRegionIdForCustomer.toLowerCase() != 'all')
          ? selectedRegionIdForCustomer
          : 'all',
      regionName: (selectedRegionNameForCustomer.isNotEmpty &&
              selectedRegionNameForCustomer.toLowerCase() != 'all regions' &&
              selectedRegionNameForCustomer.toLowerCase() != 'all')
          ? selectedRegionNameForCustomer
          : 'All Regions',
      page: 0,
      pageSize: limit,
    );
  }

  Future<void> loadMoreCustomersGMHome(String from, String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadMoreCustomersGMHome',
    );
    if (isLoadingMoreCustomers ||
        !hasMoreCustomers ||
        customerLastDocument == null) return;

    isLoadingMoreCustomers = true;
    loaderBool = true;
    notifyListeners();

    try {
      Query query = _baseCustomerQueryGMHome(from, routeNo)
          .orderBy('ADDED_DATE', descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(gmLimit);

      final snap = await query.get();
      session.trackRead('QUERY', 'query', snap.docs.length);

      if (snap.docs.isNotEmpty) {
        customerPages.add(snap.docs);
        customerLastDocument = snap.docs.last;
        if (snap.docs.length < gmLimit) {
          hasMoreCustomers = false;
        }
        await _appendCustomers(snap.docs);
      } else {
        hasMoreCustomers = false;
      }
    } catch (e) {
      debugPrint("Load more GMHome error: $e");
    } finally {
      session.end();
    }

    isLoadingMoreCustomers = false;
    loaderBool = false;
    notifyListeners();
  }

  Future<void> fetchCustomersReportsAtPage(
      int pageIndex, String from, String routeNo) async {
    await fetchNewCustomersBigQuery(
      from: from,
      routeNo: routeNo,
      regionId: selectedBmCustomerRegionId,
      regionName: selectedBmCustomerRegionName,
      page: pageIndex,
      pageSize: limit,
    );
  }

  Future<void> fetchCustomersReportsAtPageGM(
      int pageIndex, String from, String routeNo, String regionId) async {
    await fetchNewCustomersBigQuery(
      from: from,
      routeNo: routeNo,
      regionId: regionId,
      page: pageIndex,
      pageSize: gmLimit,
    );
  }

  Future<void> fetchCustomersReportsAtPageGMHome(
      int pageIndex, String from, String routeNo,
      {BuildContext? context}) async {
    customerCurrentPageIndex = pageIndex;
    await fetchNewCustomersBigQuery(
      context: context,
      from: from,
      routeNo: routeNo.isNotEmpty ? routeNo : (selectedActivityRoutee ?? ''),
      regionId: (selectedRegionIdForCustomer.isNotEmpty &&
              selectedRegionIdForCustomer.toLowerCase() != 'all')
          ? selectedRegionIdForCustomer
          : 'all',
      regionName: (selectedRegionNameForCustomer.isNotEmpty &&
              selectedRegionNameForCustomer.toLowerCase() != 'all regions' &&
              selectedRegionNameForCustomer.toLowerCase() != 'all')
          ? selectedRegionNameForCustomer
          : 'All Regions',
      page: pageIndex,
      pageSize: limit,
    );
  }

  Future<void> refreshGmNewCustomers({
    BuildContext? context,
    String from = 'HOME',
  }) async {
    await fetchCustomersReportsAtPageGMHome(
      customerCurrentPageIndex,
      from,
      routeNoSelected,
      context: context,
    );
  }

  Future<void> _fetchNextPage(String from, String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchNextPage',
    );
    if (isFetchingPage || customerLastDocument == null) return;

    isFetchingPage = true;
    loaderBool = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId') ?? '';

      Query query = _baseCustomerQuery(regionID, from, routeNo)
          .orderBy('ADDED_DATE', descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(limit);

      final snap = await query.get();
      session.trackRead('QUERY', 'query', snap.docs.length);

      if (snap.docs.isNotEmpty) {
        customerPages.add(snap.docs);
        customerLastDocument = snap.docs.last;
      }
    } catch (e) {
      debugPrint("🔥 Page fetch error: $e");
    } finally {
      session.end();
    }

    isFetchingPage = false;
    loaderBool = false;
    notifyListeners();
  }

  Future<void> _fetchNextPageGM(
      String from, String routeNo, String regionID) async {
    if (isFetchingPage || customerLastDocument == null) return;

    isFetchingPage = true;
    loaderBool = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchNextPageGM',
    );

    try {
      Query query = _baseCustomerQuery(regionID, from, routeNo)
          .orderBy('ADDED_DATE', descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(limit);

      final snap = await query.get();
      session.trackRead('QUERY', 'query', snap.docs.length);

      if (snap.docs.isNotEmpty) {
        customerPages.add(snap.docs);
        customerLastDocument = snap.docs.last;
      }
    } catch (e) {
      debugPrint("🔥 Page fetch error: $e");
    } finally {
      session.end();
    }

    isFetchingPage = false;
    loaderBool = false;
    notifyListeners();
  }

  Future<void> _fetchNextPageGMHome(String from, String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchNextPageGMHome',
    );
    if (isFetchingPage || customerLastDocument == null) return;

    isFetchingPage = true;
    loaderBool = true;
    notifyListeners();

    try {
      Query query = _baseCustomerQueryGMHome(from, routeNo)
          .orderBy('ADDED_DATE', descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(limit);

      final snap = await query.get();
      session.trackRead('QUERY', 'query', snap.docs.length);

      if (snap.docs.isNotEmpty) {
        customerPages.add(snap.docs);
        customerLastDocument = snap.docs.last;
      }
    } catch (e) {
      debugPrint("🔥 Page fetch error: $e");
    }

    isFetchingPage = false;
    loaderBool = false;
    notifyListeners();
  }

  List<String> _resolveAddedTypeRoles(String selectedType) {
    final cat = selectedType.trim().toLowerCase();
    if (cat == 'salesman' || cat == 'sale man' || cat == 'sales man') {
      return [
        'SALESMAN',
        'salesman',
        'Salesman',
        'Sales Man',
        'sales man',
        'SALES MAN',
      ];
    } else if (cat == 'sales executive') {
      return [
        'SALES EXECUTIVE',
        'Sales Executive',
        'sales executive',
      ];
    } else if (cat == 'sales manager' || cat == 'salesmanager') {
      return [
        'SalesManager',
        'Sales Manager',
        'sales manager',
        'SALES MANAGER',
      ];
    } else if (cat == 'driver') {
      return [
        'DRIVER',
        'Driver',
        'driver',
      ];
    }
    return [selectedType];
  }

  Query _baseCustomerQuery(String regionID, String from, String routeNo) {
    Query query = db
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: regionID)
        .where('RECENTLY_ADDED', isEqualTo: 'YES');

    if (from == 'ROUTE') {
      query = query.where('ROUTE_NUMBER', isEqualTo: routeNo);
    } else if (selectedActivityRoutee != null &&
        selectedActivityRoutee!.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', isEqualTo: selectedActivityRoutee);
    }

    if (filterSelectedCategory != null && filterSelectedCategory!.isNotEmpty) {
      final roles = _resolveAddedTypeRoles(filterSelectedCategory!);
      query = query.where('ADDED_ADMIN_TYPE', whereIn: roles);
    }

    if (_selectedFromDate != null && _selectedToDate == null) {
      DateTime start = DateTime(_selectedFromDate!.year,
          _selectedFromDate!.month, _selectedFromDate!.day);

      DateTime end =
          start.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      query = query
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    if (_selectedFromDate != null && _selectedToDate != null) {
      DateTime start = DateTime(_selectedFromDate!.year,
          _selectedFromDate!.month, _selectedFromDate!.day);

      DateTime end = DateTime(_selectedToDate!.year, _selectedToDate!.month,
          _selectedToDate!.day, 23, 59, 59, 999);

      query = query
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    return query;
  }

  Query _baseCustomerQueryGMHome(String from, String routeNo) {
    Query query =
        db.collection('CUSTOMERS').where('RECENTLY_ADDED', isEqualTo: 'YES');

    if (selectedRegionIdForCustomer.isNotEmpty &&
        selectedRegionIdForCustomer != "all") {
      query = query.where('REGION_ID', isEqualTo: selectedRegionIdForCustomer);
    }

    if (from == 'ROUTE') {
      query = query.where('ROUTE_NUMBER', isEqualTo: routeNo);
    } else if (selectedActivityRoutee != null &&
        selectedActivityRoutee!.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', isEqualTo: selectedActivityRoutee);
    }

    if (filterSelectedCategory != null && filterSelectedCategory!.isNotEmpty) {
      final roles = _resolveAddedTypeRoles(filterSelectedCategory!);
      query = query.where('ADDED_ADMIN_TYPE', whereIn: roles);
    }

    if (_selectedFromDate != null && _selectedToDate == null) {
      DateTime start = DateTime(_selectedFromDate!.year,
          _selectedFromDate!.month, _selectedFromDate!.day);
      DateTime end =
          start.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      query = query
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    if (_selectedFromDate != null && _selectedToDate != null) {
      DateTime start = DateTime(_selectedFromDate!.year,
          _selectedFromDate!.month, _selectedFromDate!.day);
      DateTime end = DateTime(_selectedToDate!.year, _selectedToDate!.month,
          _selectedToDate!.day, 23, 59, 59, 999);
      query = query
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    return query;
  }

  // Future<void> getBranchAllNewCustomers(String from,String routeNo) async {
  //   branchWiseNewCustomersList.clear();
  //   filterBranchWiseNewCustomersList.clear();
  //   loaderBool = true;
  //   notifyListeners();
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String regionID = prefs.getString('regionId') ?? '';
  //     Query baseQuery;
  //     if(from=='ROUTE'){
  //       print(' FOJROFJRFR ');
  //       baseQuery = db
  //           .collection('CUSTOMERS')
  //           .where('REGION_ID', isEqualTo: regionID)
  //           .where('ROUTE_NUMBER', isEqualTo: routeNo)
  //           .where('RECENTLY_ADDED', isEqualTo: 'YES');
  //     }else{
  //       baseQuery = db
  //           .collection('CUSTOMERS')
  //           .where('REGION_ID', isEqualTo: regionID)
  //           .where('RECENTLY_ADDED', isEqualTo: 'YES');
  //     }
  //
  //
  //     // ✅ Apply route filter if selected
  //
  //     if (selectedActivityRoutee != null &&
  //         selectedActivityRoutee!.isNotEmpty&&from!='ROUTE') {
  //       baseQuery = baseQuery.where(
  //           'ROUTE_NUMBER', isEqualTo: selectedActivityRoutee);
  //       print("🛣 Filtering by route: ${selectedActivityRoutee}");
  //     }
  //
  //     // ✅ Apply Added Type filter if selected
  //     if (filterSelectedCategory != null &&
  //         filterSelectedCategory!.isNotEmpty) {
  //       baseQuery = baseQuery.where(
  //           'ADDED_ADMIN_TYPE', isEqualTo: filterSelectedCategory);
  //       print("🧑‍💼 Filtering by Added Type: ${filterSelectedCategory}");
  //     }
  //
  //     // ✅ Apply date filter
  //     if (_selectedFromDate != null && _selectedToDate == null) {
  //       DateTime fromStart = DateTime(_selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day);
  //       DateTime fromEnd = fromStart.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //
  //       baseQuery = baseQuery
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(fromStart))
  //           .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(fromEnd));
  //
  //       print("📅 Filtering customers for date: $fromStart → $fromEnd");
  //     } else if (_selectedFromDate != null && _selectedToDate != null) {
  //       DateTime fromStart = DateTime(_selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day);
  //       DateTime toEnd = DateTime(_selectedToDate!.year, _selectedToDate!.month, _selectedToDate!.day, 23, 59, 59, 999);
  //
  //       baseQuery = baseQuery
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(fromStart))
  //           .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(toEnd));
  //
  //       print("📅 Filtering customers from $fromStart → $toEnd");
  //     } else {
  //       print("📅 No date filters applied (fetching all new customers)");
  //     }
  //
  //     // ✅ Fetch total count
  //     final totalSnap = await baseQuery.count().get();
  //     int totalCount = totalSnap.count ?? 0;
  //     // totalPages = (totalCount / limit).ceil();
  //     // print("$totalPages total pages found");
  //     customerDocCount = totalSnap.count!;
  //
  //     // ✅ Fetch first page
  //     QuerySnapshot snapshot = await baseQuery
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(limit)
  //         .get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       customerPages = [snapshot.docs];
  //       customerCurrentPageIndex = 0;
  //       customerLastDocument = snapshot.docs.last;
  //       await _processCustomers(snapshot.docs);
  //     } else {
  //       branchWiseNewCustomersList.clear();
  //       filterBranchWiseNewCustomersList.clear();
  //       // totalPages = 1;
  //       loaderBool = false;
  //       notifyListeners();
  //     }
  //   } catch (e) {
  //     loaderBool = false;
  //     notifyListeners();
  //     print("🔥 Error fetching first page: $e");
  //   }
  DateTime? _parseJoinDate(dynamic rawDate) {
    if (rawDate == null) return null;
    if (rawDate is Timestamp) return rawDate.toDate();
    if (rawDate is DateTime) return rawDate;
    if (rawDate is int) return DateTime.fromMillisecondsSinceEpoch(rawDate);
    if (rawDate is String && rawDate.trim().isNotEmpty) {
      try {
        return DateTime.parse(rawDate.trim());
      } catch (_) {
        final parts = rawDate.trim().split(RegExp(r'[/.-]'));
        if (parts.length == 3) {
          if (parts[0].length == 4) {
            return DateTime(
                int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
          } else {
            return DateTime(
                int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
          }
        }
      }
    }
    return null;
  }

  String _extractCustomerType(Map<String, dynamic> data) {
    final productsRaw = data['PRODUCTS'];
    if (productsRaw is Map) {
      if (productsRaw['500ml (24 Pcs)'] is Map) {
        final cat =
            productsRaw['500ml (24 Pcs)']['CATEGORY']?.toString().trim();
        if (cat != null && cat.isNotEmpty) return cat;
      }
      for (var entry in productsRaw.entries) {
        if (entry.key.toString().toLowerCase().contains('500ml') &&
            entry.value is Map) {
          final cat = entry.value['CATEGORY']?.toString().trim();
          if (cat != null && cat.isNotEmpty) return cat;
        }
      }
      for (var val in productsRaw.values) {
        if (val is Map) {
          final cat = val['CATEGORY']?.toString().trim();
          if (cat != null && cat.isNotEmpty) return cat;
        }
      }
    }
    return '-';
  }

  Future<void> _appendCustomers(List<DocumentSnapshot> docs) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_appendCustomers',
    );
    loaderBool = true;
    notifyListeners();
    DateTime now = DateTime.now().toUtc();

    DateTime lastSunday(DateTime date) =>
        date.subtract(Duration(days: date.weekday % 7));
    DateTime weekSaturday(DateTime sunday) => sunday.add(Duration(
        days: 6, hours: 23, minutes: 59, seconds: 59, milliseconds: 999));

    DateTime thisWeekStart = lastSunday(now);
    DateTime thisWeekEnd = weekSaturday(thisWeekStart);
    DateTime lastWeekStart = thisWeekStart.subtract(Duration(days: 7));
    DateTime lastWeekEnd = weekSaturday(lastWeekStart);
    DateTime secondLastWeekStart = lastWeekStart.subtract(Duration(days: 7));
    DateTime secondLastWeekEnd = weekSaturday(secondLastWeekStart);

    try {
      List<String> customerIds = docs
          .map((doc) =>
              (doc.data() as Map<String, dynamic>)['CUSTOMER_ID'] as String? ??
              '')
          .where((id) => id.isNotEmpty)
          .cast<String>()
          .toList();

      if (customerIds.isEmpty) {
        loaderBool = false;
        notifyListeners();
        return;
      }

      // 🚀 Fetch ALL bills for all customers in batches (Firestore 'in' query supports max 30 elements)
      final billsByCustomer = <String, Map<String, int>>{};
      const batchSize = 30;

      for (int i = 0; i < customerIds.length; i += batchSize) {
        final batch = customerIds.sublist(
            i,
            (i + batchSize) > customerIds.length
                ? customerIds.length
                : i + batchSize);

        final allBillsSnap = await db
            .collection('BILLS')
            .where('CUSTOMER_ID', whereIn: batch)
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(secondLastWeekStart.toUtc()))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(thisWeekEnd.toUtc()))
            .get();
        session.trackRead('BILLS', 'query', allBillsSnap.docs.length);

        for (var doc in allBillsSnap.docs) {
          final billData = doc.data() as Map<String, dynamic>;
          final customerId = billData['CUSTOMER_ID'] ?? '';
          final addedDate = (billData['ADDED_BY_DATE'] as Timestamp).toDate();
          final bottles = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;

          if (customerId.isNotEmpty) {
            billsByCustomer.putIfAbsent(
                customerId, () => {'week1': 0, 'week2': 0, 'week3': 0});

            if (addedDate.isAfter(thisWeekStart) &&
                addedDate.isBefore(thisWeekEnd)) {
              billsByCustomer[customerId]!['week1'] =
                  (billsByCustomer[customerId]!['week1'] ?? 0) + bottles;
            } else if (addedDate.isAfter(lastWeekStart) &&
                addedDate.isBefore(lastWeekEnd)) {
              billsByCustomer[customerId]!['week2'] =
                  (billsByCustomer[customerId]!['week2'] ?? 0) + bottles;
            } else if (addedDate.isAfter(secondLastWeekStart) &&
                addedDate.isBefore(secondLastWeekEnd)) {
              billsByCustomer[customerId]!['week3'] =
                  (billsByCustomer[customerId]!['week3'] ?? 0) + bottles;
            }
          }
        }
      } // End of batch loop

      int startSerialNumber = branchWiseNewCustomersList.length + 1;
      for (int i = 0; i < docs.length; i++) {
        var doc = docs[i];
        final data = doc.data() as Map<String, dynamic>;
        final customerId = data['CUSTOMER_ID'] ?? '';
        final weekData =
            billsByCustomer[customerId] ?? {'week1': 0, 'week2': 0, 'week3': 0};

        branchWiseNewCustomersList.add(
          NewCustomerModel(
            startSerialNumber + i,
            customerId,
            data['CUSTOMER_NAME']?.toString().trim().isNotEmpty == true
                ? data['CUSTOMER_NAME'].toString().trim()
                : '-',
            data['ROUTE_NUMBER']?.toString().trim().isNotEmpty == true
                ? data['ROUTE_NUMBER'].toString().trim()
                : '-',
            _parseJoinDate(data['joinedDate'] ??
                data['CUSTOMER_JOINED_DATE'] ??
                data['JOINED_DATE'] ??
                data['ADDED_DATE']),
            data['ADDED_BY_NAME']?.toString().trim().isNotEmpty == true
                ? data['ADDED_BY_NAME'].toString().trim()
                : '-',
            (data['FIVE_GALLON_BOTTLE'] != null
                    ? (data['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] ?? 0)
                    : 0)
                .toInt(),
            (data['DSR_BOTTLES'] ?? 0).toInt(),
            weekData['week1'].toString(),
            weekData['week2'].toString(),
            weekData['week3'].toString(),
            data['REGION']?.toString().trim().isNotEmpty == true
                ? data['REGION'].toString().trim()
                : (data['REGION_NAME']?.toString().trim().isNotEmpty == true
                    ? data['REGION_NAME'].toString().trim()
                    : '-'),
            data['CUSTOMER_CATEGORY']?.toString().trim().isNotEmpty == true
                ? data['CUSTOMER_CATEGORY'].toString().trim()
                : '-',
            _extractCustomerType(data),
            data['ADDED_ADMIN_TYPE']?.toString().trim().isNotEmpty == true
                ? data['ADDED_ADMIN_TYPE'].toString().trim()
                : '-',
            data['CUSTOMER_CODE']?.toString().trim() ?? '',
          ),
        );
      }

      filterBranchWiseNewCustomersList = List.from(branchWiseNewCustomersList);
      loaderBool = false;
      notifyListeners();
      print(
          "✅ Appended ${docs.length} customers, total: ${branchWiseNewCustomersList.length}");
    } catch (e, s) {
      print("🔥 Error in _appendCustomers: $e");
      print(s);
      loaderBool = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> _processCustomers(List<DocumentSnapshot> docs) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_processCustomers',
    );
    branchWiseNewCustomersList.clear();
    loaderBool = true;
    notifyListeners();
    DateTime now = DateTime.now().toUtc();

    // Helper: get last Sunday for a date
    DateTime lastSunday(DateTime date) =>
        date.subtract(Duration(days: date.weekday % 7));

    // Helper: get Saturday of the week
    DateTime weekSaturday(DateTime sunday) => sunday.add(Duration(
        days: 6, hours: 23, minutes: 59, seconds: 59, milliseconds: 999));

    // Calculate weeks
    DateTime thisWeekStart = lastSunday(now);
    DateTime thisWeekEnd = weekSaturday(thisWeekStart);

    DateTime lastWeekStart = thisWeekStart.subtract(Duration(days: 7));
    DateTime lastWeekEnd = weekSaturday(lastWeekStart);

    DateTime secondLastWeekStart = lastWeekStart.subtract(Duration(days: 7));
    DateTime secondLastWeekEnd = weekSaturday(secondLastWeekStart);

    try {
      // Extract all customer IDs
      List<String> customerIds = docs
          .map((doc) =>
              (doc.data() as Map<String, dynamic>)['CUSTOMER_ID'] as String? ??
              '')
          .where((id) => id.isNotEmpty)
          .cast<String>()
          .toList();

      if (customerIds.isEmpty) {
        branchWiseNewCustomersList.clear();
        filterBranchWiseNewCustomersList.clear();
        loaderBool = false;
        notifyListeners();
        return;
      }

      // 🚀 Fetch ALL bills for all customers in batches (Firestore 'in' query supports max 30 elements)
      final billsByCustomer = <String, Map<String, int>>{};
      const batchSize = 30;

      for (int i = 0; i < customerIds.length; i += batchSize) {
        final batch = customerIds.sublist(
            i,
            (i + batchSize) > customerIds.length
                ? customerIds.length
                : i + batchSize);

        final allBillsSnap = await db
            .collection('BILLS')
            .where('CUSTOMER_ID', whereIn: batch)
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(secondLastWeekStart.toUtc()))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(thisWeekEnd.toUtc()))
            .get();
      session.trackRead('BILLS', 'query', allBillsSnap.docs.length);

        // 🗂️ Group bills by customer ID and week
        for (var doc in allBillsSnap.docs) {
          final billData = doc.data() as Map<String, dynamic>;
          final customerId = billData['CUSTOMER_ID'] ?? '';
          final addedDate = (billData['ADDED_BY_DATE'] as Timestamp).toDate();
          final bottles = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;

          if (customerId.isNotEmpty) {
            billsByCustomer.putIfAbsent(
                customerId, () => {'week1': 0, 'week2': 0, 'week3': 0});

            // Categorize by week
            if (addedDate.isAfter(thisWeekStart) &&
                addedDate.isBefore(thisWeekEnd)) {
              billsByCustomer[customerId]!['week1'] =
                  (billsByCustomer[customerId]!['week1'] ?? 0) + bottles;
            } else if (addedDate.isAfter(lastWeekStart) &&
                addedDate.isBefore(lastWeekEnd)) {
              billsByCustomer[customerId]!['week2'] =
                  (billsByCustomer[customerId]!['week2'] ?? 0) + bottles;
            } else if (addedDate.isAfter(secondLastWeekStart) &&
                addedDate.isBefore(secondLastWeekEnd)) {
              billsByCustomer[customerId]!['week3'] =
                  (billsByCustomer[customerId]!['week3'] ?? 0) + bottles;
            }
          }
        }
      }
      int startSerialNumber = customerCurrentPageIndex * limit + 1;
      // ✅ Process customers with pre-calculated data
      for (int i = 0; i < docs.length; i++) {
        var doc = docs[i];
        final data = doc.data() as Map<String, dynamic>;
        final customerId = data['CUSTOMER_ID'] ?? '';
        final weekData =
            billsByCustomer[customerId] ?? {'week1': 0, 'week2': 0, 'week3': 0};

        branchWiseNewCustomersList.add(
          NewCustomerModel(
            startSerialNumber + i,
            customerId,
            data['CUSTOMER_NAME']?.toString().trim().isNotEmpty == true
                ? data['CUSTOMER_NAME'].toString().trim()
                : '-',
            data['ROUTE_NUMBER']?.toString().trim().isNotEmpty == true
                ? data['ROUTE_NUMBER'].toString().trim()
                : '-',
            _parseJoinDate(data['joinedDate'] ??
                data['CUSTOMER_JOINED_DATE'] ??
                data['JOINED_DATE'] ??
                data['ADDED_DATE']),
            data['ADDED_BY_NAME']?.toString().trim().isNotEmpty == true
                ? data['ADDED_BY_NAME'].toString().trim()
                : '-',
            (data['FIVE_GALLON_BOTTLE'] != null
                    ? (data['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] ?? 0)
                    : 0)
                .toInt(),
            (data['DSR_BOTTLES'] ?? 0).toInt(),
            weekData['week1'].toString(),
            weekData['week2'].toString(),
            weekData['week3'].toString(),
            data['REGION']?.toString().trim().isNotEmpty == true
                ? data['REGION'].toString().trim()
                : (data['REGION_NAME']?.toString().trim().isNotEmpty == true
                    ? data['REGION_NAME'].toString().trim()
                    : '-'),
            data['CUSTOMER_CATEGORY']?.toString().trim().isNotEmpty == true
                ? data['CUSTOMER_CATEGORY'].toString().trim()
                : '-',
            _extractCustomerType(data),
            data['ADDED_ADMIN_TYPE']?.toString().trim().isNotEmpty == true
                ? data['ADDED_ADMIN_TYPE'].toString().trim()
                : '-',
            data['CUSTOMER_CODE']?.toString().trim() ?? '',
          ),
        );
      }

      filterBranchWiseNewCustomersList = List.from(branchWiseNewCustomersList);
      loaderBool = false;
      notifyListeners();
      print(
          "✅ Processed ${branchWiseNewCustomersList.length} customers with data");
    } catch (e, s) {
      print("🔥 Error in _processCustomers: $e");
      print(s);
      loaderBool = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  // Future<void> fetchCustomersReportsAtPage(int pageIndex,String from,String routeNo) async {
  //   if (pageIndex < 0 ||
  //       pageIndex >= (customerDocCount / limit).ceil())
  //     return;
  //
  //   loaderBool = true;
  //   notifyListeners();
  //
  //   if (pageIndex < customerPages.length) {
  //     customerCurrentPageIndex = pageIndex;
  //     _processCustomers(customerPages[pageIndex]);
  //     loaderBool = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   for (int i = customerPages.length; i <= pageIndex; i++) {
  //     await fetchPage(pageIndex, from, routeNo);
  //   }
  //
  //   if (pageIndex < customerPages.length) {
  //     customerCurrentPageIndex = pageIndex;
  //     _processCustomers(customerPages[pageIndex]);
  //   }
  //
  //   loaderBool = false;
  //   notifyListeners();
  // }
  //
  // Future<void> fetchPage(int pageIndex,String from,String routeNo) async {
  //   if (customerLastDocument == null && customerPages.isNotEmpty) return;
  //
  //   if (loaderBool) return;
  //   loaderBool = true;
  //   notifyListeners();
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String regionID = prefs.getString('regionId') ?? '';
  //
  //     // if (pageIndex < 1 || pageIndex > totalPages) return;
  //     Query baseQuery;
  //
  //     if(from=='ROUTE'){
  //       baseQuery = db
  //           .collection('CUSTOMERS')
  //           .where('REGION_ID', isEqualTo: regionID)
  //           .where('ROUTE_NUMBER', isEqualTo: routeNo)
  //           .where('RECENTLY_ADDED', isEqualTo: 'YES');
  //     }else{
  //       baseQuery = db
  //           .collection('CUSTOMERS')
  //           .where('REGION_ID', isEqualTo: regionID)
  //           .where('RECENTLY_ADDED', isEqualTo: 'YES');
  //     }
  //
  //     // ✅ Route filter
  //     if (selectedActivityRoutee != null &&
  //         selectedActivityRoutee!.isNotEmpty) {
  //       baseQuery =
  //           baseQuery.where('ROUTE_NUMBER', isEqualTo: selectedActivityRoutee);
  //     }
  //
  //     // ✅ Added Type filter
  //     if (filterSelectedCategory != null &&
  //         filterSelectedCategory!.isNotEmpty) {
  //       baseQuery = baseQuery.where(
  //           'ADDED_ADMIN_TYPE', isEqualTo: filterSelectedCategory);
  //     }
  //
  //     // ✅ Date filter
  //     if (_selectedFromDate != null && _selectedToDate == null) {
  //       DateTime fromStart = DateTime(
  //           _selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day);
  //       DateTime fromEnd = fromStart.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //       baseQuery = baseQuery
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: fromStart)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: fromEnd);
  //     } else if (_selectedFromDate != null && _selectedToDate != null) {
  //       DateTime fromStart = DateTime(
  //           _selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day);
  //       DateTime toEnd = DateTime(
  //           _selectedToDate!.year, _selectedToDate!.month, _selectedToDate!.day, 23, 59, 59, 999);
  //       baseQuery = baseQuery
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(fromStart))
  //           .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(toEnd));
  //     }
  //
  //     // Order and limit
  //     baseQuery = baseQuery.orderBy('ADDED_DATE', descending: true).limit(limit);
  //     if (customerLastDocument != null) {
  //       baseQuery = baseQuery.startAfterDocument(customerLastDocument!);
  //     }
  //     try {
  //       final value = await baseQuery.get();
  //       if (value.docs.isNotEmpty) {
  //         customerPages.add(value.docs);
  //         customerLastDocument = value.docs.last;
  //         if (customerCurrentPageIndex == customerPages.length - 1) {
  //           await _processCustomers(value.docs);
  //         }
  //       } else {
  //         filterBranchWiseNewCustomersList.clear();
  //         branchWiseNewCustomersList.clear();
  //         notifyListeners();
  //       }
  //     } catch (error) {
  //       print("Failed to fetch next Subscriber reports: $error");
  //     }
  //     // QuerySnapshot snapshot;
  //     // if (pageIndex > currentPage) {
  //     //   if (lastDocument != null) {
  //     //     snapshot = await baseQuery.startAfterDocument(lastDocument!).get();
  //     //     if (snapshot.docs.isNotEmpty) {
  //     //       currentPage = pageIndex;
  //     //       firstDocsOfEachPage.add(snapshot.docs.first);
  //     //       firstDocument = snapshot.docs.first;
  //     //       lastDocument = snapshot.docs.last;
  //     //       await _processCustomers(snapshot.docs);
  //     //       isNextPageAvailable = snapshot.docs.length == limit;
  //     //     } else {
  //     //       isNextPageAvailable = false;
  //     //     }
  //     //   }
  //     // } else if (pageIndex < currentPage) {
  //     //   int prevIndex = pageIndex - 1;
  //     //   if (prevIndex >= 0 && prevIndex < firstDocsOfEachPage.length) {
  //     //     DocumentSnapshot startDoc = firstDocsOfEachPage[prevIndex];
  //     //     snapshot = await baseQuery.startAtDocument(startDoc).get();
  //     //     if (snapshot.docs.isNotEmpty) {
  //     //       currentPage = pageIndex;
  //     //       firstDocument = snapshot.docs.first;
  //     //       lastDocument = snapshot.docs.last;
  //     //       await _processCustomers(snapshot.docs);
  //     //       isNextPageAvailable = (pageIndex < totalPages);
  //     //     }
  //     //   }
  //     // }
  //   } catch (e, stacktrace) {
  //     print("🔥 Error in fetchPage($pageIndex): $e");
  //     print(stacktrace);
  //   } finally {
  //     loaderBool = false;
  //     notifyListeners();
  //   }
  // }

  clearFilterNewCustomers(String from, {bool fetchAfterClear = false}) {
    filterSelectedCategory = null;
    selectedAddedType.value = null;
    selectedActivityRoutee = null;
    selectedActivityRoute.value = null;
    _selectedToDate = null;
    _selectedFromDate = null;
    branchWiseNewCustomersList.clear();
    filterBranchWiseNewCustomersList.clear();
    customerDocCount = 0;
    customerCurrentPageIndex = 0;
    if (fetchAfterClear) {
      if (from == 'ROUTE') {
        getBranchAllNewCustomers(from, routeNoSelected);
      } else {
        getBranchAllNewCustomers('', '');
      }
    }
    notifyListeners();
  }

  clearFilterNewCustomersGM(String from, {bool fetchAfterClear = false}) {
    filterSelectedCategory = null;
    selectedAddedType.value = null;
    selectedActivityRoutee = null;
    selectedActivityRoute.value = null;
    _selectedToDate = null;
    _selectedFromDate = null;
    branchWiseNewCustomersList.clear();
    filterBranchWiseNewCustomersList.clear();
    customerDocCount = 0;
    customerCurrentPageIndex = 0;
    if (fetchAfterClear) {
      if (from == 'ROUTE') {
        getBranchAllNewCustomersGM(from, routeNoSelected, regionIdpassed);
      } else {
        getBranchAllNewCustomers('', '');
      }
    }
    notifyListeners();
  }

  clearFilterNewCustomersGMHome(String from,
      {bool fetchAfterClear = false, BuildContext? context}) {
    filterSelectedCategory = null;
    selectedAddedType.value = null;
    selectedActivityRoutee = null;
    selectedActivityRoute.value = null;
    _selectedToDate = null;
    _selectedFromDate = null;
    selectedRegionNameForCustomer = "All Regions";
    selectedRegionIdForCustomer = "all";
    branchWiseNewCustomersList.clear();
    filterBranchWiseNewCustomersList.clear();
    customerDocCount = 0;
    customerCurrentPageIndex = 0;
    if (fetchAfterClear) {
      if (from == 'ROUTE') {
        fetchRoutesByRegionGMHome(regionId: routeNoSelected);
        getBranchAllNewCustomersGMHome(
          from,
          routeNoSelected,
          context: context,
        );
      } else {
        fetchRoutesByRegionGMHome();
        getBranchAllNewCustomersGMHome('', '', context: context);
      }
    }
    notifyListeners();
  }

  String? selectedActivityRoutee;
  String? selectedCategory;
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);

  ValueNotifier<String?> selectedAddedType = ValueNotifier<String?>(null);
  String? filterSelectedCategory;

  Future<void> fetchRoutesByRegion({String? regionName, String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String effectiveRegionName = (regionName != null && regionName.isNotEmpty)
        ? regionName
        : (prefs.getString('region')?.toString() ?? '');
    String effectiveRegionId = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : (prefs.getString('regionId')?.toString() ?? '');

    try {
      Query query = db.collection("ROUTES");
      if (effectiveRegionId.isNotEmpty) {
        query = query.where("REGION_ID", isEqualTo: effectiveRegionId);
      } else if (effectiveRegionName.isNotEmpty) {
        query = query.where("REGION_NAME", isEqualTo: effectiveRegionName);
      } else {
        print("No region selected, no routes to display");
        return;
      }
      final querySnapshot = await query.get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      routeList.clear();
     for (var doc in querySnapshot.docs) {
     final data = doc.data();

     if (data is Map<String, dynamic>) {
       String routeNo = data["ROUTE_NO"]?.toString() ?? '';

       if (routeNo.isNotEmpty) {
      routeList.add(routeNo);
    }
  }
}

      print("Routes for region $effectiveRegionName / $effectiveRegionId: $routeList");
      // Reset the selected route to avoid inconsistencies
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $effectiveRegionName: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesByRegionGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegionGM',
    );
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          // .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      routeList.clear();
      for (var doc in querySnapshot.docs) {
        String routeNo = doc.data()["ROUTE_NO"];
        routeList.add(routeNo);
      }

      // print("Routes for region $regionName: $routeList");
      // Reset the selected route to avoid inconsistencies
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      // print("Error fetching routes for region $regionName: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesByRegionGMHome({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegionGMHome',
    );
    try {
      Query query = db.collection("ROUTES");

      if (regionId != null && regionId.isNotEmpty && regionId != "all") {
        query = query.where("REGION_ID", isEqualTo: regionId);
      }

      final querySnapshot = await query.get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      routeList.clear();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        String routeNo = data["ROUTE_NO"] ?? "";
        routeList.add(routeNo);
      }
    } catch (e) {
      debugPrint("fetchRoutesByRegionGMHome error: $e");
    } finally {
      session.end();
    }
  }

  List<BranchWiseExcecutiveModel> activeBranchWiseExcecutivesList = [];
  List<BranchWiseExcecutiveModel> filterActiveBranchWiseExcecutivesList = [];
  List<BranchWiseExcecutiveModel> vacationBranchWiseExcecutivesList = [];
  List<BranchWiseExcecutiveModel> filterVacationBranchWiseExcecutivesList = [];
  List<BranchWiseExcecutiveModel> inactiveBranchWiseExcecutivesList = [];
  List<BranchWiseExcecutiveModel> filterInactiveBranchWiseExcecutivesList = [];

  List<BranchWiseExcecutiveModel> get branchWiseExcecutivesList => activeBranchWiseExcecutivesList;
  set branchWiseExcecutivesList(List<BranchWiseExcecutiveModel> val) => activeBranchWiseExcecutivesList = val;
  List<BranchWiseExcecutiveModel> get filterBranchWiseExcecutivesList => filterActiveBranchWiseExcecutivesList;
  set filterBranchWiseExcecutivesList(List<BranchWiseExcecutiveModel> val) => filterActiveBranchWiseExcecutivesList = val;

  bool _isStaffSpare(Map<String, dynamic> data) {
    final dynamic rawIsSpare = data["IS_SPARE_STAFF"];
    final bool isSpareBool = rawIsSpare == true ||
        rawIsSpare?.toString().toLowerCase() == "true" ||
        data["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
        data["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";
    final String rawStatus = (data["STATUS"] ?? "").toString().trim().toUpperCase();
    return rawStatus == "ACTIVE" && isSpareBool;
  }

  bool _isStaffDeactivated(Map<String, dynamic> data) {
    final dynamic rawIsDeact = data["IS_DEACTIVATED"];
    final bool isDeactBool = rawIsDeact == true ||
        rawIsDeact?.toString().toLowerCase() == "true";
    final String rawStatus = (data["STATUS"] ?? "").toString().trim().toUpperCase();
    final bool activeCustomerNo =
        data["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO";
    return isDeactBool ||
        rawStatus == "INACTIVE" ||
        rawStatus == "DEACTIVATED" ||
        activeCustomerNo;
  }

  Future<void> _loadImagesInBackground() async {
    // Images are now populated directly during primary query fetching
  }

  bool excecutiveLoader = false;
  Future<void> getRegionWiseExcecutives(String status, {String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionWiseExcecutives',
    );
    activeBranchWiseExcecutivesList.clear();
    filterActiveBranchWiseExcecutivesList.clear();
    vacationBranchWiseExcecutivesList.clear();
    filterVacationBranchWiseExcecutivesList.clear();
    inactiveBranchWiseExcecutivesList.clear();
    filterInactiveBranchWiseExcecutivesList.clear();

    excecutiveLoader = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : (prefs.getString('regionId') ?? prefs.getString('regionID') ?? '');
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionID)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        bool isDeactivated = _isStaffDeactivated(data);
        bool onVacation = !isDeactivated && _isStaffOnVacation(data);

        String routeNo = '';
        List<String> routeList = [];
        if (data['STAFF_ROUTE'] is List) {
          routeList = List<String>.from(data['STAFF_ROUTE']);
          routeNo = routeList.join(', ');
        } else if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'].toString().isNotEmpty) {
          routeNo = data['STAFF_ROUTE'].toString();
          routeList = [routeNo];
        }

        bool isSpare = _isStaffSpare(data);

        final model = BranchWiseExcecutiveModel(
          doc.id,
          data['STAFF_NAME'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          routeNo,
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          base64Image: data['STAFF_IMAGE_BASE64'] ?? '',
          vacationFrom: _getVacationString(data, 'VACATION_FROM'),
          vacationTo: _getVacationString(data, 'VACATION_TO'),
          isSpareStaff: isSpare,
          isDeactivated: isDeactivated,
          status: data['STATUS'] ?? '',
        )
          ..userId = data['STAFF_ID'] ?? ''
          ..routeList = routeList;

        if (isDeactivated) {
          inactiveBranchWiseExcecutivesList.add(model);
        } else if (onVacation) {
          vacationBranchWiseExcecutivesList.add(model);
        } else {
          activeBranchWiseExcecutivesList.add(model);
        }
      }

      filterActiveBranchWiseExcecutivesList = List.from(activeBranchWiseExcecutivesList);
      filterVacationBranchWiseExcecutivesList = List.from(vacationBranchWiseExcecutivesList);
      filterInactiveBranchWiseExcecutivesList = List.from(inactiveBranchWiseExcecutivesList);

      salesExecutiveCountBranchWiseMap['ACTIVE'] = activeBranchWiseExcecutivesList.length;
      salesExecutiveCountBranchWiseMap['VACATION'] = vacationBranchWiseExcecutivesList.length;
      salesExecutiveCountBranchWiseMap['INACTIVE'] = inactiveBranchWiseExcecutivesList.length;

      excecutiveLoader = false;
      notifyListeners();
    } catch (e) {
      excecutiveLoader = false;
      notifyListeners();
      print("Error fetching executives: $e");
    } finally {
      session.end();
    }
  }

  DocumentSnapshot? _lastExecutiveDoc;
  bool hasMoreExecutives = true;
  bool isLoadingMoreExecutives = false;
  int executivesLimit = 8;
  String selectedRegionIdForExecutive = "all";
  String selectedRegionNameForExecutive = "all";

  void selectRegionForExecutive(
      String regionName, String regionId, String currentStatus) {
    selectedRegionNameForExecutive = regionName;
    selectedRegionIdForExecutive = regionId;
    notifyListeners();
    getSalesExcecutiveCountGM();
    getRegionWiseExcecutivesGM(currentStatus);
  }

  Future getRegionWiseExcecutivesGM(String status,
      {bool isLoadMore = false}) async {
    if (isLoadMore && (!hasMoreExecutives || _lastExecutiveDoc == null)) {
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionWiseExcecutivesGM',
    );
    try {
      if (isLoadMore) {
        isLoadingMoreExecutives = true;
      } else {
        _lastExecutiveDoc = null;
        hasMoreExecutives = true;
        excecutiveLoader = true;
        activeBranchWiseExcecutivesList.clear();
        vacationBranchWiseExcecutivesList.clear();
        inactiveBranchWiseExcecutivesList.clear();
        filterActiveBranchWiseExcecutivesList.clear();
        filterVacationBranchWiseExcecutivesList.clear();
        filterInactiveBranchWiseExcecutivesList.clear();
      }
      notifyListeners();

      Query query = db.collection('STAFF_DETAILS');
      if (selectedRegionIdForExecutive.isNotEmpty &&
          selectedRegionIdForExecutive != "all") {
        query = query
            .where('STAFF_REGION_ID', isEqualTo: selectedRegionIdForExecutive)
            .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');
      } else {
        query = query
            .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');
      }

      query = query.limit(executivesLimit);

      if (isLoadMore && _lastExecutiveDoc != null) {
        query = query.startAfterDocument(_lastExecutiveDoc!);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        _lastExecutiveDoc = querySnapshot.docs.last;

        if (querySnapshot.docs.length < executivesLimit) {
          hasMoreExecutives = false;
        }

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          bool isDeactivated = _isStaffDeactivated(data);
          bool onVacation = !isDeactivated && _isStaffOnVacation(data);

          String routeNo = '';
          List<String> routeList = [];
          if (data['STAFF_ROUTE'] is List) {
            routeList = List<String>.from(data['STAFF_ROUTE']);
            routeNo = routeList.join(', ');
          } else if (data['STAFF_ROUTE'] != null &&
              data['STAFF_ROUTE'].toString().isNotEmpty) {
            routeNo = data['STAFF_ROUTE'].toString();
            routeList = [routeNo];
          }

          bool isSpare = _isStaffSpare(data);

          final model = BranchWiseExcecutiveModel(
            doc.id,
            data['STAFF_NAME'] ?? '',
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_PHONE_NUMBER'] ?? '',
            routeNo,
            data['STAFF_EMIRATES_ID'] ?? '',
            data['STAFF_REGION_ID'] ?? '',
            data['STAFF_REGION'] ?? '',
            data['STAFF_JOB_ROLE'] ?? '',
            base64Image: data['STAFF_IMAGE_BASE64'] ?? '',
            vacationFrom: _getVacationString(data, 'VACATION_FROM'),
            vacationTo: _getVacationString(data, 'VACATION_TO'),
            isSpareStaff: isSpare,
            isDeactivated: isDeactivated,
            status: data['STATUS'] ?? '',
          )
            ..userId = data['STAFF_ID'] ?? ''
            ..routeList = routeList;

          if (isDeactivated) {
            inactiveBranchWiseExcecutivesList.add(model);
          } else if (onVacation) {
            vacationBranchWiseExcecutivesList.add(model);
          } else {
            activeBranchWiseExcecutivesList.add(model);
          }
        }

        filterActiveBranchWiseExcecutivesList =
            List.from(activeBranchWiseExcecutivesList);
        filterVacationBranchWiseExcecutivesList =
            List.from(vacationBranchWiseExcecutivesList);
        filterInactiveBranchWiseExcecutivesList =
            List.from(inactiveBranchWiseExcecutivesList);
      } else {
        hasMoreExecutives = false;
      }

      excecutiveLoader = false;
      isLoadingMoreExecutives = false;
      notifyListeners();
    } catch (e) {
      excecutiveLoader = false;
      isLoadingMoreExecutives = false;
      notifyListeners();
      print("Error fetching executives: $e");
    } finally {
      session.end();
    }
  }

  Map<String, int> salesExecutiveCountBranchWiseMap = {
    'ACTIVE': 0,
    'VACATION': 0,
    'INACTIVE': 0,
  };

  Future<void> getSalesExcecutiveCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExcecutiveCount',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId') ?? '';

    // Active Salesmen count
    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where('STAFF_REGION_ID', isEqualTo: regionID)
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
        .get();
    session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

    int active = 0;
    int vacation = 0;
    int inactive = 0;
    for (var doc in querySnapshot.docs) {
      final map = doc.data() as Map<String, dynamic>;
      if (_isStaffDeactivated(map)) {
        inactive++;
      } else if (_isStaffOnVacation(map)) {
        vacation++;
      } else {
        active++;
      }
    }
    salesExecutiveCountBranchWiseMap['ACTIVE'] = active;
    salesExecutiveCountBranchWiseMap['VACATION'] = vacation;
    salesExecutiveCountBranchWiseMap['INACTIVE'] = inactive;

    notifyListeners();

    print(salesExecutiveCountBranchWiseMap); // For debugging
    session.end();
  }

  Future<void> getSalesExcecutiveCountGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExcecutiveCountGM',
    );
    try {
      Query baseQuery = db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');

      if (selectedRegionIdForExecutive.isNotEmpty &&
          selectedRegionIdForExecutive != "all") {
        baseQuery = baseQuery.where(
          'STAFF_REGION_ID',
          isEqualTo: selectedRegionIdForExecutive,
        );
      }

      final countSnapshot = await baseQuery.count().get();
      session.trackRead('STAFF_DETAILS', 'count', 1);

      final int totalCount = countSnapshot.count ?? 0;
      salesExecutiveCountBranchWiseMap['ACTIVE'] = totalCount;
      salesExecutiveCountBranchWiseMap['VACATION'] = 0;
      salesExecutiveCountBranchWiseMap['INACTIVE'] = 0;

      notifyListeners();

      print(" Region Wise Count : $salesExecutiveCountBranchWiseMap");
    } catch (e) {
      print("Error in getSalesExcecutiveCountGM : $e");
    } finally {
      session.end();
    }
  }

  void searchBranchWiseExecutives(String query) {
    if (query.isEmpty) {
      filterActiveBranchWiseExcecutivesList = List.from(activeBranchWiseExcecutivesList);
      filterVacationBranchWiseExcecutivesList = List.from(vacationBranchWiseExcecutivesList);
      filterInactiveBranchWiseExcecutivesList = List.from(inactiveBranchWiseExcecutivesList);
      filterBranchWiseExcecutivesList = List.from(activeBranchWiseExcecutivesList);
    } else {
      final lowerQuery = query.toLowerCase().trim();

      bool matches(BranchWiseExcecutiveModel exec) {
        final nameMatch = exec.name.toLowerCase().contains(lowerQuery);
        final empIDMatch = exec.empID.toLowerCase().contains(lowerQuery);
        final phoneMatch = exec.phoneNumber.toLowerCase().contains(lowerQuery);
        final routeMatch = exec.routeNo.toLowerCase().contains(lowerQuery);
        final emiratesMatch =
            exec.emiratesID.toLowerCase().contains(lowerQuery);

        return nameMatch ||
            empIDMatch ||
            phoneMatch ||
            routeMatch ||
            emiratesMatch;
      }

      filterActiveBranchWiseExcecutivesList = activeBranchWiseExcecutivesList.where(matches).toList();
      filterVacationBranchWiseExcecutivesList = vacationBranchWiseExcecutivesList.where(matches).toList();
      filterInactiveBranchWiseExcecutivesList = inactiveBranchWiseExcecutivesList.where(matches).toList();
      filterBranchWiseExcecutivesList = filterActiveBranchWiseExcecutivesList;
    }

    notifyListeners(); // only if this is inside a ChangeNotifier
  }

  String searchQueryNew = '';
  final TextEditingController searchController = TextEditingController();

  Future<void> searchBranchWiseExecutivesGM(String query) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchBranchWiseExecutivesGM',
    );
    try {
      searchQueryNew = query;

      if (query.isEmpty) {
        filterActiveBranchWiseExcecutivesList = List.from(activeBranchWiseExcecutivesList);
        filterVacationBranchWiseExcecutivesList = List.from(vacationBranchWiseExcecutivesList);
        filterInactiveBranchWiseExcecutivesList = List.from(inactiveBranchWiseExcecutivesList);
        filterBranchWiseExcecutivesList = List.from(branchWiseExcecutivesList);
        notifyListeners();
        return;
      }

      excecutiveLoader = true;
      notifyListeners();

      Query searchQuery = db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');

      if (selectedRegionIdForExecutive.isNotEmpty &&
          selectedRegionIdForExecutive != "all") {
        searchQuery = searchQuery.where(
          'STAFF_REGION_ID',
          isEqualTo: selectedRegionIdForExecutive,
        );
      }

      searchQuery = searchQuery
          .orderBy('STAFF_NAME')
          .startAt([query]).endAt([query + '\uf8ff']);

      QuerySnapshot snapshot = await searchQuery.get();
      session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);
      List<BranchWiseExcecutiveModel> searchResults = [];

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        String routeNo = '';
        List<String> routeList = [];
        if (data['STAFF_ROUTE'] is List) {
          routeList = List<String>.from(data['STAFF_ROUTE']);
          routeNo = routeList.join(', ');
        } else if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'].toString().isNotEmpty) {
          routeNo = data['STAFF_ROUTE'].toString();
          routeList = [routeNo];
        }

        bool isSpare = _isStaffSpare(data);
        bool isDeactivated = _isStaffDeactivated(data);

        searchResults.add(
          BranchWiseExcecutiveModel(
            doc.id,
            data['STAFF_NAME'] ?? '',
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_PHONE_NUMBER'] ?? '',
            routeNo,
            data['STAFF_EMIRATES_ID'] ?? '',
            data['STAFF_REGION_ID'] ?? '',
            data['STAFF_REGION'] ?? '',
            data['STAFF_JOB_ROLE'] ?? '',
            base64Image: data['STAFF_IMAGE_BASE64'] ?? '',
            vacationFrom: _getVacationString(data, 'VACATION_FROM'),
            vacationTo: _getVacationString(data, 'VACATION_TO'),
            isSpareStaff: isSpare,
            isDeactivated: isDeactivated,
            status: data['STATUS'] ?? '',
          )
            ..userId = data['STAFF_ID'] ?? ''
            ..routeList = routeList,
        );
      }

      filterActiveBranchWiseExcecutivesList = searchResults.where((e) => !e.isDeactivated && e.vacationFrom.isEmpty).toList();
      filterVacationBranchWiseExcecutivesList = searchResults.where((e) => !e.isDeactivated && e.vacationFrom.isNotEmpty).toList();
      filterInactiveBranchWiseExcecutivesList = searchResults.where((e) => e.isDeactivated).toList();
      filterBranchWiseExcecutivesList = searchResults;

      excecutiveLoader = false;
      notifyListeners();
    } catch (e) {
      excecutiveLoader = false;
      notifyListeners();
      print("Search DB error: $e");
    }
  }

  late BranchWiseExcecutiveModel bmSalesExcecutiveData;

  void setBMSelectedExcecutiveData(BranchWiseExcecutiveModel data) {
    bmSalesExcecutiveData = data;
    notifyListeners();
  }

  List<RouteDataModel> branchRoutesList = [];
  List<RouteDataModel> filterBranchRoutesList = [];
  bool regionLoader = false;
  Future<void> fetchRegionWiseAll({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRegionWiseAll',
    );
    regionLoader = true;
    branchRoutesList.clear();
    filterBranchRoutesList.clear();
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : (prefs.getString('regionId') ?? '');
    if (regionID.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      branchRoutesList.clear();
      for (var doc in querySnapshot.docs) {
        String routeNo = doc.data()["ROUTE_NO"];
        String regionName = doc.data()["REGION_NAME"];
        branchRoutesList
            .add(RouteDataModel(doc.id, routeNo, regionName, regionID));
      }
      filterBranchRoutesList = branchRoutesList;
      regionLoader = false;
      print("Routes for region $regionID: ${branchRoutesList.length}");
      notifyListeners(); // Update the UI
    } catch (e) {
      regionLoader = false;
      notifyListeners();
      print("Error fetching routes for region $regionID: $e");
    } finally {
      session.end();
    }
  }

  DocumentSnapshot? _lastRouteDocGM;
  bool hasMoreRoutesGM = true;
  bool isLoadingMoreRoutesGM = false;
  int routesLimitGM = 8;
  List<RouteDataModel> allBranchRoutesList = [];
  String selectedRegionIdForRoute = 'all';
  String selectedRegionNameForRoute = 'All';

  void selectRegionForRouteGM(String regionName, String regionId) {
    selectedRegionNameForRoute = regionName;
    selectedRegionIdForRoute = regionId;
    searchQueryGM = '';
    fetchRouteGM();
  }
  Future<void> fetchRouteGM({bool isLoadMore = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRouteGM',
    );
    try {
      if (isLoadMore) {
        isLoadingMoreRoutesGM = true;
      } else {
        regionLoader = true;
        branchRoutesList.clear();
        filterBranchRoutesList.clear();
        allBranchRoutesList.clear();
        _lastRouteDocGM = null;
        hasMoreRoutesGM = true;
      }
      notifyListeners();

      Query query = db.collection("ROUTES");

      if (selectedRegionIdForRoute.isNotEmpty &&
          selectedRegionIdForRoute != 'all') {
        query = query.where("REGION_ID", isEqualTo: selectedRegionIdForRoute);
      }

      query = query.limit(routesLimitGM);

      if (isLoadMore && _lastRouteDocGM != null) {
        query = query.startAfterDocument(_lastRouteDocGM!);
      }

      final querySnapshot = await query.get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        _lastRouteDocGM = querySnapshot.docs.last;

        if (querySnapshot.docs.length < routesLimitGM) {
          hasMoreRoutesGM = false;
        }

        for (var doc in querySnapshot.docs) {
          String routeNo = doc["ROUTE_NO"]?.toString() ?? '';
          String regionName = doc["REGION_NAME"]?.toString() ?? '';
          String regionID = doc["REGION_ID"]?.toString() ?? '';
          RouteDataModel route =
              RouteDataModel(doc.id, routeNo, regionName, regionID);
          branchRoutesList.add(route);
          allBranchRoutesList.add(route);
        }

        filterBranchRoutesList = branchRoutesList;
        print('Total routes fetched: ${branchRoutesList.length}');
      } else {
        hasMoreRoutesGM = false;
      }

      regionLoader = false;
      isLoadingMoreRoutesGM = false;
      notifyListeners();
    } catch (e) {
      regionLoader = false;
      isLoadingMoreRoutesGM = false;
      notifyListeners();
      print('Error fetching routes: $e');
    } finally {
      session.end();
    }
  }

  String searchQueryGM = "";
  void searchBranchRoutes(String query) {
    if (query.isEmpty) {
      filterBranchRoutesList = List.from(branchRoutesList);
    } else {
      filterBranchRoutesList = branchRoutesList
          .where((route) =>
              route.routeNo.toLowerCase().contains(query.toLowerCase()) ||
              route.id.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<void> searchBranchRoutesGM(String query) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchBranchRoutesGM',
    );
    searchQueryGM = query;
    if (query.isEmpty) {
      filterBranchRoutesList = List.from(branchRoutesList);
      notifyListeners();
      return;
    }

    try {
      Query searchQuery = db.collection("ROUTES");

      if (selectedRegionIdForRoute.isNotEmpty &&
          selectedRegionIdForRoute != 'all') {
        searchQuery = searchQuery.where("REGION_ID",
            isEqualTo: selectedRegionIdForRoute);
      }

      final querySnapshot = await searchQuery.get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      List<RouteDataModel> searchResults = [];

      for (var doc in querySnapshot.docs) {
        String routeNo = doc["ROUTE_NO"]?.toString() ?? '';
        String regionName = doc["REGION_NAME"]?.toString() ?? '';
        String regionID = doc["REGION_ID"]?.toString() ?? '';

        if (routeNo.toLowerCase().contains(query.toLowerCase()) ||
            doc.id.toLowerCase().contains(query.toLowerCase())) {
          searchResults
              .add(RouteDataModel(doc.id, routeNo, regionName, regionID));
        }
      }

      filterBranchRoutesList = searchResults;
      print('Search results: ${filterBranchRoutesList.length}');
      notifyListeners();
    } catch (e) {
      print('Error searching routes: $e');
      notifyListeners();
    } finally {
      session.end();
    }
  }

  String routeNoSelected = '';
  void setBranchRoute(String routeNo) {
    routeNoSelected = routeNo;
    notifyListeners();
  }

  String regionIdpassed = '';
  void setBranchRegion(String region) {
    regionIdpassed = region;
    notifyListeners();
  }

  Map<String, dynamic> branchRouteHomeDashBordMap = {
    'NEW CUSTOMER': 0,
    'ENQUIRIES': 0,
    'SERVICE AGREEMENTS': 0,
    'SHORTAGE_OR_EXCESS': 0,
    'TOTAL SALES AMOUNT': 0.00,
  };
  Future<void> getDashBoardCount(
    String routeNo,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDashBoardCount',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final regionID = prefs.getString('regionId') ?? '';

      if (regionID.isEmpty) {
        print('⚠️ regionId not found in SharedPreferences');
        return;
      }

      final db = FirebaseFirestore.instance;

      // ✅ Define today's start and end time
      final now = DateTime.now();
      final startOfDay2 = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay2 = DateTime(now.year, now.month, now.day, 23, 59, 59);
      // final now = DateTime.now();
      final startOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      // ✅ Query for NEW CUSTOMERS
      final newCustomerFuture = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .get();

      // ✅ Query for ENQUIRIES created today with status SAVED
      final enquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startOfDay2)
          .where('ENQUIRY_DATE', isLessThanOrEqualTo: endOfDay2)
          .get();
      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .get();

      // ✅ Query for SHORTAGE_OR_EXCESS (Shortage + Excess)
      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          // .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          .where('TYPE', whereIn: ['Shortage', 'Excess']).get();

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final couponBillsQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
        couponBillsQuery.aggregate(sum('COUPON_COUNT')).get(),
        couponBillsQuery.aggregate(sum('COUPON_LEAF_PRICE')).get(),
      ]);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      final totalSalesAmount =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount =
          billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;
      final totalCouponCount =
          billAggregations[3].getSum('COUPON_COUNT') ?? 0.0;
      final totalCouponPrice =
          billAggregations[4].getSum('COUPON_LEAF_PRICE') ?? 0.0;
      final couponSaleAmount = totalCouponCount * totalCouponPrice;
      final totalSalesWithCoupon = totalSalesAmount + couponSaleAmount;
      final finalTotalSales =
          totalSalesWithCoupon - totalLostAmount - totalDepositAmount;

      final results = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
      ]);
      session.trackRead('CUSTOMERS', 'query', results[0].docs.length);
      session.trackRead('ENQUIRIES', 'query', results[1].docs.length);
      session.trackRead('SERVICE_AGREEMENTS', 'query', results[2].docs.length);
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', results[3].docs.length);

      // ✅ Assign to your dashboard map
      branchRouteHomeDashBordMap['NEW CUSTOMER'] = results[0].docs.length;
      branchRouteHomeDashBordMap['ENQUIRIES'] = results[1].docs.length;
      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = results[2].docs.length;
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = results[3].docs.length;
      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;

      notifyListeners();
    } catch (e) {
      print('❌ Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }

  Future<void> getDashBoardCountGMRoute(String routeNo, String regionID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDashBoardCountGMRoute',
    );
    try {
      final db = FirebaseFirestore.instance;

      // ✅ Define today's start and end time
      final now = DateTime.now();
      final startOfDay2 = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay2 = DateTime(now.year, now.month, now.day, 23, 59, 59);
      final startOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      // ✅ Query for NEW CUSTOMERS
      final newCustomerFuture = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .get();

      // ✅ Query for ENQUIRIES created today with status SAVED
      final enquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startOfDay2)
          .where('ENQUIRY_DATE', isLessThanOrEqualTo: endOfDay2)
          .get();
      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .get();

      // ✅ Query for SHORTAGE_OR_EXCESS (Shortage + Excess)
      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          .where('TYPE', whereIn: ['Shortage', 'Excess']).get();

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final couponBillsQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
        couponBillsQuery.aggregate(sum('COUPON_COUNT')).get(),
        couponBillsQuery.aggregate(sum('COUPON_LEAF_PRICE')).get(),
      ]);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      final totalSalesAmount =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount =
          billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;
      final totalCouponCount =
          billAggregations[3].getSum('COUPON_COUNT') ?? 0.0;
      final totalCouponPrice =
          billAggregations[4].getSum('COUPON_LEAF_PRICE') ?? 0.0;
      final couponSaleAmount = totalCouponCount * totalCouponPrice;
      final totalSalesWithCoupon = totalSalesAmount + couponSaleAmount;
      final finalTotalSales =
          totalSalesWithCoupon - totalLostAmount - totalDepositAmount;

      final results = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
      ]);

      session.trackRead('CUSTOMERS', 'query', results[0].docs.length);
      session.trackRead('ENQUIRIES', 'query', results[1].docs.length);
      session.trackRead('SERVICE_AGREEMENTS', 'query', results[2].docs.length);
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', results[3].docs.length);

      // ✅ Assign to your dashboard map
      branchRouteHomeDashBordMap['NEW CUSTOMER'] = results[0].docs.length;
      branchRouteHomeDashBordMap['ENQUIRIES'] = results[1].docs.length;
      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = results[2].docs.length;
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = results[3].docs.length;
      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;

      notifyListeners();
    } catch (e) {
      print('❌ Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }

  Future<void> getDashBoardCountGM(
      // String routeNo,
      ) async {
    final session = FirestoreLogger.I.startSession(functionName: "getDashBoardCountGM");
    try {
      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay2 = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay2 = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final startOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      final newCustomerFuture = db
          .collection('CUSTOMERS')
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .get();

      final enquiryFuture = db
          .collection('ENQUIRIES')
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startOfDay2)
          .where('ENQUIRY_DATE', isLessThanOrEqualTo: endOfDay2)
          .get();
      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .get();
      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          .where('TYPE', whereIn: ['Shortage', 'Excess']).get();

      final billsBaseQuery = db
          .collection('BILLS')
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final couponBillsQuery = db
          .collection('BILLS')
          // .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
        couponBillsQuery.aggregate(sum('COUPON_COUNT')).get(),
        couponBillsQuery.aggregate(sum('COUPON_LEAF_PRICE')).get(),
      ]);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);

      final totalSalesAmount =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount =
          billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;
      final totalCouponCount =
          billAggregations[3].getSum('COUPON_COUNT') ?? 0.0;
      final totalCouponPrice =
          billAggregations[4].getSum('COUPON_LEAF_PRICE') ?? 0.0;
      final couponSaleAmount = totalCouponCount * totalCouponPrice;
      final totalSalesWithCoupon = totalSalesAmount + couponSaleAmount;
      final finalTotalSales =
          totalSalesWithCoupon - totalLostAmount - totalDepositAmount;

      final results = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
      ]);

      session.trackRead('CUSTOMERS', 'query', results[0].docs.length);
      session.trackRead('ENQUIRIES', 'query', results[1].docs.length);
      session.trackRead('SERVICE_AGREEMENTS', 'query', results[2].docs.length);
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', results[3].docs.length);

      branchRouteHomeDashBordMap['NEW CUSTOMER'] = results[0].docs.length;
      branchRouteHomeDashBordMap['ENQUIRIES'] = results[1].docs.length;
      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = results[2].docs.length;
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = results[3].docs.length;
      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;
      print('GM DASHBOARD: $branchRouteHomeDashBordMap');
      notifyListeners();
    } catch (e) {
      print('Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }

  Future<void> getDashBoardCountAdmin(String routeNo, String regionID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDashBoardCountAdmin',
    );
    try {
      print('ADMIN REGION ID: $regionID');
      print('ADMIN ROUTE NO: $routeNo');
      // final prefs = await SharedPreferences.getInstance();
      // final regionID = prefs.getString('regionId') ?? '';

      if (regionID.isEmpty) {
        print('⚠regionId not found in SharedPreferences');
        return;
      }

      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay2 = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay2 = DateTime(now.year, now.month, now.day, 23, 59, 59);
      final startOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      final newCustomerFuture = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .get();

      final enquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          // .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startOfDay)
          // .where('ENQUIRY_DATE', isLessThanOrEqualTo: endOfDay)
          .get();
      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .get();

      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          .where('TYPE', whereIn: ['Shortage', 'Excess']).get();

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
      ]);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);
      final totalSalesAmount =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount =
          billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;

      final finalTotalSales =
          totalSalesAmount - totalLostAmount - totalDepositAmount;

      final results = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
      ]);

      session.trackRead('CUSTOMERS', 'query', results[0].docs.length);
      session.trackRead('ENQUIRIES', 'query', results[1].docs.length);
      session.trackRead('SERVICE_AGREEMENTS', 'query', results[2].docs.length);
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', results[3].docs.length);

      // ✅ Assign to your dashboard map
      branchRouteHomeDashBordMap['NEW CUSTOMER'] = results[0].docs.length;
      branchRouteHomeDashBordMap['ENQUIRIES'] = results[1].docs.length;
      print(
          'getDashBoardCountAdmin: ENQUIRIES count = ${results[1].docs.length}');
      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = results[2].docs.length;
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = results[3].docs.length;
      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;

      notifyListeners();
    } catch (e) {
      print(' Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }

  final Map<String, Map<String, dynamic>> _dashBoardCountCache = {};

  bool hasCachedDashBoardCount(String regionId) {
    return _dashBoardCountCache.containsKey(regionId);
  }

  Future<void> getDashBoardCountRegionWise({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDashBoardCountRegionWise',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ?? '');
      print("═══════════════════════════════════════════════");
      print("🚀 getDashBoardCountRegionWise START");
      print("📍 regionID = '$regionID'");
      print("📍 regionID length = ${regionID.length}");

      if (regionID.isEmpty) {
        print('regionId not found in SharedPreferences');
        return;
      }

      // Instant cache hit restoration: 0ms UI delay
      if (_dashBoardCountCache.containsKey(regionID)) {
        final cached = _dashBoardCountCache[regionID]!;
        branchRouteHomeDashBordMap['NEW CUSTOMER'] = cached['NEW CUSTOMER'] ?? 0;
        branchRouteHomeDashBordMap['ENQUIRIES'] = cached['ENQUIRIES'] ?? 0;
        branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = cached['SERVICE AGREEMENTS'] ?? 0;
        branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = cached['SHORTAGE_OR_EXCESS'] ?? 0;
        branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = cached['TOTAL SALES AMOUNT'] ?? 0.0;
        notifyListeners();
        return;
      }

      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay2 = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay2 = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final startOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay = "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      final newCustomerFuture = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .count()
          .get();

      final enquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startOfDay2)
          .where('ENQUIRY_DATE', isLessThanOrEqualTo: endOfDay2)
          .count()
          .get();
      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .count()
          .get();

      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay2)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay2)
          .where('TYPE', whereIn: ['Shortage', 'Excess'])
          .count()
          .get();

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          // .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      final couponBillsQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);

      final allResults = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
        billsBaseQuery.aggregate(
          sum('TOTAL_SALES_AMOUNT'),
          sum('LOST_AMOUNT'),
          sum('DEPOSIT_TOTAL'),
        ).get(),
        couponBillsQuery.aggregate(
          sum('COUPON_COUNT'),
          sum('COUPON_LEAF_PRICE'),
        ).get(),
      ]);

      session.trackRead('BILLS', 'query', 1);
      session.trackRead('BILLS', 'query', 1);

      final billAgg0 = allResults[4] as AggregateQuerySnapshot;
      final billAgg1 = allResults[5] as AggregateQuerySnapshot;

      final totalSalesAmount = billAgg0.getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAgg0.getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount = billAgg0.getSum('DEPOSIT_TOTAL') ?? 0.0;
      final totalCouponCount = billAgg1.getSum('COUPON_COUNT') ?? 0.0;
      final totalCouponPrice = billAgg1.getSum('COUPON_LEAF_PRICE') ?? 0.0;
      final couponSaleAmount = totalCouponCount * totalCouponPrice;
      final totalSalesWithCoupon = totalSalesAmount + couponSaleAmount;
      final finalTotalSales =
          totalSalesWithCoupon - totalLostAmount - totalDepositAmount;

      final newCustomerCount = (allResults[0] as AggregateQuerySnapshot).count ?? 0;
      final enquiryCount = (allResults[1] as AggregateQuerySnapshot).count ?? 0;
      final serviceAgreementCount = (allResults[2] as AggregateQuerySnapshot).count ?? 0;
      final shortageExcessCount = (allResults[3] as AggregateQuerySnapshot).count ?? 0;

      // Assign to dashboard map
      branchRouteHomeDashBordMap['NEW CUSTOMER'] = newCustomerCount;
      branchRouteHomeDashBordMap['ENQUIRIES'] = enquiryCount;
      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = serviceAgreementCount;
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = shortageExcessCount;
      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;

      _dashBoardCountCache[regionID] = {
        'NEW CUSTOMER': newCustomerCount,
        'ENQUIRIES': enquiryCount,
        'SERVICE AGREEMENTS': serviceAgreementCount,
        'SHORTAGE_OR_EXCESS': shortageExcessCount,
        'TOTAL SALES AMOUNT': finalTotalSales,
      };

      notifyListeners();
    } catch (e) {
      print('❌ Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }

  int _safeIntConversion(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is num) return value.toInt();
    return 0;
  }

  double totalProductSales = 0;
  Future<void> fetchProductSalesAmount({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    totalProductSales = 0;

    final session = FirestoreLogger.I.startSession(functionName: "fetchProductSalesAmount");

    try {
      final productSnapshot = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ['Pet Bottles', 'Accessories']).get();
      session.trackRead('PRODUCTS', 'query', productSnapshot.docs.length);

      final productPricesMap = <String, double>{};

      for (var doc in productSnapshot.docs) {
        final id = doc['PRODUCT_ID'];
        final productPriceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (productPriceMap != null &&
            productPriceMap.containsKey(regionName)) {
          final priceData =
              productPriceMap[regionName] as Map<String, dynamic>?;
          if (priceData != null) {
            productPricesMap[id] = (priceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }

      double fiveGallonPrice = 0.0;
      final fiveGallonSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();
      session.trackRead('PRODUCTS', 'query', fiveGallonSnapshot.docs.length);

      if (fiveGallonSnapshot.docs.isNotEmpty) {
        final doc = fiveGallonSnapshot.docs.first;
        final priceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (priceMap != null && priceMap.containsKey(regionName)) {
          final priceData = priceMap[regionName] as Map<String, dynamic>?;
          if (priceData != null) {
            fiveGallonPrice = (priceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }

      final billSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();
      session.trackRead('BILLS', 'query', billSnapshot.docs.length);

      for (var bill in billSnapshot.docs) {
        final billData = bill.data();
        final bottleCount =
            _safeIntConversion(billData["FILLED_FIVE_GALLON_BOTTLE"]);
        totalProductSales += bottleCount * fiveGallonPrice;
        final productData = billData["PRODUCTS"];
        if (productData is Map<String, dynamic>) {
          for (var productName in productData.keys) {
            final productInfo = productData[productName];

            if (productInfo is Map<String, dynamic>) {
              final quantity = _safeIntConversion(productInfo['QUANTITY']);
              final plan = productInfo['PLAN'] ?? '';
              final category = productInfo['CATEGORY'] ?? '';
              final productId = productInfo['PRODUCT_ID'] ?? '';

              final regionPrice = productPricesMap[productId] ?? 0.0;
              final isSale = plan == 'Sale' ||
                  (category == 'Pet Bottles') ||
                  (category == 'Accessories' && productName == 'Tissue (5pcs)');

              if (quantity > 0 && isSale) {
                totalProductSales += quantity * regionPrice;
              }
            }
          }
        }
      }

      notifyListeners();
    } catch (e) {
      print("Error in fetchProductSalesAmount: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchProductSalesAmountRoute({
    required String regionId,
    required String routeNumber,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    totalProductSales = 0;

    final session = FirestoreLogger.I.startSession(functionName: "fetchProductSalesAmountRoute");

    try {
      final productSnapshot = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ['Pet Bottles', 'Accessories']).get();
      session.trackRead("PRODUCTS", "query", productSnapshot.docs.length);

      final productPricesMap = <String, double>{};

      for (var doc in productSnapshot.docs) {
        final id = doc['PRODUCT_ID'];
        final productPriceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (productPriceMap != null &&
            productPriceMap.containsKey(regionName)) {
          final priceData =
              productPriceMap[regionName] as Map<String, dynamic>?;
          if (priceData != null) {
            productPricesMap[id] = (priceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }

      double fiveGallonPrice = 0.0;
      final fiveGallonSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();
      session.trackRead("PRODUCTS", "query", fiveGallonSnapshot.docs.length);

      if (fiveGallonSnapshot.docs.isNotEmpty) {
        final doc = fiveGallonSnapshot.docs.first;
        final priceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (priceMap != null && priceMap.containsKey(regionName)) {
          final priceData = priceMap[regionName] as Map<String, dynamic>?;
          if (priceData != null) {
            fiveGallonPrice = (priceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }

      final billSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();
      session.trackRead("BILLS", "query", billSnapshot.docs.length);

      for (var bill in billSnapshot.docs) {
        final billData = bill.data();
        final bottleCount =
            _safeIntConversion(billData["FILLED_FIVE_GALLON_BOTTLE"]);
        totalProductSales += bottleCount * fiveGallonPrice;
        final productData = billData["PRODUCTS"];
        if (productData is Map<String, dynamic>) {
          for (var productName in productData.keys) {
            final productInfo = productData[productName];

            if (productInfo is Map<String, dynamic>) {
              final quantity = _safeIntConversion(productInfo['QUANTITY']);
              final plan = productInfo['PLAN'] ?? '';
              final category = productInfo['CATEGORY'] ?? '';
              final productId = productInfo['PRODUCT_ID'] ?? '';

              final regionPrice = productPricesMap[productId] ?? 0.0;
              final isSale = plan == 'Sale' ||
                  (category == 'Pet Bottles') ||
                  (category == 'Accessories' && productName == 'Tissue (5pcs)');

              if (quantity > 0 && isSale) {
                totalProductSales += quantity * regionPrice;
              }
            }
          }
        }
      }

      notifyListeners();
    } catch (e) {
      print("Error in fetchProductSalesAmount: $e");
    } finally {
      session.end();
    }
  }
}
