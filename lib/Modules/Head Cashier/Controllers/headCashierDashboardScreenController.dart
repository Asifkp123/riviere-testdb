import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../model/CorpurateCustomerListModel.dart';
import '../model/routeModelHeadCashier.dart';
import 'package:pdf/widgets.dart' as pw;
// import 'dart:html' as html;
import '../model/CorporateRequestModelClass.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';
import 'HeadCashierMainProvider.dart';

class HeadCashierDashboardScreenProvider with ChangeNotifier {
  int _selectedIndex = 0;
  DateTime? startHeadSettlementDate;
  DateTime? endHeadSettlementDate;
  int get selectedIndex => _selectedIndex;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  void refreshDashboardData({
    required CashierProvider cashierPro,
    required HeadCashierMainProvider mainPro,
    required String adminRegionId,
  }) {
    // 1. Clear Selections and Dates
    cashierPro.setSelectedSalesExecutiveId('');
    mainPro.setSelectedRoute(null);
    clearDate();
    
    final today = DateTime.now();
    cashierPro.setDateFilter(today, today);

    // 2. Fetch fresh data based on cleared filter settings
    if (selectedIndex == 0) {
      DateTime firstDate = DateTime(today.year, today.month, today.day);
      DateTime endDate = DateTime(today.year, today.month, today.day, 23, 59, 59, 999);

      mainPro.fetchSeOrRouteSalesReportForHeadCashier(
          adminRegionId, firstDate, endDate, null,
          staffId: "");

      fetchSettlementCountForDateForCash(
          firstDate,
          endDate,
          adminRegionId,
          "",
          staffId: "");

      mainPro.fetchCouponSalesForHeadCashierNew(
          adminRegionId, firstDate, endDate, null,
          staffId: "");

      mainPro.fetchCouponSalesForHeadCashier(
          adminRegionId,
          firstDate,
          endDate,
          "",
          staffId: "");

      mainPro.fetchCouponReportsByRouteHeadCashier(
          firstDate,
          endDate,
          adminRegionId,
          'CASHIER',
          staffId: "");

      if (showSalesByCash == true) {
        mainPro.fetchCustomersByPaymentTypeForHeadCashier('CASH', adminRegionId, firstDate, endDate);
      } else if (showSalesByCard == true) {
        mainPro.fetchCustomersByPaymentTypeForHeadCashier('CARD', adminRegionId, firstDate, endDate);
      } else if (showCorporateCustomersDetailScreen == true) {
        mainPro.fetchCustomersByPaymentTypeForHeadCashier('CREDIT', adminRegionId, firstDate, endDate);
      } else if (showPenaltyDetailScreen == true) {
        mainPro.fetchCustomersByPaymentTypeForHeadCashier('LOST', adminRegionId, firstDate, endDate);
      }
    } else if (selectedIndex == 4) {
      // already cleared and reset to today inside cashierPro
    } else if (selectedIndex == 5) {
      if (showCorporateRequestsScreen == true) {
        mainPro.fetchCorporateCustomersDateWiseRequests(today, today);
      } else {
        mainPro.fetchInitialCorporateCustomerHead(startDate: today, endDate: today);
      }

      if (showPaymentHistoryScreen == true) {
        mainPro.getPaymentDetailsByDate(today, today, customerId: mainPro.selectedCustomerId);
      }
    }
  }
  void setSelectedIndex(int index) {
    showBankTransferDetailScreenHC = false;
    showCorporateCustomer2DetailScreen = false;
    showCreditSheetScreen = false;
    _selectedIndex = index;
    notifyListeners();
  }

  void backcredit() {
    showCreditSheetScreen = false;
    notifyListeners();
  }

