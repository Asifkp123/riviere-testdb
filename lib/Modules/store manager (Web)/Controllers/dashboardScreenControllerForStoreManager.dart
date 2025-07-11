import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modal/modalClass.dart';

class DashboardScreenProviderForStoreManager with ChangeNotifier {
  DashboardScreenProviderForStoreManager(){
    fetchTransferData();
  }

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool? showRouteBottleStoreWeb;
  bool? showDailyClosing;
  bool? showDailyClosingForRoute;
  bool? showDailyClosingSecond;
  bool? showTransferStatus;
  bool? showTransferStatusForRoute;
  bool? showTransferStatusCopyyyyy;
  bool? showTransferPreview;
  bool? showTransferPreviewForRoute;
  bool? showPendingTransferStatus;
  bool? showApprovedTransferStatus;
  bool? showMinimumOrder;
  bool? showMOQ;
  bool? showEditMOQ;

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

  bool? showCorporateCustomersDetailScreen;

  bool? showCouponBookSaleDetailScreen;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;
  bool? showCorporateCustomer2DetailScreen;
  bool? showStockTransfer;
  bool? showStoreOperator;
  bool? showInventoryTransfer;
  bool? showDeliveryOrder;
  bool? showHeadCashierTotalReceivedScreen;
  bool isExecutive = false;
  bool isExecutiveClosing = false;
  bool routeVisible = false;
  bool isExecutivePassCoppyy = false;
  String? route;
  String? selectedExecutiveName;
  String? routeNo;
  String? executiveId;

  void showRouteBottleStoreWebScreen({bool executive = false, String? executiveName,String? routeNumber,String? exeId}) {
    showRouteBottleStoreWeb = true;
    isExecutive = executive;
    if (executive) {
      selectedExecutiveName = executiveName;
      executiveId = exeId;
    } else {
      selectedExecutiveName = null;
      executiveId = null;
    }
    routeNo = routeNumber;
    notifyListeners();
  }

  void clearExecutiveSelection() {
    selectedExecutiveName = null;
    isExecutive = false;
    executiveId = null;
    notifyListeners();
  }
  void setIsExecutive(bool value) {
    isExecutive = value;
    print("Debug: setIsExecutive called with: $value");
    notifyListeners();
  }

  String? regionId;

  String? executiveName;
  void showDailyClosingPage({bool executive = false, String? regionId,String? route,String? executiveName}) {
    showDailyClosing = true;
    isExecutiveClosing = executive;
    this.regionId = regionId;
    this.route = regionId;
    this.selectedExecutiveName = executiveName;
    notifyListeners();
  }

  void showDailyClosingPageSecond({bool executive = false, String? regionId,String? route,String? executiveName}) {
    showDailyClosingSecond = true;
    isExecutiveClosing = executive;
    this.regionId = regionId;
    this.route = regionId;
    this.selectedExecutiveName = executiveName;
    notifyListeners();
  }


  void showTransferStatusScreenForRoute({bool executive = false}) {
    showTransferStatusForRoute = true;
    routeVisible = executive;
    notifyListeners();
  }

  void showTransferStatusScreen({bool executive = false}) {
    showTransferStatus = true;
    routeVisible = executive;
    notifyListeners();
  }

  // void showTransferStatusScreenCoppy({bool executive = false}) {
  //   showTransferStatusCopyyyyy = true;
  //   isExecutivePassCoppyy = executive;
  //   notifyListeners();
  // }

  void showTransferPreviewScreen() {
    showTransferPreview = true;
    notifyListeners();
  }

  void showTransferPreviewScreenForRoute() {
    showTransferPreviewForRoute = true;
    notifyListeners();
  }

  void backToTransferStatusScreen() {
    showTransferPreview = false;
    notifyListeners();
  }

  void backToTransferStatusScreenForRoute() {
    showTransferPreviewForRoute = false;
    notifyListeners();
  }

  void showPendingTransferStatusScreen() {
    showPendingTransferStatus = true;
    notifyListeners();
  }

  void showApprovedTransferStatusScreen() {
    showApprovedTransferStatus = true;
    notifyListeners();
  }

