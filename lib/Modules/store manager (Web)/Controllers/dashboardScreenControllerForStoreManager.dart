import 'package:flutter/material.dart';

class DashboardScreenProviderForStoreManager with ChangeNotifier {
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
  bool? showHeadCashierTotalReceivedScreen;
  bool isExecutive = false;
  bool isExecutiveClosing = false;
  bool routeVisible = false;
  bool isExecutivePassCoppyy = false;
  void showRouteBottleStoreWebScreen({bool executive = false}) {
    showRouteBottleStoreWeb = true;
    isExecutive = executive;
    notifyListeners();
  }

  void showDailyClosingPage({bool executive = false}) {
    showDailyClosing = true;
    isExecutiveClosing = executive;
    notifyListeners();
  }
   void showDailyClosingPageForRoute({bool executive = false}) {
    showDailyClosingForRoute = true;
    isExecutiveClosing = executive;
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
}
