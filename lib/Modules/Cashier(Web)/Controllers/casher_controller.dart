import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Branch Manager (web)/views/HomeScreen/Route.dart';
import '../models/searchRoute_Model.dart';

class CashierProvider with ChangeNotifier {
  ///select date for coupon details
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String selectedDate = '';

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
    // {"title": "Route 115 - A", "page": CashierHomeScreen()},
    // {"title": "Route 116 - B", "page": CashierHomeScreen()},
    // {"title": "Route 116 - C", "page": CashierHomeScreen()},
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


  List<SearchSalesmanDetailsModel>searchedSalesMansList=[];
  setSalesmanSelection(){
    searchedSalesMansList.first.isSelected=true;
    notifyListeners();
  }

  setSalesmanSelectionItemWise(String  itemId){
    for(var element in searchedSalesMansList){
      element.isSelected=false;
      if(element.docId==itemId){
        element.isSelected=true;
      }
    }
    notifyListeners();
  }

checkSalesmanExistOrNotInRoute(String regionId,String route,) async {
  searchedSalesMansList.clear();
 final querySnapshot= await db.collection('STAFF_DETAILS')
      .where("STAFF_REGION_ID", isEqualTo: regionId)
     .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
     .where("STAFF_ROUTE_LOWERCASE",arrayContains:route).get();
 if(querySnapshot.docs.isNotEmpty){
   searchedSalesMansList.clear();
   for(var element in querySnapshot.docs){
     Map<dynamic,dynamic>map=element.data();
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
       routes, routeIds,
       map["STAFF_REGION"] ?? "",
       map["STAFF_REGION_ID"] ?? "",
       false
     ));
   }
   notifyListeners();
 }

}
  TextEditingController searchRouteOrSeCt = TextEditingController();
  List<SearchRouteAndSEModel> salesExecutiveAndRouteList = [];
  searchSalesExecutiveOrRouteNumber(String query, String regionId) async {
    salesExecutiveAndRouteList.clear();
    notifyListeners();

    if (query.isEmpty) {
      return;
    }

    Set<String> addedDocumentIds = {};
    final querySnapshot;
    if(selectedSearchFilter!="Route"){
      querySnapshot= await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where('STAFF_NAME_LOWERCASE', isGreaterThanOrEqualTo: query.toLowerCase().trim())
          .where('STAFF_NAME_LOWERCASE', isLessThanOrEqualTo: '${query.toLowerCase().trim()}\uf8ff')
          .get();
    }else{
      querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where('STAFF_ROUTE_LOWERCASE', arrayContains: query.toLowerCase().trim())
          .get();
    }

    // final combinedResults = [...nameSnapshot.docs, ...routeSnapshot.docs];

    salesExecutiveAndRouteList.clear();
    for (var element in  querySnapshot.docs) {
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
            map["CREDIT_LIMIT"] ?? 0,
            routes,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "", selectedSearchFilter
          ),
        );
        addedDocumentIds.add(element.id);
      }
    }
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
  double totalSalesAmount=0;
  double totalSalesByCardAmount=0;
  int totalCountByCard=0;
  double totalSalesByCashAmount=0;
  int totalSalesByCashAmountCount=0;
  double totalCouponBookSaleAmount=0;
  int totalCouponBookSaleCount=0;
  double totalSalesByCorporateCustomers=0;
  int totalSalesByCorporateCustomersCount=0;
  double totalPenalty=0;
  int totalPenaltyCount=0;

  List<double>cashierSalesReportAmountList=[];
  List<int>cashierSalesReportCountList=[];

  Future<void>fetchSeOrRouteSalesReport(String userId,DateTime startDate,DateTime endDate) async {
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

      print("user id "+userId);
      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CARD'))
            .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CASH'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),

      ]);

      // Process results
      totalSalesAmount = results[0].getSum('GRAND_TOTAL')?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD')?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('CREDIT') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      cashierSalesReportAmountList=[
        totalSalesAmount,
        totalSalesByCashAmount+totalSalesByCardAmount,
        totalSalesByCashAmount,
        totalSalesByCardAmount,
        totalPenalty,
        totalSalesByCorporateCustomers,
      ];
      cashierSalesReportCountList=[
        0,
        0,
        totalSalesByCashAmountCount,
        totalCountByCard,
        totalPenaltyCount,
        totalSalesByCorporateCustomersCount,
      ];
      notifyListeners();
    } finally {
      isFetchingSalesReport = false;
    }
  }
  String selectedCashierDate = '';
  void selectCashierDate(DateTime date) {
    selectedCashierDate = DateFormat('dd/MM/yyyy').format(date);
    notifyListeners();
  }
  bool isSearchFocused = false;
  String selectedSearchFilter = '';
  FocusNode searchFocusNode = FocusNode();
  // searchFocusNode.addListener(() {
  // if (searchFocusNode.hasFocus) {
  // setSearchFocused(true);
  // }
  // });