  void showMinimumOrderScreen() {
    showMinimumOrder = true;
    notifyListeners();
  }

  void showEditMOQScreen() {
    showEditMOQ = true;
    notifyListeners();
  }

  void backToMinimumOrderScreen() {
    showEditMOQ = false;
    notifyListeners();
  }

  void showInventoryTransferScreen() {
    showInventoryTransfer = true;
    notifyListeners();
  }


  void showStoreOperatorScreen() {
    showStoreOperator = true;
    notifyListeners();
  }

  void showStockTransferScreen() {
    showStockTransfer = true;
    notifyListeners();
  }

  void backToStoreOperator() {
    showStockTransfer = false;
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

  void backToPreviusDailyClosing() {
    showDailyClosing = false;
    notifyListeners();
  }

  void backToPreviusDailyClosingSecond() {
    showDailyClosingSecond = false;
    notifyListeners();
  }

  void backToPreviusDailyClosingForRoute() {
    showDailyClosingForRoute = false;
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

  void showCouponBookSaleScreen() {
    showCouponBookSaleDetailScreen = true;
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

  void backToPreviousHeadCashierTabSubScreen() {
    notifyListeners();
  }

  void backToPreviousHeadCashierInfoScreen() {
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

  void backToPreviousrouteBottleStoreWebScreen() {
    showTransferStatusForRoute = false;
    notifyListeners();
  }

  void backToPreviousScreen() {
    showInventoryTransfer = false;
    showPendingTransferStatus = false;
    showTransferStatus = false;
    showRouteBottleStoreWeb = false;
    showApprovedTransferStatus = false;
    showMinimumOrder = false;

    showTotalReceivedDetailScreen = false;
    showTotalSalesAmountDetailScreen = false;
    showCouponBookSaleDetailScreen = false;

    showCorporateCustomersDetailScreen = false;

    showStoreOperator = false;

    showCorporateCustomer2DetailScreen = false;

    notifyListeners();
  }

  bool _isLoading = false;

  List<List<String>> tableRows = [];


  final List<String> tableColumns = [
    'SL',
    'Date',
    'Time',
    'Route',
    'Loaded',
    'Unloaded'
  ];

  bool get isLoading => _isLoading;

// Initialize and fetch data
  void init() {
    fetchTransferData();
  }

// Fetch all data without filtering
  Future<void> fetchTransferData() async {
    try {
      _isLoading = true;
      notifyListeners();

      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Clear old data
      tableRows.clear();

      // Query Firestore collection - no date or other filters
      QuerySnapshot querySnapshot = await firestore
          .collection('STOCK_TRANSFER')
          .get();

      // Process data
      if (querySnapshot.docs.isNotEmpty) {
        int slNo = 1;

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          // Format date and time
          String date = '';
          String time = '';
          if (data['ADDED_DATE'] != null) {
            DateTime dateTime = (data['ADDED_DATE'] as Timestamp).toDate();
            date = DateFormat('dd/MM/yyyy').format(dateTime);
            time = DateFormat('h:mm a').format(dateTime);
          }

          // Get route or name info
          String routeInfo = '';
          String transferTo = data['TRANSFER_TO'] ?? '';

          if (transferTo == 'Route') {
            if (data['ROUTE_NUMBER'] is String) {
              routeInfo = data['ROUTE_NUMBER'];
            } else if (data['ROUTE_NUMBER'] is List) {
              routeInfo = (data['ROUTE_NUMBER'] as List).join(', ');
            }
          } else if (transferTo == 'Sales Executive') {
            routeInfo = data['SALES_EXECUTIVE_NAME'] ?? '';
          } else {
            routeInfo = '-'; // Empty placeholder for warehouse
          }

          String transferType = data['TRANSFER_TYPE'] ?? '';

          // Main row for 5 gallon bottles
          String loaded5Gal = '0';
          String unloaded5Gal = '0';

          if (transferType == 'LOADED') {
            loaded5Gal = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
          } else if (transferType == 'UNLOADED') {
            unloaded5Gal = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
          }

          // Add main row for 5 gallon bottles
          List<String> mainRow = [
            slNo.toString(),
            date,
            time,
            routeInfo,
            loaded5Gal,
            unloaded5Gal
          ];

          tableRows.add(mainRow);
          slNo++;

          // Process OTHER_PRODUCTS array
          if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              if (product is Map<String, dynamic>) {
                String productName = product['productName'] ?? '';
                String productCategory = product['productCategory'] ?? '';
                String quantity = (product['quantity'] ?? 0).toString();
                String productTransferType = product['transferType'] ?? '';

                // Create product-specific row
                String loadedValue = '0';
                String unloadedValue = '0';

                if (productTransferType == 'LOADED') {
                  loadedValue = quantity;
                } else if (productTransferType == 'UNLOADED') {
                  unloadedValue = quantity;
                }

                // Product rows with the same date/time/route but specific product details
                List<String> productRow = [
                  slNo.toString(),
                  date,
                  time,
                  routeInfo,
                  loadedValue,
                  unloadedValue
                ];

                tableRows.add(productRow);
                slNo++;
              }
            }
          }

          // Add empty row for separation
          List<String> emptyRow = ['', '', '', '', '', ''];
          tableRows.add(emptyRow);
          slNo++;
        }
      }

      // No test data added - we'll show actual data only

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('ERROR FETCHING DATA: $e');
      _isLoading = false;
      notifyListeners();
    }
  }
  int totalLoadedCount = 0;
  int totalEmptyCount = 0;
  int totalEmptybottleCount = 0;
  int damagedCount = 0;
  int shortageCount = 0;
  int excessCount = 0;
  int totalSalesCount = 0;
  int newAgreementCount = 0;
  int extraAgreementCount = 0;
  int cancelAgreementCount = 0;
  int returnAgreementCount = 0;
  int lostAgreementCount = 0;
  int balance = 0;
  bool isLoadingDailyClosingRoute = false;

  Future<void> fetchDailyFinalClosingCountsStoreManager({required String routeNumber,}) async {
    isLoadingDailyClosingRoute = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? StoreManagerRegionId = prefs.getString('staffRegionId');
    print("Starting update for route: $routeNumber, region: $StoreManagerRegionId");
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    int loaded = 0;
    int empty = 0;
    int emptybottle = 0;
    int damaged = 0;
    int shortage = 0;
    int excess = 0;
    int sales = 0;
    int newAgreement = 0;
    int extraAgreement = 0;
    int returnAgreement = 0;
    int cancelAgreement = 0;
    int lostAgreement = 0;

    print('===== DEBUG VALUES =====');
    print('loaded = $loaded');
    print('empty = $empty');
    print('emptybottle = $emptybottle');
    print('damaged = $damaged');
    print('shortage = $shortage');
    print('excess = $excess');
    print('sales = $sales');
    print('newAgreement = $newAgreement');
    print('extraAgreement = $extraAgreement');
    print('returnAgreement = $returnAgreement');
    print('cancelAgreement = $cancelAgreement');
    print('lostAgreement = $lostAgreement');
    print('balance = $balance');
    print('=========================');


    /// for storeOperator manager add time ......
    final directLoadedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in directLoadedSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      loaded += filled;
    }

    /// for driver to driver and executive ....

    final transferToLoadedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in transferToLoadedSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      loaded += filled;
    }


