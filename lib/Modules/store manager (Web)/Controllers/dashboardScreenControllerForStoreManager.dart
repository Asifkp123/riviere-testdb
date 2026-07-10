import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Store Operator/modals/class.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../../Salesman/controllers/salesManProvider.dart';
import '../modal/modalClass.dart';

class DashboardScreenProviderForStoreManager with ChangeNotifier {
  DashboardScreenProviderForStoreManager() {
    // fetchTransferData();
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
  bool? showTransferPreviewForWareHouse;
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
  String? selectedDriverName;
  String? routeNo;
  String? executiveId;
  String? driverId;
  String? routeId;
  void showRouteBottleStoreWebScreen(
      {bool executive = false,
      String? executiveName,
      String? routeNumber,
      String? exeId,
      String? passRouteId,
        String? selectedDriverId,
      String? driverName}) {
    showRouteBottleStoreWeb = true;
    isExecutive = executive;
    if (executiveName != null) {
      selectedExecutiveName = executiveName;
      print(
          "Debug: showRouteBottleStoreWebScreen set selectedExecutiveName = $executiveName");
      print("Debug: set selectedExecutiveId = $exeId");
    }
    routeNo = routeNumber;
    driverId = selectedDriverId;
    selectedDriverName = driverName;
    routeId = passRouteId;
    print("Debug: set routeNo = $routeNumber");
    print("Debug: set routeNoId = $passRouteId");
    executiveId = exeId;
    notifyListeners();
  }

  String? regionId;

  String? executiveName;
  String? executiveIdForClosing;
  void showDailyClosingPage(
      {bool executive = false,
      String? regionId,
      String? route,
      String? executiveName,
      String? executiveId,
      String? passRouteId}) {
    showDailyClosing = true;
    isExecutiveClosing = executive;
    this.regionId = regionId;
    this.route = regionId;
    routeId = passRouteId;
    this.selectedExecutiveName = executiveName;
    this.executiveIdForClosing = executiveId;
    notifyListeners();
  }

  void showDailyClosingPageSecond(
      {bool executive = false,
      String? regionId,
      String? route,
      String? executiveName}) {
    showDailyClosingSecond = true;
    isExecutiveClosing = executive;
    this.regionId = regionId;
    this.route = regionId;
    this.selectedExecutiveName = executiveName;
    notifyListeners();
  }

  // void showTransferStatusScreenForRoute({bool executive = false}) {
  //   showTransferStatusForRoute = true;
  //   routeVisible = executive;
  //   notifyListeners();
  // }
  String? currentRouteNumber;
  String? currentExecutiveName;
  String? currentRouteId;
  void showTransferStatusScreenForRoute({
    bool executive = false,
    String? routeNumber,
    String? executiveName,
    String? routeId,
  }) {
    showTransferStatusForRoute = true;
    routeVisible = true;

    this.currentRouteNumber = routeNumber;
    this.currentExecutiveName = executiveName;
    this.currentRouteId = routeId;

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

  void showTransferPreviewWareHouseScreen() {
    showTransferPreviewForWareHouse = true;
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

  void backToTransferWareHouseStatusScreen() {
    showTransferPreviewForWareHouse = false;
    notifyListeners();
  }

  void backToWareHouseScreen() {
    showTransferPreviewForWareHouse = false;
    showInventoryTransfer = false;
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
    showTransferPreviewForWareHouse = false;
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
    // fetchTransferData();
  }

// Fetch all data without filtering
 Future<void> fetchTransferData() async {
  try {
    _isLoading = true;
    notifyListeners();

    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // ⚡ Use buffer list instead of modifying original list repeatedly
    List<List<String>> rowsBuffer = [];

    QuerySnapshot querySnapshot =
        await firestore.collection('STOCK_TRANSFER').get();

    if (querySnapshot.docs.isNotEmpty) {
      int slNo = 1;

      // ⚡ Create DateFormat once (very expensive operation otherwise)
      final dateFormatter = DateFormat('dd/MM/yyyy');
      final timeFormatter = DateFormat('h:mm a');

      for (final doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        String date = '';
        String time = '';
        if (data['ADDED_DATE'] != null) {

          DateTime? dateTime;
          if (data['ADDED_DATE'] is String) {
            dateTime = DateTime.tryParse(data['ADDED_DATE']);
          } else if (data['ADDED_DATE'] is Timestamp) {
            dateTime = (data['ADDED_DATE'] as Timestamp).toDate();
          }

          if (dateTime != null) {
            date = dateFormatter.format(dateTime);
            time = timeFormatter.format(dateTime);
          }
        }

        String routeInfo = '';
        String transferTo = data['TRANSFER_TO'] ?? '';

        if (transferTo == 'Route') {
          final routeNumber = data['ROUTE_NUMBER'];
          if (routeNumber is String) {
            routeInfo = routeNumber;
          } else if (routeNumber is List) {
            routeInfo = routeNumber.join(', ');
          }
        } else if (transferTo == 'Sales Executive') {
          routeInfo = data['SALES_EXECUTIVE_NAME'] ?? '';
        } else {
          routeInfo = '-';
        }

        String transferType = data['TRANSFER_TYPE'] ?? '';

        String loaded5Gal = '0';
        String unloaded5Gal = '0';

        if (transferType == 'LOADED') {
          loaded5Gal =
              (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
        } else if (transferType == 'UNLOADED') {
          unloaded5Gal =
              (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
        }

        rowsBuffer.add([
          slNo.toString(),
          date,
          time,
          routeInfo,
          loaded5Gal,
          unloaded5Gal
        ]);
        slNo++;

        if (data['OTHER_PRODUCTS'] is List) {
          final List otherProducts = data['OTHER_PRODUCTS'];

          for (final product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String quantity = (product['quantity'] ?? 0).toString();
              String productTransferType =
                  product['transferType'] ?? '';

              String loadedValue = '0';
              String unloadedValue = '0';

              if (productTransferType == 'LOADED') {
                loadedValue = quantity;
              } else if (productTransferType == 'UNLOADED') {
                unloadedValue = quantity;
              }

              rowsBuffer.add([
                slNo.toString(),
                date,
                time,
                routeInfo,
                loadedValue,
                unloadedValue
              ]);

              slNo++;
            }
          }
        }

        rowsBuffer.add(['', '', '', '', '', '']);
        slNo++;
      }
    }

    // ⚡ Assign once instead of many add() calls
    tableRows
      ..clear()
      ..addAll(rowsBuffer);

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
  int newCustomerCount = 0;
  int newPetBottleCustomerCount = 0;
  int balance = 0;
  bool isLoadingDailyClosingRoute = false;
  int totalDepositCount = 0;
  int depositBottles = 0;
  int depositBottlesCount = 0;
  int cancelFocBottle = 0;
  int customerDamage = 0;
  Future<void> fetchDailyFinalClosingCountsStoreManager({
    required String routeNumber,
  }) async {
    isLoadingDailyClosingRoute = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? StoreManagerRegionId = prefs.getString('staffRegionId');
    print(
        "Starting update for route: $routeNumber, region: $StoreManagerRegionId");
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final String startOfDayStr =
        "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
    final String endOfDayStr =
        "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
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
    int? customerCount = 0;
    int? petBottleCustomerCount = 0;
    totalDepositCount = 0;
    depositBottles = 0;
    cancelFocBottle = 0;
    customerDamage = 0;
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
    final customerDamageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ROUTE_NUMBER', arrayContains: routeNumber)
        .where("ADDED_BY_TYPE", isEqualTo: "Driver")
        .where("FROM", isEqualTo: "SALESMAN_REPLACE")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
        .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
        .get();
    customerDamage =
        customerDamageSnapshot.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ??
            0;

    final damageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ROUTE_NUMBER', arrayContains: routeNumber)
        .where("ADDED_BY_TYPE", isEqualTo: "Driver")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    final customerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    customerCount = customerSnapshot.count;

    final totalCustomerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where('ADDED_DATE',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    final petBottleCustomerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where("PET_BOTTLE_CUSTOMER", isEqualTo: "YES")
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    petBottleCustomerCount = petBottleCustomerSnapshot.count;
    final totalCustomerCount = totalCustomerSnapshot.count ?? 0;
    customerCount = totalCustomerCount - petBottleCustomerCount!;

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      if (data['FROM']?.toString() != "SALESMAN_REPLACE") {
        final filled =
            int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        final emptyVal =
            int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        damaged += filled + emptyVal;
      }
    }
    final shortageOrExcessSnapshot = await FirebaseFirestore.instance
        .collection('SHORTAGE_OR_EXCESS')
        .where('ROUTE_NUMBER', arrayContains: routeNumber)
        .where("ADDED_BY_TYPE", isEqualTo: "Driver")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final filled = 0;
      final status = data['TYPE']?.toString() ?? '';

      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final category = product['productCategory']?.toString() ?? '';
          if (category == "Five Gallon Bottle") {
            final quantity = (product['quantity'] is num)
                ? (product['quantity'] as num).toInt()
                : int.tryParse(product['quantity'].toString()) ?? 0;
            otherProductsCount += quantity;
          }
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
      final filled =
          int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      balance += filled;

      final emptyBottles =
          int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'].toString()) ?? 0;
      emptybottle += emptyBottles;
    }

    final salesSnapshot = await FirebaseFirestore.instance
        .collection('BILLS')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('STATUS', isEqualTo: 'COMPLETED')
        .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles = int.tryParse(data['DSR_BOTTLES'].toString()) ?? 0;
      sales += bottles;
      final cancelFoc =
          int.tryParse(data['CANCEL_FOC_BOTTLES']?.toString() ?? '0') ?? 0;
      cancelFocBottle += cancelFoc;
    }

    final agreementSnapshot = await FirebaseFirestore.instance
        .collection('SERVICE_AGREEMENTS')
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_ADMIN_TYPE', whereIn: ["DRIVER", "SALESMAN"])
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    for (var doc in agreementSnapshot.docs) {
      final data = doc.data();
      final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';
      final fiveGallonBottle =
          data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
      final totalCount = (fiveGallonBottle?['TOTAL_COUNT'] is num)
          ? (fiveGallonBottle!['TOTAL_COUNT'] as num).toInt()
          : 0;
      final totalCountForNewAndExtra = (fiveGallonBottle?['FACILITY'] is num)
          ? (fiveGallonBottle!['FACILITY'] as num).toInt()
          : 0;

      final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
          ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
          : 0;

      if (type == 'EXTRA') {
        depositBottles += depositCount;
        extraAgreement += totalCountForNewAndExtra;
      } else if (type == 'NEW') {
        newAgreement += totalCountForNewAndExtra;
        depositBottles += depositCount;
      } else if (type == 'RETURN') {
        final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
            ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
            : 0;

        totalDepositCount += depositCount;
        returnAgreement += totalCount;
      } else if (type == 'CANCEL') {
        cancelAgreement += totalCount;
      } else if (type == 'LOST') {
        lostAgreement += totalCount;
      }
    }

    totalLoadedCount = loaded;
    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount = sales;
    newAgreementCount = newAgreement;
    depositBottlesCount = depositBottles;
    extraAgreementCount = extraAgreement;
    returnAgreementCount = returnAgreement;
    cancelAgreementCount = cancelAgreement;
    lostAgreementCount = lostAgreement;
    totalEmptybottleCount = emptybottle;
    newCustomerCount = customerCount!;
    newPetBottleCustomerCount = petBottleCustomerCount!;
    this.totalDepositCount = totalDepositCount;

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
  Future<void> fetchDailyFinalProductsDetailsStoreManager({
    required String routeNumber,
  }) async {
    dailyProductSummaryList.clear();

    final now = DateTime.now();
    final String startOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

    final String endOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? StoreManagerRegionId = prefs.getString('staffRegionId');
    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    final snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('REGION_ID', isEqualTo: StoreManagerRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
        .get();

    for (var doc in snapshot.docs) {
      final data = doc.data();

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName =
              item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType =
              item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint(
                "Invalid or zero quantity: $quantityStr for product $productName");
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

  /// for new table ..........

  List<StockTransferClassForReport> allTransferDocuments = [];
  List<StockTransferClassForReport> loadedTransfers = [];
  List<StockTransferClassForReport> unloadedTransfers = [];

  Future<void> fetchAllStockTransferData({required String routeNumber,}) async {
    try {
      allTransferDocuments.clear();
      loadedTransfers.clear();
      unloadedTransfers.clear();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('staffRegionId');
 print(routeId);
      print("sssssssssssssssssdddddddddddd");

      final now = DateTime.now();
      final String startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .get();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final model = StockTransferClassForReport.fromMap(data);

        allTransferDocuments.add(model);

        final type = model.transferType?.toUpperCase() ?? '';

        if (type == 'LOADED') {
          loadedTransfers.add(model);
        } else if (type == 'UNLOADED') {
          unloadedTransfers.add(model);
        }
      }
      final extraUnloadedSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ROUTE_NUMBER', arrayContains: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .get();
      for (var doc in extraUnloadedSnapshot.docs) {
        // ✅ Prevent duplicate documents
        if (allTransferDocuments.any((e) => e.id == doc.id)) continue;

        final data = doc.data() as Map<String, dynamic>;
        final model = StockTransferClassForReport.fromMap(data);

        // ❌ No transferType check
        unloadedTransfers.add(model);
        allTransferDocuments.add(model);
      }
      unloadedTransfers.sort((a, b) =>
          a.addedDate!.compareTo(b.addedDate!));

      loadedTransfers.sort((a, b) =>
          a.addedDate!.compareTo(b.addedDate!));

      allTransferDocuments.sort((a, b) =>
          a.addedDate!.compareTo(b.addedDate!));
      _calculateAllCounts();
      await fetchDailyFinalProductsDetailsStoreManager(
          routeNumber: routeNumber);
      await fetchSalesData(routeNumber: routeNumber);
      notifyListeners();
    } catch (e) {
      print("Error fetching stock transfer data: $e");
    }
  }

  void _calculateAllCounts() {
    totalLoadedCount = 0;
    totalEmptyCount = 0;
    totalEmptybottleCount = 0;
    for (var transfer in loadedTransfers) {
      totalLoadedCount += transfer.fiveGallonBottle ?? 0;
      totalEmptyCount += transfer.emptyFiveGallonBottle ?? 0;
    }
    for (var transfer in unloadedTransfers) {
      totalEmptybottleCount += transfer.unloadedEmptyFiveGallonBottle ?? 0;
    }
  }

  int getProductCountFromTransfer(StockTransferClassForReport transfer,
      String productName, String transferType) {
    if (productName.toUpperCase() == "FILLED FIVE GALLON BOTTLE" ||
        productName.toUpperCase() == "FILLED 5 GALLON") {
      if (transferType.toUpperCase() == 'LOADED') {
        return transfer.fiveGallonBottle ?? 0;
      } else if (transferType.toUpperCase() == 'UNLOADED') {
        return transfer.fiveGallonBottle ?? 0;
      }
    }
    if (productName.toUpperCase() == "EMPTY FIVE GALLON BOTTLE" ||
        productName.toUpperCase() == "EMPTY 5 GALLON") {
      if (transferType.toUpperCase() == 'LOADED') {
        return transfer.emptyFiveGallonBottle ?? 0;
      } else if (transferType.toUpperCase() == 'UNLOADED') {
        return transfer.emptyFiveGallonBottle ?? 0;
      }
    }
    if (transfer.otherProducts != null) {
      final products =
          transfer.otherProducts!['OTHER_PRODUCTS'] as List<dynamic>?;
      if (products != null) {
        for (var product in products) {
          final pName =
              product['productName']?.toString().trim().toUpperCase() ?? '';
          final pTransferType =
              product['transferType']?.toString().trim().toUpperCase() ?? '';

          if (pName == productName.toUpperCase() &&
              pTransferType == transferType.toUpperCase()) {
            return int.tryParse(product['quantity'].toString()) ?? 0;
          }
        }
      }
    }

    return 0;
  }

  int getLoadedProductCount(String productName, int documentIndex) {
    if (documentIndex >= loadedTransfers.length) return 0;
    return getProductCountFromTransfer(
        loadedTransfers[documentIndex], productName, 'LOADED');
  }

  int getUnloadedProductCount(String productName, int documentIndex) {
    if (documentIndex >= unloadedTransfers.length) return 0;
    return getProductCountFromTransfer(
        unloadedTransfers[documentIndex], productName, 'UNLOADED');
  }

  int getTotalProductCount(String productName, String transferType) {
    int total = 0;
    List<StockTransferClassForReport> transfers =
        transferType.toUpperCase() == 'LOADED'
            ? loadedTransfers
            : unloadedTransfers;

    for (var transfer in transfers) {
      total += getProductCountFromTransfer(transfer, productName, transferType);
    }

    return total;
  }

  /// fetch today sales.....

  List<Map<String, dynamic>> salesDataList = [];

  Future<void> fetchSalesData({required String routeNumber}) async {
    try {
      salesDataList.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('staffRegionId');

      final now = DateTime.now();
      final String startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final snapshot = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('BILL_TYPE', isEqualTo: 'SALE')
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
          .get();

      Map<String, int> productQuantities = {};
      Map<String, Map<String, dynamic>> productData = {};

      for (var doc in snapshot.docs) {
        final data = doc.data();
        // ---- FIVE GALLON BOTTLE ----
        final int filled = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
        final int coupon = (data["COUPON_COUNT"] ?? 0).toInt();
        final int foc = (data["FOC_BOTTLES"] ?? 0).toInt();
        final int mfoc = (data["M_FOC_BOTTLES"] ?? 0).toInt();
        final double waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
        final String taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
        final double fiveGallonVat =
        (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

        final int netFilled = filled - coupon;
        double waterLineAmount = (taxCategory == "EXCLUDING" && fiveGallonVat > 0)
            ? fiveGallonVat
            : netFilled * waterPrice;

// Total = paid + foc + mfoc all under one entry
        final int totalWaterQty = netFilled + foc + mfoc;

        if (totalWaterQty > 0 || filled > 0) {
          productData.putIfAbsent(
              "Filled Five Gallon Bottle",
              () => {
                    'totalQuantity': 0,
                    'facilityQuantity': 0,
                    'normalQuantity': 0,
                    'totalAmount': 0.0,
                  });

          // Total = paid + free
          productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
              totalWaterQty;

          // Normal = paid bottles only
          productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
              netFilled;

          // Facility = foc + mfoc (free bottles)
          productData["Filled Five Gallon Bottle"]!['facilityQuantity'] +=
              (foc + mfoc);

          // Amount = only paid bottles
          productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
              waterLineAmount;
        }

// Coupon bottles — add count + amount back into same entry
        if (data["PAYMENT_TYPE"] != null &&
            (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
          final List<dynamic> couponDetailsList =
              (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is Map<String, dynamic>) {
              final int redeemedCount =
                  (couponEntry["redeemed_count"] ?? 0) as int;
              final double couponEntryAmount =
                  (couponEntry["total_amount"] ?? 0).toDouble();

              if (redeemedCount <= 0) continue;

              productData.putIfAbsent(
                  "Filled Five Gallon Bottle",
                  () => {
                        'totalQuantity': 0,
                        'facilityQuantity': 0,
                        'normalQuantity': 0,
                        'totalAmount': 0.0,
                      });

              productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
                  couponEntryAmount;
            }
          }
        }

// // ❌ REMOVE the old duplicate FOC block below — delete this entirely:
// if (data['FOC_BOTTLES'] != null) {
//   productQuantities["Filled Five Gallon Bottle"] += focCount;  // was double counting
// // }
//         // if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
//         //   int totalCount = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
//         //   if (totalCount > 0) {
//         //     productQuantities["Filled Five Gallon Bottle"] =
//         //         (productQuantities["Filled Five Gallon Bottle"] ?? 0) + totalCount;
//         //   }
//         // }
//         if (data['FOC_BOTTLES'] != null) {
//           int focCount = (data['FOC_BOTTLES'] ?? 0).toInt();
//           if (focCount > 0) {
//             productQuantities["Filled Five Gallon Bottle"] =
//                 (productQuantities["Filled Five Gallon Bottle"] ?? 0) + focCount;
//           }
//         }
        if (data['PRODUCTS'] != null) {
          final products = data['PRODUCTS'] as Map<String, dynamic>;
          products.forEach((key, value) {
            if (value is Map<String, dynamic>) {
              String? type = value['AGREEMENT_TYPE']?.toString();
              if (type == 'NEW' || type == 'EXTRA' || type == 'NIL') {
                String productName = value['NAME']?.toString().trim() ?? key;
                int quantity = value['QUANTITY'] ?? 0;
                String plan = value['PLAN']?.toString() ?? "";
                double price = (value['PRICE'] ?? 0).toDouble();
                final int petfoc = (value["FOC_QUANTITY"] ?? 0).toInt();

                if (quantity > 0) {
                  productData.putIfAbsent(
                      productName,
                          () => {
                        'totalQuantity': 0,
                        'facilityQuantity': 0,
                        'normalQuantity': 0,
                        'totalAmount': 0.0,
                      });

                  // Total count (including FOC)
                  productData[productName]!['totalQuantity'] += (quantity + petfoc);

                  double itemTotal = 0.0;
                  final double vatAmount =
                  (value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
                  final String taxCategory =
                  (data["TAX_CATEGORY"] ?? "").toString();

                  if (plan == "Facility") {
                    // ✅ Add FOC to facility
                    productData[productName]!['facilityQuantity'] += (quantity + petfoc);
                    itemTotal = 0.0;
                  } else {
                    productData[productName]!['normalQuantity'] += quantity;
                    productData[productName]!['facilityQuantity'] += petfoc;
                    itemTotal = (taxCategory == "EXCLUDING" && vatAmount > 0)
                        ? vatAmount
                        : quantity * price;                  }

                  productData[productName]!['totalAmount'] += itemTotal;
                }
              }
            }
          });
        }

        if (data['COUPON_DATA'] != null) {
          final couponData = data['COUPON_DATA'] as Map<String, dynamic>;

          couponData.forEach((couponKey, couponValue) {
            if (couponValue is Map<String, dynamic>) {
              String name = couponValue['NAME']?.toString() ?? couponKey;
              int quantity = couponValue['QUANTITY'] ?? 0;

              final String couponId = couponValue['COUPON_ID']?.toString() ?? '';
              if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                  name.toLowerCase().contains('cooler')) {
                productQuantities["Fresh Hot & Cool Dispenser"] =
                    (productQuantities["Fresh Hot & Cool Dispenser"] ?? 0) +
                        quantity;

                print(
                    "COUPON SALE - $name: $quantity added to Fresh Hot & Cool Dispenser");
              }
            }
          });
        }
      }

      salesDataList.clear();
      productData.forEach((productName, value) {
        salesDataList.add({
          'productName': productName,
          'totalQuantity': value['totalQuantity'],
          'facilityQuantity': value['facilityQuantity'],
          'normalQuantity': value['normalQuantity'],
          'totalAmount': value['totalAmount'],
        });
      });
      // productQuantities.forEach((productName, quantity) {
      //   salesDataList.add({
      //     'productName': productName,
      //     'quantity': quantity,
      //   });
      // });
      salesDataList
          .sort((a, b) => a['productName'].compareTo(b['productName']));

      notifyListeners();
    } catch (e) {
      print("Error fetching sales data: $e");
    }
  }

  int getSalesQuantity(String productName) {
    final product = salesDataList.firstWhere(
      (item) => item['productName'] == productName,
      orElse: () => {'quantity': 0},
    );
    return product['quantity'] ?? 0;
  }

  /// executive..
  bool _isLoadingStockTransfer = false;
  bool get isLoadingStockTransfer => _isLoadingStockTransfer;
  Future<void> fetchDailyFinalClosingCountsExecutive({
    required String executive,
  }) async {
    isLoadingDailyClosingRoute = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? staffRegionId = prefs.getString('staffRegionId');
    print("Starting for  region: $staffRegionId");
    print("Starting for  executiev: $executive");
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final String startOfDayStr =
        "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
    final String endOfDayStr =
        "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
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
    int? customerCount = 0;
    int? petBottleCustomerCount = 0;
    totalDepositCount = 0;
    depositBottles = 0;
    customerDamage = 0;
    final customerDamageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ADDED_BY', isEqualTo: executive)
        .where("FROM", isEqualTo: "SALES_EXECUTIVE_REPLACE")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
        .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
        .get();
    customerDamage =
        customerDamageSnapshot.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ??
            0;
    final damageSnapshot = await FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('ADDED_BY', isEqualTo: executive)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    final customerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where("ADDED_BY_ID", isEqualTo: executive)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    customerCount = customerSnapshot.count;

    final totalCustomerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where("ADDED_BY_ID", isEqualTo: executive)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where('ADDED_DATE',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    final petBottleCustomerSnapshot = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where("ADDED_BY_ID", isEqualTo: executive)
        .where("RECENTLY_ADDED", isEqualTo: "YES")
        .where("PET_BOTTLE_CUSTOMER", isEqualTo: "YES")
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .count()
        .get();

    petBottleCustomerCount = petBottleCustomerSnapshot.count;
    final totalCustomerCount = totalCustomerSnapshot.count ?? 0;
    customerCount = totalCustomerCount - petBottleCustomerCount!;

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      if (data['FROM']?.toString() != "SALES_EXECUTIVE_REPLACE") {
        final filled =
            int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        final emptyVal =
            int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        damaged += filled + emptyVal;
      }
    }
    final shortageOrExcessSnapshot = await FirebaseFirestore.instance
        .collection('SHORTAGE_OR_EXCESS')
        .where('ADDED_BY', isEqualTo: executive)
        .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final filled = 0;
      final status = data['TYPE']?.toString() ?? '';

      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final category = product['productCategory']?.toString() ?? '';
          if (category == "Five Gallon Bottle") {
            final quantity = (product['quantity'] is num)
                ? (product['quantity'] as num).toInt()
                : int.tryParse(product['quantity'].toString()) ?? 0;
            otherProductsCount += quantity;
          }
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

    final salesSnapshot = await FirebaseFirestore.instance
        .collection('BILLS')
        .where('ADDED_BY_ID', isEqualTo: executive)
        .where('STATUS', isEqualTo: 'COMPLETED')
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles =
          int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      sales += bottles;
    }

    final agreementSnapshot = await FirebaseFirestore.instance
        .collection('SERVICE_AGREEMENTS')
        .where('ADDED_BY_ID', isEqualTo: executive)
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
        .get();

    for (var doc in agreementSnapshot.docs) {
      final data = doc.data();
      final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';
      final fiveGallonBottle =
          data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
      final totalCount = (fiveGallonBottle?['TOTAL_COUNT'] is num)
          ? (fiveGallonBottle!['TOTAL_COUNT'] as num).toInt()
          : 0;

      final totalCountForNewAndExtra = (fiveGallonBottle?['FACILITY'] is num)
          ? (fiveGallonBottle!['FACILITY'] as num).toInt()
          : 0;

      final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
          ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
          : 0;

      if (type == 'EXTRA') {
        depositBottles += depositCount;
        extraAgreement += totalCountForNewAndExtra;
      } else if (type == 'NEW') {
        newAgreement += totalCountForNewAndExtra;
        depositBottles += depositCount;
      } else if (type == 'RETURN') {
        final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
            ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
            : 0;

        totalDepositCount += depositCount;
        returnAgreement += totalCount;
      } else if (type == 'CANCEL') {
        cancelAgreement += totalCount;
      } else if (type == 'LOST') {
        lostAgreement += totalCount;
      }
    }

    // Now assign to class variables used in the UI
    totalLoadedCount = loaded;
    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount = sales;
    newAgreementCount = newAgreement;
    depositBottlesCount = depositBottles;
    extraAgreementCount = extraAgreement;
    returnAgreementCount = returnAgreement;
    cancelAgreementCount = cancelAgreement;
    lostAgreementCount = lostAgreement;
    totalEmptybottleCount = emptybottle;
    newCustomerCount = customerCount!;
    newPetBottleCustomerCount = petBottleCustomerCount!;

    print("Total Loaded: $totalLoadedCount");
    print("Total Empty: $totalEmptyCount");
    print("Total Damaged: $damagedCount");
    print("Total shortage: $shortageCount");
    print("Total add: $excessCount");
    print("Total sales: $totalSalesCount");

    isLoadingDailyClosingRoute = false;
    notifyListeners();
  }

  Future<void> fetchAllStockTransferDataExe(
      {required String executiveId}) async {
    _isLoadingStockTransfer = true;
    notifyListeners();
    try {
      allTransferDocuments.clear();
      loadedTransfers.clear();
      unloadedTransfers.clear();
      final now = DateTime.now();

      final String startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay);

      final snapshot = await query.get();

      /// 🔹 Process First Query
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final model = StockTransferClassForReport.fromMap(data);

        allTransferDocuments.add(model);

        final type = model.transferType?.toUpperCase() ?? '';

        if (type == 'LOADED') {
          loadedTransfers.add(model);
        } else if (type == 'UNLOADED') {
          unloadedTransfers.add(model);
        }
      }

      /// 🔹 2️⃣ EXTRA UNLOADED QUERY (ADDED_BY based)
      final extraUnloadedSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY', isEqualTo: executiveId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .get();

      /// 🔹 Process Extra UNLOADED
      for (var doc in extraUnloadedSnapshot.docs) {
        // ✅ Prevent duplicate documents
        if (allTransferDocuments.any((e) => e.id == doc.id)) continue;

        final data = doc.data() as Map<String, dynamic>;
        final model = StockTransferClassForReport.fromMap(data);

        // ❌ No transferType check
        unloadedTransfers.add(model);
        allTransferDocuments.add(model);
      }
      _calculateAllCounts();
      await fetchDailyFinalProductsDetails(
        executiveId: executiveId,
      );
      await fetchSalesDataExe(executiveId: executiveId);

      _isLoadingStockTransfer = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching stock transfer data executive: $e");
    }
  }

  // Future<void> fetchAllStockTransferDataExe({required String executiveId}) async {
  //   _isLoadingStockTransfer = true;
  //   notifyListeners();
  //   try {
  //     allTransferDocuments.clear();
  //     loadedTransfers.clear();
  //     unloadedTransfers.clear();
  //     final now = DateTime.now();
  //     final startOfDay = DateTime(now.year, now.month, now.day);
  //     final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
  //
  //     Query query = FirebaseFirestore.instance.collection('STOCK_TRANSFER');
  //
  //     query = query.where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId);
  //
  //     query = query
  //         .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
  //         .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
  //
  //     final snapshot = await query.get();
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final transferModel = StockTransferClassForReport.fromMap(data);
  //
  //       allTransferDocuments.add(transferModel);
  //       final transferType = transferModel.transferType?.toUpperCase() ?? '';
  //       final addedBy = transferModel.addedBy ?? '';
  //       if (transferType == 'LOADED') {
  //         loadedTransfers.add(transferModel);
  //       }  else if (transferModel.transferType?.toUpperCase() == 'UNLOADED') {
  //         unloadedTransfers.add(transferModel);
  //       }
  //     }
  //     _calculateAllCounts();
  //     await fetchDailyFinalProductsDetails(executiveId: executiveId,);
  //     await fetchSalesDataExe(executiveId: executiveId);
  //
  //     _isLoadingStockTransfer = false;
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error fetching stock transfer data executive: $e");
  //   }
  // }
  Future<void> fetchDailyFinalProductsDetails(
      {required String executiveId}) async {
    print("executiveId" + executiveId);

    dailyProductSummaryList.clear();

    final now = DateTime.now();
    final String startOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

    final String endOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    Query query = FirebaseFirestore.instance.collection('STOCK_TRANSFER');

    query = query.where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId);

    query = query
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay);
    final snapshot = await query.get();

    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName =
              item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType =
              item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint(
                "Invalid or zero quantity: $quantityStr for product $productName");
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

  Future<void> fetchSalesDataExe({required String executiveId}) async {
    try {
      print("started..........................");
      salesDataList.clear();
      final now = DateTime.now();
      final String startOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final String endOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Query query = FirebaseFirestore.instance.collection('BILLS');
      query = query.where('ADDED_BY_ID', isEqualTo: executiveId);

      query = query
          .where('BILL_TYPE', isEqualTo: 'SALE')
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr);

      final snapshot = await query.get();

      Map<String, int> productQuantities = {};

      Map<String, Map<String, dynamic>> productData = {};
      double totalFocBottles = 0.0;
      double totalMfocBottles = 0.0;
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        // ---- FIVE GALLON BOTTLE ----
        final int filled = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
        final int coupon = (data["COUPON_COUNT"] ?? 0).toInt();
        final int foc = (data["FOC_BOTTLES"] ?? 0).toInt();
        final int mfoc = (data["M_FOC_BOTTLES"] ?? 0).toInt();
        final double waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
        final String taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
        final double fiveGallonVat =
        (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

        final int netFilled = filled - coupon;
        double waterLineAmount =
        (taxCategory == "EXCLUDING" && fiveGallonVat > 0)
            ? fiveGallonVat
            : netFilled * waterPrice;

// Total = paid + foc + mfoc all under one entry
        final int totalWaterQty = netFilled + foc + mfoc;

        if (totalWaterQty > 0 || filled > 0) {
          productData.putIfAbsent(
              "Filled Five Gallon Bottle",
              () => {
                    'totalQuantity': 0,
                    'facilityQuantity': 0,
                    'normalQuantity': 0,
                    'totalAmount': 0.0,
                  });

          // Total = paid + free
          productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
              totalWaterQty;

          // Normal = paid bottles only
          productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
              netFilled;

          // Facility = foc + mfoc (free bottles)
          productData["Filled Five Gallon Bottle"]!['facilityQuantity'] +=
              (foc + mfoc);

          // Amount = only paid bottles
          productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
              waterLineAmount;
        }

// Coupon bottles — add count + amount back into same entry
        if (data["PAYMENT_TYPE"] != null &&
            (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
          final List<dynamic> couponDetailsList =
              (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is Map<String, dynamic>) {
              final int redeemedCount =
                  (couponEntry["redeemed_count"] ?? 0) as int;
              final double couponEntryAmount =
                  (couponEntry["total_amount"] ?? 0).toDouble();

              if (redeemedCount <= 0) continue;

              productData.putIfAbsent(
                  "Filled Five Gallon Bottle",
                  () => {
                        'totalQuantity': 0,
                        'facilityQuantity': 0,
                        'normalQuantity': 0,
                        'totalAmount': 0.0,
                      });

              productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
                  couponEntryAmount;
            }
          }
        }

        // if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
        //   int totalCount = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
        //   if (totalCount > 0) {
        //     productQuantities["Filled Five Gallon Bottle"] =
        //         (productQuantities["Filled Five Gallon Bottle"] ?? 0) + totalCount;
        //   }
        // }
        // if (data['FOC_BOTTLES'] != null) {
        //   int focCount = (data['FOC_BOTTLES'] ?? 0).toInt();
        //   if (focCount > 0) {
        //     productQuantities["Filled Five Gallon Bottle"] =
        //         (productQuantities["Filled Five Gallon Bottle"] ?? 0) + focCount;
        //   }
        // }

        if (data['PRODUCTS'] != null) {
          final products = data['PRODUCTS'] as Map<String, dynamic>;
          products.forEach((key, value) {
            if (value is Map<String, dynamic>) {
              String? type = value['AGREEMENT_TYPE']?.toString();

              if (type == 'NEW' || type == 'EXTRA' || type == 'NIL') {
                String productName = value['NAME']?.toString().trim() ?? key;
                int quantity = value['QUANTITY'] ?? 0;
                String plan = value['PLAN']?.toString() ?? "";
                double price = (value['PRICE'] ?? 0).toDouble();
                final int petfoc = (value["FOC_QUANTITY"] ?? 0).toInt();

                if (quantity > 0) {
                  productData.putIfAbsent(
                      productName,
                      () => {
                            'totalQuantity': 0,
                            'facilityQuantity': 0,
                            'normalQuantity': 0,
                            'totalAmount': 0.0,
                          });

                  // Total count
                  productData[productName]!['totalQuantity'] += (quantity + petfoc);
                  double itemTotal = 0.0;
                  final double vatAmount =
                  (value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
                  final String taxCategory =
                  (data["TAX_CATEGORY"] ?? "").toString();

                  if (plan == "Facility") {
                    productData[productName]!['facilityQuantity'] += (quantity + petfoc);
                    itemTotal = 0.0;
                  } else {
                    productData[productName]!['normalQuantity'] += quantity;
                    productData[productName]!['facilityQuantity'] += petfoc;

                    itemTotal = (taxCategory == "EXCLUDING" && vatAmount > 0)
                        ? vatAmount
                        : quantity * price;                       }

                  productData[productName]!['totalAmount'] += itemTotal;

                  // productQuantities[productName] =
                  //     (productQuantities[productName] ?? 0) + quantity;
                }
              }
            }
          });
        }
        if (data['COUPON_DATA'] != null) {
          final couponData = data['COUPON_DATA'] as Map<String, dynamic>;

          couponData.forEach((couponKey, couponValue) {
            if (couponValue is Map<String, dynamic>) {
              String name = couponValue['NAME']?.toString() ?? couponKey;
              int quantity = couponValue['QUANTITY'] ?? 0;

              final String couponId = couponValue['COUPON_ID']?.toString() ?? '';
              if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                  name.toLowerCase().contains('cooler')) {
                productQuantities["Fresh Hot & Cool Dispenser"] =
                    (productQuantities["Fresh Hot & Cool Dispenser"] ?? 0) +
                        quantity;

                print(
                    "COUPON SALE - $name: $quantity added to Fresh Hot & Cool Dispenser");
              }
            }
          });
        }
      }

      salesDataList.clear();

      productData.forEach((productName, value) {
        salesDataList.add({
          'productName': productName,
          'totalQuantity': value['totalQuantity'],
          'facilityQuantity': value['facilityQuantity'],
          'normalQuantity': value['normalQuantity'],
          'totalAmount': value['totalAmount'],
        });
      });

      // productQuantities.forEach((productName, quantity) {
      //   salesDataList.add({
      //     'productName': productName,
      //     'quantity': quantity,
      //   });
      // });
      salesDataList
          .sort((a, b) => a['productName'].compareTo(b['productName']));

      notifyListeners();
    } catch (e) {
      print("Error fetching sales data: $e");
    }
  }

  /// check store stock .............

  Future<List<Map<String, dynamic>>> checkRouteStockWithDetails(
    String id, {
    required bool isExecutive,
  }) async {
    List<Map<String, dynamic>> productsWithStock = [];

    try {
      Query query = FirebaseFirestore.instance.collection('STOCKS');
      if (isExecutive) {
        query = query.where('TYPE_ID', isEqualTo: id);
      } else {
        query = query.where('TYPE_ID', isEqualTo: id);
      }

      QuerySnapshot stocksSnapshot = await query.limit(1).get();

      if (stocksSnapshot.docs.isEmpty) {
        return productsWithStock;
      }

      DocumentSnapshot stockDoc = stocksSnapshot.docs.first;

      QuerySnapshot products =
          await stockDoc.reference.collection('PRODUCTS').get();

      for (var product in products.docs) {
        final productData = product.data() as Map<String, dynamic>;

        print("🛒 Product Data: $productData");

        // if COUPON_ID exists
        if (productData.containsKey('COUPON_ID') &&
            productData['COUPON_ID'] != null &&
            productData['COUPON_ID'].toString().trim().isNotEmpty) {
          print("🚫 Skipping product because COUPON_ID exists");
          continue;
        }

        int stock = product.get('STOCK') ?? 0;
        if (stock > 0) {
          productsWithStock.add({
            'name': product.get('NAME') ?? 'Unknown Product',
            'available': stock,
          });
        }
      }

      return productsWithStock;
    } catch (e) {
      print("Error in checkRouteStockWithDetails: $e");
      return productsWithStock;
    }
  }

  void resetState() {
    _selectedIndex = 0;
    _selectedCity = 'All';
    _selectedDate = DateTime.now();
    showRouteBottleStoreWeb = false;
    showDailyClosing = false;
    showDailyClosingForRoute = false;
    showDailyClosingSecond = false;
    showTransferStatus = false;
    showTransferStatusForRoute = false;
    showTransferStatusCopyyyyy = false;
    showTransferPreview = false;
    showTransferPreviewForWareHouse = false;
    showTransferPreviewForRoute = false;
    showPendingTransferStatus = false;
    showApprovedTransferStatus = false;
    showMinimumOrder = false;
    showMOQ = false;
    showEditMOQ = false;
    showSalesByCardHC = false;
    showSalesByCashHC = false;
    showPenaltyDetailScreenHC = false;
    showSalesByOfflineCouponDetailScreenHC = false;
    showSalesByOnlineCouponDetailScreenHC = false;
    showCompanyAdjustmentDetailScreenHC = false;
    showSalesByCreditDetailScreenHC = false;
    showCorporateCustomersDetailScreenHC = false;
    showMaintenanceChargeDetailScreenHC = false;
    showCouponBookSaleDetailScreenHC = false;
    showCorporateCustomersDetailScreen = false;
    showCouponBookSaleDetailScreen = false;
    showTotalSalesAmountDetailScreen = false;
    showTotalReceivedDetailScreen = false;
    showCorporateCustomer2DetailScreen = false;
    showStockTransfer = false;
    showStoreOperator = false;
    showInventoryTransfer = false;
    showDeliveryOrder = false;
    showHeadCashierTotalReceivedScreen = false;
    isExecutive = false;
    isExecutiveClosing = false;
    routeVisible = false;
    isExecutivePassCoppyy = false;
    route = null;
    selectedExecutiveName = null;
    selectedDriverName = null;
    routeNo = null;
    executiveId = null;
    driverId = null;
    routeId = null;
    regionId = null;
    executiveName = null;
    executiveIdForClosing = null;
    currentRouteNumber = null;
    currentExecutiveName = null;
    currentRouteId = null;
    notifyListeners();
  }
}