// Set search focus state
  
void setSearchFocused(bool focused) {
  isSearchFocused = focused;
  notifyListeners();
}

// Set selected filter (Customers or Buildings)
void setSearchFilter(String filter) {
  selectedSearchFilter = filter;
  notifyListeners();
}
String storeClosingStatusForCashier="";

  Future<void> fetchStoreStatusForCashier(
      String regionId,
      String routeNumber,
      String salesExecutiveId,
      String fromWhere,DateTime startDate,DateTime endDate) async {

    storeClosingStatusForCashier = "";

    try {
      QuerySnapshot querySnapshot;

      if (fromWhere == "Route") {
        querySnapshot = await db.collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .get();
      } else {
        querySnapshot = await db.collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("SALES_EXECUTIVE_ID", isEqualTo: salesExecutiveId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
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


  final CollectionReference settlementReports =
  FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  Future<void> addSettlementReport(SearchRouteAndSEModel item) async {
    try {
      // Get the current date and time
      DateTime now = DateTime.now();
      String currentDate = DateFormat('dd/MM/yyyy').format(now); // Format: 03/05/2025
      String currentTime = DateFormat('hh:mm a').format(now); // Format: e.g., 10:30 AM

      // Access SharedPreferences to get cashier details
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String cashierName = prefs.getString('userName') ?? "Unknown";
      String cashierId = prefs.getString('userId') ?? "Unknown";
      String cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";
      String millisEpoch = now.millisecondsSinceEpoch.toString(); // e.g., "1714737600000"
      // Create a map with the model's data using fully capitalized field names
      Map<String, dynamic> reportData = {
        'DOC_ID': item.docId,
        'CREDIT_LIMIT': item.creditLimit,
        'ROUTE_NUMBER': item.routeNumber,
        'REGION': item.region,
        'REGION_ID': item.regionId,
        'SEARCH_TYPE': item.searchType,
        'ADDED_DATE': currentDate, // e.g., "03/05/2025"
        'ADDED_TIME': currentTime, // e.g., "10:30 AM"
        'CASHIER': cashierName, // Use userName from SharedPreferences
        'CASHIER_ID': cashierId, // Use userId from SharedPreferences
        'CASHIER_PHONE': cashierPhone, // Use phoneNumber from SharedPreferences
        'SALESMAN': item.staffName, // Still using staffName from the model
        'PENALTY': 170.0,
        'COMPANY_ADJUSTMENT': 170.0,
        'CASH_RECEIVED': 170.0,
        'CREDIT': 170.0,
        'SALES_BY_CREDIT': 170.0,
        'SALES_BY_OFFLINE_COUPON': 170.0,
        'SALES_BY_ONLINE_COUPON': 170.0,
        'SALES_BY_CASH': 170.0,
        'SALES_BY_CARD': 170.0,
      };

      // Add the data to Firestore
       settlementReports.doc(millisEpoch).set(reportData);
       // print("Settlement report added successfully!");
    } catch (e) {
      print("Error adding settlement report: $e");
    }
  }
}