    final damageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ROUTE_NUMBER', arrayContains: routeNumber)
        .where("ADDED_BY_TYPE", isEqualTo: "Driver")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      damaged += filled;
    }
    final shortageOrExcessSnapshot = await FirebaseFirestore.instance
        .collection('SHORTAGE_OR_EXCESS')
        .where('ROUTE_NUMBER', arrayContains: routeNumber)
        .where("ADDED_BY_TYPE", isEqualTo: "Driver")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      final status = data['TYPE']?.toString() ?? '';
      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final quantity = int.tryParse(product['quantity'].toString()) ?? 0;
          otherProductsCount += quantity;
        }
      }

      final totalCount = filled + otherProductsCount;

      if (status == 'Shortage') {
        shortage += totalCount;
      }

      if (status == 'Excess') {
        excess += totalCount;
      }
    }



    final stockDocs = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('TYPE', isEqualTo: 'Route')
        .where('TYPE_NAME', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .get();

    balance = 0;

    for (var doc in stockDocs.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      balance += filled;

      final emptyBottles = int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      emptybottle += emptyBottles;
    }


    final salesSnapshot = await FirebaseFirestore.instance
        .collection('BILLS')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('STATUS', isEqualTo: 'COMPLETED')
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles = int.tryParse(data['DSR_BOTTLES'].toString()) ?? 0;
      sales += bottles;
    }

    final agreementSnapshot = await FirebaseFirestore.instance
        .collection('SERVICE_AGREEMENTS')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in agreementSnapshot.docs) {
      final data = doc.data();
      final bottleCount = int.tryParse(data['DSR_BOTTLES'].toString()) ?? 0;
      final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';

      if (type == 'NEW') newAgreement += bottleCount;
      if (type == 'EXTRA') extraAgreement += bottleCount;
      if (type == 'RETURN') returnAgreement += bottleCount;
      if (type == 'CANCEL') cancelAgreement += bottleCount;
      if (type == 'LOST') lostAgreement += bottleCount;
    }




    totalLoadedCount = loaded;
    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount=sales;
    newAgreementCount=newAgreement;
    extraAgreementCount=extraAgreement;
    returnAgreementCount=returnAgreement;
    cancelAgreementCount=cancelAgreement;
    lostAgreementCount=lostAgreement;
    totalEmptybottleCount=emptybottle;

    print("Total Loaded: $totalLoadedCount");
    print("Total Empty: $totalEmptyCount");
    print("Total Damaged: $damagedCount");
    print("Total shortage: $shortageCount");
    print("Total add: $excessCount");
    print("Total sales: $totalSalesCount");


    isLoadingDailyClosingRoute = false;
    notifyListeners();
  }


  List<ProductSummaryForSM> dailyProductSummaryList = [];
  Future<void> fetchDailyFinalProductsDetailsStoreManager({required String routeNumber,}) async {
    dailyProductSummaryList.clear(); // Clear previous data

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    final snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in snapshot.docs) {
      final data = doc.data();

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName = item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType = item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint("Invalid or zero quantity: $quantityStr for product $productName");
          }

          if (transferType == 'LOADED') {
            productLoadedCountMap[productName] =
                (productLoadedCountMap[productName] ?? 0) + quantity;
          } else if (transferType == 'UNLOADED') {
            productUnloadedCountMap[productName] =
                (productUnloadedCountMap[productName] ?? 0) + quantity;
          }
        }
      }
    }

    final allProductNames = {
      ...productLoadedCountMap.keys,
      ...productUnloadedCountMap.keys,
    };

    for (var name in allProductNames) {
      final loaded = productLoadedCountMap[name] ?? 0;
      final unloaded = productUnloadedCountMap[name] ?? 0;
      dailyProductSummaryList.add(
        ProductSummaryForSM(name: name, loaded: loaded, unloaded: unloaded),
      );
    }

    notifyListeners();
  }


