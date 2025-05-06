import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:html' as html;
import 'package:excel/excel.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Branch Manager (web)/views/HomeScreen/Route.dart';
import '../models/searchRoute_Model.dart';
import '../models/credit_settlement_model.dart';
import '../models/search_tabs_Model.dart';

class CashierProvider with ChangeNotifier {
  ///select date for coupon details
  final FirebaseFirestore db = FirebaseFirestore.instance;
  bool isLoadingSettlements = false;
  TextEditingController searchController = TextEditingController();
  TextEditingController recivedAmountController = TextEditingController();
  String selectedDate = '';
  double pendingAmount = 0.0;
  void selectDate(String date) {
    selectedDate = date;
    notifyListeners();
  }

  final Map<int, bool> _visibilityStates = {};

  void toggleVisibility(int index) {
    if (_visibilityStates.containsKey(index)) {
      _visibilityStates[index] = !_visibilityStates[index]!;
    } else {
      _visibilityStates[index] = true;
    }
    notifyListeners();
  }

  bool isVisible(int index) {
    return _visibilityStates[index] ?? false;
  }

  /// allocated coupon selection
  final List<String> _selectedCoupons = [];

  List<String> get selectedCoupons => _selectedCoupons;

  void toggleCouponSelection(String couponCode) {
    if (_selectedCoupons.contains(couponCode)) {
      _selectedCoupons.remove(couponCode); // Deselect coupon
    } else {
      _selectedCoupons.add(couponCode); // Select coupon
    }
    notifyListeners(); // Notify listeners to update UI
  }