  bool showCreditSheetScreen = false;
  void showCreditSheet() {
    showCreditSheetScreen = true;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();
  DateTime? _selectedEndDate; // for multi-select range display

  DateTime get selectedDate => _selectedDate;
  DateTime? get selectedEndDate => _selectedEndDate;

  void updateDate(DateTime newDate, {DateTime? endDate}) {
    _selectedDate = newDate;
    _selectedEndDate = endDate;
    notifyListeners();
  }

  void clearDate() {
    _selectedDate = DateTime.now();
    _selectedEndDate = null;
    notifyListeners();
  }

  bool? showSalesByCardHC;
  bool? showSalesByCashHC;
  bool? showPenaltyDetailScreenHC;
  bool? showSalesByOfflineCouponDetailScreenHC;
  bool? showSalesByOnlineCouponDetailScreenHC;
  bool? showCompanyAdjustmentDetailScreenHC;
  bool? showSalesByCreditDetailScreenHC;
  bool? showCorporateCustomersDetailScreenHC;
  bool? showMaintenanceChargeDetailScreenHC;
  bool? showCouponBookSaleDetailScreenHC;
  bool? showSalesByCard;
  bool? showSalesByCoupen;
  bool? showSalesByCash;
  bool? showPenaltyDetailScreen;
  bool? showSalesByOfflineCouponDetailScreen;
  bool? showSalesByOnlineCouponDetailScreen;
  bool? showCompanyAdjustmentDetailScreen;
  bool? showSalesByCreditDetailScreen;
  bool? showCorporateCustomersDetailScreen;
  bool? showMaintenanceChargeDetailScreen;
  bool? showCouponBookSaleDetailScreen;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;
  bool? showBankTransferDetailScreenHC;
  bool? showCorporateCustomer2DetailScreen;
  bool? showCorporateCustomerInvoiceScreen;
  bool? showPaymentHistoryScreen;
  bool? showHeadCashierInfoScreen;
  bool? showHeadCashierEditPage;
  bool? showHeadCashierTotalSalesScreen;
  bool? showHeadCashierTotalReceivedScreen;
  bool? showCorporateRequestsScreen;
  bool? showCorporateRequestsDetailScreen;

  CustomerEnquiry? selectedCorporateRequest;

  void showCorporateRequestsDetail(CustomerEnquiry modelList) {
    showCorporateRequestsDetailScreen = true;
    selectedCorporateRequest = modelList;
    notifyListeners();
  }

  void showCorporateRequests() {
    showCorporateRequestsScreen = true;
    notifyListeners();
  }

  void showSalesByCardScreen() {
    showSalesByCard = true;
    notifyListeners();
  }

  void showSalesByCashScreen() {
    showSalesByCash = true;
    notifyListeners();
  }

  void showPenaltyScreen() {
    showPenaltyDetailScreen = true;
    notifyListeners();
  }

  void showOfflineCouponScreen() {
    showSalesByOfflineCouponDetailScreen = true;
    notifyListeners();
  }

  void showOnlineCouponScreen() {
    showSalesByOnlineCouponDetailScreen = true;
    notifyListeners();
  }

  void showCompanyAdjustmentScreen() {
    showCompanyAdjustmentDetailScreen = true;
    notifyListeners();
  }

  void showSalesByCreditScreen() {
    showSalesByCreditDetailScreen = true;
    notifyListeners();
  }

  void showCorporateCustomersScreen() {
    showCorporateCustomersDetailScreen = true;
    notifyListeners();
  }

  void showMaintenanceChargeScreen() {
    showMaintenanceChargeDetailScreen = true;
    notifyListeners();
  }

  void showHeadCashierTotalReceived() {
    showHeadCashierTotalReceivedScreen = true;
    notifyListeners();
  }

  void showHeadCashierTotalSales() {
    showHeadCashierTotalSalesScreen = true;
    notifyListeners();
  }

  StaffDetailsClass? selectedStaff;
  void showHeadCashierInfo(
    StaffDetailsClass staff,
  ) {
    selectedStaff = staff;
    showHeadCashierInfoScreen = true;
    notifyListeners();
  }

  void showBackHeadCashierInfo() {
    showHeadCashierInfoScreen = false;
    showHeadCashierTotalReceivedScreen = false;
    showSalesByCashHC = false;
    showPenaltyDetailScreenHC = false;
    showHeadCashierTotalSalesScreen = false;
    showCorporateCustomersDetailScreenHC = false;
    showTotalReceivedDetailScreen = false;
    _selectedIndex = 1;
    notifyListeners();
  }

  void showBackHeadCashierInfoRc() {
    showHeadCashierTotalSalesScreen = false;
    showHeadCashierTotalReceivedScreen = false;
    notifyListeners();
  }

  StaffDetailsClass? edit;
  void showHeadCashierEditPagee(
    StaffDetailsClass staff,
  ) {
    edit = staff;
    showHeadCashierEditPage = true;
    notifyListeners();
  }

  CorporateCustomerModel? customerPayment;
  void showPaymentHistory(CorporateCustomerModel id) {
    showPaymentHistoryScreen = true;
    customerPayment = id;
    notifyListeners();
  }

  String customerId = "";
  CorporateCustomerModel? customer;
  dynamic selectedBankTransfer;

  void showBankTransferCustomerScreen(dynamic transfer) {
    selectedBankTransfer = transfer;
    showBankTransferDetailScreenHC = true;
    notifyListeners();
  }

  void showCorporateCustomer2Screen(String id, CorporateCustomerModel cop) {
    customer = cop;
    showCorporateCustomer2DetailScreen = true;
    customerId = id;

    notifyListeners();
  }

  CustomerDetailsModel? customerData;
  void showCorporateInvoiceScreen(CustomerDetailsModel customerDatas) {
    customerData = customerDatas;
    showCorporateCustomerInvoiceScreen = true;
    notifyListeners();
  }

  void showSalesByCardScreenHC() {
    showSalesByCardHC = true;
    notifyListeners();
  }

  void showSalesByCashScreenHC() {
    showSalesByCashHC = true;
    notifyListeners();
  }

  void showSalesByCashScreenHCBck() {
    showSalesByCashHC = false;
    showSalesByCardHC = false;
    showPenaltyDetailScreenHC = false;
    showCorporateCustomersDetailScreenHC = false;
    notifyListeners();
  }

  void showPenaltyScreenHC() {
    showPenaltyDetailScreenHC = true;
    notifyListeners();
  }

  void showOfflineCouponScreenHC() {
    showSalesByOfflineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showOnlineCouponScreenHC() {
    showSalesByOnlineCouponDetailScreenHC = true;
    notifyListeners();
  }

  void showCompanyAdjustmentScreenHC() {
    showCompanyAdjustmentDetailScreen = true;
    notifyListeners();
  }

  void showSalesByCreditScreenHC() {
    showSalesByCreditDetailScreenHC = true;
    notifyListeners();
  }

  void showCorporateCustomersScreenHC() {
    showCorporateCustomersDetailScreenHC = true;
    notifyListeners();
  }

  void showMaintenanceChargeScreenHC() {
    showMaintenanceChargeDetailScreenHC = true;
    notifyListeners();
  }

  void showCouponBookSaleScreenHC() {
    showCouponBookSaleDetailScreenHC = true;
    notifyListeners();
  }

  String regionId = "";
  void showCouponBookSaleScreen(String regionIdH) {
    showCouponBookSaleDetailScreen = true;
    regionId = regionIdH;
    notifyListeners();
  }

  void showSaleByCoupenScreen(String regionIdH) {
    showSalesByCoupen = true;
    regionId = regionIdH;
    notifyListeners();
  }

  void showTotalSalesAmountScreen() {
    showTotalSalesAmountDetailScreen = true;
    notifyListeners();
  }

  void showTotalReceivedScreen() {
    showTotalReceivedDetailScreen = true;
    notifyListeners();
  }

  void backToPreviousCustomerScreen() {
    showCorporateRequestsScreen = false;
    showPaymentHistoryScreen = false;
    notifyListeners();
  }

  void backToPreviousCorporateRequestScreen() {
    showCorporateRequestsDetailScreen = false;
    notifyListeners();
  }

  void backToPreviousHeadCashierTabSubScreen() {
    showHeadCashierInfoScreen = false;
    notifyListeners();
  }

  void backToPreviousHeadCashierInfoScreen() {
    showHeadCashierTotalSalesScreen = false;
    showHeadCashierTotalReceivedScreen = false;

    showCouponBookSaleDetailScreenHC = false;
    showMaintenanceChargeDetailScreenHC = false;
    showSalesByCreditDetailScreenHC = false;
    showCorporateCustomersDetailScreenHC = false;
    showCompanyAdjustmentDetailScreenHC = false;
    showSalesByOnlineCouponDetailScreenHC = false;
    showSalesByOfflineCouponDetailScreenHC = false;
    showSalesByCashHC = false;
    showSalesByCardHC = false;
    showPenaltyDetailScreenHC = false;

    notifyListeners();
  }

  void backToPreviousScreen() {
    showTotalReceivedDetailScreen = false;
    showTotalSalesAmountDetailScreen = false;
    showCouponBookSaleDetailScreen = false;
    showMaintenanceChargeDetailScreen = false;
    showSalesByCreditDetailScreen = false;
    showCorporateCustomersDetailScreen = false;
    showCompanyAdjustmentDetailScreen = false;
    showSalesByOnlineCouponDetailScreen = false;
    showSalesByOfflineCouponDetailScreen = false;
    showSalesByCash = false;
    showSalesByCard = false;

    showHeadCashierInfoScreen = false;
    showHeadCashierEditPage = false;
    showPenaltyDetailScreen = false;
    showPaymentHistoryScreen = false;
    showCorporateCustomer2DetailScreen = false;
    showCorporateCustomerInvoiceScreen = false;
    // showCorporateCustomerInvoiceScreen = true;
    showCouponBookSaleDetailScreen = false;
    showSalesByCoupen = false;
    showHeadCashierTotalReceivedScreen = false;
    notifyListeners();
  }

  void backInfoScreen() {
    showHeadCashierTotalSalesScreen = false;
    showTotalSalesAmountDetailScreen = false;
    notifyListeners();
  }

  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  List<RouteSettlement> routeSettlementList = [];
  List<RouteSettlement> filterrouteSettlementList = [];

  int totalRouteCount = 0;
  int completedCount = 0;
  int pendingCount = 0;
  Future fetchHeadCashierRoutesByRegion() async {
    print(' RFNRFNRUF ');
    final prefs = await SharedPreferences.getInstance();
    String? region = prefs.getString('staffRegion');

    if (region == null) {
      region = prefs.getString('region');
    }
    print(region.toString() + "region ,region");
    if (region.toString().isEmpty) {
      print("No region selected, no routes to display");
      return;
    }

    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: region.toString())
          .get();

      routeList.clear();
      routeSettlementList.clear();
      filterrouteSettlementList.clear();

      totalRouteCount = querySnapshot.docs.length;
      completedCount = 0;
      pendingCount = 0;

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        String routeNo = data["ROUTE_NO"] ?? "";

        String region = data["REGION_NAME"] ?? "";
        DateTime addedDate = data['ADDED_DATE'] is Timestamp
            ? (data['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String salesmanName = '';
        double creditAmount = 0;
        String cashierName = '';
        double cashReceived = 0;

        final cashSnap = await db
            .collection("CASHIER_SETTLEMENT")
            .where("ROUTE_NUMBER", arrayContains: routeNo)
            .get();

        if (cashSnap.docs.isNotEmpty) {
          final cashData = cashSnap.docs.first.data();
          creditAmount = _toDouble(cashData["PENDING_AMOUNT"]);
          cashReceived = _toDouble(cashData["CASH_RECEIVED"]);
          salesmanName = cashData['STAFF_NAME'] ?? "";
          cashierName = cashData['CASHIER'] ?? "";

          if (creditAmount > 0) {
            pendingCount++;
          } else {
            completedCount++;
          }
        } else {
          pendingCount++;
        }

        routeSettlementList.add(RouteSettlement(
          routeNo: routeNo,
          salesmanName: salesmanName,
          regionName: region,
          creditAmount: creditAmount,
          cashReceived: cashReceived,
          cashierName: cashierName,
          addedDate: addedDate,
        ));

        routeList.add(routeNo);
      }

      filterrouteSettlementList = List.from(routeSettlementList);

      print(
          "Total: $totalRouteCount | Completed: $completedCount | Pending: $pendingCount");

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      print("Error fetching route details for region $region.toString(): $e");
    }
  }

  Future fetchHeadCashierRoutesByRegionForCash(String region) async {
    print(' RFNRFNRUF ');

    print(region.toString() + "region ,region");
    if (region.toString().isEmpty) {
      print("No region selected, no routes to display");
      return;
    }

    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: region.toString())
          .get();

      routeList.clear();
      routeSettlementList.clear();
      filterrouteSettlementList.clear();

      totalRouteCount = querySnapshot.docs.length;
      completedCount = 0;
      pendingCount = 0;

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        String routeNo = data["ROUTE_NO"] ?? "";
        String region = data["REGION_NAME"] ?? "";
        DateTime addedDate = data['ADDED_DATE'] is Timestamp
            ? (data['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String salesmanName = '';
        double creditAmount = 0;
        String cashierName = '';
        double cashReceived = 0;

        final cashSnap = await db
            .collection("CASHIER_SETTLEMENT")
            .where("ROUTE_NUMBER", arrayContains: routeNo)
            .get();

        if (cashSnap.docs.isNotEmpty) {
          final cashData = cashSnap.docs.first.data();
          creditAmount = _toDouble(cashData["PENDING_AMOUNT"]);
          cashReceived = _toDouble(cashData["CASH_RECEIVED"]);
          salesmanName = cashData['STAFF_NAME'] ?? "";
          cashierName = cashData['CASHIER'] ?? "";

          if (creditAmount > 0) {
            pendingCount++;
          } else {
            completedCount++;
          }
        } else {
          pendingCount++;
        }

        routeSettlementList.add(RouteSettlement(
          routeNo: routeNo,
          salesmanName: salesmanName,
          regionName: region,
          creditAmount: creditAmount,
          cashReceived: cashReceived,
          cashierName: cashierName,
          addedDate: addedDate,
        ));

        routeList.add(routeNo);
      }

      filterrouteSettlementList = List.from(routeSettlementList);

      print(
          "Total: $totalRouteCount | Completed: $completedCount | Pending: $pendingCount");

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      print("Error fetching route details for region $region.toString(): $e");
    }
  }

