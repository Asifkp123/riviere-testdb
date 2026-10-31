import 'package:flutter/material.dart';

class DashboardScreenProviderForGM with ChangeNotifier {
  String _currentServiceTab = 'New';
  String get currentServiceTab => _currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }

  final List<String> jobRoles = ['Job Role 1', 'Job Role 2', 'Job Role 3'];
  String _selectedJobRole = 'Job Role 1';
  late TabController _tabController;

  String get selectedJobRole => _selectedJobRole;

  TabController get tabController => _tabController;

  void initTabController(TickerProvider vsync) {
    _tabController = TabController(length: 2, vsync: vsync);
    notifyListeners();
  }

  String _selectedTab = 'All';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  void disposeTabController() {
    _tabController.dispose();
    notifyListeners();
  }

  void selectJobRole(String jobRole) {
    _selectedJobRole = jobRole;
    notifyListeners();
  }

//
  int _selectedIndex = 0;

  bool _isHomeToggleExpanded = true;

  bool get isHomeToggleExpanded => _isHomeToggleExpanded;

  void homeToggleExpansion() {
    _isHomeToggleExpanded = !_isHomeToggleExpanded;
    notifyListeners();
  }

  bool _isSalesToggleExpanded = false;

  bool get isSalesToggleExpanded => _isSalesToggleExpanded;

  void salesToggleExpansion() {
    _isSalesToggleExpanded = !_isSalesToggleExpanded;
    notifyListeners();
  }

  bool _isCRMToggleExpanded = false;

  bool get isCRMToggleExpanded => _isCRMToggleExpanded;

  void crmToggleExpansion() {
    _isCRMToggleExpanded = !_isCRMToggleExpanded;
    notifyListeners();
  }

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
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
  bool? showCorporateCustomer2DetailScreen;
  bool? showPaymentHistoryScreen;
  bool? showHeadCashierInfoScreen;
  bool? showHeadCashierTotalSalesScreen;
  bool? showHeadCashierTotalReceivedScreen;
  bool? showProductWiseSalesReport;
  bool? showNewCustomer;
  bool? showServiceAgreement;
  bool? showMissingAdjustment;
  bool? showTotalRaisedTickets;
  bool? showNewEnquiries;

  bool? showPhoneOrder;
  bool? showSalesExecutiveActive;
  bool? showSalesExecutiveVacation;
  bool? showSalesExecutiveLeave;
  bool? showSalesmanActive;
  bool? showSalesmanVacation;
  bool? showSalesmanLeave;
  bool? showDriverActive;
  bool? showDriverVacation;
  bool? showDriverLeave;
  bool? showReportScreen;
  bool? showRouteDetail;
  bool? showTotalRaisedTicketsCRM;
  bool? showRouteDetailForSales;
  bool? showRouteWiseStorageStatus;
  void showRouteWiseStorageStatusScreen() {
    showRouteWiseStorageStatus = true;
    notifyListeners();
  }

  void showTotalRaisedTicketsScreenCRM() {
    showTotalRaisedTicketsCRM = true;
    notifyListeners();
  }

  bool? showPhoneOrderCMR;

  void showPhoneOrderScreenCMR() {
    showPhoneOrderCMR = true;
    notifyListeners();
  }

  bool? showLocationShifted;

  void showLocationShiftedScreen() {
    showLocationShifted = true;
    notifyListeners();
  }

  bool? showPendingTask;

  void showPendingTaskScreen() {
    showPendingTask = true;
    notifyListeners();
  }

  bool? showNewCustomerCMR;

  void showNewCustomerCMRScreen() {
    showNewCustomerCMR = true;
    notifyListeners();
  }

  bool? showOtherCall;

  void showOtherCallScreen() {
    showOtherCall = true;
    notifyListeners();
  }

  bool? showCustomerOnvacation;

  void showCustomerOnvacationScreen() {
    showCustomerOnvacation = true;
    notifyListeners();
  }

  bool? showExistingCustomer;

  void showExistingCustomerScreen() {
    showExistingCustomer = true;
    notifyListeners();
  }

  bool? showSplitAccount;

  void showSplitAccountScreen() {
    showSplitAccount = true;
    notifyListeners();
  }

  bool? showAgentScreen;

  void showAgentDetailsScreen() {
    showAgentScreen = true;
    notifyListeners();
  }

  void showRouteDetailScreenForSales() {
    showRouteDetailForSales = true;
    notifyListeners();
  }

  void showRouteDetailScreen() {
    showRouteDetail = true;
    notifyListeners();
  }

  void showDriverLeaveDetailScreen() {
    showDriverLeave = true;
    notifyListeners();
  }

  void showDriverVacationDetailScreen() {
    showDriverVacation = true;
    notifyListeners();
  }

  void showDriverActiveDetailScreen() {
    showDriverActive = true;
    notifyListeners();
  }

  void showSalesmanLeaveDetailScreen() {
    showSalesmanLeave = true;
    notifyListeners();
  }

  void showSalesmanVacationDetailScreen() {
    showSalesmanVacation = true;
    notifyListeners();
  }

  void showSalesmanActiveDetailScreen() {
    showSalesmanActive = true;
    notifyListeners();
  }

  void showSalesExecutiveLeaveDetailScreen() {
    showSalesExecutiveLeave = true;
    notifyListeners();
  }

  void showSalesExecutiveVacationDetailScreen() {
    showSalesExecutiveVacation = true;
    notifyListeners();
  }

  void showSalesExecutiveActiveDetailScreen() {
    showSalesExecutiveActive = true;
    notifyListeners();
  }

  void showPhoneOrderScreen() {
    showPhoneOrder = true;
    notifyListeners();
  }

  void showTotalRaisedTicketsScreen() {
    showTotalRaisedTickets = true;
    notifyListeners();
  }

  void showNewCustomerScreen() {
    showNewCustomer = true;
    notifyListeners();
  }

  void backNewCustomer() {
    showNewCustomer = false;
    notifyListeners();
  }

  void showServiceAgreementScreen() {
    showServiceAgreement = true;
    notifyListeners();
  }

  void backServiceAgreement() {
    showServiceAgreement = false;
    notifyListeners();
  }

  void showMissingAdjustmentScreen() {
    showMissingAdjustment = true;
    notifyListeners();
  }

  void backMissingAdjustment() {
    showMissingAdjustment = false;
    notifyListeners();
  }

  void showNewEnquiriesScreen() {
    showNewEnquiries = true;
    notifyListeners();
  }

  void backEnquiries() {
    showNewEnquiries = false;
    notifyListeners();
  }

  void showProductWiseSalesReportScreen() {
    showProductWiseSalesReport = true;
    notifyListeners();
  }

  void backProductWiseSalesReport() {
    showProductWiseSalesReport = false;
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

  void showHeadCashierInfo() {
    showHeadCashierInfoScreen = true;
    notifyListeners();
  }

  void showPaymentHistory() {
    showPaymentHistoryScreen = true;
    notifyListeners();
  }

  void showCorporateCustomer2Screen() {
    showCorporateCustomer2DetailScreen = true;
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
    showCompanyAdjustmentDetailScreenHC = true;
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

  void showServiceReportScreen() {
    showReportScreen = true;
    notifyListeners();
  }

  void showTotalReceivedScreen() {
    showTotalReceivedDetailScreen = true;
    notifyListeners();
  }

  bool? showAddSalesManScreen;
  bool? showAddSalesExecutiveScreen;
  bool? showAddDriverScreen;
  bool? showBuildSettingsScreen;
  void showBuildSettingsDetailsScreen() {
    showBuildSettingsScreen = true;
    notifyListeners();
  }

  void showAddSalesManDetailScreen() {
    showAddSalesManScreen = true;
    notifyListeners();
  }

  void showAddSalesExecutiveDetailScreen() {
    showAddSalesExecutiveScreen = true;
    notifyListeners();
  }

  void showAddDriverDetailScreen() {
    showAddDriverScreen = true;
    notifyListeners();
  }

  void backRoutDetailForSalesScreen() {
    showAddDriverScreen = false;
    showAddSalesExecutiveScreen = false;
    showAddSalesManScreen = false;
    showBuildSettingsScreen = false;
    notifyListeners();
  }

  void backToPreviousCustomerScreen() {
    showPaymentHistoryScreen = false;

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
    showRouteWiseStorageStatus = false;
    showRouteDetailForSales = false;
    showPhoneOrder = false;
    showTotalRaisedTickets = false;
    showTotalRaisedTicketsCRM = false;
    showPhoneOrderCMR = false;
    showLocationShifted = false;
    showPendingTask = false;
    showNewCustomerCMR = false;
    showOtherCall = false;
    showCustomerOnvacation = false;
    showExistingCustomer = false;
    showAgentScreen = false;
    showSplitAccount = false;
    showReportScreen = false;
    showRouteDetail = false;

    showDriverActive = false;
    showDriverVacation = false;
    showDriverLeave = false;
    showNewCustomer = false;
    showNewEnquiries = false;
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

  void showAddBuildSettingsScreen() {
    showBuildSettings = true;
    notifyListeners();
  }

  void showProductSalesReportScreen() {
    showProductSalesReport = true;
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
}

class SideBarProviderForGM with ChangeNotifier {
  bool _isAccountsToggleExpanded = false;

  bool get isAccountsToggleExpanded => _isAccountsToggleExpanded;

  void accountsToggleExpansion() {
    _isAccountsToggleExpanded = !_isAccountsToggleExpanded;
    notifyListeners();
  }

  bool _isStoreToggleExpanded = false;

  bool get isStoreToggleExpanded => _isStoreToggleExpanded;

  void storeToggleExpansion() {
    _isStoreToggleExpanded = !_isStoreToggleExpanded;
    notifyListeners();
  }

  bool _isAddRigionToggleExpanded = false;

  bool get isAddRigionToggleExpanded => _isAddRigionToggleExpanded;

  void addRigionToggleExpansion() {
    _isAddRigionToggleExpanded = !_isAddRigionToggleExpanded;
    notifyListeners();
  }
}