/// executive..
  Future<void>  fetchDailyFinalClosingCountsExecutive({required String executive,required String routeNumber,}) async {
    isLoadingDailyClosingRoute = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? staffRegionId = prefs.getString('staffRegionId');
    print("Starting for  region: $staffRegionId");
    print("Starting for  executiev: $executive");
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    int loaded = 0;
    int empty = 0;
    int emptybottle = 0;
    int damaged = 0;
    int shortage = 0;
    int excess = 0;
    int sales = 0;
    int newAgreement = 0;
    int extraAgreement = 0;
    int returnAgreement = 0;
    int cancelAgreement = 0;
    int lostAgreement = 0;

    final directLoadedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executive)
        .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in directLoadedSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      loaded += filled;
    }

    /// for driver to driver and executive ....

    final transferToLoadedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executive)
        .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in transferToLoadedSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      loaded += filled;
    }


    final damageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ADDED_BY', isEqualTo: executive)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      damaged += filled;
    }
    final shortageOrExcessSnapshot = await FirebaseFirestore.instance
        .collection('SHORTAGE_OR_EXCESS')
        .where('ADDED_BY', isEqualTo: executive)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      final status = data['TYPE']?.toString() ?? '';

      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final quantity = int.tryParse(product['quantity'].toString()) ?? 0;
          otherProductsCount += quantity;
        }
      }

      final totalCount = filled + otherProductsCount;

      if (status == 'Shortage') {
        shortage += totalCount;
      }

      if (status == 'Excess') {
        excess += totalCount;
      }
    }



    final stockDocs = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('TYPE', isEqualTo: "Sales Executive")
        .where('TYPE_ID', isEqualTo: executive)
        .get();

    balance = 0;

    for (var doc in stockDocs.docs) {
      final data = doc.data();
      final filled = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      balance += filled;

      final emptyBottles = int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      emptybottle += emptyBottles;
    }


    final salesSnapshot = await FirebaseFirestore.instance
        .collection('BILLS')
        .where('ADDED_BY_ID', isEqualTo: executive)
        .where('STATUS', isEqualTo: 'COMPLETED')
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles = int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      sales += bottles;
    }

    // final agreementSnapshot = await FirebaseFirestore.instance
    //     .collection('SERVICE_AGREEMENTS')
    //     .where('ROUTE_NUMBER', isEqualTo: routeNumber)
    //     .where('REGION_ID', isEqualTo: operatorRegionId)
    //     .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
    //     .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
    //     .get();
    //
    // for (var doc in agreementSnapshot.docs) {
    //   final data = doc.data();
    //   final bottleCount = int.tryParse(data['DSR_BOTTLES'].toString()) ?? 0;
    //   final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';
    //
    //   if (type == 'NEW') newAgreement += bottleCount;
    //   if (type == 'EXTRA') extraAgreement += bottleCount;
    //   if (type == 'RETURN') returnAgreement += bottleCount;
    //   if (type == 'CANCEL') cancelAgreement += bottleCount;
    //   if (type == 'LOST') lostAgreement += bottleCount;
    // }





    // Now assign to class variables used in the UI
    totalLoadedCount = loaded;
    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount=sales;
    newAgreementCount=newAgreement;
    extraAgreementCount=extraAgreement;
    returnAgreementCount=returnAgreement;
    cancelAgreementCount=cancelAgreement;
    lostAgreementCount=lostAgreement;
    totalEmptybottleCount=emptybottle;

    print("Total Loaded: $totalLoadedCount");
    print("Total Empty: $totalEmptyCount");
    print("Total Damaged: $damagedCount");
    print("Total shortage: $shortageCount");
    print("Total add: $excessCount");
    print("Total sales: $totalSalesCount");

    isLoadingDailyClosingRoute = false;
    notifyListeners();
  }

  Future<void> fetchDailyFinalProductsDetailsExecutive({required String executive,}) async {
    dailyProductSummaryList.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? staffRegionId = prefs.getString('staffRegionId');
    print("Starting for  region: $staffRegionId");
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    final snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executive)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in snapshot.docs) {
      final data = doc.data();

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName = item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType = item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint("Invalid or zero quantity: $quantityStr for product $productName");
          }

          if (transferType == 'LOADED') {
            productLoadedCountMap[productName] =
                (productLoadedCountMap[productName] ?? 0) + quantity;
          } else if (transferType == 'UNLOADED') {
            productUnloadedCountMap[productName] =
                (productUnloadedCountMap[productName] ?? 0) + quantity;
          }
        }
      }
    }

    final allProductNames = {
      ...productLoadedCountMap.keys,
      ...productUnloadedCountMap.keys,
    };

    for (var name in allProductNames) {
      final loaded = productLoadedCountMap[name] ?? 0;
      final unloaded = productUnloadedCountMap[name] ?? 0;
      dailyProductSummaryList.add(
        ProductSummaryForSM(name: name, loaded: loaded, unloaded: unloaded),
      );
    }

    notifyListeners();
  }




}