  int totalExecutiveCount = 0;
  int executiveClosedCount = 0;
  int executivePendingCount = 0;

  bool isExecutiveLoading = false;
  Future fetchExecutiveDetailsByRegion() async {
    isExecutiveLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    String? region = prefs.getString('staffRegion');

    if (region.toString().isEmpty) {
      isExecutiveLoading = false;
      notifyListeners();
      return;
    }

    try {
      final executiveQuery = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION", isEqualTo: region.toString())
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      totalExecutiveCount = executiveQuery.docs.length;

      if (totalExecutiveCount == 0) {
        // Note: Don't reset executiveClosedCount and executivePendingCount here
        // They are set by fetchSettlementCountsByRegionAndDate from DAILY_CLOSING
        isExecutiveLoading = false;
        notifyListeners();
        return;
      }

      // Note: executiveClosedCount and executivePendingCount are now set by
      // fetchSettlementCountsByRegionAndDate from DAILY_CLOSING collection
      // So we only update totalExecutiveCount here, not the closed/pending counts
      // Removed the code that was overwriting executiveClosedCount and executivePendingCount
      // These counts should come from DAILY_CLOSING collection via fetchSettlementCountsByRegionAndDate
    } catch (e) {
      print("Error fetching executive details: $e");
    } finally {
      isExecutiveLoading = false;
      notifyListeners();
    }
  }

