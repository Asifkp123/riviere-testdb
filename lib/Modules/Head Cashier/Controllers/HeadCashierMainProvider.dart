import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/js.dart';

import '../../../Services/firestore_logger.dart';
import '../../Admin(web)/models/adminModels.dart';
import 'package:universal_html/html.dart' as html;

import '../../Finance Manager(Web)/model/modelClass.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../model/CorporateRequestModelClass.dart';
import '../model/CorpurateCustomerListModel.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';
// import 'package:universal_html/html.dart' as html;

import '../model/modelClass.dart';
import '../Services/head_cash_home_details_pdf.dart';
import '../Services/head_cash_home_details_excel.dart';
import 'headCashierDashboardScreenController.dart';
import '../Services/cash_sheet/sale_by_cash_sheet_pdf.dart';
import '../Services/cash_sheet/sale_by_cash_sheet_excel.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import '../Services/coupon_book_sale/coupon_book_sale_pdf.dart';
import '../Services/coupon_book_sale/coupon_book_sale_excel.dart';
import '../Services/sale_by_coupon/sale_by_coupon_excel.dart';
import '../Services/sale_by_coupon/sale_by_coupon_pdf.dart';
import '../../Cashier(Web)/models/CouponReportModel.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';

class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // coupon leaf wise reports ........
  Map<String, CouponReportModelNew> couponLeafWiseReportMap = {};
  int totalCouponQuantity = 0;
  double totalCouponPrice = 0.0;
  int totalUniqueCustomers = 0;
  int? expandedCouponIndex;

  bool isCouponPdfLoading = false;
  bool isCouponExcelLoading = false;

  String selectedRouteNumber = '';

  // Accessible Region Management for Head Cashier
  List<String> accessibleRegionNames = [];
  List<String> accessibleRegionIds = [];
  Map<String, String> regionNameToIdMap = {};
  String selectedRegionFilter = '';
  String? selectedRegionFilterId;
  bool isRegionFilterLoading = false;

  Future<void> initAccessibleRegions({
    List<String>? regionNames,
    List<String>? regionIds,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> names = regionNames ?? prefs.getStringList('staffRegionList') ?? [];
    List<String> ids = regionIds ?? prefs.getStringList('staffRegionIdList') ?? [];

    if (names.isEmpty) {
      String? singleName = prefs.getString('staffRegion');
      if (singleName != null && singleName.isNotEmpty) {
        names = singleName.contains(',')
            ? singleName
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty && e != 'All')
                .toList()
            : [singleName.trim()];
      }
    }
    if (ids.isEmpty) {
      String? singleId = prefs.getString('staffRegionId');
      if (singleId != null && singleId.isNotEmpty) {
        ids = singleId.contains(',')
            ? singleId
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
            : [singleId.trim()];
      }
    }

    names = names.where((e) => e != 'All').toList();

    if (names.isNotEmpty && (ids.isEmpty || ids.length != names.length)) {
      try {
        final snap = await db.collection('REGIONS').get();
        Map<String, String> nameToId = {};
        for (var doc in snap.docs) {
          final data = doc.data();
          final rName = (data['REGION_NAME'] ?? doc.id).toString().trim().toLowerCase();
          final rId = (data['REGION_ID'] ?? doc.id).toString().trim();
          nameToId[rName] = rId;
        }
        ids = names.map((n) => nameToId[n.toLowerCase()] ?? n).toList();
      } catch (e) {
        print("Error fetching regions mapping: $e");
      }
    }

    accessibleRegionNames = names;
    accessibleRegionIds = ids;
    regionNameToIdMap.clear();
    for (int i = 0; i < accessibleRegionNames.length; i++) {
      if (i < accessibleRegionIds.length) {
        regionNameToIdMap[accessibleRegionNames[i]] = accessibleRegionIds[i];
      }
    }

    if (selectedRegionFilter.isEmpty || !accessibleRegionNames.contains(selectedRegionFilter)) {
      if (accessibleRegionNames.isNotEmpty) {
        selectedRegionFilter = accessibleRegionNames.first;
        selectedRegionFilterId = regionNameToIdMap[selectedRegionFilter] ??
            (accessibleRegionIds.isNotEmpty ? accessibleRegionIds.first : null);
      } else {
        selectedRegionFilter = '';
        selectedRegionFilterId = null;
      }
    }

    notifyListeners();
  }

  Future<void> onRegionFilterChanged(
    String selectedRegion, {
    required BuildContext context,
    required HeadCashierDashboardScreenProvider headDashPro,
    required CashierProvider cashierPro,
  }) async {
    isRegionFilterLoading = true;
    selectedRegionFilter = selectedRegion;
    selectedRegionFilterId = regionNameToIdMap[selectedRegion] ??
        (accessibleRegionIds.isNotEmpty ? accessibleRegionIds.first : null);
    notifyListeners();

    try {
      String effectiveRegionId = selectedRegionFilterId ??
          (accessibleRegionIds.isNotEmpty ? accessibleRegionIds.first : '');

      String effectiveRegionName = selectedRegion.isNotEmpty
          ? selectedRegion
          : (accessibleRegionNames.isNotEmpty ? accessibleRegionNames.first : '');

      // Reset Route & Executive selections when region changes
      setSelectedRoute(null);
      cashierPro.setSelectedSalesExecutiveId('');

      // Fetch routes for selected region
      await fetchRoutesByRegion(effectiveRegionId);

      // Fetch sales executives for selected region
      await cashierPro.fetchSalesExecutive(effectiveRegionId);
      await headDashPro.fetchHeadCashierRoutesByRegionForCash(effectiveRegionName);
      await headDashPro.fetchExecutiveDetailsByRegionForCash(effectiveRegionName);

      final firstDate = DateTime(
        headDashPro.selectedDate.year,
        headDashPro.selectedDate.month,
        headDashPro.selectedDate.day,
        0, 0, 0,
      );
      final endDate = DateTime(
        headDashPro.selectedDate.year,
        headDashPro.selectedDate.month,
        headDashPro.selectedDate.day,
        23, 59, 59, 999,
      );

      await fetchSeOrRouteSalesReportForHeadCashier(
        effectiveRegionId,
        firstDate,
        endDate,
        null,
        staffId: "",
      );

      await fetchShortageOrExcessForHeadCashier(
        effectiveRegionId,
        'Shortage',
        startDate: firstDate,
        endDate: endDate,
      );

      await headDashPro.fetchSettlementCountForDateForCash(
        firstDate,
        endDate,
        effectiveRegionId,
        "",
        staffId: "",
      );

      await fetchCouponSalesForHeadCashierNew(
        effectiveRegionId,
        firstDate,
        endDate,
        null,
        staffId: "",
      );

      await fetchCouponSalesForHeadCashier(
        effectiveRegionId,
        firstDate,
        endDate,
        "",
        staffId: "",
      );

      await fetchCouponReportsByRouteHeadCashier(
        firstDate,
        endDate,
        effectiveRegionId,
        'CASHIER',
        staffId: "",
      );

      if (headDashPro.showSalesByCash == true) {
        await fetchCustomersByPaymentTypeForHeadCashier('CASH', effectiveRegionId, firstDate, endDate);
      } else if (headDashPro.showSalesByCard == true) {
        await fetchCustomersByPaymentTypeForHeadCashier('CARD', effectiveRegionId, firstDate, endDate);
      } else if (headDashPro.showCorporateCustomersDetailScreen == true) {
        await fetchCustomersByPaymentTypeForHeadCashier('CREDIT', effectiveRegionId, firstDate, endDate);
      } else if (headDashPro.showPenaltyDetailScreen == true) {
        await fetchCustomersByPaymentTypeForHeadCashier('LOST', effectiveRegionId, firstDate, endDate);
      }

      await getCashiers(effectiveRegionId);
    } catch (e) {
      print("Error changing region filter: $e");
    } finally {
      isRegionFilterLoading = false;
      notifyListeners();
    }
  }

  /// lode Details............
  loadCurrentUserHeadCashierData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadCurrentUserHeadCashierData',
    );
    print("🔥 [HC Telemetry] loadCurrentUserHeadCashierData started");
    try {
      isLoading = true;
      notifyListeners();
      cashierDataList.clear();
      totalCashAmount = 0.0;

      await initAccessibleRegions();

      String effectiveRegionId = (selectedRegionFilter == 'All' || selectedRegionFilterId == null)
          ? (accessibleRegionIds.isNotEmpty ? accessibleRegionIds.join(',') : '')
          : selectedRegionFilterId!;

      if (effectiveRegionId.isNotEmpty) {
        await getCashiers(effectiveRegionId);
        for (var staff in filteredList) {
          String staffId = staff.staffId.isNotEmpty ? staff.staffId : (staff.staffEmployeeId ?? '');
          if (staffId.isEmpty) continue;
          await fetchSettlementForCashier(staffId);
        }
        notifyListeners();
      }

      isLoading = false;
      print("✅ [HC Telemetry] loadCurrentUserHeadCashierData completed successfully");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      isLoading = false;
      errorMessage = e.toString();
      print("❌ [HC Telemetry] Error loading head cashier data: $e");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  ///  cashier fetch function ........
  final TextEditingController checkNumberController = TextEditingController();
  List<StaffDetailsClass> cashierList = [];
  List<StaffDetailsClass> filteredList = [];

  String searchText = '';
  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';
  void clearSearchForCop() {
    searchText = '';
    filteredList = List.from(cashierList);
    searchCorporateCustomerCT.clear();
    notifyListeners();
  }

  void searchHeadCashier(String text) {
    searchText = text.toLowerCase();

    if (searchText.isEmpty) {
      filteredList = List.from(cashierList);
    } else {
      filteredList = cashierList
          .where((staff) =>
              staff.staffName.toLowerCase().contains(searchText) ||
              staff.staffEmployeeId.toLowerCase().contains(searchText) ||
              staff.staffPhoneNumber.toLowerCase().contains(searchText))
          .toList();
    }

    notifyListeners();
  }

  Future<void> getCashiers(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCashiers',
    );
    print("🔥 [HC Telemetry] getCashiers started (regionId=$regionId)");
    try {
      isLoading = true;
      notifyListeners();

      cashierList.clear();
      filteredList.clear();

      List<String> targetIds = [];
      if (regionId.isNotEmpty && regionId != "All") {
        targetIds = regionId
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (accessibleRegionIds.isNotEmpty) {
        targetIds = accessibleRegionIds;
      }

      session.trackQuery('STAFF_DETAILS', 'jobRole: Cashier, regionId: $regionId');
      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Cashier")
          .get();

      print("Found ${staffSnapshot.docs.length} cashiers total");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (targetIds.isNotEmpty) {
          final rawRegionId = data['STAFF_REGION_ID'];
          bool matches = false;
          if (rawRegionId is List) {
            matches = rawRegionId.any((id) => targetIds.contains(id.toString()));
          } else if (rawRegionId is String) {
            matches = targetIds.contains(rawRegionId);
          }
          if (!matches) continue;
        }

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] is List ? (data['STAFF_REGION'] as List).join(', ') : (data['STAFF_REGION'] ?? ''),
          data['STAFF_REGION_ID'] is List ? (data['STAFF_REGION_ID'] as List).join(', ') : (data['STAFF_REGION_ID'] ?? ''),
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE'] ?? '',
          data['STAFF_LONGITUDE'] ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );

        cashierList.add(staff);
      }

      filteredList = List.from(cashierList);

      isLoading = false;
      print("✅ [HC Telemetry] getCashiers completed: ${cashierList.length} cashiers");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      isLoading = false;
      errorMessage = e.toString();
      print("❌ [HC Telemetry] Error fetching cashiers: $e");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  List<CashierData> cashierDataList = [];
  bool isCashierDataLoading = false;
  String cashierDataErrorMessage = '';
  double totalCashAmount = 0.0;

  Future<void> fetchSettlementForCashier(String cashierId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlementForCashier',
    );
    print("🔥 [HC Telemetry] fetchSettlementForCashier started (cashierId=$cashierId)");
    try {
      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(now.year, now.month, now.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      session.trackQuery('CASHIER_SETTLEMENT', 'cashierId: $cashierId');
      // -----------------------------
      //  Fetch CASHIER_SETTLEMENT
      // -----------------------------
      final QuerySnapshot cashierSettlementDocs = await FirebaseFirestore
          .instance
          .collection('CASHIER_SETTLEMENT')
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      print(
          "💡 Cashier $cashierId: CASHIER_SETTLEMENT docs fetched = ${cashierSettlementDocs.docs.length}");

      double totalCashForCashier = 0.0;
      List<Map<String, dynamic>> transactions = [];

      for (var doc in cashierSettlementDocs.docs) {
        Map<String, dynamic> settlementData =
            doc.data() as Map<String, dynamic>;
        double cashReceived = 0.0;
        if (settlementData['CASH_RECEIVED'] != null) {
          cashReceived = (settlementData['CASH_RECEIVED'] is int)
              ? (settlementData['CASH_RECEIVED'] as int).toDouble()
              : (settlementData['CASH_RECEIVED'] as double);
        }

        totalCashForCashier += cashReceived;

        transactions.add({
          'DOC_ID': settlementData['DOC_ID'] ?? '',
          'DATE': settlementData['DATE'] ?? '',
          'CASH_RECEIVED': cashReceived,
          'CASHIER': settlementData['CASHIER'] ?? '',
          'TOTAL_SALES_AMOUNT': settlementData['TOTAL_SALES_AMOUNT'] ?? 0.0,
        });

        print(
            " CASHIER_SETTLEMENT Doc ${settlementData['DOC_ID'] ?? 'unknown'}: CASH_RECEIVED = $cashReceived");
      }

      session.trackQuery('CREDIT_SETTLEMENT', 'cashierId: $cashierId');
      // -----------------------------
      // Fetch CREDIT_SETTLEMENT for same staff
      // -----------------------------
      final QuerySnapshot creditSettlementDocs = await FirebaseFirestore
          .instance
          .collection('CREDIT_SETTLEMENT')
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .get();

      print(
          "Cashier $cashierId: CREDIT_SETTLEMENT docs fetched = ${creditSettlementDocs.docs.length}");

      for (var doc in creditSettlementDocs.docs) {
        Map<String, dynamic> creditData = doc.data() as Map<String, dynamic>;
        double receivedAmount = 0.0;
        if (creditData['RECEIVED_AMOUNT'] != null) {
          receivedAmount = (creditData['RECEIVED_AMOUNT'] is int)
              ? (creditData['RECEIVED_AMOUNT'] as int).toDouble()
              : (creditData['RECEIVED_AMOUNT'] as double);
        }

        totalCashForCashier += receivedAmount;

        transactions.add({
          'DOC_ID': creditData['DOC_ID'] ?? '',
          'DATE': creditData['SETTLEMENT_DATE'] ?? '',
          'CASH_RECEIVED': receivedAmount,
          'CASHIER': creditData['STAFF_NAME'] ?? '',
          'TOTAL_SALES_AMOUNT': creditData['TOTAL_CREDIT'] ?? 0.0,
        });

        print(
            "💰 CREDIT_SETTLEMENT Doc ${creditData['DOC_ID'] ?? 'unknown'}: RECEIVED_AMOUNT = $receivedAmount");
      }

      print("🧾 Cashier $cashierId: Total Cash Today = $totalCashForCashier");

      totalCashAmount += totalCashForCashier;

      CashierData cashier = CashierData(
        cashierId: cashierId,
        cashierName: "cashierName",
        cashierPhone: "cashierPhone",
        totalCashReceived: totalCashForCashier,
        transactions: transactions,
      );

      cashierDataList.add(cashier);
      print("✅ [HC Telemetry] fetchSettlementForCashier completed for $cashierId (totalCash=$totalCashForCashier)");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching settlement data for cashier $cashierId: $e");
    } finally {
      session.end();
    }
  }

  /// cashiers details page search ...........
  List<Map<String, dynamic>> regionSalesCashSheetSummaryRows = [];
  Map<String, double> regionSalesCashSheetSummaryTotals = {};
  List<String> regionSalesCashSheetExecutiveStaffNames = [];
  List<Map<String, dynamic>> regionSalesCashSheetExecutiveStaffRows = [];
  bool isRegionSalesCashSheetPdfLoading = false;
  bool isRegionSalesCashSheetExcelLoading = false;

  TextEditingController staffName = TextEditingController();
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

  bool _isSearchingDriver = false;
  bool get isSearchingDriver => _isSearchingDriver;

  bool _isSearchingExecutive = true;
  bool get isSearchingExecutive => _isSearchingExecutive;

  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';
  String selectedSalesmanSection = "Section A";

  List<StaffDetailsClass> _staffList = [];
  List<StaffDetailsClass> get staffList => _staffList;

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;

  String _errorMessage = '';
  String get errorMessageForD => _errorMessage;
  bool _loadingDetails = false;
  bool get loadingDetails => _loadingDetails;
  bool _isSearchingSalesman = false;
  bool get isSearchingSalesman => _isSearchingSalesman;

  String? selectedStaffId;
  void clearDropdownData() {
    _hasSearched = false;
    _isSearchingDriver = false;
    _isSearchingSalesman = false;
    _isSearchingExecutive = false;
    _staffList = [];
    _selectedStaffName = null;
    selectedStaffId = null;
    _errorMessage = '';
    _loadingDetails = false;
    clearSelectedDate();
    notifyListeners();
  }

  void setSearchMode(dynamic searchType, TextEditingController? controller) {
    if (searchType is String) {
      switch (searchType) {
        case "Executive":
          _isSearchingExecutive = true;
          _isSearchingDriver = false;
          _isSearchingSalesman = false;
          break;
        case "Driver":
          _isSearchingExecutive = false;
          _isSearchingDriver = true;
          _isSearchingSalesman = false;
          break;
        case "Salesman":
          _isSearchingExecutive = false;
          _isSearchingDriver = false;
          _isSearchingSalesman = true;
          break;
      }
    } else if (searchType is bool) {
      _isSearchingExecutive = searchType;
      _isSearchingDriver = false;
      _isSearchingSalesman = false;
    }

    _selectedStaffName = null;
    _staffList.clear();
    notifyListeners();
  }

  void setHasSearched(bool value) {
    _hasSearched = value;
    notifyListeners();
  }

  void setLoadingState(bool isLoading) {
    _loadingDetails = isLoading;
    notifyListeners();
  }

  void setSelectedStaff(String name, String id) {
    _selectedStaffName = name;
    selectedStaffId = id;
    print("staf iddd    :  " + selectedStaffId!);
    print("staf iddd222   :  " + id);
    notifyListeners();
  }

  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
  String displayDate = "Today";
  void clearSelectedDate() {
    _selectedDate = null;
    displayDate = "Today";
    notifyListeners();
  }

  String? selectedCashierId;
  String? fromDateString;
  DateTime selectedDateForCashier = DateTime.now();
  Future<void> selectCusFromDateForCash(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      _selectedDate = picked;
      selectedDateForCashier = picked;
      displayDate = "${picked.day}/${picked.month}/${picked.year}";
      fromDateString = displayDate;

      notifyListeners();

      if (selectedStaffId != null && selectedCashierId != null) {
        final from = _isSearchingExecutive
            ? "Executive"
            : (_isSearchingDriver ? "Driver" : "Salesman");

        await getCashierSettlementData(
            selectedStaffId!, selectedCashierId!, from,
            pickedDate: picked);
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Attention"),
              content: Text("Please select a Staff"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    clearSelectedDate();
                  },
                  child: Text("ok"),
                )
              ],
            );
          },
        );
        print("Please select both Staff ID and Cashier ID");
      }
    }
  }

  void setSelectedStaffAndCashier(String staffId, String cashierId) {
    selectedStaffId = staffId;
    selectedCashierId = cashierId;
    notifyListeners();
  }

  Future<void> getStaff(String cashierId, String from) async {
    try {
      if (cashierId.isEmpty) {
        _errorMessage = "Cashier ID is empty";
        notifyListeners();
        return;
      }

      _loadingDetails = true;
      _staffList.clear();
      _selectedStaffName = null;
      notifyListeners();

      String searchType;
      if (from == "Executive") {
        searchType = "Sales Executive";
      } else if (from == "Driver") {
        searchType = "Driver";
      } else {
        searchType = "Salesman";
      }
      print("SearchType: " + searchType);
      print("casherId" + cashierId);

      // print("Fetching $searchType for cashier ID: $cashierId");
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('STAFF_JOB_ROLE', isEqualTo: searchType)
          .get();

      // print("Found ${staffSnapshot.docs.length} $searchType");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          "",
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );

        _staffList.add(staff);
      }

      _loadingDetails = false;
      notifyListeners();
    } catch (e) {
      _loadingDetails = false;
      _errorMessage = e.toString();
      print("Error fetching $from: $e");
      notifyListeners();
    }
  }

  /// get cashier settlement data .................

  double? salesByCash = 0.0;
  int? salesByCashCount = 0;
  double? salesByCard = 0.0;
  int? salesByCardCount = 0;
  double? salesByCredit = 0.0;
  double? salesByCreditInfo = 0.0;
  int? salesByCreditCount = 0;
  int? salesByCreditCountInfo = 0;
  double? salesByOfflineCoupon = 0.0;
  int? salesByOfflineCouponCount = 0;
  double? salesByOnlineCoupon = 0.0;
  double? totalSaleAmount = 0.0;
  int? salesByOnlineCouponCount = 0;
  double? penalty = 0.0;
  int? penaltyCount = 0;
  double? companyAdjustment = 0.0;
  int? companyAdjustmentCount = 0;
  double? corporateCustomerAmount = 0.0;
  int? corporateCustomerCount = 0;
  double? maintenanceChargeAmount = 0.0;
  int? maintenanceChargeCount = 0;
  double? couponBookSaleAmount = 0.0;
  int? couponBookSaleCount = 0;
  double? cashReceived = 0.0;
  double? pendingAmount = 0.0;
  String? cashier = "";
  String? cashierPhone = "";
  String? date = "";

  Future<void> getCashierSettlementData(
      String staffId, String cashierId, String from ,
      {DateTime? pickedDate}) async {
    try {
      _loadingDetails = true;
      salesByCash = 0.0;
      salesByCashCount = 0;
      salesByCard = 0.0;
      salesByCardCount = 0;
      salesByCredit = 0.0;
      salesByCreditInfo = 0.0;
      salesByCreditCount = 0;
      salesByCreditCountInfo = 0;
      salesByOfflineCoupon = 0.0;
      salesByOfflineCouponCount = 0;
      salesByOnlineCoupon = 0.0;
      salesByOnlineCouponCount = 0;
      totalSaleAmount = 0.0;
      penalty = 0.0;
      penaltyCount = 0;
      companyAdjustment = 0.0;
      companyAdjustmentCount = 0;
      corporateCustomerAmount = 0.0;
      corporateCustomerCount = 0;
      maintenanceChargeAmount = 0.0;
      maintenanceChargeCount = 0;
      couponBookSaleAmount = 0.0;
      couponBookSaleCount = 0;
      cashReceived = 0.0;
      pendingAmount = 0.0;
      cashier = "";
      cashierPhone = "";
      date = "";
      shortageAmount = 0.0;
      shortageCount = 0;

      depositReturnedAmount = 0;
      depositReturnedCount = 0;
      totalSalesCouponCount = 0;
      totalSalesCouponAmount = 0;
      notifyListeners();
      String searchType = from == "Executive"
          ? "Sales Executive"
          : (from == "Driver" ? "Driver" : "Salesman");
      DateTime day = pickedDate ?? DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      final startOfDay =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      // print("Staff ID: $staffId, Cashier ID: $cashierId, Search Type: $searchType");
      final snapshot = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('STAFF_JOB_ROLE', isEqualTo: searchType)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      if (snapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            snapshot.docs.first.data() as Map<String, dynamic>;

        salesByCash = (data['SALES_BY_CASH'] as num?)?.toDouble();
        salesByCashCount = (data['SALES_BY_CASH_COUNT'] as num?)?.toInt();
        salesByCard = (data['SALES_BY_CARD'] as num?)?.toDouble();
        salesByCardCount = (data['SALES_BY_CARD_COUNT'] as num?)?.toInt();
        salesByCredit = (data['SALES_BY_CREDIT'] as num?)?.toDouble();
        salesByCreditCount = (data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt();
        salesByOfflineCoupon =
            (data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble();
        salesByOfflineCouponCount =
            (data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt();
        salesByOnlineCoupon =
            (data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble();
        totalSaleAmount = (data['TOTAL_SALES_AMOUNT'] as num?)?.toDouble();
        salesByOnlineCouponCount =
            (data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt();
        penalty = (data['PENALTYy'] as num?)?.toDouble();
        penaltyCount = (data['PENALTY_COUNTe'] as num?)?.toInt();
        companyAdjustment = (data['COMPANY_ADJUSTMENT'] as num?)?.toDouble();
        companyAdjustmentCount =
            (data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt();
        corporateCustomerAmount =
            (data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble();
        corporateCustomerCount =
            (data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt();
        maintenanceChargeAmount =
            (data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble();
        maintenanceChargeCount =
            (data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt();
        couponBookSaleAmount =
            (data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble();
        couponBookSaleCount = (data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt();
        // cashReceived = (data['CASH_RECEIVED'] as num?)?.toDouble();
        pendingAmount = (data['PENDING_AMOUNT'] as num?)?.toDouble();
        cashierId = data['CASHIER_ID']!.toString();
        cashier = data['CASHIER']?.toString();
        cashierPhone = data['CASHIER_PHONE']?.toString();
        date = data['DATE']?.toString();
      }

      // ================= FETCH CASH & CARD FROM BILLS ===================
      final cashAggregation = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .aggregate(sum('CASH'))
          .get();

      final cardAggregation = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .aggregate(sum('CARD'))
          .get();

      double totalCashFromBills =
          cashAggregation.getSum('CASH')?.toDouble() ?? 0.0;
      double totalCardFromBills =
          cardAggregation.getSum('CARD')?.toDouble() ?? 0.0;

      final billSnapshot = await FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (billSnapshot.docs.isNotEmpty) {
        penaltyCount = billSnapshot.docs.length;
        for (var doc in billSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          penalty =
              (penalty ?? 0) + ((data['TOTAL_PRICE'] as num?)?.toDouble() ?? 0);
        }
      }

      final shortageSnapshot = await FirebaseFirestore.instance
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY", isEqualTo: staffId)
          .where("TYPE", isEqualTo: "Shortage")
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      if (shortageSnapshot.docs.isNotEmpty) {
        for (var doc in shortageSnapshot.docs) {
          final data = doc.data();
          List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

          for (var product in otherProducts) {
            int qty = product["quantity"] ?? 0;
            double price = (product["PRICE"] ?? 0.0).toDouble();
            shortageAmount = (shortageAmount ?? 0) + (price * qty);
            shortageCount = (shortageCount ?? 0) + qty;
          }
        }
      }

      final creditBillsSnapshot = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (creditBillsSnapshot.docs.isNotEmpty) {
        salesByCreditCountInfo = creditBillsSnapshot.docs.length;
        for (var doc in creditBillsSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          double creditAmount = (data['CREDIT'] as num?)?.toDouble() ?? 0.0;
          salesByCreditInfo = (salesByCreditInfo ?? 0) + creditAmount;
        }
      }

      // ================= DEPOSIT RETURN ===================
      final depositAgg = await FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .aggregate(sum("RETURN_AMOUNT"))
          .get();

      if (depositAgg.getSum("RETURN_AMOUNT") != null) {
        depositReturnedAmount =
            depositAgg.getSum("RETURN_AMOUNT")?.toDouble() ?? 0.0;
      }

      final depositCountSnap = await FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .count()
          .get();

      depositReturnedCount = depositCountSnap.count!;

      // ================= SALES BY COUPON ===================
      final couponAgg = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .aggregate(sum("COUPON"))
          .get();

      if (couponAgg.getSum("COUPON") != null) {
        totalSalesCouponAmount = couponAgg.getSum("COUPON")?.toDouble() ?? 0.0;
      }

      final couponCountSnap = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("COUPON", isGreaterThan: 0)
          .count()
          .get();

      totalSalesCouponCount = couponCountSnap.count!;

      // ================= CALCULATE CASH RECEIVED ===================
      cashReceived = (totalCashFromBills + totalCardFromBills) -
          depositReturnedAmount.abs();

      // print("=============== CASHIER SETTLEMENT DATA ===============");
      // print("salesByCash: $salesByCash");
      // print("salesByCashCount: $salesByCashCount");
      // print("salesByCard: $salesByCard");
      // print("salesByCardCount: $salesByCardCount");
      // print("salesByCredit: $salesByCredit");
      // print("salesByCreditCount: $salesByCreditCount");
      // print("salesByOfflineCoupon: $salesByOfflineCoupon");
      // print("salesByOfflineCouponCount: $salesByOfflineCouponCount");
      // print("salesByOnlineCoupon: $salesByOnlineCoupon");
      // print("salesByOnlineCouponCount: $salesByOnlineCouponCount");
      // print("penalty: $penalty");
      // print("penaltyCount: $penaltyCount");
      // print("companyAdjustment: $companyAdjustment");
      // print("companyAdjustmentCount: $companyAdjustmentCount");
      // print("corporateCustomerAmount: $corporateCustomerAmount");
      // print("corporateCustomerCount: $corporateCustomerCount");
      // print("maintenanceChargeAmount: $maintenanceChargeAmount");
      // print("maintenanceChargeCount: $maintenanceChargeCount");
      // print("couponBookSaleAmount: $couponBookSaleAmount");
      // print("couponBookSaleCount: $couponBookSaleCount");
      // print("cashReceived: $cashReceived");
      // print("pendingAmount: $pendingAmount");
      print("totalSalseAmount: $salesByCreditInfo");
      // print("cashierId: $cashierId");
      // print("cashier: $cashier");
      // print("cashierPhone: $cashierPhone");
      // print("date: $date");
      // print("===================================================");
      selectedStaffId = staffId;
      selectedCashierId = cashierId;
      _loadingDetails = false;
      notifyListeners();
    } catch (e) {
      _loadingDetails = false;
      _errorMessage = e.toString();

      print("Error fetching cashier settlement data: $e");
      notifyListeners();
    }
  }

  void toggleCouponExpansion(int index) {
    expandedCouponIndex = expandedCouponIndex == index ? null : index;
    notifyListeners();
  }

  // Future<void> fetchCouponReportsByRouteHeadCashier(
  //     DateTime startDate, DateTime endDate, String regionID, String from,
  //     {String? staffId}) async {
  //   try {
  //     print("fome$from");
  //     print("regionId............$regionID");
  //     couponLeafWiseReportMap.clear();
  //
  //     // ✅ Reset totals
  //     totalCouponQuantity = 0;
  //     totalCouponPrice = 0.0;
  //     totalUniqueCustomers = 0;
  //
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     // ✅ Set to track unique customers
  //     Set<String> uniqueCustomerPhones = {};
  //     QuerySnapshot snap;
  //     if (from == 'CASHIER') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDay);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else if (from == 'sale') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDay);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else if (from == 'bmcash') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDay);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDay);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     }
  //
  //     for (var doc in snap.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //
  //       final String customerPhone =
  //           (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();
  //
  //       final DateTime saleDate = data["ADDED_BY_DATE"] != null
  //           ? (data["ADDED_BY_DATE"] is Timestamp
  //               ? (data["ADDED_BY_DATE"] as Timestamp).toDate()
  //               : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
  //                   DateTime.now())
  //           : DateTime.now();
  //
  //       if (customerPhone.isNotEmpty) {
  //         uniqueCustomerPhones.add(customerPhone);
  //       }
  //
  //       // ✅ MULTI COUPON SUPPORT
  //       final List<dynamic> couponDetailsList =
  //           (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
  //
  //       for (var couponEntry in couponDetailsList) {
  //         final Map<String, dynamic> coupon =
  //             couponEntry as Map<String, dynamic>;
  //
  //         final String couponId =
  //             (coupon["coupon_id"]?.toString() ?? "").trim();
  //
  //         final String couponName =
  //             (coupon["coupon_name"]?.toString() ?? "").trim();
  //
  //         final int redeemedCount = (coupon["redeemed_count"] ?? 0);
  //
  //         final double unitPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //         if (redeemedCount <= 0 || couponName.isEmpty) continue;
  //
  //         final double lineTotal = redeemedCount * unitPrice;
  //
  //         final billDetail = BillDetail(
  //           customerName: data["CUSTOMER_NAME"] ?? "Unknown",
  //           customerPhone: customerPhone,
  //           customerCode: (data["CUSTOMER_CODE"] ?? "").toString(),
  //           quantity: redeemedCount,
  //           totalPrice: lineTotal,
  //           time: saleDate,
  //         );
  //
  //         final String key =
  //             "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(4)}";
  //
  //         if (couponLeafWiseReportMap.containsKey(key)) {
  //           final existing = couponLeafWiseReportMap[key]!;
  //
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: existing.billId,
  //             couponId: existing.couponId,
  //             couponName: existing.couponName,
  //             unitPrice: existing.unitPrice,
  //             couponCount: existing.couponCount + redeemedCount,
  //             totalPrice: existing.totalPrice + lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [...existing.billDetails, billDetail],
  //           );
  //         } else {
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: data["BILL_ID"] ?? "",
  //             couponId: couponId,
  //             couponName: couponName,
  //             unitPrice: unitPrice,
  //             couponCount: redeemedCount,
  //             totalPrice: lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [billDetail],
  //           );
  //         }
  //       }
  //     }
  //
  //     // ✅ Totals
  //     totalCouponQuantity = couponLeafWiseReportMap.values
  //         .fold(0, (sum, item) => sum + item.couponCount);
  //
  //     totalCouponPrice = couponLeafWiseReportMap.values
  //         .fold(0.0, (sum, item) => sum + item.totalPrice);
  //
  //     totalUniqueCustomers = uniqueCustomerPhones.length;
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ FETCH COUPON REPORT ERROR: $e");
  //   }
  // }
/// backend function
  Future<void> fetchCouponReportsByRouteHeadCashier(
      DateTime startDate, DateTime endDate, String regionID, String from,
      {String? staffId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponReportsByRouteHeadCashier',
    );
    print("🔥 [HC Telemetry] fetchCouponReportsByRouteHeadCashier started (regionID=$regionID)");
    try {
      couponLeafWiseReportMap.clear();

      // Reset totals
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;

      final startOfDay = startDate.toIso8601String();
      final endOfDay = endDate.toIso8601String();

      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri = Uri.parse("$backendUrl/api/coupon-reports-by-route-head-cashier").replace(
        queryParameters: {
          'startDate': startOfDay,
          'endDate': endOfDay,
          'regionID': regionID,
          'from': from,
          if (staffId != null && staffId.isNotEmpty)
            'staffId': staffId,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];

          // Parse couponLeafWiseReportMap
          if (data['couponLeafWiseReportMap'] != null && data['couponLeafWiseReportMap'] is Map) {
            final Map<String, dynamic> rawMap = data['couponLeafWiseReportMap'];
            rawMap.forEach((key, val) {
              final valMap = Map<String, dynamic>.from(val);

              final List<dynamic> rawDetails = valMap['billDetails'] ?? [];
              final List<BillDetail> parsedDetails = rawDetails.map((bd) {
                final bdMap = Map<String, dynamic>.from(bd);
                final String custCode = (bdMap['customerCode'] ??
                        bdMap['customer code'] ??
                        bdMap['CUSTOMER_CODE'] ??
                        bdMap['customer_code'] ??
                        bdMap['CUSTOMER_NUMBER'] ??
                        bdMap['CUST_CODE'] ??
                        '')
                    .toString()
                    .trim();
                final String custId = (bdMap['customerId'] ??
                        bdMap['CUSTOMER_ID'] ??
                        bdMap['customer id'] ??
                        '')
                    .toString()
                    .trim();
                return BillDetail(
                  customerName: bdMap['customerName'] ?? "Unknown",
                  customerPhone: bdMap['customerPhone'] ?? "",
                  customerCode: custCode.isNotEmpty ? custCode : custId,
                  customerId: custId,
                  quantity: (bdMap['quantity'] ?? 0) as int,
                  totalPrice: (bdMap['totalPrice'] ?? 0.0).toDouble(),
                  time: bdMap['time'] != null
                      ? DateTime.tryParse(bdMap['time'].toString()) ?? DateTime.now()
                      : DateTime.now(),
                );
              }).toList();

              couponLeafWiseReportMap[key] = CouponReportModelNew(
                billId: valMap['billId'] ?? "",
                couponId: valMap['couponId'] ?? "",
                couponName: valMap['couponName'] ?? "",
                unitPrice: (valMap['unitPrice'] ?? 0.0).toDouble(),
                couponCount: (valMap['couponCount'] ?? 0) as int,
                totalPrice: (valMap['totalPrice'] ?? 0.0).toDouble(),
                saleDate: valMap['saleDate'] != null
                    ? DateTime.tryParse(valMap['saleDate'].toString()) ?? DateTime.now()
                    : DateTime.now(),
                billDetails: parsedDetails,
              );
            });
            await _enrichCouponLeafWiseCustomerCodes();
          }

          // Parse totals
          totalCouponQuantity = (data['totalCouponQuantity'] ?? 0) as int;
          totalCouponPrice = (data['totalCouponPrice'] ?? 0.0).toDouble();
          totalUniqueCustomers = (data['totalUniqueCustomers'] ?? 0) as int;

          print("✅ [HC Telemetry] fetchCouponReportsByRouteHeadCashier completed successfully");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception("Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] FETCH COUPON REPORT ERROR: $e");
    } finally {
      notifyListeners();
      session.end();
    }
  }


  Future<void> downloadSaleByCouponPDF(
    BuildContext context, {
    required String dateText,
    required String routeNumber,
  }) async {
    try {
      isCouponPdfLoading = true;
      notifyListeners();

      await SaleByCouponPdfService().generatePDF(
        data: couponLeafWiseReportMap,
        dateText: dateText,
        routeNumber: routeNumber,
      );

      isCouponPdfLoading = false;
      notifyListeners();
    } catch (e) {
      isCouponPdfLoading = false;
      notifyListeners();
      print("Error generating PDF: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error generating PDF: $e')),
      );
    }
  }

  Future<void> downloadSaleByCouponExcel(
    BuildContext context, {
    required String dateText,
    required String routeNumber,
  }) async {
    try {
      isCouponExcelLoading = true;
      notifyListeners();

      await SaleByCouponExcelService().generateExcel(
        data: couponLeafWiseReportMap,
        dateText: dateText,
        routeNumber: routeNumber,
      );

      isCouponExcelLoading = false;
      notifyListeners();
    } catch (e) {
      isCouponExcelLoading = false;
      notifyListeners();
      print("Error generating Excel: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error generating Excel: $e')),
      );
    }
  }

  // Future<void> getCashierSettlementData(String staffId, String cashierId, String from, {DateTime? pickedDate}) async {
  //   try {
  //     print("\n========== DEBUG START ==========");
  //     _loadingDetails = true;
  //     salesByCash = 0.0;
  //     salesByCashCount = 0;
  //     salesByCard = 0.0;
  //     salesByCardCount = 0;
  //     salesByCredit = 0.0;
  //     salesByCreditInfo = 0.0;
  //     salesByCreditCount = 0;
  //     salesByCreditCountInfo = 0;
  //     salesByOfflineCoupon = 0.0;
  //     salesByOfflineCouponCount = 0;
  //     salesByOnlineCoupon = 0.0;
  //     salesByOnlineCouponCount = 0;
  //     totalSaleAmount = 0.0;
  //     penalty = 0.0;
  //     penaltyCount = 0;
  //     companyAdjustment = 0.0;
  //     companyAdjustmentCount = 0;
  //     corporateCustomerAmount = 0.0;
  //     corporateCustomerCount = 0;
  //     maintenanceChargeAmount = 0.0;
  //     maintenanceChargeCount = 0;
  //     couponBookSaleAmount = 0.0;
  //     couponBookSaleCount = 0;
  //     cashReceived = 0.0;
  //     pendingAmount = 0.0;
  //     cashier = "";
  //     cashierPhone = "";
  //     date = "";
  //     shortageAmount = 0.0;
  //     shortageCount = 0;
  //     notifyListeners();
  //
  //     String searchType = from == "Executive" ? "Sales Executive" : (from == "Driver" ? "Driver" : "Salesman");
  //
  //     DateTime day = pickedDate ?? DateTime.now();
  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
  //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //
  //     print("📅 Selected Date: ${day.day}/${day.month}/${day.year}");
  //     print("🕐 Start DateTime: $firstDate");
  //     print("🕐 End DateTime: $endDate");
  //     print("👤 Staff ID: $staffId");
  //     print("💰 Cashier ID: $cashierId");
  //     print("🔍 Search Type: $searchType");
  //     print("---");
  //
  //     // QUERY 1: CASHIER_SETTLEMENT
  //     print("\n🔎 Query 1: CASHIER_SETTLEMENT");
  //     print("Using DateTime for comparison: $firstDate to $endDate");
  //
  //     final snapshot = await FirebaseFirestore.instance
  //         .collection('CASHIER_SETTLEMENT')
  //         .where('STAFF_ID', isEqualTo: staffId)
  //         .where('CASHIER_ID', isEqualTo: cashierId)
  //         .where('STAFF_JOB_ROLE', isEqualTo: searchType)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("✅ CASHIER_SETTLEMENT Documents Found: ${snapshot.docs.length}");
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       print("📄 First Document ID: ${snapshot.docs.first.id}");
  //       Map<String, dynamic> data = snapshot.docs.first.data() as Map<String, dynamic>;
  //
  //       // Check ADDED_DATE field type
  //       var addedDateField = data['ADDED_DATE'];
  //       print("📆 ADDED_DATE Field Type: ${addedDateField.runtimeType}");
  //       print("📆 ADDED_DATE Value: $addedDateField");
  //
  //       salesByCash = (data['SALES_BY_CASH'] as num?)?.toDouble();
  //       salesByCashCount = (data['SALES_BY_CASH_COUNT'] as num?)?.toInt();
  //       salesByCard = (data['SALES_BY_CARD'] as num?)?.toDouble();
  //       salesByCardCount = (data['SALES_BY_CARD_COUNT'] as num?)?.toInt();
  //       salesByCredit = (data['SALES_BY_CREDIT'] as num?)?.toDouble();
  //       salesByCreditCount = (data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt();
  //       salesByOfflineCoupon = (data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble();
  //       salesByOfflineCouponCount = (data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt();
  //       salesByOnlineCoupon = (data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble();
  //       totalSaleAmount = (data['TOTAL_SALES_AMOUNT'] as num?)?.toDouble();
  //       salesByOnlineCouponCount = (data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt();
  //       penalty = (data['PENALTY'] as num?)?.toDouble();
  //       penaltyCount = (data['PENALTY_COUNT'] as num?)?.toInt();
  //       companyAdjustment = (data['COMPANY_ADJUSTMENT'] as num?)?.toDouble();
  //       companyAdjustmentCount = (data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt();
  //       corporateCustomerAmount = (data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble();
  //       corporateCustomerCount = (data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt();
  //       maintenanceChargeAmount = (data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble();
  //       maintenanceChargeCount = (data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt();
  //       couponBookSaleAmount = (data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble();
  //       couponBookSaleCount = (data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt();
  //       cashReceived = (data['CASH_RECEIVED'] as num?)?.toDouble();
  //       pendingAmount = (data['PENDING_AMOUNT'] as num?)?.toDouble();
  //       cashierId = data['CASHIER_ID']!.toString();
  //       cashier = data['CASHIER']?.toString();
  //       cashierPhone = data['CASHIER_PHONE']?.toString();
  //       date = data['DATE']?.toString();
  //
  //       print("💵 Total Sale Amount from Settlement: $totalSaleAmount");
  //     } else {
  //       print("⚠️ No CASHIER_SETTLEMENT document found!");
  //     }
  //
  //     // QUERY 2: BILLS (LOST)
  //     print("\n🔎 Query 2: BILLS (AGREEMENT_TYPE = LOST)");
  //     print("Using DateTime for comparison: $firstDate to $endDate");
  //
  //     final billSnapshot = await FirebaseFirestore.instance
  //         .collection("BILLS")
  //         .where("ADDED_BY_ID", isEqualTo: staffId)
  //         .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("✅ BILLS (LOST) Documents Found: ${billSnapshot.docs.length}");
  //
  //     if (billSnapshot.docs.isNotEmpty) {
  //       print("📄 Sample Document ID: ${billSnapshot.docs.first.id}");
  //       var sampleData = billSnapshot.docs.first.data();
  //       var addedByDateField = sampleData['ADDED_BY_DATE'];
  //       print("📆 ADDED_BY_DATE Field Type: ${addedByDateField.runtimeType}");
  //       print("📆 ADDED_BY_DATE Value: $addedByDateField");
  //
  //       penaltyCount = billSnapshot.docs.length;
  //       for (var doc in billSnapshot.docs) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //         penalty = (penalty ?? 0) + ((data['TOTAL_PRICE'] as num?)?.toDouble() ?? 0);
  //       }
  //       print("💰 Total Penalty: $penalty (Count: $penaltyCount)");
  //     } else {
  //       print("⚠️ No BILLS (LOST) documents found!");
  //     }
  //
  //     // QUERY 3: SHORTAGE_OR_EXCESS
  //     print("\n🔎 Query 3: SHORTAGE_OR_EXCESS");
  //     print("Using DateTime for comparison: $firstDate to $endDate");
  //
  //     final shortageSnapshot = await FirebaseFirestore.instance
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("ADDED_BY", isEqualTo: staffId)
  //         .where("TYPE", isEqualTo: "Shortage")
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("✅ SHORTAGE_OR_EXCESS Documents Found: ${shortageSnapshot.docs.length}");
  //
  //     if (shortageSnapshot.docs.isNotEmpty) {
  //       print("📄 Sample Document ID: ${shortageSnapshot.docs.first.id}");
  //       var sampleData = shortageSnapshot.docs.first.data();
  //       var addedDateField = sampleData['ADDED_DATE'];
  //       print("📆 ADDED_DATE Field Type: ${addedDateField.runtimeType}");
  //       print("📆 ADDED_DATE Value: $addedDateField");
  //
  //       for (var doc in shortageSnapshot.docs) {
  //         final data = doc.data();
  //         List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //         for (var product in otherProducts) {
  //           int qty = product["quantity"] ?? 0;
  //           double price = (product["PRICE"] ?? 0.0).toDouble();
  //           shortageAmount = (shortageAmount ?? 0) + (price * qty);
  //           shortageCount = (shortageCount ?? 0) + qty;
  //         }
  //       }
  //       print("📦 Total Shortage Amount: $shortageAmount (Count: $shortageCount)");
  //     } else {
  //       print("⚠️ No SHORTAGE_OR_EXCESS documents found!");
  //     }
  //
  //     // QUERY 4: BILLS (CREDIT)
  //     print("\n🔎 Query 4: BILLS (CREDIT CUSTOMER)");
  //     print("Using DateTime for comparison: $firstDate to $endDate");
  //
  //     final creditBillsSnapshot = await FirebaseFirestore.instance
  //         .collection("BILLS")
  //         .where("ADDED_BY_ID", isEqualTo: staffId)
  //         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("✅ BILLS (CREDIT) Documents Found: ${creditBillsSnapshot.docs.length}");
  //
  //     if (creditBillsSnapshot.docs.isNotEmpty) {
  //       print("📄 Sample Document ID: ${creditBillsSnapshot.docs.first.id}");
  //       var sampleData = creditBillsSnapshot.docs.first.data();
  //       var addedByDateField = sampleData['ADDED_BY_DATE'];
  //       print("📆 ADDED_BY_DATE Field Type: ${addedByDateField.runtimeType}");
  //       print("📆 ADDED_BY_DATE Value: $addedByDateField");
  //
  //       salesByCreditCountInfo = creditBillsSnapshot.docs.length;
  //       for (var doc in creditBillsSnapshot.docs) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //         double creditAmount = (data['CREDIT'] as num?)?.toDouble() ?? 0.0;
  //         salesByCreditInfo = (salesByCreditInfo ?? 0) + creditAmount;
  //       }
  //       print("💳 Total Credit Info: $salesByCreditInfo (Count: $salesByCreditCountInfo)");
  //     } else {
  //       print("⚠️ No BILLS (CREDIT) documents found!");
  //     }
  //
  //     print("\n========== SUMMARY ==========");
  //     print("💵 Total Sale Amount: $totalSaleAmount");
  //     print("💰 Penalty: $penalty");
  //     print("📦 Shortage Amount: $shortageAmount");
  //     print("💳 Credit Info: $salesByCreditInfo");
  //     print("========== DEBUG END ==========\n");
  //
  //     selectedStaffId = staffId;
  //     selectedCashierId = cashierId;
  //     _loadingDetails = false;
  //     notifyListeners();
  //   } catch (e) {
  //     _loadingDetails = false;
  //     _errorMessage = e.toString();
  //
  //     print("❌ ERROR fetching cashier settlement data: $e");
  //     print("❌ Error Stack Trace: ${StackTrace.current}");
  //     notifyListeners();
  //   }
  // }

  /// cashier EDIT functions.........

  Future<void> updateStaffDetails({
    required BuildContext context,
    required StaffDetailsClass staff,
    required String staffName,
    required Uint8List? newImage,
  }) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );

      final staffRef = FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .doc(staff.staffId);

      String? imageUrl;
      if (newImage != null) {
        final storageRef = FirebaseStorage.instance
            .ref()
            .child('staff_images')
            .child(
                '${staff.staffId}_${DateTime.now().millisecondsSinceEpoch}.jpg');

        await storageRef.putData(newImage);
        imageUrl = await storageRef.getDownloadURL();
      }

      final Map<String, dynamic> updateData = {
        'STAFF_NAME': staffName,
        'STAFF_NAME_LOWERCASE': staffName.toLowerCase(),
      };

      if (imageUrl != null) {
        updateData['STAFF_IMAGE'] = imageUrl;
      }

      await staffRef.set(updateData, SetOptions(merge: true));

      String logId = DateTime.now().millisecondsSinceEpoch.toString();
      db
          .collection("STAFF_DETAILS")
          .doc(staff.staffId)
          .collection("LOGS")
          .doc(logId)
          .set({
        "EDITED_BY": staff.staffJobRole,
        "EDITED_TIME": DateTime.now(),
      });

      await getCashiers(staff.staffRegionId);
      clearDates();

      Navigator.of(context, rootNavigator: true).pop();
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop();
      print("error update ...................");
    }
  }

  Future<void> updateStaffVacation({
    required BuildContext context,
    required StaffDetailsClass staff,
  }) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );

      final staffRef = FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .doc(staff.staffId);

      final Map<String, dynamic> updateData = {};

      if (fromDate != null && toDate != null) {
        final prefs = await SharedPreferences.getInstance();
        final loggedInStaffId = prefs.getString('staffJobRole');
        updateData['VACATION_FROM'] = fromDate;
        updateData['VACATION_TO'] = toDate;
        updateData['VACATION_STATUS'] = 'On Vacation';
        updateData['STATUS'] = 'On Vacation';
        updateData['VACATION_UPDATED_AT'] = DateTime.now();
        updateData['VACATION_UPDATED_BY'] = loggedInStaffId;
      }

      await staffRef.set(updateData, SetOptions(merge: true));

      String logId = DateTime.now().millisecondsSinceEpoch.toString();
      FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .doc(staff.staffId)
          .collection("LOGS")
          .doc(logId)
          .set({
        "EDITED_BY": '',
        "EDITED_TIME": DateTime.now(),
      });

      await getCashiers(staff.staffRegionId);
      clearDates();

      Navigator.of(context, rootNavigator: true).pop();
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop();
      print("error updating vacation ...................");
    }
  }

  Uint8List? selectedStaffImage;
  String? staffImageUrl;

  Future<void> pickStaffImage(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        allowMultiple: false,
      );

      if (result != null && result.files.first.bytes != null) {
        String? extension = result.files.first.extension?.toLowerCase();

        if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
          selectedStaffImage = Uint8List.fromList(result.files.first.bytes!);
          notifyListeners();
        } else {
          print("Invalid image format. Please select JPG or PNG files only");
        }
      }
    } catch (e) {
      print("Error picking staff image: $e");
    }
  }

  // date picker .......
  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  Future<void> pickFromDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      _fromDate = picked;
      notifyListeners();
    }
  }

  Future<void> pickToDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      _toDate = picked;
      notifyListeners();
    }
  }

  void clearDates() {
    _fromDate = null;
    _toDate = null;
    notifyListeners();
  }

  /// cashier Exel and Pdf...........

  Future<void> downloadSettlementExcel(BuildContext context) async {
    if (selectedStaffId == null || selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Staff"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  clearSelectedDate();
                },
                child: Text("ok"),
              )
            ],
          );
        },
      );
      return;
    }

    final excel = Excel.createExcel();
    final sheet = excel['Settlement Report'];

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Cashier Settlement Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 16);

    // Date and Staff Info
    final dateValue = (displayDate == null || displayDate == "Today")
        ? DateFormat('dd-MM-yyyy').format(DateTime.now())
        : displayDate;

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
        'Date: $dateValue';

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 2)).value =
        'Staff Name: ${selectedStaffName ?? ""}';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 3)).value =
        'Cashier Name: ${cashier ?? ""}';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 4)).value =
        'Cashier Phone: ${cashierPhone ?? ""}';

    // Summary Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 6)).value =
        'SUMMARY';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 6))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 7)).value =
        'Total Sales Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 7)).value =
        '${NumberFormat("#,##0.00").format(totalSaleAmount ?? 0)} AED';

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 8)).value =
        'Total Received Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 8)).value =
        '${NumberFormat("#,##0.00").format(cashReceived ?? 0)} AED';

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 9)).value =
        'Pending Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 9)).value =
        '${NumberFormat("#,##0.00").format(pendingAmount ?? 0)} AED';

    // Detailed Breakdown Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 11)).value =
        'DETAILED BREAKDOWN';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 11))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers for breakdown
    final headers = ['Payment Type', 'Count', 'Amount (AED)'];
    for (var i = 0; i < headers.length; i++) {
      final cell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 12));
      cell.value = headers[i];
      cell.cellStyle =
          CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data rows
    int row = 13;

    // Sales By Cash
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Cash';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByCashCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(salesByCash ?? 0)}';
    row++;

    // Sales By Credit
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Credit';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByCreditCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(salesByCredit ?? 0)}';
    row++;

    // Sales By Offline Coupon
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Offline Coupon';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByOfflineCouponCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(salesByOfflineCoupon ?? 0)}';
    row++;

    // Sales By Online Coupon
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Online Coupon';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByOnlineCouponCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(salesByOnlineCoupon ?? 0)}';
    row++;

    // Sales By Card
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Card';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByCardCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(salesByCard ?? 0)}';
    row++;

    // Penalty
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Bottle Loss';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = penaltyCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(penalty ?? 0)}';
    row++;

    // Company Adjustment
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Company Adjustment';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = companyAdjustmentCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(companyAdjustment ?? 0)}';
    row++;

    // Corporate Customers
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Corporate Customers';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = corporateCustomerCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(corporateCustomerAmount ?? 0)}';
    row++;

    // Maintenance Charge
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Maintenance Charge';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = maintenanceChargeCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(maintenanceChargeAmount ?? 0)}';
    row++;

    // Coupon Book Sale
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Coupon Book Sale';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = couponBookSaleCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(couponBookSaleAmount ?? 0)}';
    row++;

    // Auto column width
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      // if (bytes != null) {
      //   final blob = html.Blob(
      //       [bytes],
      //       'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
      //   );
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download",
      //         "head_cashier_settlement_${DateFormat('dd_MM_yyyy').format(selectedDate ?? DateTime.now())}.xlsx")
      //     ..style.display = 'none';
      //   html.document.body?.children.add(anchor);
      //   anchor.click();
      //   html.document.body?.children.remove(anchor);
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error downloading Excel: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel file: $e"),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  /// Pdf...........

  Future<void> downloadSettlementPDF(BuildContext context) async {
    if (selectedStaffId == null || selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Staff"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  clearSelectedDate();
                },
                child: Text("ok"),
              )
            ],
          );
        },
      );
      return;
    }

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Title
            pw.Header(
              level: 0,
              child: pw.Text(
                'Cashier Settlement Report',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            // Date and Staff Info
            pw.Text(
                'Date: ${displayDate == "Today" || displayDate == null ? DateFormat('dd-MM-yyyy').format(DateTime.now()) : displayDate}'),

            pw.Text('Staff Name: ${selectedStaffName ?? ""}'),
            pw.Text('Cashier Name: ${cashier ?? ""}'),
            pw.Text('Cashier Phone: ${cashierPhone ?? ""}'),

            // Summary Section
            pw.SizedBox(height: 20),
            pw.Text(
              'SUMMARY',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Summary Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(3),
                1: pw.FlexColumnWidth(2),
              },
              children: [
                // Total Sales Amount
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Sales Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSaleAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Total Received Amount
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Received Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(cashReceived ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Pending Amount
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Pending Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(pendingAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Detailed Breakdown Section
            pw.SizedBox(height: 20),
            pw.Text(
              'DETAILED BREAKDOWN',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Breakdown Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(4),
                1: pw.FlexColumnWidth(1),
                2: pw.FlexColumnWidth(2),
              },
              children: [
                // Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Payment Type',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Count',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Amount (AED)',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Cash
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Cash'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCashCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByCash ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Credit
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Credit'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCreditCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByCredit ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Offline Coupon
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Offline Coupon'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByOfflineCouponCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByOfflineCoupon ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Online Coupon
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Online Coupon'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByOnlineCouponCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByOnlineCoupon ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Card
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Card'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCardCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByCard ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Penalty
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Bottle Loss'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${penaltyCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(penalty ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Company Adjustment
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Company Adjustment'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${companyAdjustmentCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(companyAdjustment ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Corporate Customers
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Corporate Customers'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${corporateCustomerCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(corporateCustomerAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Maintenance Charge
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Maintenance Charge'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${maintenanceChargeCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(maintenanceChargeAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Coupon Book Sale
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Coupon Book Sale'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${couponBookSaleCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(couponBookSaleAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ];
        },
      ),
    );
    try {
      final bytes = await pdf.save();
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "head_cashier_settlement_${DateFormat('dd_MM_yyyy').format(selectedDate ?? DateTime.now())}.pdf";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("PDF opened in new tab. Please save it manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // } else {
      //   // Handle non-web platforms if needed
      //   // (Not implementing here as your issue is web-specific)
      // }
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  bool isPdfLoadingHC = false;
  bool isExcelLoadingHC = false;

  Future<void> downloadHeadCashierHomeDetailsPDF(BuildContext context) async {
    try {
      isPdfLoadingHC = true;
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');
      if (regionId == null) {
        isPdfLoadingHC = false;
        notifyListeners();
        return;
      }

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      final data = await _prepareHeadCashierHomeDetailsData(
          context, regionId, selectedSalesReportRoute);

      if (data != null) {
        await HeadCashierHomeDetailsPdfService()
            .generateHeadCashierHomeDetailsPDF(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          dataRows: data['dataRows'],
          columnTotals: data['columnTotals'],
        );
      }
    } catch (e) {
      print("Error downloading Head Cashier PDF: $e");
    } finally {
      isPdfLoadingHC = false;
      notifyListeners();
    }
  }

  Future<void> downloadHeadCashierHomeDetailsExcel(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadHeadCashierHomeDetailsExcel',
    );
    print("🔥 [HC Telemetry] downloadHeadCashierHomeDetailsExcel started");
    try {
      isExcelLoadingHC = true;
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');
      if (regionId == null) {
        isExcelLoadingHC = false;
        notifyListeners();
        session.end();
        return;
      }

      final data = await _prepareHeadCashierHomeDetailsData(
          context, regionId, selectedSalesReportRoute);

      if (data != null) {
        await HeadCashierHomeDetailsExcelService()
            .generateHeadCashierHomeDetailsExcel(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          productHeaders: data['productHeaders'],
          dataRows: data['dataRows'],
          columnTotals: data['columnTotals'],
        );
      }
      print("✅ [HC Telemetry] downloadHeadCashierHomeDetailsExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error downloading Head Cashier Excel: $e");
    } finally {
      isExcelLoadingHC = false;
      notifyListeners();
      session.end();
    }
  }

  Future<Map<String, dynamic>?> _prepareHeadCashierHomeDetailsData(
      BuildContext context, String regionId, String? selectedRoute) async {
    try {
      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? headDashPro.selectedDate;
      DateTime end = headDashPro.endDateForRegionSalesReport ??
          (headDashPro.selectedEndDate ?? headDashPro.selectedDate);

      start = DateTime(start.year, start.month, start.day, 0, 0, 0);
      end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

      final dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      var billsQueryStr = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var lostQueryStr = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var billsQueryTime = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      var lostQueryTime = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      if (selectedRoute != null && selectedRoute.isNotEmpty) {
        billsQueryStr = billsQueryStr.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
        lostQueryStr = lostQueryStr.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
        billsQueryTime = billsQueryTime.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
        lostQueryTime = lostQueryTime.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
      }

      final cashierPro = Provider.of<CashierProvider>(context, listen: false);
      final selectedStaffId = cashierPro.selectedSalesExecutiveId.trim();
      final filterByStaff = selectedStaffId.isNotEmpty && selectedStaffId != 'All';
      if (filterByStaff) {
        billsQueryStr = billsQueryStr.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        lostQueryStr = lostQueryStr.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        billsQueryTime = billsQueryTime.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        lostQueryTime = lostQueryTime.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
      }

      final results = await Future.wait([
        billsQueryStr.get(),
        billsQueryTime.get(),
        lostQueryStr.get(),
        lostQueryTime.get(),
      ]);

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>> uniqueBills = {};
      for (var doc in results[0].docs) uniqueBills[doc.id] = doc;
      for (var doc in results[1].docs) uniqueBills[doc.id] = doc;

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>> uniqueLost = {};
      for (var doc in results[2].docs) uniqueLost[doc.id] = doc;
      for (var doc in results[3].docs) uniqueLost[doc.id] = doc;

      final billsDocs = uniqueBills.values.toList();
      final lostDocs = uniqueLost.values.toList();

      final staffSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .get();

      Map<String, Map<String, String>> staffIdToInfo = {};
      Map<String, List<String>> staffIdToRoutes = {};
      Map<String, String> routeExecutiveMap = {};

      List<String> salesExecutives = [];

      for (var doc in staffSnapshot.docs) {
        final d = doc.data();
        final sid = d['STAFF_ID']?.toString() ?? '';
        final sname = d['STAFF_NAME']?.toString() ?? '';
        final role = d['STAFF_JOB_ROLE']?.toString() ?? '';
        final routes = (d['STAFF_ROUTE'] ?? []) as List;
        if (sid.isNotEmpty) {
          staffIdToInfo[sid] = {
            'name': sname,
            'role': role,
          };
          staffIdToRoutes[sid] = routes.map((e) => e.toString()).toList();
          if (role == 'Sales Executive') {
            for (var r in routes) {
              routeExecutiveMap[r.toString()] = sname;
            }
            if (sname.isNotEmpty) salesExecutives.add(sname);
          }
        }
      }

      Map<String, Map<String, dynamic>> routeData = {};
      Map<String, Map<String, dynamic>> staffData = {};
      Set<String> allPrices = {};
      Set<String> allCoupons = {};
      Set<String> allCouponBookHeaders = {};
      Set<String> allProducts = {};

      void ensureRoute(String route) {
        if (!routeData.containsKey(route)) {
          routeData[route] = {
            'name': route,
            'executiveName': routeExecutiveMap[route] ?? '',
            'prices': <String, double>{},
            'total': 0.0,
            'coupons': <String, Map<String, double>>{},
            'couponBooks': <String, Map<String, double>>{},
            'foc': <String, double>{'OTHER FOC': 0.0, 'M-FOC': 0.0},
            'products': <String, Map<String, double>>{},
            'depositQty': 0.0,
            'depositAmount': 0.0,
            'lossChargesQty': 0.0,
            'lossChargesAmnt': 0.0,
            'totalSalesAmount': 0.0,
            'drivers': <String>{},
            'salesmen': <String>{},
          };
        }
      }

      void ensureStaff(String staffName) {
        if (!staffData.containsKey(staffName)) {
          staffData[staffName] = {
            'name': staffName,
            'prices': <String, double>{},
            'total': 0.0,
            'coupons': <String, Map<String, double>>{},
            'couponBooks': <String, Map<String, double>>{},
            'foc': <String, double>{'OTHER FOC': 0.0, 'M-FOC': 0.0},
            'products': <String, Map<String, double>>{},
            'depositQty': 0.0,
            'depositAmount': 0.0,
            'lossChargesQty': 0.0,
            'lossChargesAmnt': 0.0,
            'totalSalesAmount': 0.0,
          };
        }
      }

      for (var execName in salesExecutives) {
        ensureStaff(execName);
      }

      String getStaffKey(Map<String, dynamic> docData) {
        final addedById = docData['ADDED_BY_ID']?.toString().trim() ?? '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final name = info['name'] ?? '';
          final role = info['role'] ?? '';
          if (role.isNotEmpty) {
            return '$name ($role)';
          }
          return name;
        }
        final addedByName = docData['ADDED_BY_NAME']?.toString().trim() ?? '';
        if (addedByName.isNotEmpty) {
          return addedByName;
        }
        final route = docData['ROUTE_NUMBER']?.toString().trim() ?? 'N/A';
        final staticExec = routeExecutiveMap[route] ?? '';
        if (staticExec.isNotEmpty) {
          return staticExec;
        }
        return 'Unknown Staff';
      }

      void accumulateLostDoc(Map<String, dynamic> entry, Map<String, dynamic> data) {
        final agreementType = data["AGREEMENT_TYPE"] ?? "";
        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
          double totalQty = 0;
          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            totalQty += (fg["TOTAL_COUNT"] ?? 0).toInt().toDouble();
          }
          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
            pm.forEach((k, v) {
              if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
            });
          }
          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          entry['lossChargesQty'] = (entry['lossChargesQty'] as double) + totalQty;
          entry['lossChargesAmnt'] = (entry['lossChargesAmnt'] as double) + amount;
          entry['totalSalesAmount'] = (entry['totalSalesAmount'] as double) + amount;
          return;
        }

        if (agreementType == "LOST" && isCancelled && isLost) {
          double totalQty = 0;
          if (data.containsKey("FOC_BOTTLES"))
            totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
            final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
            final mainQty = totalCount - depositCount;
            if (depositCount > 0) totalQty += depositCount;
            if (mainQty > 0) totalQty += totalCount;
          }
          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
            pm.forEach((k, v) {
              if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
            });
          }
          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          entry['lossChargesQty'] = (entry['lossChargesQty'] as double) + totalQty;
          entry['lossChargesAmnt'] = (entry['lossChargesAmnt'] as double) + amount;
          entry['totalSalesAmount'] = (entry['totalSalesAmount'] as double) + amount;
          return;
        }

        if (agreementType == "CANCEL" || (isCancelled && isLost)) return;

        double totalQty = 0;
        if (data.containsKey("FOC_BOTTLES"))
          totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
        if (data.containsKey("M_FOC_BOTTLES"))
          totalQty += (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final mainQty = totalCount - depositCount;
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          if (depositCount > 0) totalQty += depositCount;
          if (mainQty > 0 && agreementType == "LOST") totalQty += totalCount;
          if (filled > 0) totalQty += filled;
        } else {
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          if (filled > 0) totalQty += filled;
        }
        if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
          final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
          pm.forEach((k, v) {
            if (v is Map) {
              final prod = Map<String, dynamic>.from(v);
              final plan = prod["PLAN"] ?? "";
              final category = prod["CATEGORY"] ?? "";
              final pAg = prod["AGREEMENT_TYPE"] ?? "";
              if (!((category == "Accessories" && plan == "Facility") &&
                  (pAg == "NEW" || pAg == "EXTRA"))) {
                totalQty += (prod["QUANTITY"] ?? 0).toDouble();
              }
            }
          });
        }
        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final cm = Map<String, dynamic>.from(data["COUPON_DATA"]);
          cm.forEach((k, v) {
            if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
          });
        }
        double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
        entry['lossChargesQty'] = (entry['lossChargesQty'] as double) + totalQty;
        entry['lossChargesAmnt'] = (entry['lossChargesAmnt'] as double) + amount;
        entry['totalSalesAmount'] = (entry['totalSalesAmount'] as double) + amount;
      }

      void accumulateBillDoc(Map<String, dynamic> entry, Map<String, dynamic> data) {
        double filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
        double couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
        double netFilled = filled - couponCount;
        if (netFilled > 0) {
          final double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          String priceKey = price % 1 == 0 ? price.toInt().toString() : price.toString();
          allPrices.add(priceKey);
          var prices = entry['prices'] as Map<String, double>;
          prices[priceKey] = (prices[priceKey] ?? 0) + netFilled;
          entry['total'] = (entry['total'] as double) + netFilled;
          entry['totalSalesAmount'] = (entry['totalSalesAmount'] as double) + (netFilled * price);
        }

        if (data.containsKey("COUPON_DETAILS") && data["COUPON_DETAILS"] is List) {
          final List details = data["COUPON_DETAILS"];
          for (var cDoc in details) {
            if (cDoc is! Map) continue;
            final cData = Map<String, dynamic>.from(cDoc);
            final couponName = (cData["coupon_name"] ?? "").toString().trim();
            final int qty = (cData["redeemed_count"] ?? 0);
            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);
              var coupons = entry['coupons'] as Map<String, Map<String, double>>;
              coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
              double leafPrice = double.tryParse(cData["leaf_price"]?.toString() ?? "0") ?? 0.0;
              double totalAmt = double.tryParse(cData["total_amount"]?.toString() ?? "0") ?? (leafPrice * qty);
              coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + qty;
              coupons[couponName]!['AMT'] = coupons[couponName]!['AMT']! + totalAmt;
            }
          }
        } else if (data.containsKey("COUPON_DATA") && data["COUPON_DATA"] is Map) {
          final cMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          for (var cEntry in cMap.entries) {
            final cData = Map<String, dynamic>.from(cEntry.value);
            final couponName = (cData["NAME"] ?? "").toString().trim();
            final double qty = (cData["QUANTITY"] ?? 0).toDouble();
            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);
              var coupons = entry['coupons'] as Map<String, Map<String, double>>;
              coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
              double price = double.tryParse(cData["PRICE"]?.toString() ?? "0") ?? 0.0;
              double totalAmt = double.tryParse(cData["COUPON_VAT_AMOUNT_TOTAL"]?.toString() ?? "0") ?? (price * qty);
              coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + qty;
              coupons[couponName]!['AMT'] = coupons[couponName]!['AMT']! + totalAmt;
            }
          }
        } else if (couponCount > 0) {
          String couponName = (data["COUPON_NAME"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";
          allCoupons.add(couponName);
          var coupons = entry['coupons'] as Map<String, Map<String, double>>;
          coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
          double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + couponCount;
          coupons[couponName]!['AMT'] = coupons[couponName]!['AMT']! + (couponCount * price);
        }

        if (data['COUPON_DATA'] != null && data['COUPON_DATA'] is Map) {
          final cbMap = data['COUPON_DATA'] as Map<String, dynamic>;
          for (var cbEntry in cbMap.entries) {
            final cbItem = cbEntry.value;
            if (cbItem is Map<String, dynamic>) {
              String name = (cbItem['NAME'] ?? "").toString().trim();
              double price = double.tryParse(
                      ((cbItem['PRICE'] ?? cbItem['OFFER_PRICE'] ?? cbItem['OFFER'] ?? 0)).toString()) ??
                  0.0;
              if (name.isNotEmpty && price > 0) {
                String header = "${name[0].toUpperCase()} - ${price.toInt()}";
                allCouponBookHeaders.add(header);
                var couponBooks = entry['couponBooks'] as Map<String, Map<String, double>>;
                couponBooks.putIfAbsent(header, () => {'QTY': 0.0, 'AMT': 0.0});
                double qty = (cbItem['QUANTITY'] ?? 1).toDouble();
                couponBooks[header]!['QTY'] = couponBooks[header]!['QTY']! + qty;
                couponBooks[header]!['AMT'] = couponBooks[header]!['AMT']! + (qty * price);
              }
            }
          }
        }

        double foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
        double mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (foc > 0 || mFoc > 0) {
          var focMap = entry['foc'] as Map<String, double>;
          focMap['OTHER FOC'] = (focMap['OTHER FOC'] ?? 0) + foc;
          focMap['M-FOC'] = (focMap['M-FOC'] ?? 0) + mFoc;
        }

        if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
          final bData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final agType = (data["AGREEMENT_TYPE"] ?? "").toString();
          if (agType == "NEW" || agType == "EXTRA") {
            double dep = (bData["DEPOSIT"] ?? 0).toDouble();
            double dPrice = (bData["DEPOSIT_PRICE"] ?? 0).toDouble();
            if (dep > 0) {
              entry['depositQty'] = (entry['depositQty'] as double) + dep;
              entry['depositAmount'] = (entry['depositAmount'] as double) + (dep * dPrice);
            }
          }
        }

        if (data.containsKey("PRODUCTS") && data['PRODUCTS'] is Map) {
          final pMap = Map<String, dynamic>.from(data['PRODUCTS']);
          pMap.forEach((k, v) {
            if (v is Map) {
              final prod = Map<String, dynamic>.from(v);
              final agreement = (prod["AGREEMENT_TYPE"] ?? "").toString();
              if (agreement == "NEW" || agreement == "EXTRA" || agreement == "NIL") {
                final name = (prod["NAME"] ?? "").toString().trim().toUpperCase();
                double qty = (prod["QUANTITY"] ?? 0).toDouble();
                double vatAmount = (prod["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
                entry['totalSalesAmount'] = (entry['totalSalesAmount'] as double) + vatAmount;
                if (name.isNotEmpty && qty > 0) {
                  allProducts.add(name);
                  var prods = entry['products'] as Map<String, Map<String, double>>;
                  prods.putIfAbsent(name, () => {'QTY': 0.0, 'AMT': 0.0});
                  prods[name]!['QTY'] = prods[name]!['QTY']! + qty;
                  prods[name]!['AMT'] = prods[name]!['AMT']! + vatAmount;
                }
              }
            }
          });
        }
      }

      if (selectedRoute != null && selectedRoute.isNotEmpty) {
        ensureRoute(selectedRoute);
      } else if (filterByStaff) {
        final staffRoutes = staffIdToRoutes[selectedStaffId] ?? [];
        for (var r in staffRoutes) {
          ensureRoute(r);
        }
      } else {
        for (var route in headDashPro.routeList) {
          ensureRoute(route);
        }
      }

      for (var doc in lostDocs) {
        final data = doc.data();
        final String route = data['ROUTE_NUMBER']?.toString() ?? 'N/A';
        final addedById = data['ADDED_BY_ID']?.toString().trim() ?? '';

        bool isSalesExecutive = false;
        String name = '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final role = info['role'] ?? '';
          name = info['name'] ?? '';
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        if (isSalesExecutive) {
          if (filterByStaff) {
            if (addedById == selectedStaffId) {
              ensureStaff(name);
              accumulateLostDoc(staffData[name]!, data);
            }
          } else {
            ensureStaff(name);
            accumulateLostDoc(staffData[name]!, data);
          }
        } else {
          ensureRoute(route);
          accumulateLostDoc(routeData[route]!, data);
          if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
            final info = staffIdToInfo[addedById]!;
            final role = info['role'] ?? '';
            if (role == 'Driver') {
              (routeData[route]!['drivers'] as Set<String>).add(name);
            } else if (role == 'Salesman') {
              (routeData[route]!['salesmen'] as Set<String>).add(name);
            }
          }
        }
      }

      for (var doc in billsDocs) {
        final data = doc.data();
        final String route = data['ROUTE_NUMBER']?.toString() ?? 'N/A';
        final addedById = data['ADDED_BY_ID']?.toString().trim() ?? '';

        bool isSalesExecutive = false;
        String name = '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final role = info['role'] ?? '';
          name = info['name'] ?? '';
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        if (isSalesExecutive) {
          if (filterByStaff) {
            if (addedById == selectedStaffId) {
              ensureStaff(name);
              accumulateBillDoc(staffData[name]!, data);
            }
          } else {
            ensureStaff(name);
            accumulateBillDoc(staffData[name]!, data);
          }
        } else {
          ensureRoute(route);
          accumulateBillDoc(routeData[route]!, data);
          if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
            final info = staffIdToInfo[addedById]!;
            final role = info['role'] ?? '';
            if (role == 'Driver') {
              (routeData[route]!['drivers'] as Set<String>).add(name);
            } else if (role == 'Salesman') {
              (routeData[route]!['salesmen'] as Set<String>).add(name);
            }
          }
        }
      }

      // ---- Sort headers ----
      List<String> sortedPrices = allPrices.toList()
        ..sort((a, b) => double.parse(b).compareTo(double.parse(a)));
      List<String> sortedCoupons = allCoupons.toList()..sort();
      List<String> sortedCouponBookHeaders = allCouponBookHeaders.toList()..sort();
      List<String> sortedProductHeaders = allProducts.toList()..sort();
      List<String> focHeaders = ['OTHER FOC', 'M-FOC'];

      // ---- Column totals ----
      Map<String, double> colTotals = {
        'total': 0,
        'DEPOSIT_QTY': 0,
        'DEPOSIT_AMNT': 0,
        'LOSS_QTY': 0,
        'LOSS_AMNT': 0,
        'TOTAL_SALES': 0,
      };
      for (var p in sortedPrices) {
        colTotals['${p}_QTY'] = 0;
        colTotals['${p}_AMT'] = 0;
      }
      for (var c in sortedCoupons) {
        colTotals['${c}_QTY'] = 0;
        colTotals['${c}_AMT'] = 0;
      }
      for (var cb in sortedCouponBookHeaders) {
        colTotals['${cb}_QTY'] = 0;
        colTotals['${cb}_AMT'] = 0;
      }
      for (var f in focHeaders) colTotals[f] = 0;
      for (var prod in sortedProductHeaders) {
        colTotals['${prod}_QTY'] = 0;
        colTotals['${prod}_AMT'] = 0;
      }

      // ---- Build data rows (sorted by route first, then staff name) ----
      List<Map<String, dynamic>> finalRows = [];
      List<String> sortedRoutes = routeData.keys.toList()..sort();

      for (var route in sortedRoutes) {
        var entry = routeData[route]!;

        String displayName = route;

        Map<String, dynamic> row = {
          'name': displayName,
          'total': entry['total'],
        };
        colTotals['total'] = colTotals['total']! + (entry['total'] as double);

        // 5 Gallon prices
        Map<String, double> prices = entry['prices'] as Map<String, double>;
        double total5GallonAmt = 0.0;
        for (var p in sortedPrices) {
          double qty = prices[p] ?? 0;
          double numPrice = double.tryParse(p) ?? 0.0;
          double amt = qty * numPrice;
          row['${p}_QTY'] = qty;
          row['${p}_AMT'] = amt;
          colTotals['${p}_QTY'] = colTotals['${p}_QTY']! + qty;
          colTotals['${p}_AMT'] = colTotals['${p}_AMT']! + amt;
          total5GallonAmt += amt;
        }

        // Coupons
        Map<String, Map<String, double>> coupons =
            (entry['coupons'] as Map<String, Map<String, double>>?) ?? {};
        for (var c in sortedCoupons) {
          double qty = coupons[c]?['QTY'] ?? 0;
          double amt = coupons[c]?['AMT'] ?? 0;
          row['${c}_QTY'] = qty;
          row['${c}_AMT'] = amt;
          colTotals['${c}_QTY'] = colTotals['${c}_QTY']! + qty;
          colTotals['${c}_AMT'] = colTotals['${c}_AMT']! + amt;
        }

        // Coupon Books
        Map<String, Map<String, double>> couponBooks =
            (entry['couponBooks'] as Map<String, Map<String, double>>?) ?? {};
        double totalCBAmt = 0.0;
        for (var cb in sortedCouponBookHeaders) {
          double qty = couponBooks[cb]?['QTY'] ?? 0;
          double amt = couponBooks[cb]?['AMT'] ?? 0;
          row['${cb}_QTY'] = qty;
          row['${cb}_AMT'] = amt;
          colTotals['${cb}_QTY'] = colTotals['${cb}_QTY']! + qty;
          colTotals['${cb}_AMT'] = colTotals['${cb}_AMT']! + amt;
          totalCBAmt += amt;
        }

        // FOC
        Map<String, double> focs = (entry['foc'] as Map<String, double>?) ?? {};
        for (var f in focHeaders) {
          double val = focs[f] ?? 0;
          row[f] = val;
          colTotals[f] = colTotals[f]! + val;
        }

        // Products
        Map<String, Map<String, double>> prods =
            (entry['products'] as Map<String, Map<String, double>>?) ?? {};
        double totalProductsAmt = 0.0;
        for (var prod in sortedProductHeaders) {
          double qty = prods[prod]?['QTY'] ?? 0;
          double amt = prods[prod]?['AMT'] ?? 0;
          row['${prod}_QTY'] = qty;
          row['${prod}_AMT'] = amt;
          colTotals['${prod}_QTY'] = colTotals['${prod}_QTY']! + qty;
          colTotals['${prod}_AMT'] = colTotals['${prod}_AMT']! + amt;
          totalProductsAmt += amt;
        }

        // Deposit
        double depQty = (entry['depositQty'] as double?) ?? 0;
        double depAmt = (entry['depositAmount'] as double?) ?? 0;
        row['DEPOSIT_QTY'] = depQty;
        row['DEPOSIT_AMNT'] = depAmt;
        colTotals['DEPOSIT_QTY'] = colTotals['DEPOSIT_QTY']! + depQty;
        colTotals['DEPOSIT_AMNT'] = colTotals['DEPOSIT_AMNT']! + depAmt;

        // Loss Charges
        double lossQty = (entry['lossChargesQty'] as double?) ?? 0;
        double lossAmt = (entry['lossChargesAmnt'] as double?) ?? 0;
        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmt;
        colTotals['LOSS_QTY'] = colTotals['LOSS_QTY']! + lossQty;
        colTotals['LOSS_AMNT'] = colTotals['LOSS_AMNT']! + lossAmt;

        // Total Sales
        double finalTotal = total5GallonAmt + totalCBAmt + depAmt + lossAmt + totalProductsAmt;
        row['TOTAL_SALES'] = finalTotal;
        colTotals['TOTAL_SALES'] = colTotals['TOTAL_SALES']! + finalTotal;

        finalRows.add(row);
      }

      List<String> sortedStaff = staffData.keys.toList()..sort();
      for (var staff in sortedStaff) {
        var sa = staffData[staff]!;
        Map<String, dynamic> row = {
          'name': sa['name'],
          'isBold': true,
          'total': sa['total'],
        };
        colTotals['total'] = colTotals['total']! + (sa['total'] as double);

        // 5 Gallon prices
        Map<String, double> prices = sa['prices'] as Map<String, double>;
        double total5GallonAmt = 0.0;
        for (var p in sortedPrices) {
          double qty = prices[p] ?? 0;
          double numPrice = double.tryParse(p) ?? 0.0;
          double amt = qty * numPrice;
          row['${p}_QTY'] = qty;
          row['${p}_AMT'] = amt;
          colTotals['${p}_QTY'] = colTotals['${p}_QTY']! + qty;
          colTotals['${p}_AMT'] = colTotals['${p}_AMT']! + amt;
          total5GallonAmt += amt;
        }

        // Coupons
        Map<String, Map<String, double>> coupons =
            (sa['coupons'] as Map<String, Map<String, double>>?) ?? {};
        for (var c in sortedCoupons) {
          double qty = coupons[c]?['QTY'] ?? 0;
          double amt = coupons[c]?['AMT'] ?? 0;
          row['${c}_QTY'] = qty;
          row['${c}_AMT'] = amt;
          colTotals['${c}_QTY'] = colTotals['${c}_QTY']! + qty;
          colTotals['${c}_AMT'] = colTotals['${c}_AMT']! + amt;
        }

        // Coupon Books
        Map<String, Map<String, double>> couponBooks =
            (sa['couponBooks'] as Map<String, Map<String, double>>?) ?? {};
        double totalCBAmt = 0.0;
        for (var cb in sortedCouponBookHeaders) {
          double qty = couponBooks[cb]?['QTY'] ?? 0;
          double amt = couponBooks[cb]?['AMT'] ?? 0;
          row['${cb}_QTY'] = qty;
          row['${cb}_AMT'] = amt;
          colTotals['${cb}_QTY'] = colTotals['${cb}_QTY']! + qty;
          colTotals['${cb}_AMT'] = colTotals['${cb}_AMT']! + amt;
          totalCBAmt += amt;
        }

        // FOC
        Map<String, double> focs = (sa['foc'] as Map<String, double>?) ?? {};
        for (var f in focHeaders) {
          double val = focs[f] ?? 0;
          row[f] = val;
          colTotals[f] = colTotals[f]! + val;
        }

        // Products
        Map<String, Map<String, double>> prods =
            (sa['products'] as Map<String, Map<String, double>>?) ?? {};
        double totalProductsAmt = 0.0;
        for (var prod in sortedProductHeaders) {
          double qty = prods[prod]?['QTY'] ?? 0;
          double amt = prods[prod]?['AMT'] ?? 0;
          row['${prod}_QTY'] = qty;
          row['${prod}_AMT'] = amt;
          colTotals['${prod}_QTY'] = colTotals['${prod}_QTY']! + qty;
          colTotals['${prod}_AMT'] = colTotals['${prod}_AMT']! + amt;
          totalProductsAmt += amt;
        }

        // Deposit
        double depQty = (sa['depositQty'] as double?) ?? 0;
        double depAmt = (sa['depositAmount'] as double?) ?? 0;
        row['DEPOSIT_QTY'] = depQty;
        row['DEPOSIT_AMNT'] = depAmt;
        colTotals['DEPOSIT_QTY'] = colTotals['DEPOSIT_QTY']! + depQty;
        colTotals['DEPOSIT_AMNT'] = colTotals['DEPOSIT_AMNT']! + depAmt;

        // Loss Charges
        double lossQty = (sa['lossChargesQty'] as double?) ?? 0;
        double lossAmt = (sa['lossChargesAmnt'] as double?) ?? 0;
        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmt;
        colTotals['LOSS_QTY'] = colTotals['LOSS_QTY']! + lossQty;
        colTotals['LOSS_AMNT'] = colTotals['LOSS_AMNT']! + lossAmt;

        // Total Sales
        double finalTotal = total5GallonAmt + totalCBAmt + depAmt + lossAmt + totalProductsAmt;
        row['TOTAL_SALES'] = finalTotal;
        colTotals['TOTAL_SALES'] = colTotals['TOTAL_SALES']! + finalTotal;

        finalRows.add(row);
      }

      return {
        'dateText': dateText,
        'priceHeaders': sortedPrices,
        'couponHeaders': sortedCoupons,
        'couponBookHeaders': sortedCouponBookHeaders,
        'focHeaders': focHeaders,
        'productHeaders': sortedProductHeaders,
        'dataRows': finalRows,
        'columnTotals': colTotals,
      };
    } catch (e) {
      print('Error preparing Head Cashier home details data: $e');
      return null;
    }
  }

  /// fetch corpurate customer list

  List<CorporateCustomerModel> corporatesCustomerModelList = [];
  List<CorporateCustomerModel> filteredCorporateCustomerList = [];
  bool corporatesCustomerLoader = false;
  bool isCorporateLoading = false;

  List<List<DocumentSnapshot>> corporatePages = [];
  DocumentSnapshot? corporateLastDocument;

  int corporateCurrentPageIndex = -1;
  int corporatePageSize = 20;
  int corporateDocCount = 0;
  String? currentCorporateRegionId;
  void corporateHeadRefresh() {
    corporatePageSize = 20;
    corporateCurrentPageIndex = -1;
    corporatePages.clear();
    corporateLastDocument = null;

    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    notifyListeners();
  }

  Future<void> fetchInitialCorporateCustomerHead({
    required DateTime startDate,
    required DateTime endDate,
    String? regionId,
  }) async {
    if (isCorporateLoading) return;

    isCorporateLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final savedRegionId = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : ((currentCorporateRegionId != null && currentCorporateRegionId!.isNotEmpty)
            ? currentCorporateRegionId!
            : (prefs.getString('staffRegionId') ?? ''));

    currentCorporateRegionId = savedRegionId;

    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day)
        .add(const Duration(days: 1));

    try {
      /// 🔢 COUNT QUERY
      Query countQuery = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
      if (savedRegionId.isNotEmpty && savedRegionId != 'All') {
        countQuery = countQuery.where('REGION_ID', isEqualTo: savedRegionId);
      }
      // .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
      // .where('ADDED_DATE', isLessThan: end);

      final countSnapshot =
          await countQuery.count().get(source: AggregateSource.server);

      corporateDocCount = countSnapshot.count ?? 0;

      /// 📄 DATA QUERY
      Query query = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
      if (savedRegionId.isNotEmpty && savedRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: savedRegionId);
      }
      // .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
      // .where('ADDED_DATE', isLessThan: end)
      query = query
          .orderBy('ADDED_DATE', descending: true)
          .limit(corporatePageSize);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages = [snapshot.docs];
        corporateCurrentPageIndex = 0;
        corporateLastDocument = snapshot.docs.last;

        await _processFetchedCorporateHeadData(snapshot.docs);
      } else {
        corporatePages.clear();
        corporateCurrentPageIndex = -1;
        corporateLastDocument = null;
        corporatesCustomerModelList.clear();
        filteredCorporateCustomerList.clear();
      }
    } catch (e) {
      print("❌ fetchInitialCorporateCustomerHead error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextCorporateCustomerHead({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextCorporateCustomerHead',
    );
    print("🔥 [HC Telemetry] fetchNextCorporateCustomerHead started");
    if (corporateLastDocument == null && corporatePages.isNotEmpty) {
      session.end();
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final effectiveRegionId = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : ((currentCorporateRegionId != null && currentCorporateRegionId!.isNotEmpty)
            ? currentCorporateRegionId!
            : (prefs.getString('staffRegionId') ?? ''));

    session.trackQuery('CUSTOMERS', 'regionId: $effectiveRegionId, APPROVED_CREDIT_CUSTOMER: YES');
    Query query = db
        .collection("CUSTOMERS")
        .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
    if (effectiveRegionId.isNotEmpty && effectiveRegionId != 'All') {
      query = query.where('REGION_ID', isEqualTo: effectiveRegionId);
    }
    query = query
        .orderBy('ADDED_DATE', descending: true)
        .limit(corporatePageSize);

    if (corporateLastDocument != null) {
      query = query.startAfterDocument(corporateLastDocument!);
    }

    try {
      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages.add(snapshot.docs);
        corporateLastDocument = snapshot.docs.last;

        if (corporateCurrentPageIndex == corporatePages.length - 1) {
          await _processFetchedCorporateHeadData(snapshot.docs);
        }
      }
      print("✅ [HC Telemetry] fetchNextCorporateCustomerHead completed: ${snapshot.docs.length} docs");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] fetchNextCorporateCustomerHead error: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchCorporateCustomerHeadAtPage(
    int pageIndex, {
    String? regionId,
    // DateTime startDate,
    // DateTime endDate,
  }) async {
    if (pageIndex < 0) return;

    isCorporateLoading = true;
    notifyListeners();

    final effectiveRegionId = (regionId != null && regionId.isNotEmpty)
        ? regionId
        : currentCorporateRegionId;

    try {
      if (pageIndex < corporatePages.length) {
        corporateCurrentPageIndex = pageIndex;
        await _processFetchedCorporateHeadData(corporatePages[pageIndex]);
      }

      for (int i = corporatePages.length; i <= pageIndex; i++) {
        await fetchNextCorporateCustomerHead(regionId: effectiveRegionId);
      }

      if (pageIndex < corporatePages.length) {
        corporateCurrentPageIndex = pageIndex;
        await _processFetchedCorporateHeadData(corporatePages[pageIndex]);
      }
    } catch (e) {
      print("❌ fetchCorporateCustomerHeadAtPage error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
    }
  }

  Future<void> _processFetchedCorporateHeadData(
      List<DocumentSnapshot> docs) async {
    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    /// 🆔 COLLECT CUSTOMER IDS
    List<String> customerIds = [];
    for (var element in docs) {
      final map = element.data() as Map<String, dynamic>;
      final id = map["CUSTOMER_ID"]?.toString() ?? '';
      if (id.isNotEmpty) customerIds.add(id);
    }

    /// 💰 FETCH BILL DATA
    final allBillsData = await fetchAmountDsrDate(customerIds);

    for (var element in docs) {
      final map = element.data() as Map<String, dynamic>;
      final customerId = map["CUSTOMER_ID"]?.toString() ?? '';

      final billsData = allBillsData[customerId] ??
          {
            'grandTotal': 0.0,
            'dsrBottles': 0,
            'lastServiceDate': null,
            'dueDate': 'No Due Date',
          };

      /// 🧴 FIVE GALLON BOTTLE (UNCHANGED)
      List<FiveGallonBottleModel> bottleList = [];
      if (map["FIVE_GALLON_BOTTLE"] is Map) {
        final item = map["FIVE_GALLON_BOTTLE"] as Map;
        bottleList.add(
          FiveGallonBottleModel(
            _toDouble(item["DEPOSIT_COUNT"]),
            _toDouble(item["DEPOSIT_PRICE"]),
            _toDouble(item["FACILITY_COUNT"]),
            _toDouble(item["FACILITY_PRICE"]),
            billsData['dsrBottles'].toDouble(),
            billsData['grandTotal'],
          ),
        );
      }

      DateTime timestamp = DateTime.now();
      if (map["timestamp"] != null && map["timestamp"] is Timestamp) {
        timestamp = (map["timestamp"] as Timestamp).toDate();
      } else {
        // print("Warning: 'timestamp' field is missing or invalid for document ${element.id}");
      }

      DateTime followUpDate = DateTime.now();
      if (map["FOLLOW_UP_DATE"] != null && map["FOLLOW_UP_DATE"] is Timestamp) {
        followUpDate = (map["FOLLOW_UP_DATE"] as Timestamp).toDate();
      } else {
        // print("Warning: 'FOLLOW_UP_DATE' field is missing or invalid for document ${element.id}");
      }

      // double totalAmount = 0.0;
      // if (map["TOTAL_AMOUNT"] != null) {
      //   totalAmount = double.parse(map["TOTAL_AMOUNT"].toString());
      // }

      DateTime? paymentUpdatedDate;
      if (map["PAYMENT_UPDATED_DATE"] != null &&
          map["PAYMENT_UPDATED_DATE"] is Timestamp) {
        paymentUpdatedDate =
            (map["PAYMENT_UPDATED_DATE"] as Timestamp).toDate();
      } else {
        // print("Warning: 'PAYMENT_UPDATED_DATE' field is missing or invalid for document ${element.id}");
      }

      DateTime? lastServiceDate;
      if (map["LAST_SERVICE_DATE"] != null &&
          map["LAST_SERVICE_DATE"] is Timestamp) {
        lastServiceDate = (map["LAST_SERVICE_DATE"] as Timestamp).toDate();
      }

      double safeParseDouble(dynamic value) {
        if (value == null) return 0.0;
        if (value is double) return value;
        if (value is int) return value.toDouble();
        if (value is String) return double.tryParse(value) ?? 0.0;
        return 0.0;
      }

      int safeParseInt(dynamic value) {
        if (value == null) return 0;
        if (value is int) return value;
        if (value is double) return value.toInt();
        if (value is String) return int.tryParse(value) ?? 0;
        return 0;
      }

      double totalAmount = 0.0;
      if (bottleList.isNotEmpty) {
        totalAmount = bottleList[0].totalPrice;
      } else {
        totalAmount = billsData['grandTotal'];
      }

      /// 🧱 MODEL (ORDER UNCHANGED)
      corporatesCustomerModelList.add(
        CorporateCustomerModel(
          element.id,
          map["EMAIL_ID"]?.toString() ?? '',
          map["ADDED_BY_ID"]?.toString() ?? '',
          map["ADDED_BY_NAME"]?.toString() ?? '',
          map["ADDED_BY_PHONE"]?.toString() ?? '',
          map["ADDED_BY_DATE"]?.toString() ?? '',
          map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
          map["DESIGNATION"]?.toString() ?? '',
          map["AUTHORITY_NAME"]?.toString() ?? '',
          map["CUSTOMER_STATUS"]?.toString() ?? '',
          map["CUSTOMER_NAME"]?.toString() ?? '',
          map["CUSTOMER_PHONE"]?.toString() ?? '',
          map["CUSTOMER_CATEGORY"]?.toString() ?? '',
          map["DSR_BOTTLES"]?.toString() ?? '',
          map["BUILDING_NAME"]?.toString() ?? '',
          map["BUILDING_NUMBER"]?.toString() ?? '',
          timestamp,
          bottleList,
          map["EMAIL_ID"]?.toString() ?? '',
          map["CUSTOMER_BACHELOR"]?.toString() ?? '',
          map["CUSTOMER_EXISTING_CUSTOMER"]?.toString() ?? '',
          map["WHATSAPP_NUMBER"]?.toString() ?? '',
          map["REGION"]?.toString() ?? '',
          map["REGION_ID"]?.toString() ?? '',
          map["ROUTE_NUMBER"]?.toString() ?? '',
          map["STREET_NAME"]?.toString() ?? '',
          map["MAIN_ROAD"]?.toString() ?? '',
          map["LAND_MARK"]?.toString() ?? '',
          map["FLOOR"]?.toString() ?? '',
          map["ROOM_NUMBER"]?.toString() ?? '',
          map["DND_STATUS"]?.toString() ?? '',
          map["REMARKS"]?.toString() ?? '',
          map["DELIVERY_DAY"]?.toString() ?? '',
          map["LOCATION"]?.toString() ?? '',
          safeParseDouble(map["CUSTOMER_PRICE"]),
          billsData['grandTotal'],
          safeParseDouble(map["CURRENT_WEEKLY_CONSUMPTION"]),
          safeParseDouble(map["CURRENT_PRIZE"]),
          safeParseDouble(map["LATITUDE"]),
          safeParseDouble(map["LONGITUDE"]),
          map["BUILDING_LOCATION"]?.toString() ?? '',
          map["CURRENT_SUPPLIER"]?.toString() ?? '',
          followUpDate,
          totalAmount,
          map["CUSTOMER_ID"]?.toString() ?? '',
          map["PAYMENT_STATUS"]?.toString() ?? '',
          paymentUpdatedDate,
          map["PAYMENT_MODE"]?.toString() ?? '',
          billsData['grandTotal'],
          billsData['dsrBottles'],
          billsData['lastServiceDate'],
          billsData['dueDate'],
          map["REGION_ID"]?.toString() ?? '',
          map["PO_NUMBER"]?.toString() ?? '',
          map["PAYMENT_TERM"]?.toString() ?? '',
        ),
      );
    }

    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);

    notifyListeners();
  }

  /// =========================
  /// 🔧 HELPERS
  /// =========================
  double _toDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  ///dont remove
  // void fetchCorporateCustomerHead(DateTime startDate, DateTime endDate) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? savedRegionId = prefs.getString('staffRegionId');
  //   print("Saved Region ID: $savedRegionId");
  //   DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
  //   DateTime end = DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));
  //
  //   print("Querying from $start to $end");
  //
  //   try {
  //     corporatesCustomerModelList.clear();
  //     filteredCorporateCustomerList.clear();
  //     corporatesCustomerLoader = true;
  //     notifyListeners();
  //     //
  //     // final snapshot = await db
  //     //     .collection("ENQUIRIES")
  //     //     .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
  //     //     .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES")
  //     //     .where('REGION_ID', isEqualTo: savedRegionId)
  //     // // .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
  //     // // .where('ADDED_BY_DATE', isLessThan:  end)
  //     //     .orderBy('HEAD_CASHIER_APPROVAL_DATE', descending: true)
  //     //     .get();
  //     final snapshot = await db
  //         .collection("CUSTOMERS")
  //         // .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
  //         .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES")
  //         .where('REGION_ID', isEqualTo: savedRegionId)
  //     // .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
  //     // .where('ADDED_BY_DATE', isLessThan:  end)
  //         .orderBy('ADDED_DATE', descending: true)
  //         .get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       List<String> customerIds = [];
  //       for (var element in snapshot.docs) {
  //         Map<String, dynamic> map = element.data() as Map<String, dynamic>;
  //         String customerId = map["CUSTOMER_ID"]?.toString() ?? '';
  //         if (customerId.isNotEmpty) {
  //           customerIds.add(customerId);
  //         }
  //       }
  //       Map<String, Map<String, dynamic>> allBillsData = await fetchAmountDsrDate(customerIds);
  //       for (var element in snapshot.docs) {
  //         Map<String, dynamic> map = element.data();
  //         String customerId = map["CUSTOMER_ID"]?.toString() ?? '';
  //
  //         Map<String, dynamic> billsData = allBillsData[customerId] ?? {
  //           'grandTotal': 0.0,
  //           'dsrBottles': 0,
  //           'lastServiceDate': null,
  //           'dueDate': 'No Due Date',
  //         };
  //
  //         List<FiveGallonBottleModel> bottleList = [];
  //         if (map["FIVE_GALLON_BOTTLE"] is Map) {
  //           var item = map["FIVE_GALLON_BOTTLE"] as Map;
  //
  //           double parseToDouble(dynamic value) {
  //             if (value == null) return 0.0;
  //             if (value is double) return value;
  //             if (value is int) return value.toDouble();
  //             if (value is String) return double.tryParse(value) ?? 0.0;
  //             return 0.0;
  //           }
  //
  //           bottleList.add(
  //             FiveGallonBottleModel(
  //               parseToDouble(item["DEPOSIT_COUNT"]),
  //               parseToDouble(item["DEPOSIT_PRICE"]),
  //               parseToDouble(item["FACILITY_COUNT"]),
  //               parseToDouble(item["FACILITY_PRICE"]),
  //               billsData['dsrBottles'].toDouble(),
  //               billsData['grandTotal'],
  //             ),
  //           );
  //         }
  //
  //         DateTime timestamp = DateTime.now();
  //         if (map["timestamp"] != null && map["timestamp"] is Timestamp) {
  //           timestamp = (map["timestamp"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'timestamp' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         DateTime followUpDate = DateTime.now();
  //         if (map["FOLLOW_UP_DATE"] != null && map["FOLLOW_UP_DATE"] is Timestamp) {
  //           followUpDate = (map["FOLLOW_UP_DATE"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'FOLLOW_UP_DATE' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         // double totalAmount = 0.0;
  //         // if (map["TOTAL_AMOUNT"] != null) {
  //         //   totalAmount = double.parse(map["TOTAL_AMOUNT"].toString());
  //         // }
  //
  //         DateTime? paymentUpdatedDate;
  //         if (map["PAYMENT_UPDATED_DATE"] != null && map["PAYMENT_UPDATED_DATE"] is Timestamp) {
  //           paymentUpdatedDate = (map["PAYMENT_UPDATED_DATE"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'PAYMENT_UPDATED_DATE' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         DateTime? lastServiceDate;
  //         if (map["LAST_SERVICE_DATE"] != null && map["LAST_SERVICE_DATE"] is Timestamp) {
  //           lastServiceDate = (map["LAST_SERVICE_DATE"] as Timestamp).toDate();
  //         }
  //
  //         double safeParseDouble(dynamic value) {
  //           if (value == null) return 0.0;
  //           if (value is double) return value;
  //           if (value is int) return value.toDouble();
  //           if (value is String) return double.tryParse(value) ?? 0.0;
  //           return 0.0;
  //         }
  //
  //         int safeParseInt(dynamic value) {
  //           if (value == null) return 0;
  //           if (value is int) return value;
  //           if (value is double) return value.toInt();
  //           if (value is String) return int.tryParse(value) ?? 0;
  //           return 0;
  //         }
  //
  //         double totalAmount = 0.0;
  //         if (bottleList.isNotEmpty) {
  //           totalAmount = bottleList[0].totalPrice;
  //         } else {
  //           totalAmount = billsData['grandTotal'];
  //         }
  //
  //         corporatesCustomerModelList.add(
  //           CorporateCustomerModel(
  //             element.id,
  //             map["EMAIL_ID"]?.toString() ?? '',
  //             map["ADDED_BY_ID"]?.toString() ?? '',
  //             map["ADDED_BY_NAME"]?.toString() ?? '',
  //             map["ADDED_BY_PHONE"]?.toString() ?? '',
  //             map["ADDED_BY_DATE"]?.toString() ?? '',
  //             map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
  //             map["DESIGNATION"]?.toString() ?? '',
  //             map["AUTHORITY_NAME"]?.toString() ?? '',
  //             map["CUSTOMER_STATUS"]?.toString() ?? '',
  //             map["CUSTOMER_NAME"]?.toString() ?? '',
  //             map["CUSTOMER_PHONE"]?.toString() ?? '',
  //             map["CUSTOMER_CATEGORY"]?.toString() ?? '',
  //             map["DSR_BOTTLES"]?.toString() ?? '',
  //             map["BUILDING_NAME"]?.toString() ?? '',
  //             map["BUILDING_NUMBER"]?.toString() ?? '',
  //             timestamp,
  //             bottleList,
  //             map["EMAIL_ID"]?.toString() ?? '',
  //             map["CUSTOMER_BACHELOR"]?.toString() ?? '',
  //             map["CUSTOMER_EXISTING_CUSTOMER"]?.toString() ?? '',
  //             map["WHATSAPP_NUMBER"]?.toString() ?? '',
  //             map["REGION"]?.toString() ?? '',
  //             map["REGION_ID"]?.toString() ?? '',
  //             map["ROUTE_NUMBER"]?.toString() ?? '',
  //             map["STREET_NAME"]?.toString() ?? '',
  //             map["MAIN_ROAD"]?.toString() ?? '',
  //             map["LAND_MARK"]?.toString() ?? '',
  //             map["FLOOR"]?.toString() ?? '',
  //             map["ROOM_NUMBER"]?.toString() ?? '',
  //             map["DND_STATUS"]?.toString() ?? '',
  //             map["REMARKS"]?.toString() ?? '',
  //             map["DELIVERY_DAY"]?.toString() ?? '',
  //             map["LOCATION"]?.toString() ?? '',
  //             safeParseDouble(map["CUSTOMER_PRICE"]),
  //             billsData['grandTotal'],
  //             safeParseDouble(map["CURRENT_WEEKLY_CONSUMPTION"]),
  //             safeParseDouble(map["CURRENT_PRIZE"]),
  //             safeParseDouble(map["LATITUDE"]),
  //             safeParseDouble(map["LONGITUDE"]),
  //             map["BUILDING_LOCATION"]?.toString() ?? '',
  //             map["CURRENT_SUPPLIER"]?.toString() ?? '',
  //             followUpDate,
  //             totalAmount,
  //             map["CUSTOMER_ID"]?.toString() ?? '',
  //             map["PAYMENT_STATUS"]?.toString() ?? '',
  //             paymentUpdatedDate,
  //             map["PAYMENT_MODE"]?.toString() ?? '',
  //             billsData['grandTotal'],
  //             billsData['dsrBottles'],
  //             billsData['lastServiceDate'],
  //             billsData['dueDate'],
  //             map["REGION_ID"]?.toString() ?? '',
  //             map["PO_NUMBER"]?.toString() ?? '',
  //             map["PAYMENT_TERM"]?.toString() ?? '',
  //           ),
  //         );
  //       }
  //       filteredCorporateCustomerList = corporatesCustomerModelList;
  //       notifyListeners();
  //     } else {
  //       print("No corporate customers found in this date range.");
  //     }
  //   } catch (e) {
  //     print("Error fetching data: $e");
  //   }
  //   corporatesCustomerLoader = false;
  //   notifyListeners();
  // }\
  ///
  void corporateBmRefresh() {
    corporatePageSize = 20;
    corporateCurrentPageIndex = -1;
    corporatePages.clear();
    corporateLastDocument = null;

    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    notifyListeners();
  }

  Future<void> fetchInitialCorporateCustomerBm(
    DateTime startDate,
    DateTime endDate,
    String savedRegionId,
  ) async {
    if (isCorporateLoading) return;

    isCorporateLoading = true;
    notifyListeners();

    currentCorporateRegionId = savedRegionId;

    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day)
        .add(const Duration(days: 1));

    try {
      /// 🔢 COUNT
      Query countQuery = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
      if (savedRegionId.isNotEmpty && savedRegionId != 'All') {
        countQuery = countQuery.where('REGION_ID', isEqualTo: savedRegionId);
      }
      // .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
      // .where('ADDED_DATE', isLessThan: end);

      final countSnapshot =
          await countQuery.count().get(source: AggregateSource.server);

      corporateDocCount = countSnapshot.count ?? 0;

      /// 📄 DATA
      Query query = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
      if (savedRegionId.isNotEmpty && savedRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: savedRegionId);
      }
      // .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
      // .where('ADDED_DATE', isLessThan: end)
      query = query
          .orderBy('ADDED_DATE', descending: true)
          .limit(corporatePageSize);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages = [snapshot.docs];
        corporateCurrentPageIndex = 0;
        corporateLastDocument = snapshot.docs.last;

        await _processFetchedCorporateBmData(snapshot.docs);
      } else {
        corporatePages.clear();
        corporateCurrentPageIndex = -1;
        corporateLastDocument = null;
        corporatesCustomerModelList.clear();
        filteredCorporateCustomerList.clear();
      }
    } catch (e) {
      print("❌ fetchInitialCorporateCustomerBm error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextCorporateCustomerBm(dynamic savedRegionId) async {
    if (corporateLastDocument == null && corporatePages.isNotEmpty) return;
    final regionStr = (savedRegionId != null && savedRegionId.toString().isNotEmpty)
        ? savedRegionId.toString()
        : (currentCorporateRegionId ?? '');
    Query query = db
        .collection("CUSTOMERS")
        .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");
    if (regionStr.isNotEmpty && regionStr != 'All') {
      query = query.where('REGION_ID', isEqualTo: regionStr);
    }
    query = query
        .orderBy('ADDED_DATE', descending: true)
        .limit(corporatePageSize);

    if (corporateLastDocument != null) {
      query = query.startAfterDocument(corporateLastDocument!);
    }

    try {
      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages.add(snapshot.docs);
        corporateLastDocument = snapshot.docs.last;

        if (corporateCurrentPageIndex == corporatePages.length - 1) {
          await _processFetchedCorporateBmData(snapshot.docs);
        }
      }
    } catch (e) {
      print("❌ fetchNextCorporateCustomerBm error: $e");
    }
  }

  Future<void> fetchCorporateCustomerBmAtPage(
      int pageIndex, String savedRegionId) async {
    if (pageIndex < 0) return;

    isCorporateLoading = true;
    notifyListeners();

    final regionStr = savedRegionId.isNotEmpty ? savedRegionId : (currentCorporateRegionId ?? '');

    try {
      if (pageIndex < corporatePages.length) {
        corporateCurrentPageIndex = pageIndex;
        await _processFetchedCorporateBmData(corporatePages[pageIndex]);
      }

      for (int i = corporatePages.length; i <= pageIndex; i++) {
        await fetchNextCorporateCustomerBm(regionStr);
      }

      if (pageIndex < corporatePages.length) {
        corporateCurrentPageIndex = pageIndex;
        await _processFetchedCorporateBmData(corporatePages[pageIndex]);
      }
    } catch (e) {
      print("❌ fetchCorporateCustomerBmAtPage error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
    }
  }

  Future<void> _processFetchedCorporateBmData(
      List<DocumentSnapshot> docs) async {
    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    /// 🆔 CUSTOMER IDS
    List<String> customerIds = [];
    for (var e in docs) {
      final map = e.data() as Map<String, dynamic>;
      final id = map["CUSTOMER_ID"]?.toString() ?? '';
      if (id.isNotEmpty) customerIds.add(id);
    }

    final allBillsData = await fetchAmountDsrDate(customerIds);

    for (var element in docs) {
      final map = element.data() as Map<String, dynamic>;
      final customerId = map["CUSTOMER_ID"]?.toString() ?? '';

      final billsData = allBillsData[customerId] ??
          {
            'grandTotal': 0.0,
            'dsrBottles': 0,
            'lastServiceDate': null,
            'dueDate': 'No Due Date',
          };

      /// 🧴 FIVE GALLON BOTTLE (UNCHANGED)
      List<FiveGallonBottleModel> bottleList = [];
      if (map["FIVE_GALLON_BOTTLE"] is Map) {
        final item = map["FIVE_GALLON_BOTTLE"] as Map;
        bottleList.add(
          FiveGallonBottleModel(
            _toDouble(item["DEPOSIT_COUNT"]),
            _toDouble(item["DEPOSIT_PRICE"]),
            _toDouble(item["FACILITY_COUNT"]),
            _toDouble(item["FACILITY_PRICE"]),
            billsData['dsrBottles'].toDouble(),
            billsData['grandTotal'],
          ),
        );
      }

      DateTime timestamp = DateTime.now();
      if (map["timestamp"] is Timestamp) {
        timestamp = (map["timestamp"] as Timestamp).toDate();
      }

      DateTime followUpDate = DateTime.now();
      if (map["FOLLOW_UP_DATE"] is Timestamp) {
        followUpDate = (map["FOLLOW_UP_DATE"] as Timestamp).toDate();
      }

      DateTime? paymentUpdatedDate;
      if (map["PAYMENT_UPDATED_DATE"] is Timestamp) {
        paymentUpdatedDate =
            (map["PAYMENT_UPDATED_DATE"] as Timestamp).toDate();
      }

      DateTime? lastServiceDate;
      if (map["LAST_SERVICE_DATE"] is Timestamp) {
        lastServiceDate = (map["LAST_SERVICE_DATE"] as Timestamp).toDate();
      }

      double totalAmount = bottleList.isNotEmpty
          ? bottleList[0].totalPrice
          : billsData['grandTotal'];

      /// 🧱 MODEL (ORDER UNCHANGED)
      corporatesCustomerModelList.add(
        CorporateCustomerModel(
          element.id,
          map["EMAIL_ID"]?.toString() ?? '',
          map["ADDED_BY_ID"]?.toString() ?? '',
          map["ADDED_BY_NAME"]?.toString() ?? '',
          map["ADDED_BY_PHONE"]?.toString() ?? '',
          map["ADDED_BY_DATE"]?.toString() ?? '',
          map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
          map["DESIGNATION"]?.toString() ?? '',
          map["AUTHORITY_NAME"]?.toString() ?? '',
          map["CUSTOMER_STATUS"]?.toString() ?? '',
          map["CUSTOMER_NAME"]?.toString() ?? '',
          map["CUSTOMER_PHONE"]?.toString() ?? '',
          map["CUSTOMER_CATEGORY"]?.toString() ?? '',
          map["DSR_BOTTLES"]?.toString() ?? '',
          map["BUILDING_NAME"]?.toString() ?? '',
          map["BUILDING_NUMBER"]?.toString() ?? '',
          timestamp,
          bottleList,
          map["EMAIL_ID"]?.toString() ?? '',
          map["CUSTOMER_BACHELOR"]?.toString() ?? '',
          map["CUSTOMER_EXISTING_CUSTOMER"]?.toString() ?? '',
          map["WHATSAPP_NUMBER"]?.toString() ?? '',
          map["REGION"]?.toString() ?? '',
          map["REGION_ID"]?.toString() ?? '',
          map["ROUTE_NUMBER"]?.toString() ?? '',
          map["STREET_NAME"]?.toString() ?? '',
          map["MAIN_ROAD"]?.toString() ?? '',
          map["LAND_MARK"]?.toString() ?? '',
          map["FLOOR"]?.toString() ?? '',
          map["ROOM_NUMBER"]?.toString() ?? '',
          map["DND_STATUS"]?.toString() ?? '',
          map["REMARKS"]?.toString() ?? '',
          map["DELIVERY_DAY"]?.toString() ?? '',
          map["LOCATION"]?.toString() ?? '',
          _toDouble(map["CUSTOMER_PRICE"]),
          billsData['grandTotal'],
          _toDouble(map["CURRENT_WEEKLY_CONSUMPTION"]),
          _toDouble(map["CURRENT_PRIZE"]),
          _toDouble(map["LATITUDE"]),
          _toDouble(map["LONGITUDE"]),
          map["BUILDING_LOCATION"]?.toString() ?? '',
          map["CURRENT_SUPPLIER"]?.toString() ?? '',
          followUpDate,
          totalAmount,
          customerId,
          map["PAYMENT_STATUS"]?.toString() ?? '',
          paymentUpdatedDate,
          map["PAYMENT_MODE"]?.toString() ?? '',
          billsData['grandTotal'],
          billsData['dsrBottles'],
          billsData['lastServiceDate'],
          billsData['dueDate'],
          map["REGION_ID"]?.toString() ?? '',
          map["PO_NUMBER"]?.toString() ?? '',
          map["PAYMENT_TERM"]?.toString() ?? '',
        ),
      );
    }

    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);

    notifyListeners();
  }

  // void fetchCorporateCustomerBm(DateTime startDate, DateTime endDate,String regionId) async {
  //   print("regionid............"+regionId);
  //   DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
  //   DateTime end = DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));
  //
  //   print("Querying from $start to $end");
  //
  //   try {
  //     corporatesCustomerModelList.clear();
  //     filteredCorporateCustomerList.clear();
  //     corporatesCustomerLoader = true;
  //     notifyListeners();
  //
  //     final snapshot = await db
  //         // .collection("ENQUIRIES")
  //         .collection("CUSTOMERS")
  //         // .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
  //         .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES")
  //         .where('REGION_ID', isEqualTo: regionId)
  //     // .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
  //     // .where('ADDED_BY_DATE', isLessThan:  end)
  //     //     .orderBy('HEAD_CASHIER_APPROVAL_DATE', descending: true)
  //         .get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       List<String> customerIds = [];
  //       for (var element in snapshot.docs) {
  //         Map<String, dynamic> map = element.data() as Map<String, dynamic>;
  //         String customerId = map["CUSTOMER_ID"]?.toString() ?? '';
  //         if (customerId.isNotEmpty) {
  //           customerIds.add(customerId);
  //         }
  //       }
  //       Map<String, Map<String, dynamic>> allBillsData = await fetchAmountDsrDate(customerIds);
  //       for (var element in snapshot.docs) {
  //         Map<String, dynamic> map = element.data();
  //         String customerId = map["CUSTOMER_ID"]?.toString() ?? '';
  //
  //         Map<String, dynamic> billsData = allBillsData[customerId] ?? {
  //           'grandTotal': 0.0,
  //           'dsrBottles': 0,
  //           'lastServiceDate': null,
  //           'dueDate': 'No Due Date',
  //         };
  //
  //         List<FiveGallonBottleModel> bottleList = [];
  //         if (map["FIVE_GALLON_BOTTLE"] is Map) {
  //           var item = map["FIVE_GALLON_BOTTLE"] as Map;
  //
  //           double parseToDouble(dynamic value) {
  //             if (value == null) return 0.0;
  //             if (value is double) return value;
  //             if (value is int) return value.toDouble();
  //             if (value is String) return double.tryParse(value) ?? 0.0;
  //             return 0.0;
  //           }
  //
  //           bottleList.add(
  //             FiveGallonBottleModel(
  //               parseToDouble(item["DEPOSIT_COUNT"]),
  //               parseToDouble(item["DEPOSIT_PRICE"]),
  //               parseToDouble(item["FACILITY_COUNT"]),
  //               parseToDouble(item["FACILITY_PRICE"]),
  //               billsData['dsrBottles'].toDouble(),
  //               billsData['grandTotal'],
  //             ),
  //           );
  //         }
  //
  //         DateTime timestamp = DateTime.now();
  //         if (map["timestamp"] != null && map["timestamp"] is Timestamp) {
  //           timestamp = (map["timestamp"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'timestamp' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         DateTime followUpDate = DateTime.now();
  //         if (map["FOLLOW_UP_DATE"] != null && map["FOLLOW_UP_DATE"] is Timestamp) {
  //           followUpDate = (map["FOLLOW_UP_DATE"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'FOLLOW_UP_DATE' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         // double totalAmount = 0.0;
  //         // if (map["TOTAL_AMOUNT"] != null) {
  //         //   totalAmount = double.parse(map["TOTAL_AMOUNT"].toString());
  //         // }
  //
  //         DateTime? paymentUpdatedDate;
  //         if (map["PAYMENT_UPDATED_DATE"] != null && map["PAYMENT_UPDATED_DATE"] is Timestamp) {
  //           paymentUpdatedDate = (map["PAYMENT_UPDATED_DATE"] as Timestamp).toDate();
  //         } else {
  //           // print("Warning: 'PAYMENT_UPDATED_DATE' field is missing or invalid for document ${element.id}");
  //         }
  //
  //         DateTime? lastServiceDate;
  //         if (map["LAST_SERVICE_DATE"] != null && map["LAST_SERVICE_DATE"] is Timestamp) {
  //           lastServiceDate = (map["LAST_SERVICE_DATE"] as Timestamp).toDate();
  //         }
  //
  //         double safeParseDouble(dynamic value) {
  //           if (value == null) return 0.0;
  //           if (value is double) return value;
  //           if (value is int) return value.toDouble();
  //           if (value is String) return double.tryParse(value) ?? 0.0;
  //           return 0.0;
  //         }
  //
  //         int safeParseInt(dynamic value) {
  //           if (value == null) return 0;
  //           if (value is int) return value;
  //           if (value is double) return value.toInt();
  //           if (value is String) return int.tryParse(value) ?? 0;
  //           return 0;
  //         }
  //
  //         double totalAmount = 0.0;
  //         if (bottleList.isNotEmpty) {
  //           totalAmount = bottleList[0].totalPrice;
  //         } else {
  //           totalAmount = billsData['grandTotal'];
  //         }
  //
  //         corporatesCustomerModelList.add(
  //           CorporateCustomerModel(
  //             element.id,
  //             map["EMAIL_ID"]?.toString() ?? '',
  //             map["ADDED_BY_ID"]?.toString() ?? '',
  //             map["ADDED_BY_NAME"]?.toString() ?? '',
  //             map["ADDED_BY_PHONE"]?.toString() ?? '',
  //             map["ADDED_BY_DATE"]?.toString() ?? '',
  //             map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
  //             map["DESIGNATION"]?.toString() ?? '',
  //             map["AUTHORITY_NAME"]?.toString() ?? '',
  //             map["CUSTOMER_STATUS"]?.toString() ?? '',
  //             map["CUSTOMER_NAME"]?.toString() ?? '',
  //             map["CUSTOMER_PHONE"]?.toString() ?? '',
  //             map["CUSTOMER_CATEGORY"]?.toString() ?? '',
  //             map["DSR_BOTTLES"]?.toString() ?? '',
  //             map["BUILDING_NAME"]?.toString() ?? '',
  //             map["BUILDING_NUMBER"]?.toString() ?? '',
  //             timestamp,
  //             bottleList,
  //             map["EMAIL_ID"]?.toString() ?? '',
  //             map["CUSTOMER_BACHELOR"]?.toString() ?? '',
  //             map["CUSTOMER_EXISTING_CUSTOMER"]?.toString() ?? '',
  //             map["WHATSAPP_NUMBER"]?.toString() ?? '',
  //             map["REGION"]?.toString() ?? '',
  //             map["REGION_ID"]?.toString() ?? '',
  //             map["ROUTE_NUMBER"]?.toString() ?? '',
  //             map["STREET_NAME"]?.toString() ?? '',
  //             map["MAIN_ROAD"]?.toString() ?? '',
  //             map["LAND_MARK"]?.toString() ?? '',
  //             map["FLOOR"]?.toString() ?? '',
  //             map["ROOM_NUMBER"]?.toString() ?? '',
  //             map["DND_STATUS"]?.toString() ?? '',
  //             map["REMARKS"]?.toString() ?? '',
  //             map["DELIVERY_DAY"]?.toString() ?? '',
  //             map["LOCATION"]?.toString() ?? '',
  //             safeParseDouble(map["CUSTOMER_PRICE"]),
  //             billsData['grandTotal'],
  //             safeParseDouble(map["CURRENT_WEEKLY_CONSUMPTION"]),
  //             safeParseDouble(map["CURRENT_PRIZE"]),
  //             safeParseDouble(map["LATITUDE"]),
  //             safeParseDouble(map["LONGITUDE"]),
  //             map["BUILDING_LOCATION"]?.toString() ?? '',
  //             map["CURRENT_SUPPLIER"]?.toString() ?? '',
  //             followUpDate,
  //             totalAmount,
  //             map["CUSTOMER_ID"]?.toString() ?? '',
  //             map["PAYMENT_STATUS"]?.toString() ?? '',
  //             paymentUpdatedDate,
  //             map["PAYMENT_MODE"]?.toString() ?? '',
  //             billsData['grandTotal'],
  //             billsData['dsrBottles'],
  //             billsData['lastServiceDate'],
  //             billsData['dueDate'],
  //             map["REGION_ID"]?.toString() ?? '',
  //             map["PO_NUMBER"]?.toString() ?? '',
  //             map["PAYMENT_TERM"]?.toString() ?? '',
  //
  //           ),
  //         );
  //       }
  //       filteredCorporateCustomerList = corporatesCustomerModelList;
  //       notifyListeners();
  //     } else {
  //       print("No corporate customers found in this date range.");
  //     }
  //   } catch (e) {
  //     print("Error fetching data: $e");
  //   }
  //   corporatesCustomerLoader = false;
  //   notifyListeners();
  // }
  TextEditingController corporateSearchController = TextEditingController();
  void filterCorporateCustomers(String query) {
    if (query.isEmpty) {
      filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    } else {
      final search = query.toLowerCase();

      filteredCorporateCustomerList =
          corporatesCustomerModelList.where((customer) {
        final name = customer.customerName.toLowerCase();
        final phone = customer.customerPhone.toString().toLowerCase();
        return name.contains(search) || phone.contains(search);
      }).toList();
    }
    notifyListeners();
  }

  void clearCorporateSearch() {
    corporateSearchController.clear();
    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    notifyListeners();
  }

  /// fetch payment History ........

  List<PaymentHistoryModel> paymentHistoryList = [];
  bool isLoadingPaymentHistory = false;
  Future<void> fetchPaymentHistory(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPaymentHistory',
    );
    print("🔥 [HC Telemetry] fetchPaymentHistory started (customerId=$customerId)");
    try {
      isLoadingPaymentHistory = true;
      notifyListeners();

      session.trackQuery('BILLS', 'customerId: $customerId, orderBy: PAYMENT_UPDATED_DATE');
      QuerySnapshot paymentsQuery = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .orderBy('PAYMENT_UPDATED_DATE', descending: true)
          .get();

      paymentHistoryList.clear();

      for (QueryDocumentSnapshot doc in paymentsQuery.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        PaymentHistoryModel payment = PaymentHistoryModel.fromFirestore(data);
        paymentHistoryList.add(payment);
      }

      print("✅ [HC Telemetry] fetchPaymentHistory completed: ${paymentHistoryList.length} records");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching payment history: $e");
    } finally {
      isLoadingPaymentHistory = false;
      notifyListeners();
      session.end();
    }
  }

  Future<String> calculateDueDateForCustomer(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateDueDateForCustomer',
    );
    print("🔥 [HC Telemetry] calculateDueDateForCustomer started (customerId=$customerId)");
    try {
      session.trackQuery('BILLS', 'customerId: $customerId');
      QuerySnapshot billsSnapshot = await db
          .collection("BILLS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();

      if (billsSnapshot.docs.isNotEmpty) {
        Map<String, dynamic> latestBill =
            billsSnapshot.docs.first.data() as Map<String, dynamic>;
        if (latestBill["LAST_SERVICE_DATE"] != null &&
            latestBill["LAST_SERVICE_DATE"] is Timestamp) {
          DateTime latestServiceDate =
              (latestBill["LAST_SERVICE_DATE"] as Timestamp).toDate();

          DateTime calculatedDueDate =
              latestServiceDate.add(Duration(days: 28));

          final resultStr = DateFormat('dd/MM/yy').format(calculatedDueDate);
          print("✅ [HC Telemetry] calculateDueDateForCustomer completed: $resultStr");
          return resultStr;
        }
      }

      print("✅ [HC Telemetry] calculateDueDateForCustomer completed: No Due Date");
      return 'No Due Date';
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error calculating due date for customer $customerId: $e");
      return 'No Due Date';
    } finally {
      session.end();
    }
  }

  Future<Map<String, Map<String, dynamic>>> fetchAmountDsrDate(
      List<String> customerIds) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAmountDsrDate',
    );
    print("🔥 [HC Telemetry] fetchAmountDsrDate started (${customerIds.length} customerIds)");
    try {
      Map<String, Map<String, dynamic>> result = {};

      if (customerIds.isEmpty) {
        session.end();
        return result;
      }
      const int batchSize = 10;

      for (int i = 0; i < customerIds.length; i += batchSize) {
        List<String> batch = customerIds.skip(i).take(batchSize).toList();

        session.trackQuery('BILLS', 'whereIn batch size: ${batch.length}');
        QuerySnapshot billsSnapshot = await db
            .collection("BILLS")
            .where('CUSTOMER_ID', whereIn: batch)
            .get();

        Map<String, List<QueryDocumentSnapshot>> customerBillsMap = {};
        for (var doc in billsSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String customerId = data['CUSTOMER_ID']?.toString() ?? '';

          if (!customerBillsMap.containsKey(customerId)) {
            customerBillsMap[customerId] = [];
          }
          customerBillsMap[customerId]!.add(doc);
        }

        for (String customerId in batch) {
          List<QueryDocumentSnapshot> customerBills =
              customerBillsMap[customerId] ?? [];

          double totalGrandTotal = 0.0;
          double totalPaidAmount = 0.0;
          int totalDsrBottles = 0;
          DateTime? latestServiceDate;
          String dueDate = '';

          if (customerBills.isNotEmpty) {
            Map<String, dynamic> latestBill =
                customerBills.first.data() as Map<String, dynamic>;
            if (latestBill["LAST_SERVICE_DATE"] != null &&
                latestBill["LAST_SERVICE_DATE"] is Timestamp) {
              latestServiceDate =
                  (latestBill["LAST_SERVICE_DATE"] as Timestamp).toDate();
              DateTime calculatedDueDate =
                  latestServiceDate!.add(Duration(days: 28));
              dueDate = DateFormat('dd/MM/yy').format(calculatedDueDate);
            }

            for (QueryDocumentSnapshot doc in customerBills) {
              Map data = doc.data() as Map;

              if (data.containsKey('AMOUNT') &&
                  data['PAYMENT_STATUS'] == 'Paid') {
                double paidAmount = (data['AMOUNT'] ?? 0).toDouble();
                totalPaidAmount += paidAmount;
              } else if (data.containsKey('GRAND_TOTAL')) {
                double grandTotal = (data['GRAND_TOTAL'] ?? 0).toDouble();
                totalGrandTotal += grandTotal;
              }

              if (data["DSR_BOTTLES"] != null) {
                totalDsrBottles += int.parse(data["DSR_BOTTLES"].toString());
              }
            }
          }

          double finalGrandTotal = totalGrandTotal - totalPaidAmount;
          if (finalGrandTotal < 0) {
            finalGrandTotal = 0.0;
          }

          result[customerId] = {
            'grandTotal': finalGrandTotal,
            'dsrBottles': totalDsrBottles,
            'lastServiceDate': latestServiceDate,
            'dueDate': dueDate.isEmpty ? 'No Due Date' : dueDate,
          };
        }
      }

      print("✅ [HC Telemetry] fetchAmountDsrDate completed: ${result.length} records");
      return result;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching all bills: $e");
      return {};
    } finally {
      session.end();
    }
  }

  double grandTotalForCorporateCustomer = 0.0;

  Future<double> getGrandTotal(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getGrandTotal',
    );
    print("🔥 [HC Telemetry] getGrandTotal started (customerId=$customerId)");
    try {
      session.trackQuery('BILLS', 'customerId: $customerId');
      QuerySnapshot billsQuery = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();

      double totalGrandTotal = 0.0;
      double totalPaidAmount = 0.0;

      for (QueryDocumentSnapshot doc in billsQuery.docs) {
        Map data = doc.data() as Map;
        if (data.containsKey('AMOUNT') && data['PAYMENT_STATUS'] == 'Paid') {
          double paidAmount = (data['AMOUNT'] ?? 0).toDouble();
          totalPaidAmount += paidAmount;
        } else if (data.containsKey('GRAND_TOTAL')) {
          double grandTotal = (data['GRAND_TOTAL'] ?? 0).toDouble();
          totalGrandTotal += grandTotal;
        }
      }
      grandTotalForCorporateCustomer = totalGrandTotal - totalPaidAmount;

      print("✅ [HC Telemetry] getGrandTotal completed: $grandTotalForCorporateCustomer AED");
      notifyListeners();
      return grandTotalForCorporateCustomer;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error in getGrandTotal: $e");
      return 0.0;
    } finally {
      session.end();
    }
  }

  /// search  corporate customers

  TextEditingController searchCorporateCustomerCT = TextEditingController();
  TextEditingController searchHeadCashierCT = TextEditingController();

  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList =
        corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) ||
          phone.contains(input) ||
          cusname.contains(input);
    }).toList();
    notifyListeners();
  }

  /// pdf  corporate customers
  Future<void> downloadCorporateCustomerPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child:
                          pw.Text('Amount', style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filteredCorporateCustomerList.map((customer) => pw.TableRow(
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(customer.customerName),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text("+" + customer.customerPhone),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(customer.buildingName),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(customer.fiveGallonBottle.isNotEmpty
                            ? '${customer.fiveGallonBottle.first.totalCount}'
                            : '0'),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(customer.fiveGallonBottle.isNotEmpty
                            ? '${NumberFormat("#,##0.00").format(customer.fiveGallonBottle.first.totalPrice)} AED'
                            : '0 AED'),
                      ),
                    ],
                  )),
            ],
          ),
        ]);
      },
    ));

    final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers
  Future<void> downloadCorporateCustomerExcel() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCorporateCustomerExcel',
    );
    print("🔥 [HC Telemetry] downloadCorporateCustomerExcel started");
    try {
      final excel = Excel.createExcel();
      final sheet = excel['Corporate Customers'];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
          'Corporate Customer Report';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .cellStyle = CellStyle(bold: true, fontSize: 14);

      // Headers
      final headers = [
        'Customer Name',
        'Customer Phone',
        'Building Name',
        'Building No',
        'Bottle Count',
        'Amount'
      ];

      for (var i = 0; i < headers.length; i++) {
        final cell =
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
        cell.value = headers[i];
        cell.cellStyle =
            CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
      }

      // Data Rows
      int row = 3;
      for (var customer in filteredCorporateCustomerList) {
        final bottle = customer.fiveGallonBottle.isNotEmpty
            ? customer.fiveGallonBottle.first
            : null;

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
            .value = customer.customerName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
            .value = '+${customer.customerPhone}';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = customer.buildingName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = customer.buildingNumber ?? '';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
            .value = bottle != null ? bottle.totalCount.toString() : '0';
        sheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
                .value =
            bottle != null
                ? '${NumberFormat("#,##0.00").format(bottle.totalPrice)} AED'
                : '0 AED';

        row++;
      }

      // Auto column width (approximation)
      for (int i = 0; i < headers.length; i++) {
        sheet.setColAutoFit(i);
      }

      final bytes = excel.save();
      print("✅ [HC Telemetry] downloadCorporateCustomerExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error downloading Excel: $e');
    } finally {
      session.end();
    }
  }

  /// fetch corporate customer requests
  TextEditingController poController = TextEditingController();
  List<CustomerEnquiry> corporateCustomerRequestDetails = [];
  List<CustomerEnquiry> filterCorporateCustomerRequestDetails = [];
  bool requestLoader = false;

  Future<List<CustomerEnquiry>> fetchCorporateCustomersDateWiseRequests(
      DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCorporateCustomersDateWiseRequests',
    );
    print("🔥 [HC Telemetry] fetchCorporateCustomersDateWiseRequests started");
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end = DateTime(endDate.year, endDate.month, endDate.day)
        .add(Duration(days: 1));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedRegionId = prefs.getString('staffRegionId');

    try {
      corporateCustomerRequestDetails.clear();
      filterCorporateCustomerRequestDetails.clear();
      requestLoader = true;
      notifyListeners();

      session.trackQuery('ENQUIRIES', 'regionId: $savedRegionId, status: PENDING');
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .where('CUSTOMER_CATEGORY', isEqualTo: 'Corporate Customer')
          .where('CREDIT_CUSTOMER', isEqualTo: "YES")
          .where('REGION_ID', isEqualTo: savedRegionId)
          .where('HEAD_CASHIER_APPROVAL', isEqualTo: 'PENDING')
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      for (var doc in snapshot.docs) {
        corporateCustomerRequestDetails
            .add(CustomerEnquiry.fromMap(doc.data() as Map<String, dynamic>));
      }

      filterCorporateCustomerRequestDetails
          .addAll(corporateCustomerRequestDetails);

      print("✅ [HC Telemetry] fetchCorporateCustomersDateWiseRequests completed: ${corporateCustomerRequestDetails.length} requests");
      return corporateCustomerRequestDetails;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error fetching corporate customer requests: $e');
      return [];
    } finally {
      requestLoader = false;
      notifyListeners();
      session.end();
    }
  }

  /// search  corporate customers

  void searchCorporateCustomerRequests(String query) {
    filterCorporateCustomerRequestDetails =
        corporateCustomerRequestDetails.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) ||
          phone.contains(input) ||
          cusname.contains(input);
    }).toList();
    notifyListeners();
  }

  /// pdf  corporate customers request
  Future<void> downloadCorporateCustomerRequestPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer  Request Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building No',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count',
                          style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Prize',
                          style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filterCorporateCustomerRequestDetails
                  .map((customer) => pw.TableRow(
                        children: [
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text(customer.customerName),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text("+" + customer.customerPhone),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text(customer.buildingName),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text(customer.buildingNumber),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text(customer.requiredBottles != ''
                                ? '${customer.requiredBottles}'
                                : '0'),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(4),
                            child: pw.Text(customer.currentPrize != ''
                                ? '${NumberFormat("#,##0.00").format(customer.currentPrize)} AED'
                                : '0 AED'),
                          ),
                        ],
                      )),
            ],
          ),
        ]);
      },
    ));
    //
    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_Request${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers request
  Future<void> downloadCorporateCustomerRequestExcel() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCorporateCustomerRequestExcel',
    );
    print("🔥 [HC Telemetry] downloadCorporateCustomerRequestExcel started");
    try {
      final excel = Excel.createExcel();
      final sheet = excel['Corporate Customer  Request Report'];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
          'Corporate Customer  Request Report';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .cellStyle = CellStyle(bold: true, fontSize: 14);

      // Headers
      final headers = [
        'Customer Name',
        'Customer Phone',
        'Building Name',
        'Building No',
        'Bottle Count',
        'Customer Prize'
      ];

      for (var i = 0; i < headers.length; i++) {
        final cell =
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
        cell.value = headers[i];
        cell.cellStyle =
            CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
      }

      // Data Rows
      int row = 3;
      for (var customer in filterCorporateCustomerRequestDetails) {
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
            .value = customer.customerName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
            .value = '+${customer.customerPhone}';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = customer.buildingName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = customer.buildingNumber ?? '';
        sheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
                .value =
            customer.requiredBottles != '' ? customer.requiredBottles : '0';
        sheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
                .value =
            customer.currentPrize != ''
                ? '${NumberFormat("#,##0.00").format(customer.currentPrize)} AED'
                : '0 AED';

        row++;
      }

      // Auto column width (approximation)
      for (int i = 0; i < headers.length; i++) {
        sheet.setColAutoFit(i);
      }

      print("✅ [HC Telemetry] downloadCorporateCustomerRequestExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error downloading Excel:$e');
    } finally {
      session.end();
    }
  }

  /// Fetch payment details for a customer
  List<Map<String, dynamic>> paymentDetails = [];
  List<Map<String, dynamic>> filterpaymentDetails = [];
  bool paymentLoader = false;

  String? selectedCustomerId;

  void setSelectedCustomerId(String? customerId) {
    selectedCustomerId = customerId;
    notifyListeners();
  }

  Future<void> getCustomerPaymentDetails(String customerId) async {
    try {
      paymentLoader = true;
      notifyListeners();

      paymentDetails.clear();
      filterpaymentDetails.clear();

      final QuerySnapshot paymentSnapshot = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();

      print(
          "Found ${paymentSnapshot.docs.length} payment records for customer $customerId");

      for (var doc in paymentSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        DateTime parsedDate;
        if (data['ADDED_DATE'] is Timestamp) {
          parsedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        } else if (data['ADDED_DATE'] is String) {
          parsedDate = DateTime.parse(data['ADDED_DATE']);
        } else {
          parsedDate = DateTime.now();
        }

        paymentDetails.add({
          'billId': doc.id,
          'amount': data['TOTAL_PRICE'] ?? 0.0,
          'date': parsedDate,
          // 'date': data['ADDED_DATE'] != null
          //     ? (data['ADDED_DATE'] as Timestamp).toDate()
          //     : DateTime.now(),
          'paymentMethod': (data['PAYMENT_TYPE'] is String)
              ? data['PAYMENT_TYPE']
              : (data['PAYMENT_TYPE'] is List &&
                      data['PAYMENT_TYPE'].isNotEmpty)
                  ? data['PAYMENT_TYPE'].join(', ')
                  : 'Unknown',

          // 'paymentMethod': data['PAYMENT_TYPE'] ?? 'Unknown',
        });
      }

      setSelectedCustomerId(customerId);

      paymentLoader = false;
      filterpaymentDetails = paymentDetails;
      notifyListeners();
    } catch (e) {
      paymentLoader = false;
      print("Error fetching payment details: $e");
      notifyListeners();
    }
  }