  // Clear selected coupons
  void clearSelection() {
    _selectedCoupons.clear();
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  // bool isCashier = false;
  //
  // void toggleCashier(bool value) {
  //   isCashier = value;
  //   notifyListeners();
  // }

  final Map<int, bool> isCashier = {};

  void toggleCashier(int index) {
    if (isCashier.containsKey(index)) {
      isCashier[index] = !isCashier[index]!;
    } else {
      isCashier[index] = true;
    }
    notifyListeners();
  }

  bool isVisiblecashier(int index) {
    return isCashier[index] ?? false;
  }

  List<Map<String, dynamic>> _tabs = [
    {"title": "Route 115 - A", "page":''},
    {"title": "Route 116 - B", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
    {"title": "Route 116 - C", "page":""},
  ];

  List<Map<String, dynamic>> get tabs => _tabs;

  void addTab(String title, Widget page) {
    _tabs.add({"title": title, "page": page});
    notifyListeners();
  }

  void closeTab(int index) {
    _tabs.removeAt(index);
    notifyListeners();
  }

  List<Map<String, String>> _items = [
    {"route": "Route No :105 A", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :106 B", "salesman": "John Doe, Jane Smith"},
    {"route": "Route No :107 C", "salesman": "Alice, Bob"},
    {"route": "Route No :108 D", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :109 F", "salesman": "John Doe, Jane Smith"},
  ];

  List<Map<String, String>> get items => _items;

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  List<SearchSalesmanDetailsModel> searchedSalesMansList = [];
  setSalesmanSelection() {
    searchedSalesMansList.first.isSelected = true;
    notifyListeners();
  }

  setSalesmanSelectionItemWise(String itemId) {
    for (var element in searchedSalesMansList) {
      element.isSelected = false;
      if (element.docId == itemId) {
        element.isSelected = true;
      }
    }
    notifyListeners();
  }

  checkSalesmanExistOrNotInRoute(
    String regionId,
    String route,
  ) async {

    searchedSalesMansList.clear();
    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where("STAFF_REGION_ID", isEqualTo: regionId)
        .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
        .where("STAFF_ROUTE_LOWERCASE", arrayContains: route)
        .get();
    if (querySnapshot.docs.isNotEmpty) {
      searchedSalesMansList.clear();
      for (var element in querySnapshot.docs) {
        Map<dynamic, dynamic> map = element.data();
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
        searchedSalesMansList.add(SearchSalesmanDetailsModel(
            element.id,
            map["STAFF_NAME"] ?? "",
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
          map["CREDIT_LIMIT"] ?? 0,
        ));
      }
      notifyListeners();
    }
  }

  TextEditingController searchRouteOrSeCt = TextEditingController();
  List<SearchRouteAndSEModel> salesExecutiveAndRouteList = [];
  clearHomeSearchCt(){
    searchRouteOrSeCt.clear();
    isSearchFocused=false;
    salesExecutiveAndRouteList.clear();
    searchedSalesMansList.clear();
    selectedSearchFilter = '';
    notifyListeners();
  }

  String searchStaffName="";
  String searchStaffType="";
  String searchStaffRoute="";
  double searchStaffCreditLimit=0;

  setSearchStaffDetails(String staffName,String staffType,String route,double creditLimit){
    if(staffType=="SALES_EXECUTIVE"){
      searchStaffType="Sales Executive";
    }else{
      searchStaffType="Salesman";
    }
    searchStaffName=staffName;
    searchStaffRoute=route;
    searchStaffCreditLimit=creditLimit;
    notifyListeners();
  }
  List<SearchRouteAndSEModel> fillterSalesExecutiveAndRouteList = [];
  searchSalesExecutiveOrRouteNumber(String query, String regionId) async {
    salesExecutiveAndRouteList.clear();
    notifyListeners();

    if (query.isEmpty) {
      return;
    }

    Set<String> addedDocumentIds = {};
    final querySnapshot;
    if (selectedSearchFilter != "ROUTE") {
      querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where('STAFF_NAME_LOWERCASE',
              isGreaterThanOrEqualTo: query.toLowerCase().trim())
          .where('STAFF_NAME_LOWERCASE',isLessThanOrEqualTo: '${query.toLowerCase().trim()}\uf8ff')
          .get();
    } else {
      querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where('STAFF_ROUTE_LOWERCASE', arrayContains: query.toLowerCase().trim())
          .get();
    }

    // final combinedResults = [...nameSnapshot.docs, ...routeSnapshot.docs];

    salesExecutiveAndRouteList.clear();
    for (var element in querySnapshot.docs) {
      if (!addedDocumentIds.contains(element.id)) {
        Map<String, dynamic> map = element.data();
        List<String> routes = [];
        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        } else if (map["STAFF_ROUTE"] != null) {
          routes = [map["STAFF_ROUTE"].toString()];
        }

        salesExecutiveAndRouteList.add(
          SearchRouteAndSEModel(
              element.id,
              map["STAFF_NAME"] ?? "",
              map["STAFF_ID"] ?? "",
              map["STAFF_PHONE_NUMBER"] ?? "",
              map["CREDIT_LIMIT"] ?? 0,
              routes,
              map["STAFF_REGION"] ?? "",
              map["STAFF_REGION_ID"] ?? "",
              selectedSearchFilter),
        );
        addedDocumentIds.add(element.id);
      }

    }

    notifyListeners();
  }
  searchSalesAlradyFetchedExecutiveOrRouteNumber(String query) async {


    // fillterSalesExecutiveAndRouteList.contains(element)
    notifyListeners();
      }


  void setupTextFieldListener() {
    searchRouteOrSeCt.addListener(() {
      if (searchRouteOrSeCt.text.isEmpty) {
        salesExecutiveAndRouteList.clear();
        notifyListeners();
      }
    });
  }

  bool isFetchingSalesReport = false;
  double totalSalesAmount = 0;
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

  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];

  Future<void> fetchSeOrRouteSalesReport(
      String userId, DateTime startDate, DateTime endDate) async {
    // Prevent multiple simultaneous executions
    if (isFetchingSalesReport) {
      return;
    }
    try {
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      // Initialize variables
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CARD'))
            .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),
      ]);

      // Process results
      totalSalesAmount = results[0].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('CREDIT') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      cashierSalesReportAmountList = [
        totalSalesAmount,
        totalSalesByCashAmount + totalSalesByCardAmount,
        totalSalesByCashAmount,
        totalSalesByCardAmount,
        totalPenalty,
        totalSalesByCorporateCustomers,
      ];
      cashierSalesReportCountList = [
        0,
        0,
        totalSalesByCashAmountCount,
        totalCountByCard,
        totalPenaltyCount,
        totalSalesByCorporateCustomersCount,
      ];
      notifyListeners();
    }catch(e){
      debugPrint("djjjjjjjjjjjj : "+e.toString());
    }
    finally {

      isFetchingSalesReport = false;
    }
  }

  String selectedCashierDate = '';
  DateTime selectedCashierDateTime=DateTime.now();
  void selectCashierDate(DateTime date) {
    selectedCashierDate = DateFormat('dd/MM/yyyy').format(date);
    selectedCashierDateTime=date;
    notifyListeners();
  }

  bool isSearchFocused = false;
  String selectedSearchFilter = '';
  FocusNode searchFocusNode = FocusNode();