  Future fetchExecutiveDetailsByRegionForCash(String region) async {
    isExecutiveLoading = true;
    notifyListeners();

    if (region.toString().isEmpty) {
      isExecutiveLoading = false;
      notifyListeners();
      return;
    }

    try {
      final executiveQuery = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION", isEqualTo: region.toString())
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      totalExecutiveCount = executiveQuery.docs.length;

      if (totalExecutiveCount == 0) {
        // Note: Don't reset executiveClosedCount and executivePendingCount here
        // They are set by fetchSettlementCountsByRegionAndDateForCash from DAILY_CLOSING
        isExecutiveLoading = false;
        notifyListeners();
        return;
      }

      // Note: executiveClosedCount and executivePendingCount are now set by
      // fetchSettlementCountsByRegionAndDateForCash from DAILY_CLOSING collection
      // So we only update totalExecutiveCount here, not the closed/pending counts
      // Removed the code that was overwriting executiveClosedCount and executivePendingCount
      // These counts should come from DAILY_CLOSING collection via fetchSettlementCountsByRegionAndDateForCash
    } catch (e) {
      print("Error fetching executive details: $e");
    } finally {
      isExecutiveLoading = false;
      notifyListeners();
    }
  }

  DateTime? _startDateForRegionSalesReport;
  DateTime? _endDateForRegionSalesReport;