// Fetch and filter payment details by date range directly from Firestore
// Fetch and filter payment details by date range for a specific customer
  Future<void> getPaymentDetailsByDate(DateTime startDate, DateTime endDate,
      {String? customerId}) async {
    try {
      paymentLoader = true;
      notifyListeners();

      // Clear the filtered list
      filterpaymentDetails.clear();

      // Format dates to ensure consistent comparison (removing time part)
      final DateTime formattedStartDate =
          DateTime(startDate.year, startDate.month, startDate.day);
      final Timestamp startTimestamp = Timestamp.fromDate(formattedStartDate);

      final DateTime formattedEndDate =
          DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);
      final Timestamp endTimestamp = Timestamp.fromDate(formattedEndDate);

      print(
          "Filtering payments between $formattedStartDate and $formattedEndDate${customerId != null ? ' for customer $customerId' : ''}");

      // Start building the query
      Query query = db.collection('BILLS');

      // Add date range conditions
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

      // Add customer ID condition if provided
      if (customerId != null && customerId.isNotEmpty) {
        query = query.where('CUSTOMER_ID', isEqualTo: customerId);
      }

      // Execute the query
      final QuerySnapshot paymentSnapshot = await query.get();

      print(
          "Found ${paymentSnapshot.docs.length} payment records within date range${customerId != null ? ' for customer $customerId' : ''}");

      // Process the returned documents
      for (var doc in paymentSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime parsedDate;
        if (data['ADDED_DATE'] is Timestamp) {
          parsedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        } else if (data['ADDED_DATE'] is String) {
          parsedDate = DateTime.parse(data['ADDED_DATE']);
        } else {
          parsedDate = DateTime.now();
        }

        filterpaymentDetails.add({
          'billId': doc.id,
          'amount': data['TOTAL_PRICE'] ?? 0.0,
          'date': parsedDate,
          'customerId': data['CUSTOMER_ID'] ?? '',
          'paymentMethod': (data['PAYMENT_TYPE'] is String)
              ? data['PAYMENT_TYPE']
              : (data['PAYMENT_TYPE'] is List &&
                      data['PAYMENT_TYPE'].isNotEmpty)
                  ? data['PAYMENT_TYPE'].join(', ')
                  : 'Unknown',
        });
      }
      setSelectedCustomerId(customerId);

      // Update main payment details list if we're fetching for a specific customer
      if (customerId != null) {
        paymentDetails = List.from(filterpaymentDetails);
      }

      paymentLoader = false;
      notifyListeners();
    } catch (e) {
      paymentLoader = false;
      print("Error fetching payment details by date: $e");
      notifyListeners();
    }
  }

  Future<void> testPath() async {
    Directory? dir = await getExternalStorageDirectory();
    print("Path: ${dir?.path}");
  }

  Future<void> exportPaymentsToPDF() async {
    final pdf = pw.Document();
    final dateFormatter = DateFormat('dd/MM/yyyy');

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment:
                pw.CrossAxisAlignment.start, // Left-align the column
            children: [
              pw.Text(
                "Customer Payment Details",
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                textAlign: pw.TextAlign.center, // Only center this title text
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['Bill ID', 'Amount', 'Date', 'Payment Method'],
                data: paymentDetails.map((payment) {
                  return [
                    payment['billId'],
                    '${(payment['amount'])} AED',
                    payment['date'] != null
                        ? dateFormatter.format(payment['date'])
                        : '',
                    payment['paymentMethod']
                  ];
                }).toList(),
                cellAlignment: pw.Alignment.center, // center text in each cell
                headerAlignment: pw.Alignment.center, // center header text
                headerStyle:
                    pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                cellStyle: pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'customer_payments.pdf',
    );
  }

  Future<void> exportPaymentsToExcel() async {
    try {
      final excel = Excel.createExcel();
      final sheet = excel['Payments'];

      // Styles
      final headerStyle = CellStyle(
        bold: true,
        fontFamily: getFontFamily(FontFamily.Calibri),
      );

      final titleStyle = CellStyle(
        bold: true,
        fontSize: 16,
        fontFamily: getFontFamily(FontFamily.Calibri),
        horizontalAlign: HorizontalAlign.Center,
      );

      // Set title in row 0, merged across A-D (0–3)
      final titleCell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0));
      titleCell.value = 'Customer Payment Report';
      titleCell.cellStyle = titleStyle;
      sheet.merge(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 0));

      // Header row (on row index 1 now)
      List<String> headers = ['Bill ID', 'Amount ', 'Date', 'Payment Method'];
      for (int col = 0; col < headers.length; col++) {
        final cell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: 1));
        cell.value = headers[col];
        cell.cellStyle = headerStyle;
      }

      // Set column widths
      sheet.setColWidth(0, 25); // A
      sheet.setColWidth(1, 15); // B
      sheet.setColWidth(2, 15); // C
      sheet.setColWidth(3, 20); // D

      // Data rows start at index 2
      int rowIndex = 2;
      for (int i = 0; i < paymentDetails.length; i++) {
        final dateFormatter = DateFormat('dd/MM/yyyy');

        final payment = paymentDetails[i];
        List<String> row = [
          payment['billId'],
          '${(payment['amount'])} AED',
          payment['date'] is DateTime
              ? dateFormatter.format(payment['date'])
              : '',
          payment['paymentMethod'],
        ];

        for (int col = 0; col < row.length; col++) {
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: col, rowIndex: rowIndex))
              .value = row[col];
        }

        rowIndex += 2; // Add space after each row
      }

      // final bytes = Uint8List.fromList(excel.encode()!);
      // final blob = html.Blob([bytes]);
      // final url = html.Url.createObjectUrlFromBlob(blob);
      // final anchor = html.AnchorElement(href: url)
      //   ..setAttribute('download', 'customer_payments.xlsx')
      //   ..click();
      // html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error exporting to Excel (Web): $e");
    }
  }

  List<String> routeList = [];
  String? selectedSalesReportRoute;
  String? selectedSalesReportExecutiveId;

  Future<void> setSelectedRoute(String? value) async {
    selectedSalesReportRoute = value;
    notifyListeners();
  }

  void setSelectedSalesReportExecutiveId(String? staffId) {
    selectedSalesReportExecutiveId = staffId;
    notifyListeners();
  }

  Future<void> fetchRoutesByRegion(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    print("🔥 [HC Telemetry] fetchRoutesByRegion started (regionId=$regionId)");
    try {
      List<String> targetIds = [];
      if (regionId.isNotEmpty && regionId != "All") {
        targetIds = regionId
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (accessibleRegionIds.isNotEmpty) {
        targetIds = accessibleRegionIds;
      }

      Query query = db.collection("ROUTES");
      if (targetIds.isNotEmpty) {
        if (targetIds.length == 1) {
          query = query.where("REGION_ID", isEqualTo: targetIds.first);
        } else {
          query = query.where("REGION_ID", whereIn: targetIds.take(30).toList());
        }
      }

      session.trackQuery('ROUTES', 'regionId: $regionId');
      final querySnapshot = await query.get();

      routeList.clear();
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        String routeNo = data?["ROUTE_NO"]?.toString() ?? '';
        if (routeNo.isNotEmpty && !routeList.contains(routeNo.trim())) {
          routeList.add(routeNo.trim());
        }
      }
      print("✅ [HC Telemetry] fetchRoutesByRegion completed: ${routeList.length} routes");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching routes for region $regionId: $e");
    } finally {
      session.end();
    }
  }

  bool isFetchingSalesReport = false;
  double totalSalesAmount = 0;
  int totalStaffCount = 0;
  int totalCompletedStaffCount = 0;
  double totalSalesByCardAmount = 0;
  int totalCountByCard = 0;
  double totalSalesByCashAmount = 0;
  int totalSalesByCashAmountCount = 0;
  double totalCouponBookSaleAmount = 0;
  int totalCouponBookSaleCount = 0;
  double totalSalesByCorporateCustomers = 0;
  int totalSalesByCorporateCustomersCount = 0;
  double totalPenalty = 0;
  int totalPenaltyCount = 0;
  double depositReturnedAmount = 0.0;
  int depositReturnedCount = 0;
  double shortageAmount = 0;
  int shortageCount = 0;
  double excessAmount = 0;
  int excessCount = 0;
  double totalLostAmount = 0;
  double totalDepositReturnBottles = 0;
  int newcouponCount = 0;
  double saleByCouponAmount = 0.0;
  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];
  double lostBillsTotal = 0.0;
  double couponReceivedCash = 0.0;
  double cashToCardTransfer = 0.0;
  double cardToCashTransfer = 0.0;
  double returnTotal = 0;

  // Future<void> fetchSeOrRouteSalesReportForHeadCashier(
  //   String regionId,
  //   DateTime startDate,
  //   DateTime endDate,
  //   String? routeNumber, {
  //   String? staffId,
  // })
  // async {
  //   print("sfdafsdfgdgdfgsdfgsdfgsdfgdfgsfgfg");
  //   final startOfDay =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //   selectedSalesReportExecutiveId = staffId;
  //
  //   if (isFetchingSalesReport) return;
  //   try {
  //     isFetchingSalesReport = true;
  //
  //     // Reset values
  //     cashierSalesReportAmountList.clear();
  //     cashierSalesReportCountList.clear();
  //
  //     totalSalesAmount = 0;
  //     depositReturnedAmount = 0;
  //     totalSalesByCardAmount = 0;
  //     totalSalesByCashAmount = 0;
  //     totalSalesByCashAmountCount = 0;
  //     totalSalesByCorporateCustomers = 0;
  //     totalSalesByCorporateCustomersCount = 0;
  //     totalPenalty = 0;
  //     totalPenaltyCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponBookSaleCount = 0;
  //     totalSalesCouponAmount = 0;
  //     totalSalesCouponCount = 0;
  //     totalStaffCount = 0;
  //     totalCompletedStaffCount = 0;
  //     shortageAmount = 0;
  //     shortageCount = 0;
  //     excessCount = 0;
  //     excessAmount = 0;
  //     totalLostAmount = 0;
  //     totalDepositReturnBottles = 0;
  //     saleByCouponAmount = 0;
  //     couponReceivedCash = 0.0;
  //     cashToCardTransfer = 0.0;
  //     cardToCashTransfer = 0.0;
  //     returnTotal = 0.0;
  //     // -----------------------------
  //     // BASE QUERY BUILDERS
  //     // -----------------------------
  //
  //     Query<Map<String, dynamic>> billsQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //       }
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> serviceAgreementQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //       }
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> shortageExcessQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("SHORTAGE_OR_EXCESS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", arrayContains: routeNumber);
  //       }
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> cashierSettlementQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("CASHIER_SETTLEMENT")
  //           .where("STAFF_REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", arrayContains: routeNumber);
  //       }
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("STAFF_ID", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     // -----------------------------
  //     // FIXED STAFF COUNT QUERY
  //     // -----------------------------
  //
  //     Query<Map<String, dynamic>> staffCountQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("STAFF_DETAILS")
  //           .where("STAFF_REGION_ID", isEqualTo: regionId)
  //           .where("STAFF_JOB_ROLE",
  //               whereIn: ["Sales Executive", "Salesman", "Driver"]);
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("STAFF_ID", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     // -----------------------------
  //     // FUTURE WAIT
  //     // -----------------------------
  //
  //     final results = await Future.wait([
  //       billsQuery().aggregate(sum('SALES_AMOUNT_TOTAL_ONLY')).get(),
  //       billsQuery()
  //           .where("PAYMENT_TYPE", arrayContains: "CARD")
  //           .aggregate(sum('CARD'))
  //           .get(),
  //       billsQuery().where("CARD", isGreaterThan: 0).count().get(),
  //       billsQuery()
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("GRAND_TOTAL", isGreaterThan: 0)
  //           .aggregate(sum('GRAND_TOTAL'))
  //           .get(),
  //       billsQuery()
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("GRAND_TOTAL", isGreaterThan: 0)
  //           .where("GRAND_TOTAL", isNotEqualTo: 0)
  //           .count()
  //           .get(),
  //       billsQuery().aggregate(sum('CASH')).get(),
  //       billsQuery().where("CASH", isGreaterThan: 0).count().get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .aggregate(sum('TOTAL_PRICE'))
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .count()
  //           .get(),
  //       staffCountQuery().count().get(), // ✅ FIXED
  //       cashierSettlementQuery()
  //           .where("STAFF_JOB_ROLE",
  //               whereIn: ["Sales Executive", "Salesman", "Driver"])
  //           .count()
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('CREDIT'))
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("COUPON_AMOUNT", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .aggregate(sum('COUPON_AMOUNT'))
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .aggregate(sum('LOST_AMOUNT'))
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(), // results[18]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "COUPON_RECEIVED")
  //           .aggregate(sum('CASH'))
  //           .get(), // results[19]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CASH")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(), // results[20]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CARD")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(), // results[21]
  //     ]);
  //
  //     // -----------------------------
  //     // ASSIGN RESULTS
  //     // -----------------------------
  //
  //     totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
  //
  //     totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
  //     totalCountByCard = results[2].count ?? 0;
  //
  //     totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
  //     totalSalesByCorporateCustomersCount = results[4].count ?? 0;
  //
  //     totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
  //     totalSalesByCashAmountCount = results[6].count ?? 0;
  //
  //     totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
  //     totalPenaltyCount = results[8].count ?? 0;
  //
  //     totalStaffCount = results[9].count ?? 0;
  //     totalCompletedStaffCount = results[10].count ?? 0;
  //
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //
  //     salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
  //     salesByCreditCountInfo = results[14].count ?? 0;
  //
  //     totalCouponBookSaleCount = results[15].count ?? 0;
  //     totalCouponBookSaleAmount = results[16].getSum('COUPON_AMOUNT') ?? 0;
  //
  //     totalLostAmount = results[17].getSum('LOST_AMOUNT') ?? 0;
  //
  //     returnTotal = (results[18].getSum('RETURN_AMOUNT') ?? 0).toDouble();
  //     couponReceivedCash = (results[19].getSum('CASH') ?? 0).toDouble();
  //     cashToCardTransfer =
  //         (results[20].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //     cardToCashTransfer =
  //         (results[21].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //
  //     salesByCreditInfo = salesByCreditInfo! - totalLostAmount + returnTotal;
  //     totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;
  //     totalSalesByCashAmount =
  //         totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
  //     totalSalesByCardAmount =
  //         totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;
  //     QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //         .get();
  //
  //     depositReturnedCount = 0;
  //     totalDepositReturnBottles = 0.0;
  //
  //     for (var doc in depositReturnSnapshot.docs) {
  //       final data = doc.data();
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null && data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //
  //         bottleCount = depositValue is int
  //             ? depositValue
  //             : (depositValue is double
  //             ? depositValue.toInt()
  //             : int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //       if (bottleCount > 0) {
  //         depositReturnedCount += 1;
  //         totalDepositReturnBottles += 20.0 * bottleCount;
  //       }
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error: $e");
  //   } finally {
  //     isFetchingSalesReport = false;
  //   }
  // }
  /// backend function

  Future<void> fetchSeOrRouteSalesReportForHeadCashier(
      String regionId,
      DateTime startDate,
      DateTime endDate,
      String? routeNumber, {
        String? staffId,
      })
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSeOrRouteSalesReportForHeadCashier',
    );
    print("🔥 [HC Telemetry] fetchSeOrRouteSalesReportForHeadCashier started (regionId=$regionId)");
    selectedSalesReportExecutiveId = staffId;

    if (isFetchingSalesReport) {
      session.end();
      return;
    }
    try {
      isFetchingSalesReport = true;

      // Reset values
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();

      totalSalesAmount = 0;
      depositReturnedAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      totalStaffCount = 0;
      totalCompletedStaffCount = 0;
      shortageAmount = 0;
      shortageCount = 0;
      excessCount = 0;
      excessAmount = 0;
      totalLostAmount = 0;
      totalDepositReturnBottles = 0;
      saleByCouponAmount = 0;
      couponReceivedCash = 0.0;
      cashToCardTransfer = 0.0;
      cardToCashTransfer = 0.0;
      returnTotal = 0.0;
      totalSalesByOnlineAmount = 0;      // ★ NEW
      totalCountByOnline = 0;
      notifyListeners();

      final String startDateStr = startDate.toIso8601String();
      final String endDateStr = endDate.toIso8601String();

      // Query parameters for the request
      final Map<String, String> queryParameters = {
        'regionId': regionId,
        'startDate': startDateStr,
        'endDate': endDateStr,
      };
      if (routeNumber != null && routeNumber.isNotEmpty) {
        queryParameters['routeNumber'] = routeNumber;
      }
      if (staffId != null && staffId.isNotEmpty) {
        queryParameters['staffId'] = staffId;
      }

      final uri = Uri.parse("$backendUrl/api/se-or-route-sales-report-head-cashier").replace(
        queryParameters: queryParameters,
      );
      final shortageUri = Uri.parse("$backendUrl/api/shortage-or-excess-head-cashier").replace(
        queryParameters: {
          'regionId': regionId,
          'type': 'Shortage',
          'startDate': startDateStr,
          'endDate': endDateStr,
          if (routeNumber != null && routeNumber.isNotEmpty) 'routeNumber': routeNumber,
          if (staffId != null && staffId.isNotEmpty) 'staffId': staffId,
        },
      );
      debugPrint("📡 [HC Telemetry] Calling sales report API: $uri");
      debugPrint("📡 [HC Telemetry] Calling shortage API: $shortageUri");

      final results = await Future.wait([
        http.get(uri),
        http.get(shortageUri).catchError((_) => http.Response('{"success":false}', 500)),
      ]);

      final response = results[0];
      final shortageResponse = results[1];
      debugPrint("📥 [HC Telemetry] Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'];

          totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
          depositReturnedAmount = (data['depositReturnedAmount'] ?? 0).toDouble();
          depositReturnedCount = (data['depositReturnedCount'] ?? 0).toInt();
          totalSalesByCardAmount = (data['totalSalesByCardAmount'] ?? 0).toDouble();
          totalCountByCard = (data['totalCountByCard'] ?? 0).toInt();
          totalSalesByCashAmount = (data['totalSalesByCashAmount'] ?? 0).toDouble();
          totalSalesByCashAmountCount = (data['totalSalesByCashAmountCount'] ?? 0).toInt();
          totalSalesByCorporateCustomers = (data['totalSalesByCorporateCustomers'] ?? 0).toDouble();
          totalSalesByCorporateCustomersCount = (data['totalSalesByCorporateCustomersCount'] ?? 0).toInt();
          totalPenalty = (data['totalPenalty'] ?? 0).toDouble();
          totalPenaltyCount = (data['totalPenaltyCount'] ?? 0).toInt();
          totalCouponBookSaleAmount = (data['totalCouponBookSaleAmount'] ?? 0).toDouble();
          totalCouponBookSaleCount = (data['totalCouponBookSaleCount'] ?? 0).toInt();
          totalSalesCouponAmount = (data['totalSalesCouponAmount'] ?? 0).toDouble();
          totalSalesCouponCount = (data['totalSalesCouponCount'] ?? 0).toInt();
          totalStaffCount = (data['totalStaffCount'] ?? 0).toInt();
          totalCompletedStaffCount = (data['totalCompletedStaffCount'] ?? 0).toInt();
          shortageAmount = (data['shortageAmount'] ?? 0).toDouble();
          shortageCount = (data['shortageCount'] ?? 0).toInt();
          excessCount = (data['excessCount'] ?? 0).toInt();
          excessAmount = (data['excessAmount'] ?? 0).toDouble();

          if (shortageResponse.statusCode == 200) {
            try {
              final shortageDecoded = json.decode(shortageResponse.body);
              if (shortageDecoded != null && shortageDecoded['success'] == true) {
                final List<dynamic> sList = shortageDecoded['data'] ?? [];
                int sQty = 0;
                double sAmt = 0.0;
                for (var item in sList) {
                  if (item is Map) {
                    int q = ((item['quantity'] ?? item['qty'] ?? 0) as num).toInt();
                    double p = ((item['price'] ?? item['PRICE'] ?? 0.0) as num).toDouble();
                    sQty += q;
                    sAmt += (p * q);
                  }
                }
                shortageCount = sQty;
                shortageAmount = sAmt;
              }
            } catch (e) {
              debugPrint("Error parsing parallel shortage response: $e");
            }
          }

          totalLostAmount = (data['totalLostAmount'] ?? 0).toDouble();
          totalDepositReturnBottles = (data['totalDepositReturnBottles'] ?? 0).toDouble();
          couponReceivedCash = (data['couponReceivedCash'] ?? 0).toDouble();
          cashToCardTransfer = (data['cashToCardTransfer'] ?? 0).toDouble();
          cardToCashTransfer = (data['cardToCashTransfer'] ?? 0).toDouble();
          returnTotal = (data['returnTotal'] ?? 0).toDouble();
          salesByCreditInfo = (data['salesByCreditInfo'] ?? 0).toDouble();
          salesByCreditCountInfo = (data['salesByCreditCountInfo'] ?? 0).toInt();
          totalSalesByOnlineAmount = (data['totalSalesByOnlineAmount'] ?? 0).toDouble();
          totalCountByOnline = (data['totalCountByOnline'] ?? 0).toInt();
          print("✅ [HC Telemetry] fetchSeOrRouteSalesReportForHeadCashier completed: totalSalesAmount=$totalSalesAmount");
        } else {
          throw Exception(jsonResponse['message'] ?? "Failed to fetch sales report data");
        }
      } else {
        debugPrint("📥 [HC Telemetry] Response body: ${response.body}");
        throw Exception("Server returned status code ${response.statusCode}: ${response.body}");
      }

      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [HC Telemetry] Error fetching head cashier sales report: $e");
    } finally {
      isFetchingSalesReport = false;
      notifyListeners();
      session.end();
    }
  }