String searchFieldName(String fieldName){
  String text="";
  if(fieldName=="ROUTE"){
    text="Route";
  }else{
    text="Sales Executive";
  }
  return text;
}

  void setSearchFocused(bool focused) {
    isSearchFocused = focused;
    notifyListeners();
  }

// Set selected filter (Customers or Buildings)
  void setSearchFilter(String filter) {
    selectedSearchFilter = filter;
    notifyListeners();
  }

  String storeClosingStatusForCashier = "";

  Future<void> fetchStoreStatusForCashier(
      String regionId,
      String routeNumber,
      String salesExecutiveId,
      String fromWhere,
      DateTime startDate,
      DateTime endDate) async {
    storeClosingStatusForCashier = "";

    try {
      QuerySnapshot querySnapshot;

      if (fromWhere == "ROUTE") {
        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
      } else {
        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("SALES_EXECUTIVE_ID", isEqualTo: salesExecutiveId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }

      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
        storeClosingStatusForCashier =
            data["DAILY_CLOSING_STATUS"] == "Pending" ? "Pending" : "Closed";
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching store status: $e");
      // Optionally handle error state here
    }
  }

// Clear selected filter
  void clearSearchFilter() {
    selectedSearchFilter = '';
    notifyListeners();
  }

// Add these variables at class level
  List<Map<String, dynamic>> salesmanList = [];
  bool isLoadingSalesmen = false;

  Future searchSalesmanFromBills(String query, String regionId) async {
    try {
      isLoadingSalesmen = true;
      notifyListeners();

      if (query.isEmpty) {
        salesmanList.clear();
        notifyListeners();
        return;
      }

      // Simplified query - first get all salesmen bills for the region
      final allBillsQuery = await db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DESIGNATION", isEqualTo: "Salesman")
          //.where("CREDIT_SETTLEMENT_STATUS", isEqualTo: "Pending")
          .get();

      Map<String, Map<String, dynamic>> uniqueSalesmen = {};

      // Filter locally for search term
      for (var doc in allBillsQuery.docs) {
        String salesmanId = doc['ADDED_BY_ID'] ?? '';
        Map<String, dynamic> data = doc.data();
        String salesmanName = (data['ADDED_BY_NAME'] ?? '').toLowerCase();
        String employeeId = (data['EMPLOYEE_ID'] ?? '').toString();

        // Check if matches search criteria
        if (salesmanName.contains(query.toLowerCase()) || employeeId == query) {
          if (!uniqueSalesmen.containsKey(salesmanId)) {
            // Calculate total
            double grandTotal = data['GRAND_TOTAL'] ?? 0.0;

            // If salesman already exists, add to their total
            if (uniqueSalesmen.containsKey(salesmanId)) {
              grandTotal = uniqueSalesmen[salesmanId]!['grand_total'];
            }

            uniqueSalesmen[salesmanId] = {
              'id': salesmanId,
              'name': data['ADDED_BY_NAME'] ?? '',
              'employee_id': data['EMPLOYEE_ID'] ?? '',
              'grand_total': grandTotal,
              'route': data['ROUTE_NUMBER'] ?? '',
            };
          } else {
            // Add to existing total
            uniqueSalesmen[salesmanId]!['grand_total'] +=
                (data['GRAND_TOTAL'] ?? 0.0);
          }
        }
      }

      salesmanList = uniqueSalesmen.values.toList();
      calculateSalesmanCredit(salesmanList[0]['id'] ?? '', regionId);
      print(salesmanList);
      notifyListeners();
    } catch (e) {
      print('Error searching salesmen: $e');
      salesmanList.clear();
    } finally {
      isLoadingSalesmen = false;
      notifyListeners();
    }
  }

  double selectedSalesmanCredit = 0.0;
  String selectedSalesmanId = '';
  void calculatePendingAmount() {
    pendingAmount =
        selectedSalesmanCredit - (double.parse(recivedAmountController.text));
    notifyListeners();
  }

  Future<void> calculateSalesmanCredit(
      String salesmanId, String regionId) async {
    try {
      // Get today's start and end timestamp
      DateTime now = DateTime.now();
      DateTime startOfDay = DateTime(now.year, now.month, now.day);
      DateTime endOfDay =
          startOfDay.add(Duration(days: 1)).subtract(Duration(seconds: 1));

      final querySnapshot = await db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_BY_ID', isEqualTo: salesmanId)
          //.where("CREDIT_SETTLEMENT_STATUS", isEqualTo: "Pending")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      double totalCredit = 0.0;
      for (var doc in querySnapshot.docs) {
        // Sum up all grand totals
        totalCredit += (doc['GRAND_TOTAL'] ?? 0.0);
      }

      selectedSalesmanCredit = totalCredit;
      selectedSalesmanId = salesmanId;
      notifyListeners();
    } catch (e) {
      print('Error calculating credit: $e');
    }
  }

  Future<void> addCreditsettlementReport() async {
    try {
      final prefs = await SharedPreferences.getInstance();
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
        salesmanRoute: salesmanList.firstWhere(
            (element) => element['id'] == selectedSalesmanId)['route'],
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

    calculateTotals(); // Add this line after filtering
    notifyListeners();
  }

  void setDateFilter(DateTime? start, DateTime? end) {
    filterStartDate = start;
    filterEndDate = end;
    filterSettlements();
  }

  void clearFilters() {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    filterSettlements();
    calculateTotals(); // Add this line after clearing
  }

  Future<void> getCreditSettlementReport(String regionId) async {
    try {
      isLoadingSettlements = true;
      notifyListeners();

      final snapshot = await db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      creditSettlements = snapshot.docs
          .map((doc) => CreditSettlementModel.fromJson(
              doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      creditSettlements
          .sort((a, b) => b.settlementDate.compareTo(a.settlementDate));
      filteredSettlements = List.from(creditSettlements);
      calculateTotals(); // Add this line after loading data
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

  // Add these properties
  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;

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

  Future<void> downloadFilteredSettlementsAsPDF() async {
    final pdf = pw.Document();

    // Add title and date range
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
          // Summary section
          pw.Container(
            padding: pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                        'Total Credit Amount: ${NumberFormat("#,##0.00").format(totalCreditAmount)} AED'),
                    pw.Text(
                        'Total Received Amount: ${NumberFormat("#,##0.00").format(totalReceivedAmount)} AED'),
                    pw.Text(
                        'Total Pending Amount: ${NumberFormat("#,##0.00").format(totalPendingAmount)} AED'),
                  ],
                ),
              ],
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
                  pw.Text('Date'),
                  pw.Text('Cashier'),
                  pw.Text('Route'),
                  pw.Text('Salesman'),
                  pw.Text('Credit Amount'),
                  pw.Text('Amount Paid'),
                  pw.Text('Balance'),
                ],
              ),
              // Data rows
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

    final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute(
    //       "download", "credit_settlements_${DateTime.now().toString()}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  Future<void> downloadFilteredSettlementsAsExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Credit Settlements'];

    // Add title and style
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Credit Settlement Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(
      bold: true,
      fontSize: 14,
    );

    // Add date range
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = filterStartDate !=
            null
        ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
        : 'All Dates';

    // Add summary
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 3)).value =
        'Total Credit Amount: ${NumberFormat("#,##0.00").format(totalCreditAmount)} AED';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 4)).value =
        'Total Received Amount: ${NumberFormat("#,##0.00").format(totalReceivedAmount)} AED';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5)).value =
        'Total Pending Amount: ${NumberFormat("#,##0.00").format(totalPendingAmount)} AED';

    // Add headers with styling
    final headers = [
      'Date',
      'Time',
      'Cashier',
      'Route',
      'Salesman',
      'Credit Amount',
      'Amount Paid',
      'Balance'
    ];
    for (var i = 0; i < headers.length; i++) {
      final cell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7));
      cell.value = headers[i];
      cell.cellStyle =
          CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Add data rows
    var row = 8;
    for (var settlement in filteredSettlements) {
      // Date
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.settlementDate);

      // Time
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = DateFormat('hh:mm a').format(settlement.settlementDate);

      // Cashier
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByName;

      // Route
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.salesmanRoute;

      // Salesman
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.salesmanName;

      // Credit Amount
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
        ..value = NumberFormat("#,##0.00").format(settlement.totalCredit)
        ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);

      // Amount Paid
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
        ..value = NumberFormat("#,##0.00").format(settlement.receivedAmount)
        ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);

      // Balance
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
        ..value = NumberFormat("#,##0.00").format(settlement.pendingAmount)
        ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);

      row++;
    }

    // Auto-fit columns
    sheet.setColWidth(0, 15); // Date
    sheet.setColWidth(1, 12); // Time
    sheet.setColWidth(2, 20); // Cashier
    sheet.setColWidth(3, 15); // Route
    sheet.setColWidth(4, 25); // Salesman
    sheet.setColWidth(5, 15); // Credit Amount
    sheet.setColWidth(6, 15); // Amount Paid
    sheet.setColWidth(7, 15); // Balance

    try {
      // Save and download
      // final bytes = excel.save();
      // if (bytes != null) {
      //   final blob = html.Blob([
      //     bytes
      //   ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download",
      //         "credit_settlements_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
      //     ..style.display = 'none';
      //
      //   html.document.body?.children.add(anchor);
      //   anchor.click();
      //   html.document.body?.children.remove(anchor);
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error saving excel file: $e');
    }
  }

  TextEditingController receiveAmountCt = TextEditingController();
  double salesPendingAmount=0;
  clearSettlementControllers(){
    receiveAmountCt.clear();
    salesPendingAmount=totalSalesByCashAmount;
    notifyListeners();
  }
  void calculateDailySettlementPendingAmount(double payableAmount, String enterAmount) {
    final parsedAmount = double.tryParse(enterAmount.trim());
    if (parsedAmount == null || parsedAmount > totalSalesByCashAmount) {
      salesPendingAmount = payableAmount;
    } else {
      salesPendingAmount = payableAmount - parsedAmount;
    }

    notifyListeners();
  }

  double totalCreditAmountForStaff=0;