  DateTime? get startDateForRegionSalesReport => _startDateForRegionSalesReport;
  DateTime? get endDateForRegionSalesReport => _endDateForRegionSalesReport;

  String selectedDateRangeText = '';

  Future<void> setDateRange(DateTime start, DateTime end) async {
    _startDateForRegionSalesReport = start;
    _endDateForRegionSalesReport = end;
    selectedDateRangeText = "${start.day}/${start.month}/${start.year}"
        " - "
        "${end.day}/${end.month}/${end.year}";

    notifyListeners();
  }

  Future<void> clearDateAndSetTodayForRegionReport() async {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    selectedDateRangeText =
        "${todayStart.day}/${todayStart.month}/${todayStart.year}"
        " - "
        "${todayEnd.day}/${todayEnd.month}/${todayEnd.year}";
    _startDateForRegionSalesReport = todayStart;
    _endDateForRegionSalesReport = todayEnd;
  }

  int _completedSettlementCount = 0;
  int _pendingSettlementCount = 0;
  int get completedSettlementCount => _completedSettlementCount;
  int get pendingSettlementCount => _pendingSettlementCount;
  int settlementCount = 0;
  Future<void> fetchSettlementCountForDate(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      print("fucntion called1111111111");

      final result = await fetchSettlementCountsByRegionAndDate(
        startDate: startDate,
        endDate: endDate,
      );
      print("fucntion called222222222222");

      _completedSettlementCount = result['settlementCount']!;
      _pendingSettlementCount = result['pendingSettlementCount']!;
      executiveClosedCount = result['executiveClosedCount'] ?? 0;
      executivePendingCount = result['executivePendingCount'] ?? 0;

      print("Updated completedSettlementCount: $_completedSettlementCount");
      print("Updated pendingSettlementCount: $_pendingSettlementCount");
      print("Updated executiveClosedCount: $executiveClosedCount");
      print("Updated executivePendingCount: $executivePendingCount");

      notifyListeners();
    } catch (e) {
      print("Error in fetchSettlementCountForDate: $e");
      _completedSettlementCount = 0;
      _pendingSettlementCount = 0;
      executiveClosedCount = 0;
      executivePendingCount = 0;
      notifyListeners();
    }
  }

  Future<void> fetchSettlementCountForDateForCash(
      DateTime startDate, DateTime endDate, String regionId, String routeNumber,
      {String? staffId}) async {
    try {
      final result = await fetchSettlementCountsByRegionAndDateForCash(
        startDate: startDate,
        endDate: endDate,
        region: regionId,
        routeNumber: routeNumber,
        staffId: staffId,
      );

      _completedSettlementCount = result['settlementCount']!;
      _pendingSettlementCount = result['pendingSettlementCount']!;
      executiveClosedCount = result['executiveClosedCount'] ?? 0;
      executivePendingCount = result['executivePendingCount'] ?? 0;
      print("Updated completedSettlementCount:2312222222222222222");

      print("Updated completedSettlementCount: $_completedSettlementCount");
      print("Updated pendingSettlementCount: $_pendingSettlementCount");
      print("Updated executiveClosedCount: $executiveClosedCount");
      print("Updated executivePendingCount: $executivePendingCount");

      notifyListeners();
    } catch (e) {
      print("Error in fetchSettlementCountForDate: $e");
      _completedSettlementCount = 0;
      _pendingSettlementCount = 0;
      executiveClosedCount = 0;
      executivePendingCount = 0;
      notifyListeners();
    }
  }

  Future<Map<String, int>> fetchSettlementCountsByRegionAndDate({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    print("fucntion called");
    final prefs = await SharedPreferences.getInstance();
    String? region = prefs.getString('staffRegionId');
    print(region);
    print("region123");
    if (region == null || region.isEmpty) {
      return {
        'settlementCount': 0,
        'pendingSettlementCount': 0,
        'executiveClosedCount': 0,
        'executivePendingCount': 0,
      };
    }

    try {
      print("jakakaiaiow");

      final startDateString =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endDateString =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final querySnapshot = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_BY_REGION_ID", isEqualTo: region)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDateString)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDateString)
          .get();

      // Separate counts for routes and executives
      int closedRouteCount = 0;
      int pendingRouteCount = 0;
      int executiveClosedCount = 0;
      int executivePendingCount = 0;

      print("Total documents fetched: ${querySnapshot.docs.length}");

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final status = (data['STATUS']?.toString() ?? '').trim();
        final executiveId = data['ADDED_EXECUTIVE_ID'];
        final routeId = data['ADDED_ROUTE_ID'];
        final hasExecutiveId =
            executiveId != null && executiveId.toString().trim().isNotEmpty;
        final hasRouteId =
            routeId != null && routeId.toString().trim().isNotEmpty;

        print(
            "Doc ID: ${doc.id}, STATUS: '$status', hasRouteId: $hasRouteId, hasExecutiveId: $hasExecutiveId");

        // Count routes separately - only if document has ADDED_ROUTE_ID
        if (hasRouteId) {
          if (status.toLowerCase() == "pending") {
            pendingRouteCount++;
            print("  -> Counted as Pending Route");
          } else if (status.toLowerCase() == "closed") {
            closedRouteCount++;
            print("  -> Counted as Closed Route");
          }
        }

        // Count executives separately - only if document has ADDED_EXECUTIVE_ID
        if (hasExecutiveId) {
          if (status.toLowerCase() == "pending") {
            executivePendingCount++;
            print("  -> Counted as Pending Executive");
          } else if (status.toLowerCase() == "closed") {
            executiveClosedCount++;
            print("  -> Counted as Closed Executive");
          }
        }
      }

      print(
          "Final counts - Closed Routes: $closedRouteCount, Pending Routes: $pendingRouteCount");
      print(
          "Final counts - Closed Executives: $executiveClosedCount, Pending Executives: $executivePendingCount");

      return {
        'settlementCount': closedRouteCount,
        'pendingSettlementCount': pendingRouteCount,
        'executiveClosedCount': executiveClosedCount,
        'executivePendingCount': executivePendingCount,
      };
    } catch (e) {
      print("Error fetching settlement counts for region $region: $e");
      return {
        'settlementCount': 0,
        'pendingSettlementCount': 0,
        'executiveClosedCount': 0,
        'executivePendingCount': 0,
      };
    }
  }