/// cloud function

  double totalSalesByOnlineAmount = 0;
  int totalCountByOnline = 0;
  Future<void> fetchSeOrRouteSalesReportForCashier(
      String regionId,
      DateTime startDate,
      DateTime endDate,
      String? routeNumber, {
        String? staffId,
      })
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSeOrRouteSalesReportForCashier',
      customTag: routeNumber ?? staffId,
    );
    print("🚀 Function Started: fetchSeOrRouteSalesReportForCashier");

    if (isFetchingSalesReport) {
      session.end();
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");

    debugPrint("regionId: $regionId");
    debugPrint("startDate: $startDate");
    debugPrint("endDate: $endDate");
    debugPrint("routeNumber: $routeNumber");
    debugPrint("staffId: $staffId");
    debugPrint("cashierId: $cashierId");

    isFetchingSalesReport = true;

    // Reset state (unchanged from original)
    cashierSalesReportAmountList.clear();
    cashierSalesReportCountList.clear();

    totalSalesAmount = 0;
    depositReturnedAmount = 0;
    totalSalesByCardAmount = 0;
    totalSalesByCashAmount = 0;
    totalSalesByCashAmountCount = 0;
    totalSalesByCorporateCustomers = 0;
    totalSalesByCorporateCustomersCount = 0;
    totalPenalty = 0;
    totalPenaltyCount = 0;
    totalCouponBookSaleAmount = 0;
    totalCouponBookSaleCount = 0;
    totalSalesCouponAmount = 0;
    totalSalesCouponCount = 0;
    totalStaffCount = 0;
    totalCompletedStaffCount = 0;
    shortageAmount = 0;
    shortageCount = 0;
    excessCount = 0;
    excessAmount = 0;
    totalLostAmount = 0;
    totalDepositReturnBottles = 0;
    newcouponCount = 0;
    saleByCouponAmount = 0;
    totalSalesByOnlineAmount = 0;    // ★ NEW
    totalCountByOnline = 0;
    try {
      final queryParams = <String, String>{
        "regionId": regionId,
        "startDate": startDate.toIso8601String(),
        "endDate": endDate.toIso8601String(),
        if (cashierId != null) "cashierId": cashierId,
        if (routeNumber != null && routeNumber.isNotEmpty)
          "routeNumber": routeNumber,
        if (staffId != null && staffId.isNotEmpty) "staffId": staffId,
      };

      final uri = Uri.parse("$backendUrl/api/se-or-route-sales-report-cashier")
      // final uri = Uri.parse("http://localhost:8080/api/se-or-route-sales-report-cashier")

          .replace(queryParameters: queryParams);

      final Map<String, String> shortageParams = {
        'regionId': regionId,
        'type': 'Shortage',
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
      };
      if (routeNumber != null && routeNumber.isNotEmpty) {
        shortageParams['routeNumber'] = routeNumber;
      }
      if (staffId != null && staffId.isNotEmpty) {
        shortageParams['staffId'] = staffId;
      }
      final shortageUri = Uri.parse("$backendUrl/api/shortage-or-excess-head-cashier")
          .replace(queryParameters: shortageParams);

      debugPrint("📡 Calling API: $uri");
      debugPrint("📡 Calling Shortage API: $shortageUri");

      final results = await Future.wait([
        http.get(uri).timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            throw TimeoutException(
                "Request to se-or-route-sales-report-cashier timed out");
          },
        ),
        http.get(shortageUri).timeout(
          const Duration(seconds: 15),
          onTimeout: () {
            return http.Response('{"success":false}', 408);
          },
        ).catchError((_) => http.Response('{"success":false}', 500)),
      ]);

      final response = results[0];
      final shortageResponse = results[1];

      debugPrint("📥 Response status: ${response.statusCode}");
      debugPrint("📥 Response body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception(
            "Server returned ${response.statusCode}: ${response.body}");
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic> || decoded["success"] != true) {
        throw Exception(
            "API responded with failure: ${decoded["message"] ?? "Unknown error"}");
      }

      final data = decoded["data"] as Map<String, dynamic>;

      // -------------------------
      // RESULT ASSIGNMENTS (mirrors original field-by-field mapping)
      // -------------------------
      totalSalesAmount = (data["totalSalesAmount"] ?? 0).toDouble();
      totalSalesByCardAmount = (data["totalSalesByCardAmount"] ?? 0).toDouble();
      totalCountByCard = data["totalCountByCard"] ?? 0;
      totalSalesByCorporateCustomers =
          (data["totalSalesByCorporateCustomers"] ?? 0).toDouble();
      totalSalesByCorporateCustomersCount =
          data["totalSalesByCorporateCustomersCount"] ?? 0;
      totalSalesByCashAmount = (data["totalSalesByCashAmount"] ?? 0).toDouble();
      totalSalesByCashAmountCount = data["totalSalesByCashAmountCount"] ?? 0;
      totalPenalty = (data["totalPenalty"] ?? 0).toDouble();
      totalPenaltyCount = data["totalPenaltyCount"] ?? 0;
      totalStaffCount = data["totalStaffCount"] ?? 0;
      totalCompletedStaffCount = data["totalCompletedStaffCount"] ?? 0;
      depositReturnedAmount = (data["depositReturnedAmount"] ?? 0).toDouble();
      depositReturnedCount = data["depositReturnedCount"] ?? 0;
      salesByCreditInfo = (data["salesByCreditInfo"] ?? 0).toDouble();
      salesByCreditCountInfo = data["salesByCreditCountInfo"] ?? 0;
      totalCouponBookSaleCount = data["totalCouponBookSaleCount"] ?? 0;
      totalCouponBookSaleAmount =
          (data["totalCouponBookSaleAmount"] ?? 0).toDouble();
      totalLostAmount = (data["totalLostAmount"] ?? 0).toDouble();
      newcouponCount = data["newcouponCount"] ?? 0;
      totalSalesCouponCount = data["totalSalesCouponCount"] ?? 0;
      totalSalesCouponAmount = (data["totalSalesCouponAmount"] ?? 0).toDouble();
      totalSalesByOnlineAmount = (data["totalSalesByOnlineAmount"] ?? 0).toDouble();   // ★ NEW
      totalCountByOnline = data["totalCountByOnline"] ?? 0;
      shortageAmount = (data["shortageAmount"] ?? 0).toDouble();
      shortageCount = (data["shortageCount"] ?? 0).toInt();
      excessCount = (data["excessCount"] ?? 0).toInt();
      excessAmount = (data["excessAmount"] ?? 0).toDouble();

      // Ensure shortage values match real records fetched from shortage-or-excess API
      if (shortageResponse.statusCode == 200) {
        try {
          final shortageDecoded = json.decode(shortageResponse.body);
          if (shortageDecoded != null && shortageDecoded['success'] == true) {
            final List<dynamic> sList = shortageDecoded['data'] ?? [];
            int sQty = 0;
            double sAmt = 0.0;
            for (var item in sList) {
              if (item is Map) {
                int q = ((item['quantity'] ?? item['qty'] ?? 0) as num).toInt();
                double p = ((item['price'] ?? item['PRICE'] ?? 0.0) as num).toDouble();
                sQty += q;
                sAmt += (p * q);
              }
            }
            shortageCount = sQty;
            shortageAmount = sAmt;
          }
        } catch (e) {
          debugPrint("Error parsing parallel shortage response: $e");
        }
      }
      debugPrint("🌐 totalSalesByOnlineAmount: $totalSalesByOnlineAmount");
      debugPrint("🌐 totalCountByOnline: $totalCountByOnline");
      debugPrint("✅ Sales report fetched successfully");

      notifyListeners();
    } on SocketException catch (e, st) {
      debugPrint("❌ Network error (no internet / server unreachable): $e");
      debugPrintStack(stackTrace: st);
      // TODO: surface a user-facing "check your connection" message here
    } on TimeoutException catch (e, st) {
      debugPrint("❌ Request timed out: $e");
      debugPrintStack(stackTrace: st);
      // TODO: surface a user-facing "server took too long to respond" message
    } on FormatException catch (e, st) {
      debugPrint("❌ Failed to parse JSON response: $e");
      debugPrintStack(stackTrace: st);
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ Error: $e");
      debugPrintStack(stackTrace: st);
    } finally {
      session.end();
      isFetchingSalesReport = false;
    }
  }
  // Future<void> fetchSeOrRouteSalesReportForCashier(String regionId,
  //     DateTime startDate, DateTime endDate, String? routeNumber,
  //     {String? staffId})
  // async {
  //   print("🚀 Function Started: fetchSeOrRouteSalesReportForCashier");
  //   if (isFetchingSalesReport) return;
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //
  //   debugPrint("regionId: $regionId");
  //   debugPrint("startDate: $startDate");
  //   debugPrint("endDate: $endDate");
  //   debugPrint("routeNumber: $routeNumber");
  //   debugPrint("staffId: $staffId");
  //   debugPrint("cashierId: $cashierId");
  //
  //   try {
  //     cashierSalesReportAmountList.clear();
  //     cashierSalesReportCountList.clear();
  //
  //     isFetchingSalesReport = true;
  //
  //     totalSalesAmount = 0;
  //     depositReturnedAmount = 0;
  //     totalSalesByCardAmount = 0;
  //     totalSalesByCashAmount = 0;
  //     totalSalesByCashAmountCount = 0;
  //     totalSalesByCorporateCustomers = 0;
  //     totalSalesByCorporateCustomersCount = 0;
  //     totalPenalty = 0;
  //     totalPenaltyCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponBookSaleCount = 0;
  //     totalSalesCouponAmount = 0;
  //     totalSalesCouponCount = 0;
  //     totalStaffCount = 0;
  //     totalCompletedStaffCount = 0;
  //     shortageAmount = 0;
  //     shortageCount = 0;
  //     excessCount = 0;
  //     excessAmount = 0;
  //     totalLostAmount = 0;
  //     totalDepositReturnBottles = 0;
  //     newcouponCount = 0;
  //     saleByCouponAmount = 0;
  //
  //     // -------------------------
  //     // QUERY BUILDERS
  //     // -------------------------
  //
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     Query<Map<String, dynamic>> billsQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //         if (staffId != null && staffId!.isNotEmpty) {
  //           q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //         } else {
  //
  //           q = q.where("ADDED_BY_DESIGNATION", whereIn: ["SALESMAN", "DRIVER"]);
  //         }
  //       } else {
  //         if (staffId != null && staffId!.isNotEmpty) {
  //           q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //         }
  //       }
  //
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> serviceAgreementQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //         if (staffId != null && staffId!.isNotEmpty) {
  //           q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //         } else {
  //
  //           q = q.where("ADDED_BY_DESIGNATION", whereIn: ["SALESMAN", "DRIVER"]);
  //         }
  //       } else {
  //         if (staffId != null && staffId!.isNotEmpty) {
  //           q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //         }
  //       }
  //
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> shortageExcessQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("SHORTAGE_OR_EXCESS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", arrayContains: routeNumber);
  //       }
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY", isEqualTo: staffId);
  //       }
  //       return q;
  //     }
  //
  //     Query<Map<String, dynamic>> cashierSettlementQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("CASHIER_SETTLEMENT")
  //           .where("STAFF_REGION_ID", isEqualTo: regionId)
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //
  //       if (routeNumber != null && routeNumber.isNotEmpty) {
  //         q = q.where("ROUTE_NUMBER", arrayContains: routeNumber);
  //       }
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("STAFF_ID", isEqualTo: staffId);
  //       }
  //       return q;
  //     }
  //
  //     // 🔥 FIXED STAFF COUNT QUERY (NO let())
  //
  //     Query<Map<String, dynamic>> staffCountQuery() {
  //       Query<Map<String, dynamic>> q = db
  //           .collection("STAFF_DETAILS")
  //           .where("STAFF_REGION_ID", isEqualTo: regionId)
  //           .where("STAFF_JOB_ROLE",
  //               whereIn: ["Sales Executive", "Salesman", "Driver"]);
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("STAFF_ID", isEqualTo: staffId);
  //       }
  //
  //       return q;
  //     }
  //
  //     // -------------------------
  //     // FUTURE WAIT
  //     // -------------------------
  //
  //     final results = await Future.wait([
  //       billsQuery().aggregate(sum('SALES_AMOUNT_TOTAL_ONLY')).get(),
  //       billsQuery()
  //           .where("PAYMENT_TYPE", arrayContains: "CARD")
  //           .aggregate(sum('CARD'))
  //           .get(),
  //       billsQuery().where("CARD", isGreaterThan: 0).count().get(),
  //       billsQuery()
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .aggregate(sum('GRAND_TOTAL'))
  //           .get(),
  //       billsQuery()
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("GRAND_TOTAL", isNotEqualTo: 0)
  //           .count()
  //           .get(),
  //       billsQuery().aggregate(sum('CASH')).get(),
  //       billsQuery().where("CASH", isGreaterThan: 0).count().get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .aggregate(sum('TOTAL_PRICE'))
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .count()
  //           .get(),
  //       staffCountQuery().count().get(), // ✅ FIXED
  //       cashierSettlementQuery()
  //           .where("STAFF_JOB_ROLE",
  //               whereIn: ["Sales Executive", "Salesman", "Driver"])
  //           .count()
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //       serviceAgreementQuery()
  //           .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('CREDIT'))
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("COUPON_AMOUNT", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //       billsQuery()
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .aggregate(sum('COUPON_AMOUNT'))
  //           .get(),
  //       billsQuery()
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .aggregate(sum('LOST_AMOUNT'))
  //           .get(),
  //       billsQuery()
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("COUPON", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //     ]);
  //
  //     // -------------------------
  //     // RESULT ASSIGNMENTS (UNCHANGED)
  //     // -------------------------
  //
  //     totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
  //     totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
  //     totalCountByCard = results[2].count ?? 0;
  //     totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
  //     totalSalesByCorporateCustomersCount = results[4].count ?? 0;
  //     totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
  //     totalSalesByCashAmountCount = results[6].count ?? 0;
  //     totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
  //     totalPenaltyCount = results[8].count ?? 0;
  //     totalStaffCount = results[9].count ?? 0;
  //     totalCompletedStaffCount = results[10].count ?? 0;
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //     depositReturnedCount = results[12].count ?? 0;
  //     salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
  //     salesByCreditCountInfo = results[14].count ?? 0;
  //     totalCouponBookSaleCount = results[15].count ?? 0;
  //     totalCouponBookSaleAmount = results[16].getSum('COUPON_AMOUNT') ?? 0;
  //     totalLostAmount = results[17].getSum('LOST_AMOUNT') ?? 0;
  //     newcouponCount = results[18].count ?? 0;
  //
  //     totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;
  //     salesByCreditInfo = (salesByCreditInfo! - totalLostAmount);
  //
  //     totalSalesCouponCount = totalCouponBookSaleCount;
  //     totalSalesCouponAmount = totalCouponBookSaleAmount;
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error: $e");
  //   } finally {
  //     isFetchingSalesReport = false;
  //   }
  // }
  //


  ///
  // Future<void> fetchShortageOrExcessForHeadCashier(
  //     String regionId, String type) async {
  //   print("Fetching $type for region: $regionId");
  //   customersByPaymentTypeList.clear();
  //   DateTime day = DateTime.now();
  //   DateTime firstDate = DateTime(day.year, day.month, day.day);
  //   DateTime endDate =
  //       firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await db
  //         .collection('SHORTAGE_OR_EXCESS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: type)
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("Total docs fetched: ${snapshot.docs.length}");
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       print("Processing docId: ${doc.id}, data: $data");
  //
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //       String routeNumbers =
  //           (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';
  //
  //       print(
  //           "Route numbers: $routeNumbers, otherProducts count: ${otherProducts.length}");
  //
  //       for (var product in otherProducts) {
  //         int quantity = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //
  //         print(
  //             "  ➝ Product: ${product["productName"]}, Qty: $quantity, Price: $price");
  //
  //         customersByPaymentTypeList.add({
  //           'route': routeNumbers,
  //           'product_name': product["productName"] ?? "",
  //           'quantity': quantity,
  //           'price': price,
  //         });
  //       }
  //     }
  //   } catch (e, st) {
  //     print("Error fetching $type data: $e");
  //     print("Stacktrace: $st");
  //   }
  //
  //   print(
  //       "Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
  //   notifyListeners();
  // }

  // Future<void> fetchShortageOrExcessForCashier(String regionId,
  //     String routeNumber, String type, BuildContext context, {String? staffId}) async {
  //   print("Fetching $type for region: $regionId");
  //   customersByPaymentTypeList.clear();
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //
  //   Map<String, String> executiveNames = {};
  //   Map<String, String> executiveIds = {};
  //
  //   try {
  //     final executivesSnapshot = await db
  //         .collection("STAFF_DETAILS")
  //         .where("STAFF_REGION_ID", isEqualTo: regionId)
  //         .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
  //         .where("STATUS", isEqualTo: "ACTIVE")
  //         .get();
  //
  //     for (var doc in executivesSnapshot.docs) {
  //       final data = doc.data();
  //       final name = data['STAFF_NAME']?.toString() ?? '';
  //       final sid = data['STAFF_ID']?.toString() ?? '';
  //       final routes = data['STAFF_ROUTE'] ?? [];
  //
  //       if (routes is List) {
  //         for (var r in routes) {
  //           executiveNames[r.toString().trim()] = name;
  //           executiveIds[r.toString().trim()] = sid;
  //         }
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching executives for region: $e");
  //   }
  //   final dateProvider =
  //       Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //   final start = dateProvider.startDateForRegionSalesReport;
  //   final end = dateProvider.endDateForRegionSalesReport;
  //   if (start == null || end == null) {
  //     print("Date range not selected");
  //     return;
  //   }
  //
  //   DateTime firstDate = DateTime(start.year, start.month, start.day);
  //
  //   DateTime endDate = DateTime(
  //     end.year,
  //     end.month,
  //     end.day,
  //     23,
  //     59,
  //     59,
  //     999,
  //   );
  //   try {
  //     var snapshotQuery = db
  //         .collection('SHORTAGE_OR_EXCESS')
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: type)
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       snapshotQuery =
  //           snapshotQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
  //     }
  //
  //     final snapshot = await snapshotQuery.get();
  //
  //     print("Total docs fetched: ${snapshot.docs.length}");
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //
  //       if (staffId != null && staffId.isNotEmpty) {
  //         final docRoutes = data["ROUTE_NUMBER"] as List<dynamic>? ?? [];
  //         final String originalId = (data["ADDED_BY"] ?? "").toString();
  //         bool matchFound = false;
  //
  //         for (var r in docRoutes) {
  //           final String trimmedRoute = r.toString().trim();
  //           final String execId = executiveIds[trimmedRoute] ?? '';
  //           final String sid = execId.isNotEmpty ? execId : originalId;
  //
  //           if (sid == staffId) {
  //             matchFound = true;
  //             break;
  //           }
  //         }
  //
  //         if (!matchFound) {
  //           if (originalId != staffId) {
  //             continue;
  //           }
  //         }
  //       }
  //
  //       // Route numbers
  //       String routeNumbers =
  //           (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';
  //
  //       // Build product list
  //       List<Map<String, dynamic>> productsList = [];
  //       if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
  //         int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //         if (fiveGallon > 0) {
  //           productsList.add({
  //             'productName': 'Water',
  //             'category': 'Water',
  //             'price': data['CUSTOMER_PRICE'] ?? 6.5,
  //             'qty': fiveGallon.toDouble(),
  //             'agreementType': '',
  //             'plan': '',
  //             'productId': '',
  //             'returnProductId': '',
  //             'imageUrl': '',
  //           });
  //         }
  //       }
  //       if (data["OTHER_PRODUCTS"] != null && data["OTHER_PRODUCTS"] is List) {
  //         for (var product in data["OTHER_PRODUCTS"]) {
  //           if (product is Map<String, dynamic>) {
  //             productsList.add({
  //               'productName': product["productName"] ?? "",
  //               'category': product["productCategory"] ?? "",
  //               'price': (product["PRICE"] ?? 0).toDouble(),
  //               'qty': (product["quantity"] ?? 0).toDouble(),
  //               'offPrice': (product["OFF_PRICE"] ?? 0).toDouble(),
  //               'offerPrice': (product["OFFER_PRICE"] ?? 0).toDouble(),
  //               'productId': product["productId"] ?? "",
  //               'transferId': product["transferId"] ?? "",
  //             });
  //           }
  //         }
  //       }
  //       // Add entry to main list
  //       customersByPaymentTypeList.add({
  //         'route': routeNumbers,
  //         'products': productsList,
  //         'type': type,
  //         'regionId': regionId,
  //         'addedDate': data["ADDED_DATE"],
  //       });
  //     }
  //   } catch (e, st) {
  //     print("Error fetching $type data: $e");
  //     print("Stacktrace: $st");
  //   }
  //   print(
  //       "Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
  //   notifyListeners();
  // }
/// backend function
  Future<void> fetchShortageOrExcessForHeadCashier(
      String regionId, String type,
      {String? routeNumber, DateTime? startDate, DateTime? endDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchShortageOrExcessForHeadCashier',
      customTag: type,
    );
    print("🔥 [HC Telemetry] fetchShortageOrExcessForHeadCashier started (type=$type, regionId=$regionId, route=$routeNumber, start=$startDate, end=$endDate)");
    customersByPaymentTypeList.clear();

    try {
      final Map<String, String> queryParameters = {
        'regionId': regionId,
        'type': type,
      };
      if (routeNumber != null && routeNumber.isNotEmpty) {
        queryParameters['routeNumber'] = routeNumber;
      }
      if (startDate != null) {
        queryParameters['startDate'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParameters['endDate'] = endDate.toIso8601String();
      }

      final uri = Uri.parse("$backendUrl/api/shortage-or-excess-head-cashier").replace(
        queryParameters: queryParameters,
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final List<dynamic> dataList = responseData['data'];

          customersByPaymentTypeList = dataList.map((item) {
            return Map<String, dynamic>.from(item);
          }).toList();

          int totalQty = 0;
          double totalAmt = 0.0;
          for (var item in customersByPaymentTypeList) {
            if (item['products'] != null && (item['products'] as List).isNotEmpty) {
              for (var prod in (item['products'] as List)) {
                if (prod is Map) {
                  int q = ((prod['qty'] ?? prod['quantity'] ?? 0) as num).toInt();
                  double p = ((prod['price'] ?? prod['PRICE'] ?? 0.0) as num).toDouble();
                  totalQty += q;
                  totalAmt += (p * q);
                }
              }
            } else {
              int q = ((item['quantity'] ?? item['qty'] ?? 0) as num).toInt();
              double p = ((item['price'] ?? item['PRICE'] ?? 0.0) as num).toDouble();
              totalQty += q;
              totalAmt += (p * q);
            }
          }

          if (type.toLowerCase() == 'shortage') {
            shortageCount = totalQty;
            shortageAmount = totalAmt;
          } else if (type.toLowerCase() == 'excess') {
            excessCount = totalQty;
            excessAmount = totalAmt;
          }

          print("✅ [HC Telemetry] fetchShortageOrExcessForHeadCashier completed: ${customersByPaymentTypeList.length} records (count: $totalQty, amount: $totalAmt)");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception("Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (error, stackTrace) {
      session.trackError(error.toString(), stackTrace);
      print("❌ [HC Telemetry] Error in fetchShortageOrExcessForHeadCashier: $error");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  /// backend function
  Future<void> fetchShortageOrExcessForCashier(String regionId,
      String routeNumber, String type, BuildContext context, {String? staffId}) async {
    print("Fetching $type for region via API: $regionId");
    customersByPaymentTypeList.clear();

    final dateProvider =
    Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final rawStart = dateProvider.startDateForRegionSalesReport ?? dateProvider.selectedDate;
    final rawEnd = dateProvider.endDateForRegionSalesReport ?? (dateProvider.selectedEndDate ?? dateProvider.selectedDate);

    DateTime firstDate = DateTime(rawStart.year, rawStart.month, rawStart.day);
    DateTime endDate = DateTime(rawEnd.year, rawEnd.month, rawEnd.day, 23, 59, 59, 999);

    // Format dates to ISO strings for API request
    String startStr = firstDate.toIso8601String();
    String endStr = endDate.toIso8601String();

    final Map<String, String> queryParameters = {
      "regionId": regionId,
      "type": type,
      "startDate": startStr,
      "endDate": endStr,
    };
    if (routeNumber.isNotEmpty) {
      queryParameters["routeNumber"] = routeNumber;
    }
    if (staffId != null && staffId.isNotEmpty) {
      queryParameters["staffId"] = staffId;
    }

    final uri = Uri.parse("$backendUrl/api/shortage-or-excess-head-cashier").replace(
      queryParameters: queryParameters,
    );

    try {
      print("Requesting shortage/excess API: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final List<dynamic> dataList = decoded['data'] ?? [];
          print("Docs fetched via API: ${dataList.length}");

          List<Map<String, dynamic>> mappedList = [];
          int totalQty = 0;
          double totalAmt = 0.0;

          for (var item in dataList) {
            if (item is Map) {
              final Map<String, dynamic> rawDoc = Map<String, dynamic>.from(item);

              final List<dynamic>? rawProducts = rawDoc['products'] as List<dynamic>?;
              if (rawProducts != null && rawProducts.isNotEmpty) {
                List<Map<String, dynamic>> productsList = [];
                for (var rawProd in rawProducts) {
                  if (rawProd is Map) {
                    final Map<String, dynamic> prodMap = Map<String, dynamic>.from(rawProd);
                    int q = ((prodMap['qty'] ?? prodMap['quantity'] ?? 0) as num).toInt();
                    double p = ((prodMap['price'] ?? prodMap['PRICE'] ?? 0.0) as num).toDouble();
                    totalQty += q;
                    totalAmt += (p * q);
                    productsList.add({
                      'productName': prodMap['productName'] ?? prodMap['product_name'] ?? '',
                      'product_name': prodMap['productName'] ?? prodMap['product_name'] ?? '',
                      'category': prodMap['category'] ?? '',
                      'price': p,
                      'qty': q,
                      'quantity': q,
                      'agreementType': prodMap['agreementType'] ?? '',
                      'plan': prodMap['plan'] ?? '',
                      'productId': prodMap['productId'] ?? '',
                      'returnProductId': prodMap['returnProductId'] ?? '',
                      'imageUrl': prodMap['imageUrl'] ?? '',
                      if (prodMap.containsKey('offPrice'))
                        'offPrice': (prodMap['offPrice'] ?? 0).toDouble(),
                      if (prodMap.containsKey('offerPrice'))
                        'offerPrice': (prodMap['offerPrice'] ?? 0).toDouble(),
                      if (prodMap.containsKey('transferId'))
                        'transferId': prodMap['transferId'] ?? '',
                    });
                  }
                }

                DateTime? addedDateVal;
                if (rawDoc['addedDate'] != null) {
                  try {
                    addedDateVal = DateTime.parse(rawDoc['addedDate'].toString());
                  } catch (e) {
                    print("Error parsing addedDate: ${rawDoc['addedDate']}, error: $e");
                  }
                }

                mappedList.add({
                  'route': rawDoc['route'] ?? '',
                  'products': productsList,
                  'type': rawDoc['type'] ?? type,
                  'regionId': rawDoc['regionId'] ?? regionId,
                  'addedDate': addedDateVal,
                });
              } else {
                int q = ((rawDoc['quantity'] ?? rawDoc['qty'] ?? 0) as num).toInt();
                double p = ((rawDoc['price'] ?? rawDoc['PRICE'] ?? 0.0) as num).toDouble();
                String pName = (rawDoc['product_name'] ?? rawDoc['productName'] ?? '').toString();
                totalQty += q;
                totalAmt += (p * q);

                mappedList.add({
                  'route': rawDoc['route'] ?? '',
                  'product_name': pName,
                  'productName': pName,
                  'quantity': q,
                  'qty': q,
                  'price': p,
                  'type': rawDoc['type'] ?? type,
                  'regionId': rawDoc['regionId'] ?? regionId,
                  'products': [
                    {
                      'product_name': pName,
                      'productName': pName,
                      'quantity': q,
                      'qty': q,
                      'price': p,
                    }
                  ],
                });
              }
            }
          }

          customersByPaymentTypeList = mappedList;

          if (type.toLowerCase() == 'shortage') {
            shortageCount = totalQty;
            shortageAmount = totalAmt;
          } else if (type.toLowerCase() == 'excess') {
            excessCount = totalQty;
            excessAmount = totalAmt;
          }
        } else {
          print("API returned success: false or empty response");
        }
      } else {
        print("API Error: Received status code ${response.statusCode}");
      }
    } catch (e, st) {
      print("Error calling fetchShortageOrExcessForCashier API: $e");
      print("Stacktrace: $st");
    }

    print("Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
    notifyListeners();
  }

  int totalSalesCouponCount = 0;
  double totalSalesCouponAmount = 0;
  List<SalesReportModelForSe> couponReportListForHC = [];

  // Future<void> fetchCouponSalesForHeadCashier(String regionId, DateTime startDate, DateTime endDate) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //   try {
  //     couponReportListForHC.clear();
  //     totalSalesCouponCount = 0;
  //     totalSalesCouponAmount = 0;
  //     totalCouponBookSaleCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //
  //     final snapshot = await db.collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var element in snapshot.docs) {
  //         print('${element.id} JJKKKKDKDJ ');
  //         Map<String, dynamic> map = element.data();
  //         couponReportListForHC.add(SalesReportModelForSe.fromMap(map));
  //         final double couponAmount = (map['GRAND_TOTAL'] ?? 0.0).toDouble();
  //         totalCouponBookSaleAmount += couponAmount;
  //         totalCouponBookSaleCount++;
  //       }
  //     }
  //
  //     totalSalesCouponAmount = totalCouponBookSaleAmount;
  //     totalSalesCouponCount = totalCouponBookSaleCount;
  //
  //     notifyListeners();
  //     print("Head Cashier Coupon data fetched: Count=$totalSalesCouponCount, Amount=$totalSalesCouponAmount");
  //   } catch (e) {
  //     debugPrint("Error fetching coupon sales for Head Cashier: $e");
  //   }
  // }

  Future<void> fetchCouponSalesForHeadCashier(String regionId,
      DateTime startDate, DateTime endDate, String? routeNumber,
      {String? staffId}) async {
    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");
    try {
      couponReportListForHC.clear();
      totalSalesCouponCount = 0;
      totalSalesCouponAmount = 0;
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;

      Query<Map<String, dynamic>> query = db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);

      if (routeNumber != null && routeNumber.isNotEmpty) {
        query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
      }

      if (staffId != null && staffId.isNotEmpty) {
        query = query.where("ADDED_BY_ID", isEqualTo: staffId);
      }

      // Fetch documents
      QuerySnapshot<Map<String, dynamic>> snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          print('${element.id} JJKKKKDKDJ ');
          Map<String, dynamic> map = element.data();
          couponReportListForHC.add(SalesReportModelForSe.fromMap(map));
          final double couponAmount = (map['GRAND_TOTAL'] ?? 0.0).toDouble();
          totalCouponBookSaleAmount += couponAmount;
          totalCouponBookSaleCount++;
        }
        await _enrichCouponReportCustomerCodes(couponReportListForHC);
      }

      totalSalesCouponAmount = totalCouponBookSaleAmount;
      totalSalesCouponCount = totalCouponBookSaleCount;

      notifyListeners();
      print(
          "Head Cashier Coupon data fetched: Count=$totalSalesCouponCount, Amount=$totalSalesCouponAmount");
    } catch (e) {
      debugPrint("Error fetching coupon sales for Head Cashier: $e");
    }
  }

  Future<void> fetchCouponSalesForCashier(String regionId, DateTime startDate,
      DateTime endDate, String? routeNumber, {String? staffId}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");
    Map<String, String> executiveNames = {};
    Map<String, String> executiveIds = {};

    try {
      final executivesSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      for (var doc in executivesSnapshot.docs) {
        final data = doc.data();
        final name = data['STAFF_NAME']?.toString() ?? '';
        final sid = data['STAFF_ID']?.toString() ?? '';
        final routes = data['STAFF_ROUTE'] ?? [];

        if (routes is List) {
          for (var r in routes) {
            executiveNames[r.toString().trim()] = name;
            executiveIds[r.toString().trim()] = sid;
          }
        }
      }
    } catch (e) {
      print("Error fetching executives for region: $e");
    }
    try {
      couponReportListForHC.clear();
      totalSalesCouponCount = 0;
      totalSalesCouponAmount = 0;
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;

      final startOfDay =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      Query<Map<String, dynamic>> query = db
          .collection("BILLS")
          // .where("REGION_ID", isEqualTo: regionId)
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);

      if (routeNumber != null) {
        query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
      }

      // Fetch documents
      QuerySnapshot<Map<String, dynamic>> snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          print('${element.id} JJKKKKDKDJ ');
          Map<String, dynamic> map = element.data();

          final String route = (map['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
          final String originalId = (map['ADDED_BY_ID'] ?? 'Unknown').toString();
          final String execId = executiveIds[route] ?? '';
          final String sid = execId.isNotEmpty ? execId : originalId;

          if (staffId != null && staffId.isNotEmpty && sid != staffId) {
            continue;
          }
          couponReportListForHC.add(SalesReportModelForSe.fromMap(map));
          final double couponAmount = (map['GRAND_TOTAL'] ?? 0.0).toDouble();
          totalCouponBookSaleAmount += couponAmount;
          totalCouponBookSaleCount++;
        }
      }

      totalSalesCouponAmount = totalCouponBookSaleAmount;
      totalSalesCouponCount = totalCouponBookSaleCount;

      notifyListeners();
      print(
          "Head Cashier Coupon data fetched: Count=$totalSalesCouponCount, Amount=$totalSalesCouponAmount");
    } catch (e) {
      debugPrint("Error fetching coupon sales for Head Cashier: $e");
    }
  }

  // Future<void> fetchCouponSalesForHeadCashierNew(String regionId,
  //     DateTime startDate, DateTime endDate, String? routeNumber,
  //     {String? staffId}) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //
  //   try {
  //     couponReportListForHC.clear();
  //     totalSalesCouponCount = 0;
  //     totalSalesCouponAmount = 0;
  //     totalCouponBookSaleCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     Query<Map<String, dynamic>> buildQuery() {
  //       Query<Map<String, dynamic>> query = db
  //           .collection("BILLS")
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("COUPON_AMOUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //       return query; // ✅ FIXED: Added return
  //     }
  //
  //     final countSnapshot = await buildQuery().count().get();
  //
  //     final amountSnapshot =
  //         await buildQuery().aggregate(sum('COUPON_AMOUNT')).get();
  //
  //     final listSnapshot = await buildQuery().get();
  //
  //     totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //     couponReportListForHC.clear();
  //     couponReportListForHC = listSnapshot.docs
  //         .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //         .toList();
  //
  //     couponReportListForHC.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //     // ✅ Calculate VAT-inclusive total amount
  //     double totalAmountWithVat = 0.0;
  //
  //     if (couponReportListForHC.isNotEmpty) {
  //       for (final report in couponReportListForHC) {
  //         double itemAmount = report.couponAmountBook;
  //
  //         if (itemAmount == 0 && report.couponData.isNotEmpty) {
  //           final couponMap = Map<String, dynamic>.from(report.couponData);
  //
  //           double couponSubtotal = 0;
  //
  //           for (final entry in couponMap.entries) {
  //             final couponData = Map<String, dynamic>.from(entry.value);
  //
  //             final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
  //
  //             final price = (couponData['PRICE'] ?? 0).toDouble();
  //
  //             couponSubtotal += quantity * price;
  //           }
  //
  //           itemAmount = couponSubtotal;
  //         }
  //
  //         final String taxCategory =
  //             (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //                 .toUpperCase();
  //
  //         final bool isExcluding = taxCategory == 'EXCLUDING';
  //
  //         final double vatAmount = report.vatAmount;
  //
  //         if (isExcluding && itemAmount > 0 && vatAmount > 0) {
  //           totalAmountWithVat += itemAmount + vatAmount;
  //         } else {
  //           totalAmountWithVat += itemAmount;
  //         }
  //       }
  //     }
  //
  //     // ✅ Set final total
  //     if (couponReportListForHC.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     notifyListeners();
  //
  //     print("Head Cashier Coupon data fetched: "
  //         "Count=$totalCouponBookSaleCount, "
  //         "Amount=$totalCouponBookSaleAmount");
  //   } catch (e) {
  //     debugPrint("Error fetching coupon sales for Head Cashier: $e");
  //   }
  // }
/// backend function
  Future<void> fetchCouponSalesForHeadCashierNew(String regionId,
      DateTime startDate, DateTime endDate, String? routeNumber,
      {String? staffId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponSalesForHeadCashierNew',
    );
    print("🔥 [HC Telemetry] fetchCouponSalesForHeadCashierNew started (regionId=$regionId)");
    try {
      couponReportListForHC.clear();
      totalSalesCouponCount = 0;
      totalSalesCouponAmount = 0;
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;

      final startOfDay = startDate.toIso8601String();
      final endOfDay = endDate.toIso8601String();

      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri = Uri.parse("$backendUrl/api/coupon-sales-head-cashier").replace(
        queryParameters: {
          'regionId': regionId,
          'startDate': startOfDay,
          'endDate': endOfDay,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
          if (staffId != null && staffId.isNotEmpty)
            'staffId': staffId,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];

          // Parse list of reports
          if (data['couponReportListForHC'] != null) {
            final List<dynamic> list = data['couponReportListForHC'];
            couponReportListForHC = list
                .map((item) => SalesReportModelForSe.fromMap(Map<String, dynamic>.from(item)))
                .toList();
            await _enrichCouponReportCustomerCodes(couponReportListForHC);
          }

          // Parse totals
          totalCouponBookSaleCount = (data['totalCouponBookSaleCount'] ?? 0) as int;
          totalCouponBookSaleAmount = (data['totalCouponBookSaleAmount'] ?? 0.0).toDouble();

          print("✅ [HC Telemetry] fetchCouponSalesForHeadCashierNew completed: Count=$totalCouponBookSaleCount, Amount=$totalCouponBookSaleAmount");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception("Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [HC Telemetry] Error fetching coupon sales for Head Cashier: $e");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  Future<void> generateCouponBookSalePDF({
    required String dateText,
    required String routeNumber,
  }) async {
    await CouponBookSalePdfServiceHC().generateCouponBookSalePDF(
      reports: couponReportListForHC,
      dateText: dateText,
      routeNumber: routeNumber,
    );
  }

  Future<void> generateCouponBookSaleExcel({
    required String dateText,
    required String routeNumber,
  }) async {
    await CouponBookSaleExcelServiceHC().generateCouponBookSaleExcel(
      reports: couponReportListForHC,
      dateText: dateText,
      routeNumber: routeNumber,
    );
  }

  // String selectedCashierDate = '';
  // DateTime selectedCashierDateTime=DateTime.now();
  // void selectCashierDate(DateTime date) {
  //   selectedCashierDate = DateFormat('dd/MM/yyyy').format(date);
  //   selectedCashierDateTime=date;
  //   notifyListeners();
  // }

  List<Map<String, dynamic>> customersByPaymentTypeList = [];

//   Future<void> fetchCustomersByPaymentTypeForHeadCashier(
//       String fromWhere, String regionId, DateTime startDate, DateTime endDate,
//       {String? routeNumber, String? staffId}) async {
//     print(fromWhere + ' FRHJB RHJFR ');
//     customersByPaymentTypeList.clear();
//
//     final startOfDay =
//         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     QuerySnapshot<Map<String, dynamic>>? billsSnapshot;
//
//     Query<Map<String, dynamic>> billsQuery() {
//       Query<Map<String, dynamic>> q = db
//           .collection("BILLS")
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//       if (routeNumber != null && routeNumber.isNotEmpty) {
//         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//       }
//       if (staffId != null && staffId.isNotEmpty) {
//         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
//       }
//       return q;
//     }
//
//     Query<Map<String, dynamic>> serviceAgreementQuery() {
//       Query<Map<String, dynamic>> q = db
//           .collection("SERVICE_AGREEMENTS")
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//       if (routeNumber != null && routeNumber.isNotEmpty) {
//         q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//       }
//       if (staffId != null && staffId.isNotEmpty) {
//         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
//       }
//       return q;
//     }
//
//     switch (fromWhere) {
//       case "CASH":
//         billsSnapshot =
//             await billsQuery().where("CASH", isGreaterThan: 0).get();
//         break;
//
//       case "CARD":
//         billsSnapshot =
//             await billsQuery().where("CARD", isGreaterThan: 0).get();
//         break;
//
//       case "CREDIT":
//         billsSnapshot = await billsQuery().where("CUSTOMER_CATEGORY",
//             whereIn: ["Corporate Customer", "CORPORATE CUSTOMER"]).get();
//         break;
//
//       case "LOST":
//         billsSnapshot = await serviceAgreementQuery()
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .get();
//         break;
//
//       default:
//         break;
//     }
//     final serviceSnapshot = await serviceAgreementQuery().get();
//
//     customersByPaymentTypeList.clear();
//
//     if (billsSnapshot == null) return;
//
//     for (var doc in billsSnapshot.docs) {
//       print('${doc.id} Document ID');
//
//       final data = doc.data();
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       if (agreementType == "CANCEL" || (isCancelled && isLost)) {
//         continue;
//       }
//       double totalAmount = 0;
//
//       if (fromWhere == "LOST") {
//         totalAmount = (data["TOTAL_PRICE"] ?? 0).toDouble();
//       } else if (fromWhere == "CREDIT") {
//         totalAmount = (data["GRAND_TOTAL"] ?? 0).toDouble();
//       } else {
//         totalAmount = (data[fromWhere] ?? 0).toDouble();
//       }
//
//       List<Map<String, dynamic>> productsList = [];
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
// // ---------------- M_FOC BOTTLES (Added) ----------------
//       if (data.containsKey("M_FOC_BOTTLES")) {
//         final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//         if (mFoc > 0) {
//           productsList.add({
//             'productName': "M FOC Bottle",
//             'category': "FOC Bottle", // Grouping under same category
//             'price': 0.0,
//             'qty': mFoc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//         double price = 0.0;
//
//         // ---------------- AGREEMENT TYPES ----------------
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "NEW" || agreementType == "EXTRA") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "RETURN") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- MAIN WATER PRODUCT ----------------
//         if (mainQty > 0 && agreementType == "LOST") {
//           final name =
//           agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";
//
//           productsList.add({
//             'productName': name,
//             'category': name,
//             'price': price,
//             'qty': totalQty.toDouble(),
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//
//         // ---------------- EXTRA WATER PRODUCT ----------------
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       } else {
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         couponMap.forEach((key, value) {
//           if (value is Map) {
//             final coupon = Map<String, dynamic>.from(value);
//
//             productsList.add({
//               'productName': coupon["NAME"] ?? key,
//               'category': "Coupon",
//               'price': (coupon["PRICE"] ?? 0).toDouble(),
//               'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "",
//               'plan': "",
//               'productId': coupon["COUPON_ID"] ?? "",
//               'returnProductId': "",
//               'imageUrl': coupon["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//       }
//
//       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
//         final Map<String, dynamic> productsMap =
//         Map<String, dynamic>.from(data["PRODUCTS"]);
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
//             if (fromWhere == "LOST") {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'originalPrice': (product["ORIGINAL_PRICE"] ?? 0).toDouble(),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'billId': product["BILL_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             } else {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             }
//           }
//         });
//       }
//
//       customersByPaymentTypeList.add({
//         'customer name': data["CUSTOMER_NAME"] ?? "",
//         'route': data["ROUTE_NUMBER"] ?? "",
//         'customer phone': data["CUSTOMER_PHONE"] ?? "",
//         'customer id': data["CUSTOMER_ID"] ?? "",
//         'totalAmount': totalAmount,
//         // 'time': data["ADDED_BY_DATE"] != null
//         //     ? data["ADDED_BY_DATE"].toDate()
//         //     : DateTime.now(),
//         'products': productsList,
//         'time': data["ADDED_BY_DATE"] != null
//             ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//             : DateTime.now(),
//       });
//     }
//
//     for (var doc in serviceSnapshot.docs) {
//       final data = doc.data();
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//       if (agreementType == "LOST" &&
//           data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
//         List<Map<String, dynamic>> productsList = [];
//
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//
//           if (totalQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': "LOST",
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         final productsMap =
//         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//             ? Map<String, dynamic>.from(data["PRODUCTS"])
//             : {};
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final productName = product["NAME"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final plan = product["PLAN"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             productsList.add({
//               'productName': "$productName(Lost)",
//               'category': product["CATEGORY"] ?? "",
//               'price': (product["PRICE"] ?? 0).toDouble(),
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "LOST",
//               'plan': product["PLAN"] ?? "",
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'by card': 0.0,
//           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//
//         continue;
//       }
//
//       /// ---- VALID AGREEMENT FILTER ----
//       bool isValidService = agreementType == "CANCEL" ||
//           (agreementType == "LOST" && isCancelled && isLost);
//
//       if (!isValidService) continue;
//
//       List<Map<String, dynamic>> productsList = [];
//
//       // ---------------- FOC ----------------
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       // ---------------- FIVE GALLON ----------------
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//
//         // LOST CASE
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (mainQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // CANCEL CASE
//         if (agreementType == "CANCEL" && fromWhere != "LOST") {
//           print("wsdffffffffffffff");
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(cancel)",
//               'category': "Five Gallon Deposit(cancel)",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (facilityCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon(cancel)",
//               'category': "Five Gallon(cancel)",
//               'price': agreementType == "CANCEL" ? 0.0 : 20,
//               'qty': facilityCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           if (filled > 0) {
//             productsList.add({
//               'productName': "Water",
//               'category': "Water",
//               'price': price,
//               'qty': filled,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//       }
//
//       // ---------------- OTHER PRODUCTS ----------------
//       final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//           ? Map<String, dynamic>.from(data["PRODUCTS"])
//           : {};
//
//       productsMap.forEach((key, value) {
//         if (value is Map) {
//           final product = Map<String, dynamic>.from(value);
//           final plan = product["PLAN"] ?? "";
//           final category = product["CATEGORY"] ?? "";
//           final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//           ///  SKIP CONDITIONS
//           if ((category == "Accessories" && plan == "Facility") &&
//               (agreementType == "NEW" || agreementType == "EXTRA")) {
//             return;
//           }
//           final String productStatus =
//           (product["PRODUCT_STATUS"] ?? '').toString();
//           if (productStatus == 'COUPON_PRODUCT') return;
//           productsList.add({
//             'productName': product["NAME"] ?? "",
//             'category': product["CATEGORY"] ?? "",
//             'price': agreementType == "LOST"
//                 ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
//                 : (plan == "Facility"
//                 ? 0.0
//                 : (product["PRICE"] ?? 0).toDouble()),
//             'qty': (product["QUANTITY"] ?? 0).toDouble(),
//             'agreementType': product["AGREEMENT_TYPE"] ?? "",
//             'plan': plan,
//             'productId': product["PRODUCT_ID"] ?? "",
//             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//             'imageUrl': product["IMAGE_URL"] ?? "",
//           });
//         }
//       });
//
//       if (agreementType == "CANCEL" && fromWhere != "LOST") {
//         print("eeeeeeeeeeeeeee");
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else if (agreementType == "LOST") {
//         print("fffffffffffffffff");
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else {
//         print("rggggggggggggggggg");
//
//         continue;
//       }
//     }
//
//     notifyListeners();
//   }


//   Future<void> fetchCustomersByPaymentTypeForCashier(
//       String fromWhere,
//       String regionId,
//       String routeNumber,
//       DateTime startDate,
//       DateTime endDate,
//       {String? staffId}) async {
//     print(fromWhere + ' FRHJB RHJFR ');
//     customersByPaymentTypeList.clear();
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? cashierId = prefs.getString("userId");
//
//     Map<String, String> executiveNames = {};
//     Map<String, String> executiveIds = {};
//
//     try {
//       final executivesSnapshot = await db
//           .collection("STAFF_DETAILS")
//           .where("STAFF_REGION_ID", isEqualTo: regionId)
//           .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
//           .where("STATUS", isEqualTo: "ACTIVE")
//           .get();
//
//       for (var doc in executivesSnapshot.docs) {
//         final data = doc.data();
//         final name = data['STAFF_NAME']?.toString() ?? '';
//         final sid = data['STAFF_ID']?.toString() ?? '';
//         final routes = data['STAFF_ROUTE'] ?? [];
//
//         if (routes is List) {
//           for (var r in routes) {
//             executiveNames[r.toString().trim()] = name;
//             executiveIds[r.toString().trim()] = sid;
//           }
//         }
//       }
//     } catch (e) {
//       print("Error fetching executives for region: $e");
//     }
//     // QuerySnapshot<Map<String, dynamic>>? billsSnapshot;
//     final startOfDay =
//         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     var billQuery;
//     switch (fromWhere) {
//       case "CASH":
//         billQuery = db
//             .collection('BILLS')
//             .where("SETTLED_BY", isEqualTo: cashierId)
//             // .where("REGION_ID", isEqualTo: regionId)
//             .where("CASH", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//         break;
//
//       case "CARD":
//         billQuery = db
//             .collection('BILLS')
//             .where("SETTLED_BY", isEqualTo: cashierId)
//             // .where("REGION_ID", isEqualTo: regionId)
//             .where("CARD", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//         break;
//
//       case "CREDIT":
//         billQuery = db
//             .collection('BILLS')
//             .where("SETTLED_BY", isEqualTo: cashierId)
//             // .where("REGION_ID", isEqualTo: regionId)
//             .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//         break;
//
//       case "LOST":
//         billQuery = db
//             .collection("SERVICE_AGREEMENTS")
//             .where("SETTLED_BY", isEqualTo: cashierId)
//             // .where("REGION_ID", isEqualTo: regionId)
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//         break;
//
//       default:
//         break;
//     }
//     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
//       billQuery = billQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//     }
//
//     final billsSnapshot = await billQuery.get();
//
//     var serviceQuery = db
//         .collection('SERVICE_AGREEMENTS')
//         .where("SETTLED_BY", isEqualTo: cashierId)
//         // .where("REGION_ID", isEqualTo: regionId)
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate);
//
//     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
//       serviceQuery = serviceQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//     }
//
//     final serviceSnapshot = await serviceQuery.get();
//
//     customersByPaymentTypeList.clear();
//
//     if (billsSnapshot == null) return;
//
//     for (var doc in billsSnapshot.docs) {
//       print('${doc.id} Document ID');
//
//       final data = doc.data();
//       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
//       final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
//       final String execId = executiveIds[route] ?? '';
//       final String sid = execId.isNotEmpty ? execId : originalId;
//
//       if (staffId != null && staffId.isNotEmpty && sid != staffId) {
//         continue;
//       }
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       if (agreementType == "CANCEL" || (isCancelled && isLost)) {
//         continue;
//       }
//       double totalAmount = 0;
//
//       if (fromWhere == "LOST") {
//         totalAmount = (data["TOTAL_PRICE"] ?? 0).toDouble();
//       } else if (fromWhere == "CREDIT") {
//         totalAmount = (data["GRAND_TOTAL"] ?? 0).toDouble();
//       } else {
//         totalAmount = (data[fromWhere] ?? 0).toDouble();
//       }
//
//       List<Map<String, dynamic>> productsList = [];
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
// // ---------------- M_FOC BOTTLES (Added) ----------------
//       if (data.containsKey("M_FOC_BOTTLES")) {
//         final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//         if (mFoc > 0) {
//           productsList.add({
//             'productName': "M FOC Bottle",
//             'category': "FOC Bottle", // Grouping under same category
//             'price': 0.0,
//             'qty': mFoc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//         double price = 0.0;
//
//         // ---------------- AGREEMENT TYPES ----------------
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "NEW" || agreementType == "EXTRA") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "RETURN") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- MAIN WATER PRODUCT ----------------
//         if (mainQty > 0 && agreementType == "LOST") {
//           final name =
//               agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";
//
//           productsList.add({
//             'productName': name,
//             'category': name,
//             'price': price,
//             'qty': totalQty.toDouble(),
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//
//         // ---------------- EXTRA WATER PRODUCT ----------------
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       } else {
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       // final filledBottles = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toInt();
//       //
//       // if (filledBottles > 0) {
//       //   double waterPrice = 0.0;
//       //   String productName = "Water";
//       //
//       //   if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//       //     final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//       //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
//       //
//       //     if (agreementType == "LOST") {
//       //       productName = "Five Gallon Bottle(Lost)";
//       //       waterPrice = (fg["DEPOSIT_PRICE"] ?? 0).toDouble();
//       //     } else {
//       //       waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//       //     }
//       //   } else {
//       //     waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//       //   }
//       // //
//       //   productsList.add({
//       //     'productName': productName,
//       //     'category': productName == "Water" ? "Water" : "Five Gallon Bottle(Lost)",
//       //     'price': waterPrice,
//       //     'qty': filledBottles.toDouble(),
//       //     'agreementType': "",
//       //     'plan': "",
//       //     'productId': "",
//       //     'returnProductId': "",
//       //     'imageUrl': "",
//       //   });
//       // }
//       //
//       // if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
//       //   final Map<String, dynamic> productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
//       //
//       //   productsMap.forEach((key, value) {
//       //     if (value is Map) {
//       //       final product = Map<String, dynamic>.from(value);
//       //       final plan = product["PLAN"] ?? "";
//       //
//       //       productsList.add({
//       //         'productName': product["NAME"] ?? "",
//       //         'category': product["CATEGORY"] ?? "",
//       //         'price': plan == "Facility" ? 0.0 : (product["PRICE"] ?? 0).toDouble(),
//       //         'qty': (product["QUANTITY"] ?? 0).toDouble(),
//       //         'agreementType': product["AGREEMENT_TYPE"] ?? "",
//       //         'plan': plan,
//       //         'productId': product["PRODUCT_ID"] ?? "",
//       //         'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//       //         'imageUrl': product["IMAGE_URL"] ?? "",
//       //       });
//       //     }
//       //   });
//       // }
//
//       if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         couponMap.forEach((key, value) {
//           if (value is Map) {
//             final coupon = Map<String, dynamic>.from(value);
//
//             productsList.add({
//               'productName': coupon["NAME"] ?? key,
//               'category': "Coupon",
//               'price': (coupon["PRICE"] ?? 0).toDouble(),
//               'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "",
//               'plan': "",
//               'productId': coupon["COUPON_ID"] ?? "",
//               'returnProductId': "",
//               'imageUrl': coupon["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//       }
//
//       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
//         final Map<String, dynamic> productsMap =
//             Map<String, dynamic>.from(data["PRODUCTS"]);
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//                 (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
//             if (fromWhere == "LOST") {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                           ? 0.0
//                           : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                           ? 0.0
//                           : (product["PRICE"] ?? 0).toDouble()),
//                   'originalPrice': (product["ORIGINAL_PRICE"] ?? 0).toDouble(),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'billId': product["BILL_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             } else {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                           ? 0.0
//                           : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                           ? 0.0
//                           : (product["PRICE"] ?? 0).toDouble()),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             }
//           }
//         });
//       }
//
//       customersByPaymentTypeList.add({
//         'customer name': data["CUSTOMER_NAME"] ?? "",
//         'route': data["ROUTE_NUMBER"] ?? "",
//         'customer phone': data["CUSTOMER_PHONE"] ?? "",
//         'customer id': data["CUSTOMER_ID"] ?? "",
//         'totalAmount': totalAmount,
//         // 'time': data["ADDED_BY_DATE"] != null
//         //     ? data["ADDED_BY_DATE"].toDate()
//         //     : DateTime.now(),
//         'products': productsList,
//         'time': data["ADDED_BY_DATE"] != null
//             ? (data["ADDED_BY_DATE"] is Timestamp
//                 ? data["ADDED_BY_DATE"].toDate()
//                 : DateTime.parse(data["ADDED_BY_DATE"]))
//             : DateTime.now(),
//       });
//     }
//     // cancelled with lost and cancel
//     for (var doc in serviceSnapshot.docs) {
//       final data = doc.data();
//       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
//       final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
//       final String execId = executiveIds[route] ?? '';
//       final String sid = execId.isNotEmpty ? execId : originalId;
//
//       if (staffId != null && staffId.isNotEmpty && sid != staffId) {
//         continue;
//       }
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//       if (agreementType == "LOST" &&
//           data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
//         List<Map<String, dynamic>> productsList = [];
//
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//
//           if (totalQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': "LOST",
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         final productsMap =
//             (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//                 ? Map<String, dynamic>.from(data["PRODUCTS"])
//                 : {};
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final productName = product["NAME"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final plan = product["PLAN"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//                 (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             productsList.add({
//               'productName': "$productName(Lost)",
//               'category': product["CATEGORY"] ?? "",
//               'price': (product["PRICE"] ?? 0).toDouble(),
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "LOST",
//               'plan': product["PLAN"] ?? "",
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'by card': 0.0,
//           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? (data["ADDED_BY_DATE"] is Timestamp
//                   ? data["ADDED_BY_DATE"].toDate()
//                   : DateTime.parse(data["ADDED_BY_DATE"]))
//               : DateTime.now(),
//           'products': productsList,
//         });
//
//         continue;
//       }
//
//       /// ---- VALID AGREEMENT FILTER ----
//       bool isValidService = agreementType == "CANCEL" ||
//           (agreementType == "LOST" && isCancelled && isLost);
//
//       if (!isValidService) continue;
//
//       List<Map<String, dynamic>> productsList = [];
//
//       // ---------------- FOC ----------------
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       // ---------------- FIVE GALLON ----------------
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//
//         // LOST CASE
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (mainQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // CANCEL CASE
//         if (agreementType == "CANCEL" && fromWhere != "LOST") {
//           print("wsdffffffffffffff");
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(cancel)",
//               'category': "Five Gallon Deposit(cancel)",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (facilityCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon(cancel)",
//               'category': "Five Gallon(cancel)",
//               'price': agreementType == "CANCEL" ? 0.0 : 20,
//               'qty': facilityCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           if (filled > 0) {
//             productsList.add({
//               'productName': "Water",
//               'category': "Water",
//               'price': price,
//               'qty': filled,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//       }
//
//       // ---------------- OTHER PRODUCTS ----------------
//       final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//           ? Map<String, dynamic>.from(data["PRODUCTS"])
//           : {};
//
//       productsMap.forEach((key, value) {
//         if (value is Map) {
//           final product = Map<String, dynamic>.from(value);
//           final plan = product["PLAN"] ?? "";
//           final category = product["CATEGORY"] ?? "";
//           final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//           ///  SKIP CONDITIONS
//           if ((category == "Accessories" && plan == "Facility") &&
//               (agreementType == "NEW" || agreementType == "EXTRA")) {
//             return;
//           }
//           final String productStatus =
//               (product["PRODUCT_STATUS"] ?? '').toString();
//           if (productStatus == 'COUPON_PRODUCT') return;
//           productsList.add({
//             'productName': product["NAME"] ?? "",
//             'category': product["CATEGORY"] ?? "",
//             'price': agreementType == "LOST"
//                 ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
//                 : (plan == "Facility"
//                     ? 0.0
//                     : (product["PRICE"] ?? 0).toDouble()),
//             'qty': (product["QUANTITY"] ?? 0).toDouble(),
//             'agreementType': product["AGREEMENT_TYPE"] ?? "",
//             'plan': plan,
//             'productId': product["PRODUCT_ID"] ?? "",
//             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//             'imageUrl': product["IMAGE_URL"] ?? "",
//           });
//         }
//       });
//
//       if (agreementType == "CANCEL" && fromWhere != "LOST") {
//         print("eeeeeeeeeeeeeee");
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? (data["ADDED_BY_DATE"] is Timestamp
//                   ? data["ADDED_BY_DATE"].toDate()
//                   : DateTime.parse(data["ADDED_BY_DATE"]))
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else if (agreementType == "LOST") {
//         print("fffffffffffffffff");
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? (data["ADDED_BY_DATE"] is Timestamp
//                   ? data["ADDED_BY_DATE"].toDate()
//                   : DateTime.parse(data["ADDED_BY_DATE"]))
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else {
//         print("rggggggggggggggggg");
//
//         continue;
//       }
//     }
//
//     notifyListeners();
//   }
/// backend function
  Future<void> fetchCustomersByPaymentTypeForHeadCashier(
      String fromWhere, String regionId, DateTime startDate, DateTime endDate,
      {String? routeNumber, String? staffId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByPaymentTypeForHeadCashier',
      customTag: fromWhere,
    );
    print("🔥 [HC Telemetry] fetchCustomersByPaymentTypeForHeadCashier started (fromWhere=$fromWhere, regionId=$regionId)");
    customersByPaymentTypeList.clear();

    final startOfDay = startDate.toIso8601String();
    final endOfDay = endDate.toIso8601String();

    try {
      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri = Uri.parse("$backendUrl/api/customers-by-payment-type-head-cashier").replace(
        queryParameters: {
          'fromWhere': fromWhere,
          'regionId': regionId,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
          if (staffId != null && staffId.isNotEmpty)
            'staffId': staffId,
          'startDate': startOfDay,
          'endDate': endOfDay,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final List<dynamic> dataList = responseData['data'];

          customersByPaymentTypeList = dataList.map((item) {
            final mapItem = Map<String, dynamic>.from(item);
            // Parse time from String to DateTime
            if (mapItem['time'] != null) {
              mapItem['time'] = DateTime.tryParse(mapItem['time'].toString()) ?? DateTime.now();
            } else {
              mapItem['time'] = DateTime.now();
            }

            // Cast products list
            if (mapItem['products'] != null) {
              mapItem['products'] = List<Map<String, dynamic>>.from(
                  (mapItem['products'] as List).map((p) => Map<String, dynamic>.from(p))
              );
            } else {
              mapItem['products'] = <Map<String, dynamic>>[];
            }
            final rawCustCode = (mapItem['customer code'] ??
                    mapItem['CUSTOMER_CODE'] ??
                    mapItem['customerCode'] ??
                    mapItem['customer_code'] ??
                    mapItem['CUST_CODE'] ??
                    mapItem['CUSTOMER_NUMBER'] ??
                    '')
                .toString()
                .trim();
            final rawCustId = (mapItem['customer id'] ??
                    mapItem['CUSTOMER_ID'] ??
                    '')
                .toString()
                .trim();
            mapItem['customer id'] = rawCustId;
            mapItem['customer code'] = rawCustCode.isNotEmpty ? rawCustCode : rawCustId;
            mapItem['CUSTOMER_CODE'] = mapItem['customer code'];

            String cardTypeVal = (mapItem['paymentMethod'] ??
                    mapItem['payment_method'] ??
                    mapItem['cardType'] ??
                    mapItem['card_type'] ??
                    mapItem['cardPaymentType'] ??
                    (mapItem['CARD_TYPE'] is Map
                        ? (mapItem['CARD_TYPE']['TYPE'] ?? mapItem['CARD_TYPE']['type'])
                        : mapItem['CARD_TYPE']) ??
                    (mapItem['BANK_TYPE'] is Map
                        ? (mapItem['BANK_TYPE']['TYPE'] ?? mapItem['BANK_TYPE']['type'])
                        : mapItem['BANK_TYPE']) ??
                    mapItem['PAYMENT_TYPE'] ??
                    mapItem['payment_type'] ??
                    '')
                .toString()
                .trim();

            String refCode = '';
            void checkAndSetRef(dynamic val) {
              if (refCode.isNotEmpty) return;
              if (val == null) return;
              final s = val.toString().trim();
              if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
                refCode = s;
              }
            }

            checkAndSetRef(mapItem['REFERENCE_CODE']);
            checkAndSetRef(mapItem['reference_code']);
            checkAndSetRef(mapItem['referenceCode']);
            checkAndSetRef(mapItem['PAYMENT_REFERENCE']);
            checkAndSetRef(mapItem['REFERENCE_NO']);
            checkAndSetRef(mapItem['REF_CODE']);
            checkAndSetRef(mapItem['ref_code']);

            String pStatus = '';
            void checkAndSetStatus(dynamic val) {
              if (pStatus.isNotEmpty) return;
              if (val == null) return;
              final s = val.toString().trim();
              if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
                pStatus = s;
              }
            }

            final upperMethod = cardTypeVal.toUpperCase();
            if (upperMethod.contains('LINK')) {
              checkAndSetStatus(mapItem['PAYMENT_LINK_STATUS']);
              checkAndSetStatus(mapItem['paymentLinkStatus']);
            } else if (upperMethod.contains('BANK') || upperMethod.contains('TRANSFER')) {
              checkAndSetStatus(mapItem['BANK_TRANSFER_STATUS']);
              checkAndSetStatus(mapItem['bankTransferStatus']);
            }
            checkAndSetStatus(mapItem['paymentStatus']);
            checkAndSetStatus(mapItem['PAYMENT_STATUS']);
            checkAndSetStatus(mapItem['PAYMENT_LINK_STATUS']);
            checkAndSetStatus(mapItem['BANK_TRANSFER_STATUS']);
            checkAndSetStatus(mapItem['paymentLinkStatus']);
            checkAndSetStatus(mapItem['bankTransferStatus']);
            checkAndSetStatus(mapItem['STATUS']);
            checkAndSetStatus(mapItem['status']);

            mapItem['REFERENCE_CODE'] = refCode;
            mapItem['reference_code'] = refCode;
            mapItem['referenceCode'] = refCode;
            final confRef = (mapItem['CONFIRMED_REFERENCE_CODE'] ??
                    mapItem['confirmed_reference_code'] ??
                    mapItem['confirmedReferenceCode'] ??
                    mapItem['CONFIRMED_REF_CODE'] ??
                    mapItem['CONFIRMED_REFERENCE_NO'] ??
                    '')
                .toString()
                .trim();
            mapItem['CONFIRMED_REFERENCE_CODE'] = confRef;
            mapItem['confirmed_reference_code'] = confRef;
            mapItem['confirmedReferenceCode'] = confRef;
            mapItem['PAYMENT_LINK_STATUS'] = (mapItem['PAYMENT_LINK_STATUS'] ?? mapItem['paymentLinkStatus'] ?? '').toString().trim();
            mapItem['BANK_TRANSFER_STATUS'] = (mapItem['BANK_TRANSFER_STATUS'] ?? mapItem['bankTransferStatus'] ?? '').toString().trim();
            mapItem['paymentStatus'] = pStatus;
            mapItem['PAYMENT_STATUS'] = pStatus;
            mapItem['paymentMethod'] = cardTypeVal;
            mapItem['payment_method'] = cardTypeVal;
            mapItem['cardType'] = cardTypeVal;
            mapItem['card_type'] = cardTypeVal;

            String bId = (mapItem['document_id'] ??
                    mapItem['documentId'] ??
                    mapItem['billId'] ??
                    mapItem['BILL_ID'] ??
                    mapItem['docId'] ??
                    '')
                .toString()
                .trim();
            if (bId.isEmpty && mapItem['products'] is List) {
              for (var p in (mapItem['products'] as List)) {
                if (p is Map && (p['billId'] ?? '').toString().trim().isNotEmpty) {
                  bId = p['billId'].toString().trim();
                  break;
                }
              }
            }
            mapItem['billId'] = bId;
            mapItem['document_id'] = bId;

            return mapItem;
          }).toList();

          await _enrichCustomerCodes(customersByPaymentTypeList);
          if (fromWhere == 'ONLINE') {
            await _enrichOnlinePaymentDetails(
              customersByPaymentTypeList,
              regionId,
              startDate,
              endDate,
              routeNumber: routeNumber,
              staffId: staffId,
            );
          }

          print("✅ [HC Telemetry] fetchCustomersByPaymentTypeForHeadCashier completed: ${customersByPaymentTypeList.length} records");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception("Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (error, stackTrace) {
      session.trackError(error.toString(), stackTrace);
      print("❌ [HC Telemetry] Error in fetchCustomersByPaymentTypeForHeadCashier: $error");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  /// backend function


  Future<void> fetchCustomersByPaymentTypeForCashier(
      String fromWhere,
      String regionId,
      String routeNumber,
      DateTime startDate,
      DateTime endDate,
      {String? staffId}) async {
    print('$fromWhere FRHJB RHJFR (API Version)');
    customersByPaymentTypeList.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");

    if (cashierId == null) {
      print("Error: Cashier ID not found in SharedPreferences");
      return;
    }

    // Format dates to ISO strings for API request
    String startStr = startDate.toIso8601String();
    String endStr = endDate.toIso8601String();

    // Construct the endpoint URI
    // NOTE: Please define or replace "baseUrl" with your actual backend server base URL.
    final uri = Uri.parse("$backendUrl/api/customers-by-payment-type-cashier").replace(
      queryParameters: {
        "fromWhere": fromWhere,
        "regionId": regionId,
        "routeNumber": routeNumber,
        "startDate": startStr,
        "endDate": endStr,
        "staffId": staffId ?? "",
        "cashierId": cashierId,
      },
    );

    try {
      print("Requesting: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final List<dynamic> dataList = decoded['data'] ?? [];

          List<Map<String, dynamic>> mappedList = [];
          for (var item in dataList) {
            if (item is Map) {
              final Map<String, dynamic> rawCustomer = Map<String, dynamic>.from(item);

              // Map products list
              final List<dynamic> rawProducts = rawCustomer['products'] ?? [];
              List<Map<String, dynamic>> productsList = [];
              for (var rawProd in rawProducts) {
                if (rawProd is Map) {
                  final Map<String, dynamic> prodMap = Map<String, dynamic>.from(rawProd);
                  productsList.add({
                    'productName': prodMap['productName'] ?? '',
                    'category': prodMap['category'] ?? '',
                    'price': (prodMap['price'] ?? 0).toDouble(),
                    'qty': (prodMap['qty'] ?? 0).toDouble(),
                    'agreementType': prodMap['agreementType'] ?? '',
                    'plan': prodMap['plan'] ?? '',
                    'productId': prodMap['productId'] ?? '',
                    'returnProductId': prodMap['returnProductId'] ?? '',
                    'imageUrl': prodMap['imageUrl'] ?? '',
                    if (prodMap.containsKey('originalPrice'))
                      'originalPrice': (prodMap['originalPrice'] ?? 0).toDouble(),
                    if (prodMap.containsKey('billId'))
                      'billId': prodMap['billId'] ?? '',
                  });
                }
              }

              // Parse datetime string back to DateTime object
              DateTime timeVal = DateTime.now();
              if (rawCustomer['time'] != null) {
                try {
                  timeVal = DateTime.parse(rawCustomer['time'].toString());
                } catch (e) {
                  print("Error parsing datetime: ${rawCustomer['time']}, error: $e");
                }
              }
              print(rawCustomer['cardType'] );
              print("rawCustomer['cardType'] ");

              String cardTypeVal = (rawCustomer['cardType'] ??
                      rawCustomer['card_type'] ??
                      rawCustomer['paymentMethod'] ??
                      rawCustomer['payment_method'] ??
                      rawCustomer['cardPaymentType'] ??
                      (rawCustomer['CARD_TYPE'] is Map
                          ? rawCustomer['CARD_TYPE']['TYPE']
                          : rawCustomer['CARD_TYPE']) ??
                      (rawCustomer['BANK_TYPE'] is Map
                          ? rawCustomer['BANK_TYPE']['TYPE']
                          : rawCustomer['BANK_TYPE']) ??
                      '')
                  .toString();

              String bId = (rawCustomer['document_id'] ??
                      rawCustomer['documentId'] ??
                      rawCustomer['billId'] ??
                      rawCustomer['BILL_ID'] ??
                      rawCustomer['docId'] ??
                      '')
                  .toString()
                  .trim();
              if (bId.isEmpty && productsList.isNotEmpty) {
                for (var p in productsList) {
                  if ((p['billId'] ?? '').toString().trim().isNotEmpty) {
                    bId = p['billId'].toString().trim();
                    break;
                  }
                }
              }

              final confRefCode = (rawCustomer['CONFIRMED_REFERENCE_CODE'] ??
                      rawCustomer['confirmed_reference_code'] ??
                      rawCustomer['confirmedReferenceCode'] ??
                      rawCustomer['CONFIRMED_REF_CODE'] ??
                      rawCustomer['CONFIRMED_REFERENCE_NO'] ??
                      '')
                  .toString()
                  .trim();

              mappedList.add({
                'billId': bId,
                'document_id': bId,
                'customer name': rawCustomer['customer name'] ?? rawCustomer['CUSTOMER_NAME'] ?? '',
                'route': rawCustomer['route'] ?? rawCustomer['ROUTE_NUMBER'] ?? '',
                'customer phone': rawCustomer['customer phone'] ?? rawCustomer['CUSTOMER_PHONE'] ?? '',
                'customer id': rawCustomer['customer id'] ?? rawCustomer['CUSTOMER_ID'] ?? '',
                'customer code': (rawCustomer['customer code'] ??
                    rawCustomer['CUSTOMER_CODE'] ??
                    rawCustomer['customerCode'] ??
                    rawCustomer['customer_code'] ??
                    rawCustomer['CUST_CODE'] ??
                    rawCustomer['CUSTOMER_NUMBER'] ??
                    rawCustomer['customer id'] ??
                    rawCustomer['CUSTOMER_ID'] ??
                    '')
                    .toString(),
                'CUSTOMER_CODE': (rawCustomer['customer code'] ??
                    rawCustomer['CUSTOMER_CODE'] ??
                    rawCustomer['customerCode'] ??
                    rawCustomer['customer_code'] ??
                    rawCustomer['CUST_CODE'] ??
                    rawCustomer['CUSTOMER_NUMBER'] ??
                    rawCustomer['customer id'] ??
                    rawCustomer['CUSTOMER_ID'] ??
                    '')
                    .toString(),
                'totalAmount': (rawCustomer['totalAmount'] ?? rawCustomer['TOTAL_BILL_AMOUNT'] ?? 0).toDouble(),
                'time': timeVal,
                'products': productsList,
                'cardType': cardTypeVal,
                'card_type': rawCustomer['card_type'] ?? cardTypeVal,
                'CARD_TYPE': rawCustomer['CARD_TYPE'] ?? cardTypeVal,
                'paymentMethod': cardTypeVal,
                'payment_method': rawCustomer['payment_method'] ?? cardTypeVal,
                'BANK_TYPE': rawCustomer['BANK_TYPE'],
                'REFERENCE_CODE': (rawCustomer['REFERENCE_CODE'] ??
                        rawCustomer['reference_code'] ??
                        rawCustomer['referenceCode'] ??
                        rawCustomer['PAYMENT_REFERENCE'] ??
                        rawCustomer['REFERENCE_NO'] ??
                        rawCustomer['REF_CODE'] ??
                        '')
                    .toString()
                    .trim(),
                'CONFIRMED_REFERENCE_CODE': confRefCode,
                'confirmed_reference_code': confRefCode,
                'confirmedReferenceCode': confRefCode,
                'PAYMENT_LINK_STATUS': (rawCustomer['PAYMENT_LINK_STATUS'] ?? '').toString().trim(),
                'BANK_TRANSFER_STATUS': (rawCustomer['BANK_TRANSFER_STATUS'] ?? '').toString().trim(),
                'paymentStatus': (rawCustomer['PAYMENT_LINK_STATUS'] ??
                        rawCustomer['BANK_TRANSFER_STATUS'] ??
                        rawCustomer['PAYMENT_STATUS'] ??
                        rawCustomer['paymentStatus'] ??
                        '')
                    .toString()
                    .trim(),
                if (rawCustomer.containsKey('by cash'))
                  'by cash': (rawCustomer['by cash'] ?? 0).toDouble(),
                if (rawCustomer.containsKey('by card'))
                  'by card': (rawCustomer['by card'] ?? 0).toDouble(),
              });
            }
          }

          customersByPaymentTypeList = mappedList;
          await _enrichCustomerCodes(customersByPaymentTypeList);
          if (fromWhere == 'ONLINE') {
            await _enrichOnlinePaymentDetails(
              customersByPaymentTypeList,
              regionId,
              startDate,
              endDate,
              routeNumber: routeNumber,
              staffId: staffId,
            );
          }
          if (fromWhere == 'CARD') {
            totalCountByCard = mappedList.length;
            totalSalesByCardAmount = mappedList.fold(
                0.0, (sum, item) => sum + ((item['totalAmount'] ?? 0.0) as double));
          }
          print("Successfully fetched ${customersByPaymentTypeList.length} customers via API.");
        } else {
          final msg = decoded != null ? decoded['message'] : 'Unknown error';
          print("API returned success false: $msg");
        }
      } else {
        print("API request failed with status code: ${response.statusCode}");
        print("Response body: ${response.body}");
      }
    } catch (e, stackTrace) {
      print("Exception in fetchCustomersByPaymentTypeForCashier API call: $e");
      print(stackTrace);
    }

    notifyListeners();
  }

  Future<void> _enrichCustomerCodes(List<Map<String, dynamic>> list) async {
    final idsToFetch = <String>{};
    for (var item in list) {
      final code = (item['customer code'] ?? item['CUSTOMER_CODE'] ?? '').toString().trim();
      final id = (item['customer id'] ?? item['CUSTOMER_ID'] ?? '').toString().trim();
      // If code is empty or equals the ID (meaning it fell back to ID and needs enrichment from database)
      if (id.isNotEmpty && (code.isEmpty || code == id)) {
        idsToFetch.add(id);
      }
    }

    if (idsToFetch.isEmpty) return;

    final Map<String, String> resolved = {};
    final idList = idsToFetch.toList();

    // Direct document lookups using doc(id).get() in parallel chunks of 20
    for (var i = 0; i < idList.length; i += 20) {
      final chunk = idList.sublist(i, (i + 20 > idList.length) ? idList.length : i + 20);
      final results = await Future.wait(
        chunk.map((id) async {
          try {
            final doc = await db.collection("CUSTOMERS").doc(id).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data()!;
              final code = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_NUMBER'] ??
                      data['CUST_CODE'] ??
                      data['customerCode'] ??
                      data['customer_code'] ??
                      '')
                  .toString()
                  .trim();
              if (code.isNotEmpty) {
                return MapEntry(id, code);
              }
            }
          } catch (e) {
            debugPrint("Error fetching customer doc $id: $e");
          }
          return null;
        }),
      );

      for (var entry in results) {
        if (entry != null) {
          resolved[entry.key] = entry.value;
        }
      }
    }

    // For any IDs not found by documentId, try querying by CUSTOMER_ID field
    final remainingIds = idList.where((id) => !resolved.containsKey(id)).toList();
    if (remainingIds.isNotEmpty) {
      for (var i = 0; i < remainingIds.length; i += 10) {
        final chunk = remainingIds.sublist(i, (i + 10 > remainingIds.length) ? remainingIds.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_ID", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final custId = (data['CUSTOMER_ID'] ?? doc.id).toString().trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    data['customerCode'] ??
                    data['customer_code'] ??
                    '')
                .toString()
                .trim();
            if (code.isNotEmpty) {
              resolved[custId] = code;
              resolved[doc.id] = code;
            }
          }
        } catch (e) {
          debugPrint("Error fetching by CUSTOMER_ID in CUSTOMERS: $e");
        }
      }
    }

    // Update list with resolved customer codes
    for (var item in list) {
      final id = (item['customer id'] ?? item['CUSTOMER_ID'] ?? '').toString().trim();
      if (resolved.containsKey(id) && resolved[id]!.isNotEmpty) {
        item['customer code'] = resolved[id]!;
        item['CUSTOMER_CODE'] = resolved[id]!;
      }
    }
  }

  Future<void> _enrichOnlinePaymentDetails(
      List<Map<String, dynamic>> list, String regionId, DateTime startDate, DateTime endDate,
      {String? routeNumber, String? staffId}) async {
    final itemsNeedingEnrichment = list.where((item) {
      final ref = (item['REFERENCE_CODE'] ?? '').toString().trim();
      final status = (item['paymentStatus'] ?? '').toString().trim();
      final confRef = (item['CONFIRMED_REFERENCE_CODE'] ?? '').toString().trim();
      return ref.isEmpty || status.isEmpty || confRef.isEmpty;
    }).toList();

    if (itemsNeedingEnrichment.isEmpty) return;

    final billsToFetch = <String>{};
    for (var item in itemsNeedingEnrichment) {
      final bId = (item['billId'] ?? item['document_id'] ?? item['BILL_ID'] ?? item['docId'] ?? '').toString().trim();
      if (bId.isNotEmpty) {
        billsToFetch.add(bId);
      }
    }

    final Map<String, Map<String, dynamic>> billDataMap = {};
    final Set<String> usedBillDocIds = {};

    if (billsToFetch.isNotEmpty) {
      final idList = billsToFetch.toList();
      for (var i = 0; i < idList.length; i += 20) {
        final chunk = idList.sublist(i, (i + 20 > idList.length) ? idList.length : i + 20);
        final results = await Future.wait(
          chunk.map((id) async {
            try {
              final doc = await db.collection("BILLS").doc(id).get();
              if (doc.exists && doc.data() != null) {
                return MapEntry(id, doc.data()!);
              }
            } catch (e) {
              debugPrint("Error fetching bill doc $id: $e");
            }
            return null;
          }),
        );
        for (var entry in results) {
          if (entry != null) {
            billDataMap[entry.key] = entry.value;
          }
        }
      }

      for (var item in itemsNeedingEnrichment) {
        final bId = (item['billId'] ?? item['document_id'] ?? item['BILL_ID'] ?? item['docId'] ?? '').toString().trim();
        if (bId.isNotEmpty && billDataMap.containsKey(bId)) {
          _applyBillDataToItem(item, billDataMap[bId]!);
          usedBillDocIds.add(bId);
        }
      }
    }

    final stillNeeding = itemsNeedingEnrichment.where((item) {
      final bId = (item['billId'] ?? item['document_id'] ?? item['BILL_ID'] ?? item['docId'] ?? '').toString().trim();
      if (bId.isNotEmpty && usedBillDocIds.contains(bId)) {
        return false;
      }
      final ref = (item['REFERENCE_CODE'] ?? '').toString().trim();
      final status = (item['paymentStatus'] ?? '').toString().trim();
      final confRef = (item['CONFIRMED_REFERENCE_CODE'] ?? '').toString().trim();
      return ref.isEmpty || status.isEmpty || confRef.isEmpty;
    }).toList();

    if (stillNeeding.isNotEmpty) {
      try {
        final startStr = "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
        final endStr = "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

        Query<Map<String, dynamic>> q = db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("BANK_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

        if (routeNumber != null && routeNumber.isNotEmpty) {
          q = q.where("ROUTE_NUMBER", isEqualTo: routeNumber);
        }
        if (staffId != null && staffId.isNotEmpty) {
          q = q.where("ADDED_BY_ID", isEqualTo: staffId);
        }

        final snap = await q.get();
        for (var doc in snap.docs) {
          billDataMap[doc.id] = doc.data();
        }

        for (var item in stillNeeding) {
          final bId = (item['billId'] ?? item['document_id'] ?? item['BILL_ID'] ?? item['docId'] ?? '').toString().trim();
          if (bId.isNotEmpty && billDataMap.containsKey(bId)) {
            if (!usedBillDocIds.contains(bId)) {
              _applyBillDataToItem(item, billDataMap[bId]!);
              usedBillDocIds.add(bId);
            }
            continue;
          }

          final custId = (item['customer id'] ?? item['CUSTOMER_ID'] ?? '').toString().trim();
          final amount = (item['totalAmount'] ?? 0.0) as num;
          if (custId.isEmpty || amount <= 0) continue;

          for (var entry in billDataMap.entries) {
            final billDocId = entry.key;
            if (usedBillDocIds.contains(billDocId)) continue;

            final bill = entry.value;
            final bCustId = (bill['CUSTOMER_ID'] ?? bill['customer id'] ?? '').toString().trim();
            final bAmount = (bill['BANK_AMOUNT'] ?? bill['TOTAL_BILL_AMOUNT'] ?? 0.0) as num;

            if (bCustId == custId && (amount - bAmount).abs() < 0.01) {
              _applyBillDataToItem(item, bill);
              usedBillDocIds.add(billDocId);
              break;
            }
          }
        }
      } catch (e) {
        debugPrint("Error in fallback online payments enrichment: $e");
      }
    }
  }

  void _applyBillDataToItem(Map<String, dynamic> item, Map<String, dynamic> data) {
    if ((item['REFERENCE_CODE'] ?? '').toString().trim().isEmpty) {
      String refCode = '';
      void checkAndSetRef(dynamic val) {
        if (refCode.isNotEmpty) return;
        if (val == null) return;
        final s = val.toString().trim();
        if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
          refCode = s;
        }
      }
      checkAndSetRef(data['REFERENCE_CODE']);
      checkAndSetRef(data['reference_code']);
      checkAndSetRef(data['referenceCode']);
      checkAndSetRef(data['PAYMENT_REFERENCE']);
      checkAndSetRef(data['REFERENCE_NO']);
      checkAndSetRef(data['REF_CODE']);
      checkAndSetRef(data['ref_code']);
      if (refCode.isNotEmpty) {
        item['REFERENCE_CODE'] = refCode;
        item['reference_code'] = refCode;
        item['referenceCode'] = refCode;
      }
    }

    if ((item['CONFIRMED_REFERENCE_CODE'] ?? '').toString().trim().isEmpty) {
      String confRef = '';
      void checkAndSetConfRef(dynamic val) {
        if (confRef.isNotEmpty) return;
        if (val == null) return;
        final s = val.toString().trim();
        if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
          confRef = s;
        }
      }
      checkAndSetConfRef(data['CONFIRMED_REFERENCE_CODE']);
      checkAndSetConfRef(data['confirmed_reference_code']);
      checkAndSetConfRef(data['confirmedReferenceCode']);
      checkAndSetConfRef(data['CONFIRMED_REF_CODE']);
      checkAndSetConfRef(data['confirmed_ref_code']);
      checkAndSetConfRef(data['CONFIRMED_REFERENCE_NO']);
      checkAndSetConfRef(data['confirmed_reference_no']);
      if (confRef.isNotEmpty) {
        item['CONFIRMED_REFERENCE_CODE'] = confRef;
        item['confirmed_reference_code'] = confRef;
        item['confirmedReferenceCode'] = confRef;
      }
    }

    if ((item['paymentStatus'] ?? '').toString().trim().isEmpty) {
      String pStatus = '';
      void checkAndSetStatus(dynamic val) {
        if (pStatus.isNotEmpty) return;
        if (val == null) return;
        final s = val.toString().trim();
        if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
          pStatus = s;
        }
      }
      final method = (item['paymentMethod'] ?? item['payment_method'] ?? data['paymentMethod'] ?? data['payment_method'] ?? '').toString().toUpperCase();
      if (method.contains('LINK')) {
        checkAndSetStatus(data['PAYMENT_LINK_STATUS']);
        checkAndSetStatus(data['paymentLinkStatus']);
      } else if (method.contains('BANK') || method.contains('TRANSFER')) {
        checkAndSetStatus(data['BANK_TRANSFER_STATUS']);
        checkAndSetStatus(data['bankTransferStatus']);
      }
      checkAndSetStatus(data['paymentStatus']);
      checkAndSetStatus(data['PAYMENT_STATUS']);
      checkAndSetStatus(data['PAYMENT_LINK_STATUS']);
      checkAndSetStatus(data['BANK_TRANSFER_STATUS']);
      checkAndSetStatus(data['paymentLinkStatus']);
      checkAndSetStatus(data['bankTransferStatus']);
      checkAndSetStatus(data['STATUS']);
      checkAndSetStatus(data['status']);

      if (pStatus.isNotEmpty) {
        item['paymentStatus'] = pStatus;
        item['PAYMENT_STATUS'] = pStatus;
      }
    }

    final plStatus = (data['PAYMENT_LINK_STATUS'] ?? data['paymentLinkStatus'] ?? '').toString().trim();
    if (plStatus.isNotEmpty) {
      item['PAYMENT_LINK_STATUS'] = plStatus;
    }
    final btStatus = (data['BANK_TRANSFER_STATUS'] ?? data['bankTransferStatus'] ?? '').toString().trim();
    if (btStatus.isNotEmpty) {
      item['BANK_TRANSFER_STATUS'] = btStatus;
    }
    if ((item['paymentMethod'] ?? '').toString().trim().isEmpty) {
      if (data['BANK_TYPE'] is Map) {
        item['paymentMethod'] = (data['BANK_TYPE']['TYPE'] ?? '').toString();
      } else if (data['CARD_TYPE'] is Map) {
        item['paymentMethod'] = (data['CARD_TYPE']['TYPE'] ?? '').toString();
      }
    }
  }

  Future<void> _enrichCouponReportCustomerCodes(List<SalesReportModelForSe> list) async {
    final idsToFetch = <String>{};
    for (var item in list) {
      final code = item.customerCode.trim();
      final id = item.customerId.trim();
      if (id.isNotEmpty && (code.isEmpty || code == id)) {
        idsToFetch.add(id);
      }
    }

    if (idsToFetch.isEmpty) return;

    final Map<String, String> resolved = {};
    final idList = idsToFetch.toList();

    for (var i = 0; i < idList.length; i += 20) {
      final chunk = idList.sublist(i, (i + 20 > idList.length) ? idList.length : i + 20);
      final results = await Future.wait(
        chunk.map((id) async {
          try {
            final doc = await db.collection("CUSTOMERS").doc(id).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data()!;
              final code = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_NUMBER'] ??
                      data['CUST_CODE'] ??
                      data['customerCode'] ??
                      data['customer_code'] ??
                      '')
                  .toString()
                  .trim();
              if (code.isNotEmpty) {
                return MapEntry(id, code);
              }
            }
          } catch (e) {
            debugPrint("Error fetching customer doc $id: $e");
          }
          return null;
        }),
      );

      for (var entry in results) {
        if (entry != null) {
          resolved[entry.key] = entry.value;
        }
      }
    }

    final remainingIds = idList.where((id) => !resolved.containsKey(id)).toList();
    if (remainingIds.isNotEmpty) {
      for (var i = 0; i < remainingIds.length; i += 10) {
        final chunk = remainingIds.sublist(i, (i + 10 > remainingIds.length) ? remainingIds.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_ID", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final custId = (data['CUSTOMER_ID'] ?? doc.id).toString().trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    data['customerCode'] ??
                    data['customer_code'] ??
                    '')
                .toString()
                .trim();
            if (code.isNotEmpty) {
              resolved[custId] = code;
              resolved[doc.id] = code;
            }
          }
        } catch (e) {
          debugPrint("Error fetching by CUSTOMER_ID in CUSTOMERS: $e");
        }
      }
    }

    for (var item in list) {
      final id = item.customerId.trim();
      if (resolved.containsKey(id) && resolved[id]!.isNotEmpty) {
        item.customerCode = resolved[id]!;
      }
    }
  }

  Future<void> _enrichCouponLeafWiseCustomerCodes() async {
    try {
      final Set<String> phonesToFetch = {};

      for (final model in couponLeafWiseReportMap.values) {
        for (final detail in model.billDetails) {
          if (detail.customerCode.isEmpty) {
            final phone = detail.customerPhone.trim();
            if (phone.isNotEmpty) phonesToFetch.add(phone);
          }
        }
      }

      final Map<String, String> phoneToCode = {};
      final phoneList = phonesToFetch.toList();

      // 1. Try resolving phones via BILLS collection
      for (var i = 0; i < phoneList.length; i += 20) {
        final chunk = phoneList.sublist(
            i, (i + 20 > phoneList.length) ? phoneList.length : i + 20);
        try {
          final snap = await db
              .collection("BILLS")
              .where("CUSTOMER_PHONE", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final phone = (data['CUSTOMER_PHONE'] ?? '').toString().trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    data['customerCode'] ??
                    data['customer_code'] ??
                    data['CUSTOMER_ID'] ??
                    '')
                .toString()
                .trim();
            if (phone.isNotEmpty && code.isNotEmpty && !phoneToCode.containsKey(phone)) {
              phoneToCode[phone] = code;
            }
          }
        } catch (_) {}
      }

      // 2. Try resolving remaining phones via CUSTOMERS collection (CUSTOMER_PHONE)
      final remainingPhones1 =
          phoneList.where((p) => !phoneToCode.containsKey(p)).toList();
      for (var i = 0; i < remainingPhones1.length; i += 10) {
        final chunk = remainingPhones1.sublist(
            i, (i + 10 > remainingPhones1.length) ? remainingPhones1.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_PHONE", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final phone = (data['CUSTOMER_PHONE'] ?? data['PHONE_NUMBER'] ?? '')
                .toString()
                .trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    doc.id)
                .toString()
                .trim();
            if (phone.isNotEmpty && code.isNotEmpty && !phoneToCode.containsKey(phone)) {
              phoneToCode[phone] = code;
            }
          }
        } catch (_) {}
      }

      // 2. For remaining unresolved phones, try PHONE_NUMBER
      final remainingPhones =
          phoneList.where((p) => !phoneToCode.containsKey(p)).toList();
      for (var i = 0; i < remainingPhones.length; i += 10) {
        final chunk = remainingPhones.sublist(
            i, (i + 10 > remainingPhones.length) ? remainingPhones.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("PHONE_NUMBER", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final phone = (data['PHONE_NUMBER'] ?? data['CUSTOMER_PHONE'] ?? '')
                .toString()
                .trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    doc.id)
                .toString()
                .trim();
            if (phone.isNotEmpty && code.isNotEmpty) {
              phoneToCode[phone] = code;
            }
          }
        } catch (_) {}
      }

      // Update couponLeafWiseReportMap with resolved customer codes
      for (final key in couponLeafWiseReportMap.keys) {
        final model = couponLeafWiseReportMap[key]!;
        final updatedDetails = model.billDetails.map((detail) {
          final phone = detail.customerPhone.trim();
          if (detail.customerCode.isEmpty && phoneToCode.containsKey(phone)) {
            return detail.copyWith(customerCode: phoneToCode[phone]!);
          }
          return detail;
        }).toList();

        couponLeafWiseReportMap[key] = model.copyWith(billDetails: updatedDetails);
      }
    } catch (e) {
      debugPrint("Error enriching coupon leaf-wise customer codes: $e");
    }
  }


  /// accept and reject ..........
  bool copUpdating = false;
  Future<void> acceptCorporateCustomerRequest(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'acceptCorporateCustomerRequest',
    );
    print("🔥 [HC Telemetry] acceptCorporateCustomerRequest started (customerId=$customerId)");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');
      String? savedRegion = prefs.getString('staffRegion');
      String? staffName = prefs.getString('staffName');
      String? staffId = prefs.getString('staffId');
      String? staffJobRole = prefs.getString('staffJobRole');

      copUpdating = true;
      notifyListeners();

      session.trackQuery('ENQUIRIES', 'customerId: $customerId');
      QuerySnapshot enquirySnapshot = await db
          .collection("ENQUIRIES")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      session.trackQuery('CUSTOMERS', 'customerId: $customerId');
      QuerySnapshot customerSnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      if (enquirySnapshot.docs.isEmpty && customerSnapshot.docs.isEmpty) {
        print("No documents found with CUSTOMER_ID: $customerId");
        copUpdating = false;
        notifyListeners();
        throw Exception("Customer record not found");
      }

      WriteBatch batch = db.batch();

      // ✅ If ENQUIRIES has data — update it
      if (enquirySnapshot.docs.isNotEmpty) {
        DocumentReference enquiryDocRef =
            db.collection("ENQUIRIES").doc(enquirySnapshot.docs.first.id);

        batch.set(
            enquiryDocRef,
            {
              "PO_NUMBER": poController.text,
              "APPROVED_CREDIT_CUSTOMER": "YES",
              "CREDIT_CUSTOMER_STATUS": "APPROVED",
              "CREDIT_CUSTOMER": "YES",
              "HEAD_CASHIER_APPROVAL": "APPROVED",
              "HEAD_CASHIER_APPROVAL_TYPE": staffJobRole,
              "HEAD_CASHIER_APPROVAL_TYPE_ID": staffId,
              "HEAD_CASHIER_APPROVAL_NAME": staffName,
              "HEAD_CASHIER_APPROVAL_DATE": DateTime.now(),
            },
            SetOptions(merge: true));
      }

      // ✅ If CUSTOMERS has data — update it
      if (customerSnapshot.docs.isNotEmpty) {
        DocumentReference customerDocRef =
            db.collection("CUSTOMERS").doc(customerSnapshot.docs.first.id);

        batch.set(
            customerDocRef,
            {
              "PO_NUMBER": poController.text,
              "CREDIT_CUSTOMER": "YES",
              "CREDIT_CUSTOMER_STATUS": "APPROVED",
              "APPROVED_CREDIT_CUSTOMER": "YES",
              "HEAD_CASHIER_APPROVAL": "APPROVED",
              "CUSTOMER_CATEGORY": "Corporate Customer",
              "UPDATED_BY": staffName,
              "UPDATED_BY_ID": staffId,
              "UPDATED_DATE": DateTime.now(),
            },
            SetOptions(merge: true));
      }

      session.trackWrite('ENQUIRIES/CUSTOMERS', 'APPROVED credit customer for $customerId');
      await batch.commit();

      print("✅ [HC Telemetry] acceptCorporateCustomerRequest completed for $customerId");

      await fetchCorporateCustomersDateWiseRequests(
          DateTime.now(), DateTime.now());

      copUpdating = false;
      poController.clear();
      notifyListeners();
    } catch (e, st) {
      copUpdating = false;
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error accepting corporate customer request: $e");
      notifyListeners();
      rethrow;
    } finally {
      session.end();
    }
  }

  ///update corporate customer po function
  bool isPOEditing = false;

  void togglePOEditing() {
    isPOEditing = !isPOEditing;
    notifyListeners();
  }

  Future<void> updateCorporateCustomerPONumber(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCorporateCustomerPONumber',
    );
    print("🔥 [HC Telemetry] updateCorporateCustomerPONumber started (customerId=$customerId)");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffName = prefs.getString('staffName');
      String? staffId = prefs.getString('staffId');

      copUpdating = true;
      notifyListeners();

      session.trackQuery('ENQUIRIES', 'customerId: $customerId');
      QuerySnapshot enquirySnapshot = await db
          .collection("ENQUIRIES")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      session.trackQuery('CUSTOMERS', 'customerId: $customerId');
      QuerySnapshot customerSnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      if (enquirySnapshot.docs.isEmpty && customerSnapshot.docs.isEmpty) {
        print("❌ No documents found with CUSTOMER_ID: $customerId");
        copUpdating = false;
        notifyListeners();
        throw Exception("Customer record not found");
      }

      WriteBatch batch = db.batch();

      if (enquirySnapshot.docs.isNotEmpty) {
        DocumentReference enquiryDocRef =
            db.collection("ENQUIRIES").doc(enquirySnapshot.docs.first.id);

        batch.set(
            enquiryDocRef,
            {
              "PO_NUMBER": poController.text,
              "UPDATED_BY": staffName,
              "UPDATED_BY_ID": staffId,
              "UPDATED_DATE": DateTime.now(),
            },
            SetOptions(merge: true));
      }

      if (customerSnapshot.docs.isNotEmpty) {
        DocumentReference customerDocRef =
            db.collection("CUSTOMERS").doc(customerSnapshot.docs.first.id);

        batch.set(
            customerDocRef,
            {
              "PO_NUMBER": poController.text,
              "UPDATED_BY": staffName,
              "UPDATED_BY_ID": staffId,
              "UPDATED_DATE": DateTime.now(),
            },
            SetOptions(merge: true));
      }

      session.trackWrite('ENQUIRIES/CUSTOMERS', 'updated PO number for $customerId');
      await batch.commit();

      print("✅ [HC Telemetry] PO Number updated successfully for $customerId");

      fetchInitialCorporateCustomerHead(
          endDate: DateTime.now(), startDate: DateTime.now());

      copUpdating = false;
      notifyListeners();
    } catch (e, st) {
      copUpdating = false;
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error updating PO number: $e");
      notifyListeners();
      rethrow;
    } finally {
      session.end();
    }
  }

//   Future<void> acceptCorporateCustomerRequest(String customerId) async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? savedRegionId = prefs.getString('staffRegionId');
//       String? savedRegion = prefs.getString('staffRegion');
//       String? staffName = prefs.getString('staffName');
//       String? staffId = prefs.getString('staffId');
//       String? staffJobRole = prefs.getString('staffJobRole');
//
//       copUpdating = true;
//       notifyListeners();
//
//       // print('Searching for Customer ID: $customerId');
//
//      QuerySnapshot querySnapshot = await db.collection("ENQUIRIES")
//           .where("CUSTOMER_ID", isEqualTo: customerId)
//           .get();
//      QuerySnapshot queryCustomerSnapshot = await db.collection("CUSTOMERS")
//           .where("CUSTOMER_ID", isEqualTo: customerId)
//           .get();
//
//       if (querySnapshot.docs.isEmpty&&queryCustomerSnapshot.docs.isEmpty) {
//         print("No documents found with CUSTOMER_ID: $customerId");
//         copUpdating = false;
//         notifyListeners();
//         throw Exception("Customer record not found");
//       }
// Map<dynamic,dynamic>map=querySnapshot.docs.first.data() as Map<dynamic,dynamic>;
//       // print('Found ${querySnapshot.docs.length} documents with CUSTOMER_ID: $customerId');
//       WriteBatch batch = db.batch();
//
//       DocumentReference docRef = db.collection("ENQUIRIES").doc(querySnapshot.docs.first.id);
//
//       batch.set(docRef, {
//         "APPROVED_CREDIT_CUSTOMER": "YES",
//         "CREDIT_CUSTOMER_STATUS": "APPROVED",
//         "CREDIT_CUSTOMER": "YES",
//         "HEAD_CASHIER_APPROVAL": "APPROVED",
//         "HEAD_CASHIER_APPROVAL_TYPE": staffJobRole,
//         "HEAD_CASHIER_APPROVAL_TYPE_ID": staffId,
//         "HEAD_CASHIER_APPROVAL_NAME": staffName,
//         "HEAD_CASHIER_APPROVAL_DATE": DateTime.now(),
//       }, SetOptions(merge: true));
//
//       final customerQuery=await db.collection("CUSTOMERS").doc(querySnapshot.docs.first.id).get();
//       if(customerQuery.exists){
//
//         batch.set(customerQuery.reference, {
//           "CREDIT_CUSTOMER": "YES",
//           "CREDIT_CUSTOMER_STATUS": "APPROVED",
//           "APPROVED_CREDIT_CUSTOMER": "YES",
//           "HEAD_CASHIER_APPROVAL": "APPROVED",
//           "CUSTOMER_CATEGORY": "Corporate Customer",
//           "UPDATED_BY": staffName,
//           "UPDATED_BY_ID": staffId,
//           "UPDATED_DATE": DateTime.now(),
//         }, SetOptions(merge: true));
//       }
//
//       await batch.commit();
//
//       // print('Successfully updated ${querySnapshot.docs.length} documents');
//
//       await fetchCorporateCustomersDateWiseRequests(DateTime.now(), DateTime.now());
//
//       copUpdating = false;
//       notifyListeners();
//
//     } catch (e) {
//       copUpdating = false;
//       print("Error accepting corporate customer request: $e");
//       notifyListeners();
//       rethrow;
//     }
//   }
  /// paind unpaid filtter ......

  String selectedPaymentFilter = 'All';

  Future<void> filterByPaymentStatus(String paymentStatus) async {
    selectedPaymentFilter = paymentStatus;

    if (paymentStatus == 'All') {
      filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    } else {
      try {
        List<String> customerIds = corporatesCustomerModelList
            .map((customer) => customer.customerId)
            .where((id) => id.isNotEmpty)
            .toList();

        if (customerIds.isEmpty) {
          filteredCorporateCustomerList = [];
          notifyListeners();
          return;
        }

        List<String> filteredCustomerIds = [];

        if (paymentStatus == 'Paid') {
          QuerySnapshot paidBills = await db
              .collection('BILLS')
              .where('CUSTOMER_ID', whereIn: customerIds)
              .where('PAYMENT_STATUS', isEqualTo: 'Paid')
              .get();

          filteredCustomerIds = paidBills.docs
              .map((doc) =>
                  (doc.data() as Map<String, dynamic>)['CUSTOMER_ID']
                      ?.toString() ??
                  '')
              .where((id) => id.isNotEmpty)
              .toSet()
              .toList();
        } else if (paymentStatus == 'Unpaid') {
          QuerySnapshot allBills = await db
              .collection('BILLS')
              .where('CUSTOMER_ID', whereIn: customerIds)
              .get();

          Map<String, List<String>> customerPaymentMap = {};

          for (var doc in allBills.docs) {
            var data = doc.data() as Map<String, dynamic>;
            String customerId = data['CUSTOMER_ID']?.toString() ?? '';
            String paymentStatus = data['PAYMENT_STATUS']?.toString() ?? '';

            if (customerId.isNotEmpty) {
              customerPaymentMap.putIfAbsent(customerId, () => []);
              customerPaymentMap[customerId]!.add(paymentStatus);
            }
          }

          List<String> unpaidCustomerIds = [];

          for (String customerId in customerIds) {
            if (!customerPaymentMap.containsKey(customerId)) {
              unpaidCustomerIds.add(customerId);
            } else {
              List<String> payments = customerPaymentMap[customerId]!;
              bool hasUnpaidBills = payments.any((status) => status != 'Paid');

              if (hasUnpaidBills) {
                unpaidCustomerIds.add(customerId);
              }
            }
          }

          filteredCustomerIds = unpaidCustomerIds;
        }

        filteredCorporateCustomerList = corporatesCustomerModelList
            .where(
                (customer) => filteredCustomerIds.contains(customer.customerId))
            .toList();
      } catch (e) {
        print('Error filtering by payment status: $e');
        filteredCorporateCustomerList = [];
      }
    }

    notifyListeners();
  }

  void clearFiltersForPaymentStatus() {
    selectedPaymentFilter = 'All';
    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);

    notifyListeners();
  }

  /// cash sheet pdf & excel
  Future<void> _prepareRegionSalesCashSheetSummaryData(
    BuildContext context,
    String regionId,
    String? selectedRoute,
  ) async {
    try {
      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);

      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? headDashPro.selectedDate;
      DateTime end = headDashPro.endDateForRegionSalesReport ??
          (headDashPro.selectedEndDate ?? headDashPro.selectedDate);

      start = DateTime(start.year, start.month, start.day, 0, 0, 0);
      end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      // 1. Query Data (String range)
      var billsQueryStr = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var lostQueryStr = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      // 2. Query Data (Timestamp range)
      var billsQueryTime = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      var lostQueryTime = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      if (selectedRoute != null && selectedRoute.isNotEmpty) {
        billsQueryStr = billsQueryStr.where("ROUTE_NUMBER", isEqualTo: selectedRoute.trim());
        lostQueryStr = lostQueryStr.where("ROUTE_NUMBER", isEqualTo: selectedRoute.trim());
        billsQueryTime = billsQueryTime.where("ROUTE_NUMBER", isEqualTo: selectedRoute.trim());
        lostQueryTime = lostQueryTime.where("ROUTE_NUMBER", isEqualTo: selectedRoute.trim());
      }

      final cashierPro = Provider.of<CashierProvider>(context, listen: false);
      final selectedStaffId = cashierPro.selectedSalesExecutiveId.trim();
      final filterByStaff = selectedStaffId.isNotEmpty && selectedStaffId != 'All';
      if (filterByStaff) {
        billsQueryStr = billsQueryStr.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        lostQueryStr = lostQueryStr.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        billsQueryTime = billsQueryTime.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
        lostQueryTime = lostQueryTime.where("ADDED_BY_ID", isEqualTo: selectedStaffId);
      }

      final results = await Future.wait([
        billsQueryStr.get(),
        billsQueryTime.get(),
        lostQueryStr.get(),
        lostQueryTime.get(),
      ]);

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>> uniqueBills = {};
      for (var doc in results[0].docs) {
        uniqueBills[doc.id] = doc;
      }
      for (var doc in results[1].docs) {
        uniqueBills[doc.id] = doc;
      }

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>> uniqueLost = {};
      for (var doc in results[2].docs) {
        uniqueLost[doc.id] = doc;
      }
      for (var doc in results[3].docs) {
        uniqueLost[doc.id] = doc;
      }

      final List<QueryDocumentSnapshot<Map<String, dynamic>>> billsSnapshotDocs = uniqueBills.values.toList();
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> lostSnapshotDocs = uniqueLost.values.toList();

      final Map<String, Map<String, dynamic>> salesmanGroups = {};
      final Map<String, Map<String, dynamic>> staffIdToInfo = {};
      final Map<String, List<String>> staffIdToRoutes = {};

      void updateSalesmanData(
          String id, String name, String route, String field, double value, {bool isSalesExec = false}) {
        String uniqueId = isSalesExec ? "staff-$name" : "$route-$id";

        if (!salesmanGroups.containsKey(uniqueId)) {
          salesmanGroups[uniqueId] = {
            'sl': salesmanGroups.length + 1,
            'name': name,
            'route': route,
            'isSalesExec': isSalesExec,
            'CASH_SALE_QTY': 0.0,
            'CASH_SALE_AMT': 0.0,
            'CARD_SALE_QTY': 0.0,
            'CARD_SALE_AMT': 0.0,
            'CR_SALE_QTY': 0.0,
            'CR_SALE_AMT': 0.0,
            'FREE_QTY': 0.0,
            'FREE_AMT': 0.0,
            'M_FOC_QTY': 0.0,
            'M_FOC_AMT': 0.0,
            'COUPON_FOC_QTY': 0.0,
            'COUPON_FOC_AMT': 0.0,
            'COUPON_LEAF_QTY': 0.0,
            'COUPON_LEAF_AMT': 0.0,
            'TOTAL_BOTTLE': 0.0,
            'TOTAL_5GLN_CASH': 0.0,
            'BOTTLE_DEPOSIT': 0.0,
            'LOSS_CHARGE': 0.0,
            'COOLER_SALE': 0.0,
            'PUMP_AMNT': 0.0,
            'DISPENSER_AMNT': 0.0,
            'COUPON_BOOK_SALE': 0.0,
            'PET_TISSUE_AMNT': 0.0,
            'TOTAL_CASH_NO_VAT': 0.0,
            'VAT_COLLECTED': 0.0,
            'CARD_SALES': 0.0,
            'TOTAL_CASH': 0.0,
            'ROUND_OFF': 0.0,
            'EXCESS_SHORT': 0.0,
            'EXCESS': 0.0,
            'SHORTAGE': 0.0,
            'LIQUID_CASH': 0.0,
          };
        }
        salesmanGroups[uniqueId]![field] =
            (salesmanGroups[uniqueId]![field] ?? 0.0) + value;
      }

      Map<String, String> executiveNames = {};
      Map<String, String> executiveIds = {};
      List<Map<String, dynamic>> allExecutiveStaff = [];
      List<String> allRegionRoutes = [];

      try {
        // Fetch all routes from the ROUTES collection to ensure coverage
        final routesSnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId)
            .get();
        allRegionRoutes = routesSnapshot.docs
            .map((doc) => doc.data()["ROUTE_NO"]?.toString().trim() ?? '')
            .where((r) => r.isNotEmpty)
            .toList();

        final staffSnapshot = await db
            .collection('STAFF_DETAILS')
            .where('STAFF_REGION_ID', isEqualTo: regionId)
            .where('STATUS', isEqualTo: 'ACTIVE')
            .get();

        for (var doc in staffSnapshot.docs) {
          final d = doc.data();
          final sid = d['STAFF_ID']?.toString() ?? '';
          final sname = d['STAFF_NAME']?.toString() ?? '';
          final role = d['STAFF_JOB_ROLE']?.toString() ?? '';
          final routes = (d['STAFF_ROUTE'] ?? []) as List;
          if (sid.isNotEmpty) {
            staffIdToInfo[sid] = {
              'name': sname,
              'role': role,
            };
            staffIdToRoutes[sid] = routes.map((e) => e.toString()).toList();
            if (role == 'Sales Executive') {
              allExecutiveStaff.add({
                'id': sid,
                'name': sname,
                'routes': routes.map((r) => r.toString().trim()).toList(),
              });
              for (var r in routes) {
                executiveNames[r.toString().trim()] = sname;
                executiveIds[r.toString().trim()] = sid;
              }
            }
          }
        }
      } catch (e) {
        print("Error fetching executives or routes for region: $e");
      }

      for (var doc in billsSnapshotDocs) {
        final billData = doc.data();
        final String sroute = (billData['ROUTE_NUMBER'] ?? '').toString().trim();

        final String originalId =
            (billData['ADDED_BY_ID'] ?? 'Unknown').toString().trim();
        final String originalName =
            (billData['ADDED_BY_NAME'] ?? billData['STAFF_NAME'] ?? 'Unknown')
                .toString().trim();

        bool isSalesExecutive = false;
        String sname = originalName;
        String sid = originalId;
        if (originalId.isNotEmpty && staffIdToInfo.containsKey(originalId)) {
          final info = staffIdToInfo[originalId]!;
          final role = info['role'] ?? '';
          sname = info['name'] ?? originalName;
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        final dynamic paymentRaw = billData['PAYMENT_TYPE'];
        final List<dynamic> paymentList = paymentRaw is List
            ? paymentRaw
            : (paymentRaw != null ? [paymentRaw] : []);

        final List<dynamic> couponDetailsList =
            (billData['COUPON_DETAILS'] as List<dynamic>?) ?? [];

        bool isCash =
            paymentList.any((p) => p.toString().toUpperCase() == 'CASH');
        bool isCredit =
            paymentList.any((p) => p.toString().toUpperCase() == 'CREDIT');
        bool isCard =
            paymentList.any((p) => p.toString().toUpperCase() == 'CARD');

        double filled = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
        double couponCount = couponDetailsList.fold(
            0.0,
            (sum, entry) =>
                sum +
                ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
                    .toDouble());
        double foc = (billData['FOC_BOTTLES'] ?? 0).toDouble();
        double mfoc = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();

        double customerPrice = (billData['CUSTOMER_PRICE'] ?? 0).toDouble();
        double unitPrice = (billData['UNIT_PRICE'] ?? customerPrice).toDouble();
        double qty = filled - couponCount;

        if (isCash) {
          updateSalesmanData(sid, sname, sroute, 'CASH_SALE_QTY', qty, isSalesExec: isSalesExecutive);
          updateSalesmanData(sid, sname, sroute, 'CASH_SALE_AMT', qty * unitPrice, isSalesExec: isSalesExecutive);
        }
        if (isCard) {
          updateSalesmanData(sid, sname, sroute, 'CARD_SALE_QTY', qty, isSalesExec: isSalesExecutive);
          updateSalesmanData(sid, sname, sroute, 'CARD_SALE_AMT', qty * unitPrice, isSalesExec: isSalesExecutive);
        }
        if (isCredit) {
          updateSalesmanData(sid, sname, sroute, 'CR_SALE_QTY', qty, isSalesExec: isSalesExecutive);
          updateSalesmanData(sid, sname, sroute, 'CR_SALE_AMT', qty * unitPrice, isSalesExec: isSalesExecutive);
        }

        updateSalesmanData(sid, sname, sroute, 'FREE_QTY', foc, isSalesExec: isSalesExecutive);
        updateSalesmanData(sid, sname, sroute, 'FREE_AMT', 0.0, isSalesExec: isSalesExecutive);

        updateSalesmanData(sid, sname, sroute, 'M_FOC_QTY', mfoc, isSalesExec: isSalesExecutive);
        updateSalesmanData(sid, sname, sroute, 'M_FOC_AMT', 0.0, isSalesExec: isSalesExecutive);

        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_QTY', couponCount, isSalesExec: isSalesExecutive);

        double couponAmt = 0.0;
        for (var entry in couponDetailsList) {
          if (entry is Map) {
            double leafPrice = double.tryParse(entry['leaf_price']?.toString() ?? "0") ?? 0.0;
            int redeemedCount = (entry['redeemed_count'] ?? 0) as int;
            double totalAmount = double.tryParse(entry['total_amount']?.toString() ?? "0") ?? (leafPrice * redeemedCount);
            couponAmt += totalAmount;
          }
        }
        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_AMT', couponAmt, isSalesExec: isSalesExecutive);

        double vat = (customerPrice - unitPrice) * qty;
        updateSalesmanData(sid, sname, sroute, 'VAT_COLLECTED', vat, isSalesExec: isSalesExecutive);

        updateSalesmanData(
            sid, sname, sroute, 'TOTAL_CASH_NO_VAT', unitPrice * qty, isSalesExec: isSalesExecutive);

        double cashFromBill = (billData['CASH'] ?? 0).toDouble();
        if (cashFromBill > 0) {
          updateSalesmanData(sid, sname, sroute, 'TOTAL_CASH', cashFromBill, isSalesExec: isSalesExecutive);
        }

        if (isCash) {
          updateSalesmanData(
              sid, sname, sroute, 'TOTAL_5GLN_CASH', qty * unitPrice, isSalesExec: isSalesExecutive);
        }

        if (isCard)
          updateSalesmanData(sid, sname, sroute, 'CARD_SALES', qty, isSalesExec: isSalesExecutive);

        if (billData['PRODUCTS'] is Map) {
          (billData['PRODUCTS'] as Map).forEach((key, product) {
            if (product is Map) {
              String name = (product['NAME'] ?? '').toString().toUpperCase();
              double qty = (product['QUANTITY'] ?? 0).toDouble();
              double vatAmount =
                  (product['PRODUCT_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
              final agreement = (product["AGREEMENT_TYPE"] ?? "").toString();
              final plan = (product["PLAN"] ?? "").toString();
              final category =
                  (product["CATEGORY"] ?? "").toString().toUpperCase();

              // Follow fetchTotalProductsByRouteFromTotalSales filtering
              if (!(agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL")) return;

              bool isFacility = category.toLowerCase() == "facility" ||
                  plan.toLowerCase() == "facility";

              double netAmount = isFacility ? 0 : vatAmount;

              if (name.contains('MANUAL PUMP')) {
                updateSalesmanData(sid, sname, sroute, 'PUMP_AMNT', netAmount, isSalesExec: isSalesExecutive);
              } else if (name.contains('HOT & COOL DISPENSER')) {
                updateSalesmanData(
                    sid, sname, sroute, 'COOLER_SALE', netAmount, isSalesExec: isSalesExecutive);
              } else if (name.contains('MINI WATER DISPENSER')) {
                updateSalesmanData(
                    sid, sname, sroute, 'DISPENSER_AMNT', netAmount, isSalesExec: isSalesExecutive);
              } else if (name.contains('COUPON BOOK')) {
                // For coupon books inside products map, use vatAmount if available, else qty*price
                double price = (product['PRICE'] ?? 0).toDouble();
                double lineAmount = vatAmount > 0 ? vatAmount : price * qty;
                updateSalesmanData(
                    sid, sname, sroute, 'COUPON_BOOK_SALE', lineAmount, isSalesExec: isSalesExecutive);
              } else if (category.contains('PET BOTTLE') ||
                  category.contains('TISSUE') ||
                  name.contains('330ML')) {
                updateSalesmanData(
                    sid, sname, sroute, 'PET_TISSUE_AMNT', netAmount, isSalesExec: isSalesExecutive);
              }
            }
          });
        }

        if (billData['COUPON_DATA'] != null && billData['COUPON_DATA'] is Map) {
          final couponDataMap = billData['COUPON_DATA'] as Map<String, dynamic>;
          couponDataMap.forEach((key, value) {
            if (value is Map) {
              final price = (value['PRICE'] ?? 0).toDouble();
              final qty = (value['QUANTITY'] ?? 0).toDouble();
              final vatAmount =
                  (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
              final double lineAmount = vatAmount > 0 ? vatAmount : price * qty;
              updateSalesmanData(
                  sid, sname, sroute, 'COUPON_BOOK_SALE', lineAmount, isSalesExec: isSalesExecutive);
            }
          });
        }

        if (billData['FIVE_GALLON_BOTTLE'] != null &&
            billData['FIVE_GALLON_BOTTLE'] is Map) {
          final agreementType = (billData['AGREEMENT_TYPE'] ?? "").toString();
          if (agreementType == "NEW" || agreementType == "EXTRA") {
            double depQty =
                (billData['FIVE_GALLON_BOTTLE']['DEPOSIT'] ?? 0).toDouble();
            double depPrice =
                (billData['FIVE_GALLON_BOTTLE']['DEPOSIT_PRICE'] ?? 0)
                    .toDouble();
            updateSalesmanData(
                sid, sname, sroute, 'BOTTLE_DEPOSIT', depQty * depPrice, isSalesExec: isSalesExecutive);
          }
        }
      }

      for (var doc in lostSnapshotDocs) {
        final data = doc.data();
        final String sroute = (data['ROUTE_NUMBER'] ?? '').toString().trim();

        final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString().trim();
        final String originalName = (data['ADDED_BY_NAME'] ?? 'Unknown').toString().trim();

        bool isSalesExecutive = false;
        String sname = originalName;
        String sid = originalId;
        if (originalId.isNotEmpty && staffIdToInfo.containsKey(originalId)) {
          final info = staffIdToInfo[originalId]!;
          final role = info['role'] ?? '';
          sname = info['name'] ?? originalName;
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        updateSalesmanData(sid, sname, sroute, 'LOSS_CHARGE',
            (data['QUANTITY'] ?? 0).toDouble(), isSalesExec: isSalesExecutive);
      }

      // Post-populate missing staff-route pairs from STAFF_DETAILS
      for (var staff in allExecutiveStaff) {
        String sid = staff['id'];
        if (filterByStaff && sid != selectedStaffId) {
          continue;
        }
        String sname = staff['name'];
        List<String> sroutes = staff['routes'];

        for (var r in sroutes) {
          String trimmedR = r.trim();
          // If a specific route is selected, skip others
          if (selectedRoute != null &&
              selectedRoute.isNotEmpty &&
              trimmedR != selectedRoute.trim()) {
            continue;
          }

          bool hasRoute = salesmanGroups.keys.any((key) => key.startsWith("staff-$sname") || key.startsWith("$trimmedR-"));
          if (!hasRoute) {
            updateSalesmanData(sid, sname, trimmedR, 'CASH_SALE_QTY', 0, isSalesExec: true);
          }
        }
      }

      // Finally, ensure all routes from the ROUTES collection are represented if not filtering by staff
      if (!filterByStaff) {
        for (var r in allRegionRoutes) {
          String trimmedR = r.trim();
          if (selectedRoute != null &&
              selectedRoute.isNotEmpty &&
              trimmedR != selectedRoute.trim()) {
            continue;
          }

          bool hasRoute = salesmanGroups.keys.any((key) => key.startsWith("$trimmedR-"));
          if (!hasRoute) {
            // Add route with empty staff info if not present
            updateSalesmanData('', '', trimmedR, 'CASH_SALE_QTY', 0, isSalesExec: false);
          }
        }
      }

      regionSalesCashSheetSummaryRows = [];
      regionSalesCashSheetSummaryTotals = {
        'CASH_SALE_QTY': 0.0,
        'CASH_SALE_AMT': 0.0,
        'CARD_SALE_QTY': 0.0,
        'CARD_SALE_AMT': 0.0,
        'CR_SALE_QTY': 0.0,
        'CR_SALE_AMT': 0.0,
        'FREE_QTY': 0.0,
        'FREE_AMT': 0.0,
        'M_FOC_QTY': 0.0,
        'M_FOC_AMT': 0.0,
        'COUPON_FOC_QTY': 0.0,
        'COUPON_FOC_AMT': 0.0,
        'COUPON_LEAF_QTY': 0.0,
        'COUPON_LEAF_AMT': 0.0,
        'TOTAL_BOTTLE': 0.0,
        'TOTAL_5GLN_CASH': 0.0,
        'BOTTLE_DEPOSIT': 0.0,
        'LOSS_CHARGE': 0.0,
        'COOLER_SALE': 0.0,
        'PUMP_AMNT': 0.0,
        'DISPENSER_AMNT': 0.0,
        'COUPON_BOOK_SALE': 0.0,
        'PET_TISSUE_AMNT': 0.0,
        'TOTAL_CASH_NO_VAT': 0.0,
        'VAT_COLLECTED': 0.0,
        'CARD_SALES': 0.0,
        'TOTAL_CASH': 0.0,
        'LIQUID_CASH': 0.0,
        'ROUND_OFF': 0.0,
        'EXCESS': 0.0,
        'SHORTAGE': 0.0,
      };

      // Aggregate salesmanGroups BY ROUTE or BY STAFF
      final Map<String, Map<String, dynamic>> routeAggregates = {};
      final Map<String, Map<String, dynamic>> staffAggregates = {};
      final Map<String, Set<String>> routeToStaffNames = {};

      const List<String> numericKeys = [
        'CASH_SALE_QTY', 'CASH_SALE_AMT', 'CARD_SALE_QTY', 'CARD_SALE_AMT',
        'CR_SALE_QTY', 'CR_SALE_AMT', 'FREE_QTY', 'FREE_AMT',
        'M_FOC_QTY', 'M_FOC_AMT', 'COUPON_FOC_QTY', 'COUPON_FOC_AMT',
        'COUPON_LEAF_QTY', 'COUPON_LEAF_AMT', 'TOTAL_5GLN_CASH',
        'BOTTLE_DEPOSIT', 'LOSS_CHARGE', 'COOLER_SALE', 'PUMP_AMNT',
        'DISPENSER_AMNT', 'COUPON_BOOK_SALE', 'PET_TISSUE_AMNT',
        'TOTAL_CASH_NO_VAT', 'VAT_COLLECTED', 'CARD_SALES', 'TOTAL_CASH',
        'LIQUID_CASH', 'ROUND_OFF', 'EXCESS', 'SHORTAGE',
      ];

      salesmanGroups.forEach((uid, data) {
        // Compute derived fields per staff-route entry
        final double cashQty    = (data['CASH_SALE_QTY']   ?? 0.0) as double;
        final double crQty      = (data['CR_SALE_QTY']     ?? 0.0) as double;
        final double freeQty    = (data['FREE_QTY']        ?? 0.0) as double;
        final double mfocQty    = (data['M_FOC_QTY']       ?? 0.0) as double;
        final double cfocQty    = (data['COUPON_FOC_QTY']  ?? 0.0) as double;
        final double cleafQty   = (data['COUPON_LEAF_QTY'] ?? 0.0) as double;
        data['TOTAL_BOTTLE'] = cashQty + crQty + freeQty + mfocQty + cfocQty + cleafQty;
        data['LIQUID_CASH']  = data['TOTAL_CASH'] ?? 0.0;

        final double excessShort = (data['EXCESS_SHORT'] ?? 0.0) as double;
        data['EXCESS']   = excessShort > 0 ? excessShort : 0.0;
        data['SHORTAGE'] = excessShort < 0 ? -excessShort : 0.0;

        final bool isSalesExec = data['isSalesExec'] == true;
        final String route     = (data['route'] ?? '').toString().trim();
        final String staffName = (data['name']  ?? '').toString().trim();

        if (isSalesExec) {
          if (staffName.isNotEmpty && staffName != 'Unknown') {
            if (!staffAggregates.containsKey(staffName)) {
              staffAggregates[staffName] = {'name': staffName, 'route': ''};
              for (final k in numericKeys) { staffAggregates[staffName]![k] = 0.0; }
              staffAggregates[staffName]!['TOTAL_BOTTLE'] = 0.0;
            }
            for (final k in numericKeys) {
              staffAggregates[staffName]![k] =
                  ((staffAggregates[staffName]![k] ?? 0.0) as double) + ((data[k] ?? 0.0) as double);
            }
            staffAggregates[staffName]!['TOTAL_BOTTLE'] =
                ((staffAggregates[staffName]!['TOTAL_BOTTLE'] ?? 0.0) as double) +
                    ((data['TOTAL_BOTTLE'] ?? 0.0) as double);
          }
        } else {
          // Track staff per route for the signature section
          if (route.isNotEmpty && staffName.isNotEmpty) {
            routeToStaffNames.putIfAbsent(route, () => <String>{});
            routeToStaffNames[route]!.add(staffName);
          }

          // Aggregate into route-level row
          if (!routeAggregates.containsKey(route)) {
            routeAggregates[route] = {'route': route};
            for (final k in numericKeys) { routeAggregates[route]![k] = 0.0; }
            routeAggregates[route]!['TOTAL_BOTTLE'] = 0.0;
          }
          for (final k in numericKeys) {
            routeAggregates[route]![k] =
                ((routeAggregates[route]![k] ?? 0.0) as double) + ((data[k] ?? 0.0) as double);
          }
          routeAggregates[route]!['TOTAL_BOTTLE'] =
              ((routeAggregates[route]!['TOTAL_BOTTLE'] ?? 0.0) as double) +
                  ((data['TOTAL_BOTTLE'] ?? 0.0) as double);
        }
      });

      // Sort routes and build final route-level summary rows
      final List<String> sortedRoutes = routeAggregates.keys.toList()..sort();
      int slNo = 1;
      for (final route in sortedRoutes) {
        routeAggregates[route]!['sl'] = slNo++;
        regionSalesCashSheetSummaryRows.add(routeAggregates[route]!);
        regionSalesCashSheetSummaryTotals.forEach((key, value) {
          regionSalesCashSheetSummaryTotals[key] =
              (value as double) + ((routeAggregates[route]![key] ?? 0.0) as double);
        });
      }

      // Sort staff aggregates and build final staff-level summary rows
      final List<String> sortedStaffNames = staffAggregates.keys.toList()..sort();
      regionSalesCashSheetExecutiveStaffRows = [];
      for (final name in sortedStaffNames) {
        final row = staffAggregates[name]!;
        row['sl'] = slNo++;
        regionSalesCashSheetExecutiveStaffRows.add(row);
        regionSalesCashSheetSummaryTotals.forEach((key, value) {
          regionSalesCashSheetSummaryTotals[key] =
              (value as double) + ((row[key] ?? 0.0) as double);
        });
      }

      // Build unique staff signature rows (only list each unique staff member once)
      final Set<String> uniqueStaffNames = {};
      for (final route in sortedRoutes) {
        final staffSet = routeToStaffNames[route] ?? {};
        for (final name in staffSet) {
          final trimmedName = name.trim();
          if (trimmedName.isNotEmpty && trimmedName != 'Unknown') {
            uniqueStaffNames.add(trimmedName);
          }
        }
      }
      for (final staff in allExecutiveStaff) {
        final name = (staff['name'] ?? '').toString().trim();
        if (name.isNotEmpty && name != 'Unknown') {
          uniqueStaffNames.add(name);
        }
      }
      final List<String> staffSignatureRows = uniqueStaffNames.toList()..sort();

      regionSalesCashSheetExecutiveStaffNames = staffSignatureRows;
    } catch (e) {
      print("Error preparing Region Sales Cash Sheet summary: $e");
    }
  }

  bool cashSheetPdfLoading = false;
  bool cashSheetExcelLoading = false;

  Future<void> downloadSaleByCashSheetPDF(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    cashSheetPdfLoading = true;
    notifyListeners();
    try {
      await _prepareRegionSalesCashSheetSummaryData(
          context, regionId, selectedRoute);
      if (regionSalesCashSheetSummaryRows.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No data found to export PDF")));
        return;
      }

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? headDashPro.selectedDate;
      DateTime end = headDashPro.endDateForRegionSalesReport ??
          (headDashPro.selectedEndDate ?? headDashPro.selectedDate);
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final service = SaleByCashSheetPdfService();
      await service.generateSaleByCashSheetPDF(
        dateText: dateText,
        dataRows: [
          ...regionSalesCashSheetSummaryRows,
          ...regionSalesCashSheetExecutiveStaffRows,
        ],
        columnTotals: regionSalesCashSheetSummaryTotals,
      );
    } catch (e) {
      print('Error downloading Sale By Cash Sheet PDF: $e');
    } finally {
      cashSheetPdfLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadSaleByCashSheetExcel(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadHeadCashierSaleByCashSheetExcel',
    );
    print("🔥 [HC Telemetry] downloadHeadCashierSaleByCashSheetExcel started");
    cashSheetExcelLoading = true;
    notifyListeners();
    try {
      await _prepareRegionSalesCashSheetSummaryData(
          context, regionId, selectedRoute);
      if (regionSalesCashSheetSummaryRows.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No data found to export Excel")));
        return;
      }

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? headDashPro.selectedDate;
      DateTime end = headDashPro.endDateForRegionSalesReport ??
          (headDashPro.selectedEndDate ?? headDashPro.selectedDate);
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final service = SaleByCashSheetExcelService();
      await service.generateSaleByCashSheetExcel(
        dateText: dateText,
        dataRows: regionSalesCashSheetSummaryRows,
        columnTotals: regionSalesCashSheetSummaryTotals,
        executiveStaffRows: regionSalesCashSheetExecutiveStaffRows,
      );
      print("✅ [HC Telemetry] downloadHeadCashierSaleByCashSheetExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error downloading Sale By Cash Sheet Excel: $e');
    } finally {
      cashSheetExcelLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> updateBankTransferStatus(
    String phoneOrderId, 
    String status, [
    String type = '',
    dynamic confirmedImage,
    String? confirmedReferenceCode,
    String? confirmedImageUrl,
  ]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateBankTransferStatus',
    );
    print("🔥 [HC Telemetry] updateBankTransferStatus started (phoneOrderId=$phoneOrderId, status=$status, type=$type)");
    try {
      final db = FirebaseFirestore.instance;
      final Map<String, dynamic> updateData = {
        'BANK_TRANSFER_STATUS': status,
        'PAYMENT_LINK_STATUS': status,
      };
      if (confirmedImage != null) {
        if (confirmedImage is String) {
          if (confirmedImage.isNotEmpty) {
            updateData['CONFIRMED_IMAGE'] = confirmedImage;
          }
        } else {
          updateData['CONFIRMED_IMAGE'] = confirmedImage;
        }
      }
      if (confirmedImageUrl != null && confirmedImageUrl.isNotEmpty) {
        updateData['CONFIRMED_IMAGE_URL'] = confirmedImageUrl;
      }
      if (confirmedReferenceCode != null && confirmedReferenceCode.isNotEmpty) {
        updateData['CONFIRMED_REFERENCE_CODE'] = confirmedReferenceCode;
      }
      if (status == 'APPROVED') {
        updateData['CONFIRMED_DATE'] = DateTime.now();
      }

      WriteBatch batch = db.batch();

      batch.set(db.collection('PHONE_ORDERS').doc(phoneOrderId), updateData, SetOptions(merge: true));
      batch.set(db.collection('CUSTOMER_LOGS').doc(phoneOrderId), updateData, SetOptions(merge: true));
      batch.set(db.collection('CUSTOMER_CARE_LOGS').doc(phoneOrderId), updateData, SetOptions(merge: true));

      final String trimmedId = phoneOrderId.trim();
      if (trimmedId.isNotEmpty) {
        final billsQuery = await db
            .collection('BILLS')
            .where('PHONE_ORDER_ID', isEqualTo: trimmedId)
            .get();

        var docs = billsQuery.docs;
        if (docs.isEmpty) {
          final int? intId = int.tryParse(trimmedId);
          if (intId != null) {
            final intQuery = await db
                .collection('BILLS')
                .where('PHONE_ORDER_ID', isEqualTo: intId)
                .get();
            docs = intQuery.docs;
          }
        }

        if (docs.isNotEmpty) {
          final bool isPaymentLink = type.toLowerCase().contains('payment');
          final String statusField =
              isPaymentLink ? 'PAYMENT_LINK_STATUS' : 'BANK_TRANSFER_STATUS';

          for (var doc in docs) {
            final data = doc.data();
            String targetField = statusField;
            final paymentTypeStr = (data['PAYMENT_TYPE'] ?? '').toString().toUpperCase();
            if (paymentTypeStr.contains('PAYMENT LINK') || paymentTypeStr.contains('PAYMENT_LINK')) {
              targetField = 'PAYMENT_LINK_STATUS';
            } else if (paymentTypeStr.contains('BANK TRANSFER') || paymentTypeStr.contains('BANK_TRANSFER')) {
              targetField = 'BANK_TRANSFER_STATUS';
            }
            final Map<String, dynamic> billUpdate = {
              targetField: status,
            };
            if (confirmedImage != null) {
              if (confirmedImage is String) {
                if (confirmedImage.isNotEmpty) {
                  billUpdate['CONFIRMED_IMAGE'] = confirmedImage;
                }
              } else {
                billUpdate['CONFIRMED_IMAGE'] = confirmedImage;
              }
            }
            if (confirmedImageUrl != null && confirmedImageUrl.isNotEmpty) {
              billUpdate['CONFIRMED_IMAGE_URL'] = confirmedImageUrl;
            }
            if (confirmedReferenceCode != null && confirmedReferenceCode.isNotEmpty) {
              billUpdate['CONFIRMED_REFERENCE_CODE'] = confirmedReferenceCode;
            }
            batch.set(
              doc.reference,
              billUpdate,
              SetOptions(merge: true),
            );
          }
          session.trackWrite('BILLS', 'status: $status');
        }
      }

      session.trackWrite('PHONE_ORDERS/CUSTOMER_LOGS/CUSTOMER_CARE_LOGS', 'status: $status');
      await batch.commit();
      print("✅ [HC Telemetry] updateBankTransferStatus completed successfully");

    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error updating bank transfer status: $e');
    } finally {
      session.end();
    }
  }
}