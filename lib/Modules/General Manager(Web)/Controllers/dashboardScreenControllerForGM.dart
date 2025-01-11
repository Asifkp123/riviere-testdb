import 'package:ant_design_flutter/ant_design_flutter.dart';

class DashboardScreenControllerForGM extends ChangeNotifier{
  bool? showPhoneOrder;
  bool? showServiceAgreement;
  bool? showMissingAdjustment;
  bool? showTotalRaisedTickets;
  bool? showNewCustomer;
  bool? showProductWiseSalesReport;
  bool? showTotalSalesAmountDetailScreen;
  bool? showTotalReceivedDetailScreen;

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
  bool? showSalesByCash;
  bool? showPenaltyDetailScreen;
  bool? showSalesByOfflineCouponDetailScreen;
  bool? showSalesByOnlineCouponDetailScreen;
  bool? showCompanyAdjustmentDetailScreen;
  bool? showSalesByCreditDetailScreen;
  bool? showCorporateCustomersDetailScreen;
  bool? showMaintenanceChargeDetailScreen;
  bool? showCouponBookSaleDetailScreen;
  bool? showCorporateCustomer2DetailScreen;
  bool? showPaymentHistoryScreen;
  bool? showHeadCashierInfoScreen;
  bool? showHeadCashierTotalSalesScreen;
  bool? showHeadCashierTotalReceivedScreen;
  bool? showSalesExecutiveActive;
  bool? showSalesExecutiveVacation;
  bool? showSalesExecutiveLeave;
  bool? showSalesmanActive;
  bool? showSalesmanVacation;
  bool? showSalesmanLeave;
  bool? showDriverActive;
  bool? showDriverVacation;
  bool? showDriverLeave;

  void showPhoneOrderScreen() {
    showPhoneOrder = true;
    notifyListeners();
  }
  void showTotalRaisedTicketsScreen() {
    showTotalRaisedTickets = true;
    notifyListeners();
  }


  void showMissingAdjustmentScreen() {
    showMissingAdjustment = true;
    notifyListeners();
  }

  void showServiceAgreementScreen() {
    showServiceAgreement = true;
    notifyListeners();
  }

  void showNewCustomerScreen() {
    showNewCustomer = true;
    notifyListeners();
  }

  void showProductWiseSalesReportScreen() {
    showProductWiseSalesReport = true;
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

  void backToPreviousScreen() {
    showDriverActive = false;
    showDriverVacation = false;
    showDriverLeave = false;
    showNewCustomer = false;
    showSalesExecutiveLeave = false;
    showSalesExecutiveVacation = false;
    showSalesExecutiveActive = false;
    showSalesmanLeave = false;
    showSalesmanVacation = false;
    showSalesmanActive = false;
    showMissingAdjustment = false;
    showServiceAgreement = false;
    showProductWiseSalesReport = false;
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
    showPenaltyDetailScreen = false;
    showPaymentHistoryScreen = false;
    showCorporateCustomer2DetailScreen = false;

    notifyListeners();
  }
  bool? showBuildSettings;
  bool? showProductSalesReport;


  void showBuildSettingsScreen() {
    showBuildSettings = true;
    notifyListeners();
  }
  void showProductSalesReportScreen() {
    showProductSalesReport = true;
    notifyListeners();
  }

  void backToRoutScreen() {
    showServiceAgreement = false;
    showMissingAdjustment = false;
    showProductSalesReport = false;
    showBuildSettings = false;
    notifyListeners();
  }
  String _currentServiceTab = 'New';
  String get currentServiceTab => _currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }




}