//   Future<Map<String, int>> fetchSettlementCountsByRegionAndDateForCash({
//     required DateTime startDate,
//     required DateTime endDate,required String region,
//   })
//   async {
// print("regioniddddddddddddddddd"+region);
//     if (region == null || region.isEmpty) {
//       return {'settlementCount': 0, 'pendingSettlementCount': 0};
//     }
// SharedPreferences prefs = await SharedPreferences.getInstance();
// String? cashierId = prefs.getString("userId");
//
//     try {
//       final querySnapshot = await db
//           .collection("CASHIER_SETTLEMENT")
//           .where("REGION", isEqualTo: region)
//           .where("SETTLED_BY", isEqualTo: cashierId)
//           .where("ADDED_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
//           .where("ADDED_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endDate))
//           .get();
//       final uniqueRouteNumbers = <dynamic>{};
//
//       for (var doc in querySnapshot.docs) {
//         print("ID...................."+doc.id);
//         final data = doc.data();
//         final routeField = data['ROUTE_NUMBER'];
//         if (routeField != null) {
//           if (routeField is List) {
//             uniqueRouteNumbers.addAll(routeField);
//           } else {
//             uniqueRouteNumbers.add(routeField);
//           }
//         }
//       }
//
//       int settlementCount = uniqueRouteNumbers.length;
//       print(settlementCount);
//       print("settlementCount12312");
//       int pendingSettlementCount = totalRouteCount - settlementCount;
//       return {
//         'settlementCount': settlementCount,
//         'pendingSettlementCount': pendingSettlementCount,
//       };
//     } catch (e) {
//       print("Error fetching settlement counts for region $region: $e");
//       return {'settlementCount': 0, 'pendingSettlementCount': 0};
//     }
//   }

  Future<Map<String, int>> fetchSettlementCountsByRegionAndDateForCash({
    required DateTime startDate,
    required DateTime endDate,
    required String region,
    required String routeNumber,
    String? staffId,
  }) async {
    print("fucntion called");
    // final prefs = await SharedPreferences.getInstance();
    // String? region = prefs.getString('staffRegion');
    // print(region);
    // print("region123");
    // if (region == null || region.isEmpty) {
    //   return {'settlementCount': 0, 'pendingSettlementCount': 0};
    // }

    // Query<Map<String, dynamic>> query = db
    //     .collection("CASHIER_SETTLEMENT")
    //     .where("REGION", isEqualTo: region)
    //     .where("SETTLED_BY", isEqualTo: cashierId)
    //     .where("ADDED_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
    //     .where("ADDED_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endDate));
    //
    // if (routeNumber != null) {
    //   query = query.where("ROUTE_NUMBER", arrayContains: routeNumber);
    // }
    //
    // QuerySnapshot<Map<String, dynamic>> snapshot = await query.get();
    // final uniqueRouteNumbers = <dynamic>{};

    try {
      final startOfDay =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      print("jakakaiaiow");
      var query = db
          .collection("DAILY_CLOSING")
          .where("ADDED_BY_REGION_ID", isEqualTo: region)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay);

      if (routeNumber != null && routeNumber.toString().isNotEmpty) {
        query = query.where("ADDED_ROUTE_NUMBER", isEqualTo: routeNumber);
      }

      if (staffId != null && staffId.isNotEmpty) {
        query = query.where("ADDED_BY_ID", isEqualTo: staffId);
      }

      final querySnapshot = await query.get();

      // Separate counts for routes and executives
      int closedRouteCount = 0;
      int pendingRouteCount = 0;
      int executiveClosedCount = 0;
      int executivePendingCount = 0;

      print("Total documents fetched: ${querySnapshot.docs.length}");

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final status = (data['STATUS']?.toString() ?? '').trim();
        final executiveId = data['ADDED_EXECUTIVE_ID'];
        final routeId = data['ADDED_ROUTE_ID'];
        final hasExecutiveId =
            executiveId != null && executiveId.toString().trim().isNotEmpty;
        final hasRouteId =
            routeId != null && routeId.toString().trim().isNotEmpty;

        print(
            "Doc ID: ${doc.id}, STATUS: '$status', hasRouteId: $hasRouteId, hasExecutiveId: $hasExecutiveId");

        // Count routes separately - only if document has ADDED_ROUTE_ID
        if (hasRouteId) {
          if (status.toLowerCase() == "pending") {
            pendingRouteCount++;
            print("  -> Counted as Pending Route");
          } else if (status.toLowerCase() == "closed") {
            closedRouteCount++;
            print("  -> Counted as Closed Route");
          }
        }

        // Count executives separately - only if document has ADDED_EXECUTIVE_ID
        if (hasExecutiveId) {
          if (status.toLowerCase() == "pending") {
            executivePendingCount++;
            print("  -> Counted as Pending Executive");
          } else if (status.toLowerCase() == "closed") {
            executiveClosedCount++;
            print("  -> Counted as Closed Executive");
          }
        }
      }

      print(
          "Final counts - Closed Routes: $closedRouteCount, Pending Routes: $pendingRouteCount");
      print(
          "Final counts - Closed Executives: $executiveClosedCount, Pending Executives: $executivePendingCount");

      return {
        'settlementCount': closedRouteCount,
        'pendingSettlementCount': pendingRouteCount,
        'executiveClosedCount': executiveClosedCount,
        'executivePendingCount': executivePendingCount,
      };
    } catch (e) {
      print("Error fetching settlement counts for region $region: $e");
      return {
        'settlementCount': 0,
        'pendingSettlementCount': 0,
        'executiveClosedCount': 0,
        'executivePendingCount': 0,
      };
    }
  }

  TextEditingController searchRouteCT = TextEditingController();
  void searchRouteHC(String query) {
    filterrouteSettlementList = routeSettlementList.where((customer) {
      final name = customer.regionName.toLowerCase();
      final salesname = customer.salesmanName.toLowerCase();
      final routeno = customer.routeNo.toLowerCase();
      final cashiername = customer.cashierName.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) ||
          salesname.contains(input) ||
          routeno.contains(input) ||
          cashiername.contains(input);
    }).toList();
    notifyListeners();
  }

  bool routeloader = false;
  Future<List<RouteSettlement>> fetchRouteDateWiseRequests(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    String? region = prefs.getString('staffRegion');
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end = DateTime(endDate.year, endDate.month, endDate.day)
        .add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      // Clear previous lists before fetching new data
      routeSettlementList.clear();
      filterrouteSettlementList.clear();

      // Show loader
      routeloader = true;
      notifyListeners();

      // Fetch data from Firestore
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_NAME', isEqualTo: region.toString())
          .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_DATE', isLessThan: end)
          .get();

      // Add the fetched data to the routeSettlementList
      for (var doc in snapshot.docs) {
        routeSettlementList
            .add(RouteSettlement.fromMap(doc.data() as Map<String, dynamic>));
      }

      // Update the filter list after data is fetched
      filterrouteSettlementList.addAll(routeSettlementList);

      // Return the fetched data
      return routeSettlementList;
    } catch (e) {
      print('Error fetching routes: $e');
      return []; // Return empty list in case of error
    } finally {
      // Hide loader and notify listeners
      routeloader = false;
      notifyListeners();
    }
  }

  Future<void> downloadRoutePDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            children: [
              pw.Text(
                'Route Report',
                style: const pw.TextStyle(
                  fontSize: 20,
                  // Remove fontWeight to avoid font issues
                ),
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
                        child: pw.Text(
                          'Route Name',
                          style: pw.TextStyle(
                              fontSize: 20, fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(
                          'Salesman Name',
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(
                          'Received Amount',
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(
                          'Credit Amount',
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text(
                          'Received By',
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      ),
                    ],
                  ),

                  // Data rows
                  ...filterrouteSettlementList.map(
                    (route) => pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(route.routeNo ?? ''),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(route.salesmanName ?? ''),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(route.cashReceived?.toString() ?? '0'),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(route.creditAmount?.toString() ?? '0'),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(route.cashierName ?? ''),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    final bytes = await pdf.save();

    // Fixed download for web
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "routeReport_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  Future<void> downloadRouteExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Route Report'];

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Route Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Route Name',
      'Salesman Name',
      'Received Amount',
      'Credit Amount',
      'Received By',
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
    for (var route in filterrouteSettlementList) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = route.routeNo;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = '${route.salesmanName}';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = route.cashReceived.toString();
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = route.creditAmount.toString();
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = '${route.cashierName}';

      row++;
    }

    // Auto column width (approximation)
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      // if (bytes != null) {
      //   final blob = html.Blob(
      //       [bytes],
      //       'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download",
      //         "route_report${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
      //     ..style.display = 'none';
      //   html.document.body?.children.add(anchor);
      //   anchor.click();
      //   html.document.body?.children.remove(anchor);
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }

  bool loaderOn = false;

  void buttonLoaderOn() {
    loaderOn = true;
    notifyListeners();
  }

  void buttonLoaderOff() {
    loaderOn = false;
    notifyListeners();
  }
}