fetchCreditAmount(String staffId) async {
  totalCreditAmountForStaff=0;
  final results = await Future.wait([
  db.collection("CREDIT_SETTLEMENT")
      .where('TYPE', isEqualTo: "CREDIT")
      .where('STAFF_ID', isEqualTo: staffId)
      .aggregate(sum('CREDIT_AMOUNT'))
      .get(),
    db.collection("CREDIT_SETTLEMENT")
      .where('TYPE', isEqualTo: "SETTLED")
      .where('STAFF_ID', isEqualTo: staffId)
      .aggregate(sum('RECEIVED_AMOUNT'))
      .get(),
  ]);
  final totalCreditQuery = results[0] as AggregateQuerySnapshot;
  final totalSettledQuery = results[1] as AggregateQuerySnapshot;
  double totalCreditAmount  = totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
  double totalSettleAmount  = totalSettledQuery.getSum('RECEIVED_AMOUNT') ?? 0;
  totalCreditAmountForStaff=totalCreditAmount-totalSettleAmount;
  notifyListeners();
}
bool isLoadingDailySettlement=false;
  notifyLoader(bool value){
    isLoadingDailySettlement=value;
    notifyListeners();
  }
  Future<void> addDailySettlement(
      BuildContext context,
      SearchRouteAndSEModel item,
      double salesByCash,
      double salesByCard,
      double penaltyAmount,
      int salesByCashCount,
      int salesByCardCount,
      int penaltyCount,
      double receivedAmount,
      ) async {
    try {
      final now = DateTime.now();
      final currentDate = DateFormat('dd/MM/yyyy').format(now);
      final currentTime = DateFormat('hh:mm a').format(now);
      final millisEpoch = now.millisecondsSinceEpoch.toString();

      final prefs = await SharedPreferences.getInstance();
      final cashierName = prefs.getString('userName') ?? "Unknown";
      final cashierId = prefs.getString('userId') ?? "Unknown";
      final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";

      final baseData = {
        'DOC_ID': item.docId,
        'CREDIT_LIMIT': item.creditLimit,
        'ROUTE_NUMBER': item.routeNumber,
        'REGION': item.region,
        'REGION_ID': item.regionId,
        'SEARCH_TYPE': item.searchType,
        'ADDED_DATE': now,
        'DATE': currentDate,
        'ADDED_TIME': currentTime,
        'CASHIER': cashierName,
        'CASHIER_ID': cashierId,
        'CASHIER_PHONE': cashierPhone,
        'STAFF_NAME': item.staffName,
        'STAFF_ID': item.staffId,
        'STAFF_PHONE': item.staffPhone,
        'PENALTY': penaltyAmount,
        'PENALTY_COUNT': penaltyCount,
        'COMPANY_ADJUSTMENT': 0.0,
        'CASH_RECEIVED': receivedAmount,
        'PENDING_AMOUNT': salesPendingAmount,
        'CORPORATE_CUSTOMER_AMOUNT': totalSalesByCorporateCustomers,
        'CORPORATE_CUSTOMER_COUNT': totalSalesByCorporateCustomersCount,
        'MAINTENANCE_CHARGE_AMOUNT': 100,
        'MAINTENANCE_CHARGE_COUNT': 10,
        'COUPON_BOOK_SALE_AMOUNT': 155,
        'COUPON_BOOK_SALE_COUNT': 11,
        'CREDIT': 170.0,
        'SALES_BY_CREDIT': 0.0,
        'SALES_BY_CREDIT_COUNT': 0.0,
        'SALES_BY_OFFLINE_COUPON': 170.0,
        'SALES_BY_OFFLINE_COUPON_COUNT': 10.0,
        'SALES_BY_ONLINE_COUPON': 170.0,
        'SALES_BY_ONLINE_COUPON_COUNT': 15.0,
        'SALES_BY_CASH': salesByCash,
        'SALES_BY_CASH_COUNT': salesByCashCount,
        'SALES_BY_CARD': salesByCard,
        'SALES_BY_CARD_COUNT': salesByCardCount,
        'TOTAL_SALES_AMOUNT': totalSalesAmount,
        'CREATED_AT': now,
      };
      await db.collection('CASHIER_SETTLEMENT').doc(millisEpoch).set(baseData);

      if (salesPendingAmount > 0) {
        final creditData = {
          ...baseData,
          'CREDIT_AMOUNT': -salesPendingAmount,
          'TYPE': "CREDIT",
        };
        await db.collection('CREDIT_SETTLEMENT').doc(millisEpoch).set(creditData);
      }
      notifyLoader(false);
      finish(context);

    } catch (e) {
      print("❌ Error adding settlement report: $e");
    }
  }

  TextEditingController editCreditLimitCt = TextEditingController();
  clearEditCt(){
    editCreditLimitCt.clear();
    notifyListeners();
  }

  editCreditLimit(SearchRouteAndSEModel item,) async {
    final now = DateTime.now();
    final currentDate = DateFormat('dd/MM/yyyy').format(now);
    final currentTime = DateFormat('hh:mm a').format(now);
    final millisEpoch = now.millisecondsSinceEpoch.toString();
    final prefs = await SharedPreferences.getInstance();
    final cashierName = prefs.getString('userName') ?? "Unknown";
    final cashierId = prefs.getString('userId') ?? "Unknown";
    final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";
    final baseData = {
      'DOC_ID': item.docId,
      'CURRENT_CREDIT_LIMIT': item.creditLimit,
      'NEEDED_CREDIT_LIMIT': double.parse(editCreditLimitCt.text),
      'ROUTE_NUMBER': item.routeNumber,
      'REGION': item.region,
      'REGION_ID': item.regionId,
      'SEARCH_TYPE': item.searchType,
      'ADDED_DATE': currentDate,
      'ADDED_TIME': currentTime,
      'CASHIER': cashierName,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'STAFF_NAME': item.staffName,
      'STAFF_ID': item.staffId,
      'STAFF_PHONE': item.staffPhone,
      'STATUS': 'REQUESTED',
      'CREATED_AT': now,

    };
    await db.collection('CREDIT_REQUESTS').doc(millisEpoch).set(baseData);

  }
  Future<bool> creditLimitRequestSentOrNot(String staffId) async {
    final snapshot = await db
        .collection('CREDIT_REQUESTS')
        .where('STAFF_ID', isEqualTo: staffId)
        .where('STATUS', isEqualTo: "REQUESTED")
        .get();
    return snapshot.docs.isNotEmpty;
  }

  Future<bool> cashSettledOrNot(String staffId,DateTime startDate,DateTime endDate) async {
    final snapshot = await db
        .collection('CASHIER_SETTLEMENT')
        .where('STAFF_ID', isEqualTo: staffId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();
    return snapshot.docs.isNotEmpty;
  }
  bool  isCashSettled=false;
  void checkSettlementStatus(String staffId,DateTime startDate,DateTime endDate) async {
    isCashSettled= await cashSettledOrNot(staffId, startDate, endDate,);
      notifyListeners();
  }

  List<Map<String, dynamic>> totalSalesProductsHistory = [];

  Future<void> fetchTotalProductsFromTotalSales(String staffId) async {
    final Map<String, Map<String, dynamic>> productMap = {};
    double totalDeposit = 0.0;
    double totalDepositPrice = 0.0;
    double totalFacility = 0.0;
    double totalDsrBottles=0.0;
    double totalDsrBottlesAmount=0.0;
    totalSalesProductsHistory.clear();
    DateTime startDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day);
    DateTime endDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day, 23, 59, 59, 999);
    QuerySnapshot<Map<String, dynamic>>  billsSnapshot= await db.collection('BILLS')
        .where("ADDED_BY_ID",isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
    // switch(fromWhere){
    //   case "TOTAL_SALES":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
    //     break;
    //   case "SALES_BY_CASH":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("PAYMENT_TYPE", arrayContains: "CASH")
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
    //         .get();
    //     break;
    //   case "SALES_BY_CARD":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("PAYMENT_TYPE", arrayContains: "CARD")
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
    //         .get();
    //     break;
    //     default:
    //     break;
    // }
    totalSalesProductsHistory.clear();
    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      totalDsrBottles+= (data["DSR_BOTTLES"] ?? 0).toDouble();
      totalDsrBottlesAmount+=(data["DSR_BOTTLES"] ?? 0).toDouble()*(data["CUSTOMER_PRICE"] ?? 0).toDouble();
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);
          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();

          if (name.isNotEmpty) {
            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category':category,

              };
            }
            productMap[name]!['count'] += quantity;
            productMap[name]!['totalAmount'] += quantity * price;
          }
        }
      }
      // --- FIVE_GALLON_BOTTLE ---
      if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);

        totalDeposit += (bottleData["DEPOSIT"] ?? 0).toDouble();
        totalDepositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
        totalFacility += (bottleData["FACILITY"] ?? 0).toDouble();
      }
    }
      totalSalesProductsHistory = productMap.values.toList();

    totalSalesProductsHistory.add({
      'name': 'Water',
      'count': totalDsrBottles,
      'totalAmount': totalDsrBottlesAmount,
      'category': 'Water',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Deposit',
      'count': totalDeposit,
      'totalAmount': totalDeposit*totalDepositPrice,
      'category': 'Five Gallon Deposit',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Facility',
      'count': totalFacility,
      'totalAmount': 0,
      'category': 'Five Gallon Facility',
    });

    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['count']??0.0),
      'totalAmount': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['totalAmount']??0.0),
      'category': 'Total',
    });
    List<String> customOrder = [
      "Water",
      "Five Gallon Deposit",
      "Five Gallon Facility",
      "Accessories",
      "Pet Bottles",
      "Total",
    ];
    totalSalesProductsHistory.sort((a, b) {
      int indexA = customOrder.indexOf(a['category']);
      int indexB = customOrder.indexOf(b['category']);
      indexA = indexA == -1 ? customOrder.length : indexA;
      indexB = indexB == -1 ? customOrder.length : indexB;

      return indexA.compareTo(indexB);
    });


    notifyListeners();
  }

  Future<void> fetchCustomersByPaymentType(String staffId,String fromWhere) async {
    final Map<String, Map<String, dynamic>> productMap = {};
    double totalDeposit = 0.0;
    double totalDepositPrice = 0.0;
    double totalFacility = 0.0;
    double totalDsrBottles=0.0;
    double totalDsrBottlesAmount=0.0;
    totalSalesProductsHistory.clear();
    DateTime startDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day);
    DateTime endDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day, 23, 59, 59, 999);
    QuerySnapshot<Map<String, dynamic>>  billsSnapshot= await db.collection('BILLS')
        .where("ADDED_BY_ID",isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
    // switch(fromWhere){
    //   case "TOTAL_SALES":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
    //     break;
    //   case "SALES_BY_CASH":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("PAYMENT_TYPE", arrayContains: "CASH")
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
    //         .get();
    //     break;
    //   case "SALES_BY_CARD":
    //     billsSnapshot= await db.collection('BILLS')
    //         .where("ADDED_BY_ID",isEqualTo: staffId)
    //         .where("PAYMENT_TYPE", arrayContains: "CARD")
    //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
    //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
    //         .get();
    //     break;
    //     default:
    //     break;
    // }
    totalSalesProductsHistory.clear();
    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      totalDsrBottles+= (data["DSR_BOTTLES"] ?? 0).toDouble();
      totalDsrBottlesAmount+=(data["DSR_BOTTLES"] ?? 0).toDouble()*(data["CUSTOMER_PRICE"] ?? 0).toDouble();
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);
          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();

          if (name.isNotEmpty) {
            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category':category,

              };
            }
            productMap[name]!['count'] += quantity;
            productMap[name]!['totalAmount'] += quantity * price;
          }
        }
      }
      // --- FIVE_GALLON_BOTTLE ---
      if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);

        totalDeposit += (bottleData["DEPOSIT"] ?? 0).toDouble();
        totalDepositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
        totalFacility += (bottleData["FACILITY"] ?? 0).toDouble();
      }
    }
    totalSalesProductsHistory = productMap.values.toList();

    totalSalesProductsHistory.add({
      'name': 'Water',
      'count': totalDsrBottles,
      'totalAmount': totalDsrBottlesAmount,
      'category': 'Water',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Deposit',
      'count': totalDeposit,
      'totalAmount': totalDeposit*totalDepositPrice,
      'category': 'Five Gallon Deposit',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Facility',
      'count': totalFacility,
      'totalAmount': 0,
      'category': 'Five Gallon Facility',
    });

    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['count']??0.0),
      'totalAmount': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['totalAmount']??0.0),
      'category': 'Total',
    });
    List<String> customOrder = [
      "Water",
      "Five Gallon Deposit",
      "Five Gallon Facility",
      "Accessories",
      "Pet Bottles",
      "Total",
    ];
    totalSalesProductsHistory.sort((a, b) {
      int indexA = customOrder.indexOf(a['category']);
      int indexB = customOrder.indexOf(b['category']);
      indexA = indexA == -1 ? customOrder.length : indexA;
      indexB = indexB == -1 ? customOrder.length : indexB;

      return indexA.compareTo(indexB);
    });


    notifyListeners();
  }

  addCashierSearchedTabsIntoDb(String searchType,String itemId,
      List<String>salesmanList,List<String>salesmanIdList,List<String>salesmanPhoneList,String routeNumber,String key,double creditLimit) async {
    final prefs = await SharedPreferences.getInstance();

   String addedByName=prefs.getString('userName') ?? '';
    String employeeId= prefs.getString('employeeId') ?? '';
    String cashierId= prefs.getString('userId') ?? '';
    String cashierPhone= prefs.getString('phoneNumber') ?? '';
    String region= prefs.getString('region') ?? '';
    String regionId= prefs.getString('regionId') ?? '';

    HashMap<String, Object> queryMap = HashMap();
    queryMap["QUERY"]=searchRouteOrSeCt.text;
    queryMap["QUERY_CATEGORY"]=searchType;
    queryMap["QUERY_ITEM_ID"]=itemId;
    queryMap["EMPLOYEE_ID"]=employeeId;
    queryMap["USER_NAME"]=addedByName;
    queryMap["USER_ID"]=cashierId;
    queryMap["USER_PHONE"]=cashierPhone;
    queryMap["ROUTE_NUMBER"]=routeNumber;
    queryMap["REGION"]=region;
    queryMap["REGION_ID"]=regionId;
    queryMap["CREDIT_LIMIT"]=creditLimit;
    queryMap["STAFF_NAME"]=salesmanList;
    queryMap["STAFF_ID"]=salesmanIdList;
    queryMap["STAFF_PHONE"]=salesmanPhoneList;
    queryMap["ADDED_DATE"]=DateTime.now();
    queryMap["ADDED_DATE_MILLI"]=DateTime.now().millisecondsSinceEpoch;
   await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).
   set({"USER_NAME":addedByName,"USER_ID":cashierId,"USER_PHONE":cashierPhone,"REGION":region,"REGION_ID":regionId},SetOptions(merge: true));
    final querySnapshot= await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).collection("TABS").where("STAFF_ID",isEqualTo:salesmanIdList ).get();
    if(querySnapshot.docs.isNotEmpty){
      queryMap["QUERY_ID"]=querySnapshot.docs.first.id;
      await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).collection("TABS").doc(querySnapshot.docs.first.id).set(queryMap);
    }else{
      queryMap["QUERY_ID"]=key;
      await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).collection("TABS").doc(key).set(queryMap);
    }

notifyListeners();
  }

List<SearchTabsModel>cashierSearchedTabList=[];
  Stream<QuerySnapshot<Map<String, dynamic>>> fetchCashierSearchedTabs(String cashierId) {
    cashierSearchedTabList.clear();
    return db
        .collection("CASHIER_SEARCHED_TABS")
        .doc(cashierId)
        .collection("TABS")
        .orderBy("ADDED_DATE_MILLI", descending: true)
        .snapshots();
  }

clearSearchTabInHome(String queryId,String userId) async {
  cashierSearchedTabList.removeWhere((e)=>e.queryId==queryId);
  await db.collection("CASHIER_SEARCHED_TABS").doc(userId).collection("TABS").doc(queryId).delete();
  notifyListeners();
}

clearPreviousSearchTabs(String cashierId) async {
 final querySnapshot=await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).collection("TABS").get();
 if(querySnapshot.docs.isNotEmpty){
   for(var element in querySnapshot.docs){
    await db.collection("CASHIER_SEARCHED_TABS").doc(cashierId).collection("TABS").doc(element.id).delete();
   }
 }
  notifyListeners();
}

}
