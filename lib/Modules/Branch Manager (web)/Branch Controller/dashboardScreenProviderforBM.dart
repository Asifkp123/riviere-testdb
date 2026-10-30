import 'package:flutter/material.dart';
import '../views/sales/Provider/branchManager_sales_provider.dart';

import '../../Admin(web)/models/adminModels.dart';

class DashboardScreenProviderForBM with ChangeNotifier {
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

  void toggleSection(String section) {
    // Close all sections first
    _isSalesToggleExpanded = false;
    _isHomeToggleExpanded = false;
    _isCRMToggleExpanded = false;
    _isAccountsToggleExpanded = false;
    _isStoreToggleExpanded = false;

    // Then open the selected section
    switch (section) {
      case 'sales':
        _isSalesToggleExpanded = true;
        break;
      case 'home':
        _isHomeToggleExpanded = true;
        break;
      case 'crm':
        _isCRMToggleExpanded = true;
        break;
      case 'accounts':
        _isAccountsToggleExpanded = true;
        break;
      case 'store':
        _isStoreToggleExpanded = true;
        break;
    }

    notifyListeners();
  }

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

    // Keep the parent section expanded based on the selected index
    _isSalesToggleExpanded = false;
    _isHomeToggleExpanded = false;
    _isCRMToggleExpanded = false;
    _isAccountsToggleExpanded = false;
    _isStoreToggleExpanded = false;

    // Determine which section should remain expanded
    if (index >= 0 && index <= 1) {
      // Home section (Dashboard, Reports)
      _isHomeToggleExpanded = true;
    } else if (index >= 2 && index <= 7) {
      // Sales section (Routes, Sales Executives, Salesman, Driver, Customers, New Customers)
      _isSalesToggleExpanded = true;
    } else if (index >= 8 && index <= 19) {
      // CRM section
      _isCRMToggleExpanded = true;
    } else if (index >= 20 && index <= 23) {
      // Accounts section (Dashboard, Head Cashier, Settlement Reports, Credit Settlement, Corporate Customer)
      _isAccountsToggleExpanded = true;
    } else if (index >= 24 && index <= 27) {
      // Store section (Current Status, Routes, Inventory Reports, Store Operators)
      _isStoreToggleExpanded = true;
    }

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
  bool? newEnqu;
  bool? showTotalRaisedTickets;

  bool? showPhoneOrder;
  bool? showSalesExecutiveActive;
  bool? showSalesExecutiveVacation;
  bool? showSalesExecutiveLeave;
  bool? showSalesmanActive;
  bool? showSalesmanVacation;
  bool? showSalesmanLeave;
  bool? showSalesExecutiveCurrentStatus;
  bool? showDriverActive;
  bool? showDriverVacation;
  bool? showDriverLeave;
  bool? showReportScreen;
  bool? showAgentScreen;

  bool? showPhoneOrderCMR;

  bool? showLocationShifted;

  bool? showPendingTask;
  bool? showNewCustomerCMR;

  bool? showOtherCall;
  bool? showCustomerOnvacation;

  bool? showExistingCustomer;
  bool? showSplitAccount;
  bool? showRouteWiseStorageStatus;

  bool showTodaysSalesOverview = false;
  String? regionId;
  void showTodaysSalesOverviewScreen(String regionIdPass) {
    showTodaysSalesOverview = true;
    regionId = regionIdPass;
    notifyListeners();
  }
  void hideTodaysSalesOverviewScreen() {
    showTodaysSalesOverview = false;
    notifyListeners();
  }

  void showRouteWiseStorageStatusScreen() {
    showRouteWiseStorageStatus = true;
    print("staus..............."+showRouteWiseStorageStatus.toString());
    notifyListeners();
  }

  void showSplitAccountScreen() {
    showSplitAccount = true;
    notifyListeners();
  }

  void showExistingCustomerScreen() {
    showExistingCustomer = true;
    notifyListeners();
  }

  void showCustomerOnvacationScreen() {
    showCustomerOnvacation = true;
    notifyListeners();
  }

  void showOtherCallScreen() {
    showOtherCall = true;
    notifyListeners();
  }

  void showNewCustomerCMRScreen() {
    showNewCustomerCMR = true;
    notifyListeners();
  }

  void showPendingTaskScreen() {
    showPendingTask = true;
    notifyListeners();
  }

  void showLocationShiftedScreen() {
    showLocationShifted = true;
    notifyListeners();
  }

  void showPhoneOrderScreenCMR() {
    showPhoneOrderCMR = true;
    notifyListeners();
  }

  void showAgentDetailsScreen() {
    showAgentScreen = true;
    notifyListeners();
  }

  void showReportDetailsScreenScreen() {
    showReportScreen = true;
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

  void showDriverActiveDetailScreen(String? regionId,String? routeNumber,String? routeId, String? userId ) {
    selectedStaffId = userId;
    selectedRegionId = regionId;
    selectedRouteNumber = routeNumber;
    selectedRouteId = routeId;
    showDriverActive = true;
    notifyListeners();
  }

  void showSalesmanLeaveDetailScreen() {
    showSalesmanLeave = true;
    notifyListeners();
  }

  void showSalesExecutiveCurrentStatusScreen() {
    showSalesExecutiveCurrentStatus = true;
    print(showSalesExecutiveCurrentStatus);
    print("showSalesExecutiveCurrentStatus");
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

  void makeScreenFalse() {
    showRouteDetailForSales = false;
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
  void showNewEnqu({String? regionId, String? regionName}) {
    if (regionId != null && regionId.isNotEmpty) {
      selectedRegionId = regionId;
    }
    if (regionName != null && regionName.isNotEmpty) {
      selectedRegionName = regionName;
    }
    newEnqu = true;
    notifyListeners();
  }

  void backEnqu() {
    newEnqu = false;
    notifyListeners();
  }
String? fromShortage;
  void showMissingAdjustmentScreen(String regionId,String routeId,String from, [String? regionName]) {
    showMissingAdjustment = true;
    selectedRegionId = regionId;
    selectedRouteId = routeId;
    fromShortage = from;
    if (regionName != null && regionName.isNotEmpty) {
      selectedRegionName = regionName;
    }
    notifyListeners();
  }
  void backMissing() {
    showMissingAdjustment = false;
    notifyListeners();
  }
String? fromServi;

  void showServiceAgreementScreen(String regionId,String routeId,String routeNumber,String from) {
    showServiceAgreement = true;
    fromServi = from;
    selectedRegionId = regionId;
    selectedRouteId = routeId;
    selectedRouteNumber = routeNumber;
    notifyListeners();
  }
void backAgreement() {
    showServiceAgreement = false;
    notifyListeners();
  }

  void showNewCustomerScreen(BranchManagerSalesProvider bmSalesProvider, {String? regionId, String? regionName}) {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59);

    bmSalesProvider.filterSelectedCategory = null;
    bmSalesProvider.selectedAddedType.value = null;
    bmSalesProvider.selectedActivityRoutee = null;
    bmSalesProvider.selectedActivityRoute.value = null;
    bmSalesProvider.setDateRange(start, end);

    if (regionId != null && regionId.isNotEmpty) {
      selectedRegionId = regionId;
    }
    if (regionName != null && regionName.isNotEmpty) {
      selectedRegionName = regionName;
    }
    showNewCustomer = true;
    notifyListeners();
  }
  String? selectedRegionName;
  String? fromProduct;
    void showProductWiseSalesReportScreen(String regionId,String regionName,String routeId,String from,String routeNumber) {
      showProductWiseSalesReport = true;
      selectedRegionName = regionName;
      selectedRegionId = regionId;
      selectedRouteId = routeId;
      selectedRouteNumber = routeNumber;
      fromProduct = from;
      notifyListeners();
    }
  void backProduct() {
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
  StaffDetailsClass? selectedStaff;
  void showHeadCashierInfo(StaffDetailsClass staff,) {
    selectedStaff = staff;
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

  void showTotalReceivedScreen() {
    showTotalReceivedDetailScreen = true;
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

  bool? showBuildSettingsScreen;
  void showBuildSettingsDetailsScreen() {
    showBuildSettingsScreen = true;
    notifyListeners();
  }

  bool? showAddSalesExecutiveScreen;

  void showAddSalesExecutiveDetailScreen() {
    showAddSalesExecutiveScreen = true;
    notifyListeners();
  }

  void showAddDriverDetailScreen() {
    showAddDriverScreen = true;
    notifyListeners();
  }

  bool? showRouteDetailForSales;
  String? selectedRouteId;
  String? selectedStaffId;
  String? selectedRegionId;
  String? selectedRouteNumber;
  void showRouteDetailScreenForSales(String routeId,String regionId,String routeNumber,String regionName) {
    showRouteDetailForSales = true;
    selectedRouteId = routeId;
    selectedRegionId = regionId;
    selectedRouteNumber = routeNumber;
    selectedRegionName = regionName;
    notifyListeners();
  }

  bool? showAddSalesManScreen;
  void showAddSalesManDetailScreen() {
    showAddSalesManScreen = true;
    notifyListeners();
  }

  bool? showAddDriverScreen;
  void backRoutDetailForSalesScreen() {
    showAddDriverScreen = false;
    showAddSalesExecutiveScreen = false;
    showAddSalesManScreen = false;
    showBuildSettingsScreen = false;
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
    showReportScreen = false;
    showRouteWiseStorageStatus = false;
    showAgentScreen = false;
    showPhoneOrderCMR = false;
    showLocationShifted = false;
    showPendingTask = false;
    showNewCustomerCMR = false;
    showOtherCall = false;
    showCustomerOnvacation = false;
    showExistingCustomer = false;
    showSplitAccount = false;
    showDriverActive = false;
    showDriverVacation = false;
    showDriverLeave = false;
    showNewCustomer = false;
    showSalesExecutiveLeave = false;
    showSalesExecutiveVacation = false;
    showSalesExecutiveActive = false;
    showSalesmanLeave = false;
    showSalesExecutiveCurrentStatus = false;
    showSalesmanVacation = false;
    showSalesmanActive = false;
    showMissingAdjustment = false;
    showServiceAgreement = false;
    showProductWiseSalesReport = false;
    newEnqu = false;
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
    showTotalRaisedTickets = false;
    showRouteDetail = false;
    showRouteDetailForSales = false;
    showHeadCashierInfoScreen = false;
    showPenaltyDetailScreen = false;
    showPaymentHistoryScreen = false;
    showCorporateCustomer2DetailScreen = false;
    notifyListeners();
  }

//   String _currentServiceTab = 'New';
//   String get currentServiceTab => _currentServiceTab;
//
//   void updateServiceTab(String item) {
//     _currentServiceTab = item;
//     notifyListeners();
//   }
//
//   String _currentCustomerTab = 'Active Customers';
//   String get currentCustomerTab => _currentCustomerTab;
//
//   void updateCustomerTab(String item) {
//     _currentCustomerTab = item;
//     notifyListeners();
//   }
//
//   String _selectedEmp = 'All';
//
//   String get selectedEmp => _selectedEmp;
//
//   void setSelectedEmp(String employee) {
//     _selectedEmp = employee;
//     notifyListeners();
//   }
//
//   String _selectedEmployee = 'All';
//
//   String get selectedEmployee => _selectedEmployee;
//
//   void setSelectedEmployee(String employee) {
//     _selectedEmployee = employee;
//     notifyListeners();
//   }
//
//   String _selectedCategory = 'Pending';
//
//   String get selectedCategory => _selectedCategory;
//
//   void setSelectedCategory(String category) {
//     _selectedCategory = category;
//     notifyListeners();
//   }
//
//   String _selectedCompanyAdjustmentTabOne = 'Pending';
//
//   String get selectedCompanyAdjustmentTabOne =>
//       _selectedCompanyAdjustmentTabOne;
//
//   void setSelectedCompanyAdjustmentTabOne(String category) {
//     _selectedCompanyAdjustmentTabOne = category;
//     notifyListeners();
//   }
//
//   String _selectedCompanyAdjustmentTabTwo = 'Pending';
//
//   String get selectedCompanyAdjustmentTabTwo =>
//       _selectedCompanyAdjustmentTabTwo;
//
//   void setSelectedCompanyAdjustmentTabTwo(String category) {
//     _selectedCompanyAdjustmentTabTwo = category;
//     notifyListeners();
//   }
//
//   String _selectedCompanyAdjustmentTab = 'Missing Adjustment';
//
//   String get selectedCompanyAdjustmentTab => _selectedCompanyAdjustmentTab;
//
//   void setSelectedCompanyAdjustmentTab(String category) {
//     _selectedCompanyAdjustmentTab = category;
//     notifyListeners();
//   }
//
  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

//
//   String _selectedAllRegion = 'All';
//
//   String get selectedAllRegion => _selectedAllRegion;
//
//   void setSelectedAllRegion(String city) {
//     _selectedAllRegion = city;
//     notifyListeners();
//   }
//
//
//
//   String _selecteTab = 'Coupons';
//
//   String get selecteTab => _selecteTab;
//
//   void setSelectedTab(String tab) {
//     _selecteTab = tab;
//     notifyListeners();
//   }
//
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  // DateTime _selectedDateGM = DateTime.now();

  // DateTime get selectedDateGM => _selectedDateGM;

  // void updateDateGM(DateTime newDate) {
  //   _selectedDateGM = newDate;
  //   notifyListeners();
  // }
//
//   bool? showCustomerDetails;
//   bool? showAddProduct;
//   bool? showAddCoupon;
//   bool? showEnquiryDetail;
  bool? showRouteDetail;
//   bool? showServiceAgreement;
//   bool? showMissingAdjustment;
//   bool? showProductSalesReport;
//   bool? showBuildSettings;
//
//   void showBuildSettingsScreen() {
//     showBuildSettings = true;
//     notifyListeners();
//   }
//
//   void showProductSalesReportScreen() {
//     showProductSalesReport = true;
//     notifyListeners();
//   }
//
//   void showServiceAgreementScreen() {
//     showServiceAgreement = true;
//     notifyListeners();
//   }
//
//   void showMissingAdjustmentScreen() {
//     showMissingAdjustment = true;
//     notifyListeners();
//   }
//
  void showRouteScreen() {
    showRouteDetail = true;
    notifyListeners();
  }
//
//   void showAddCouponScreen() {
//     showAddCoupon = true;
//     notifyListeners();
//   }
//
//   void showEnquiryDetailScreen() {
//     showEnquiryDetail = true;
//     notifyListeners();
//   }
//
//   void showCustomerDetailScreen() {
//     showCustomerDetails = true;
//     notifyListeners();
//   }
//
//   void showAddProductScreen() {
//     showAddProduct = true;
//     notifyListeners();
//   }
//
//   void backToRoutScreen() {
//     showServiceAgreement = false;
//     showMissingAdjustment = false;
//     showProductSalesReport = false;
//     showBuildSettings = false;
//     notifyListeners();
//   }
//

//
//   List<int> _counters = [0, 0, 0]; // Example list for 3 counters
//
//   int getCounter(int index) => _counters[index];
//
//   void increment(int index) {
//     _counters[index]++;
//     notifyListeners(); // Notify listeners to update UI
//   }
//
//   void decrement(int index) {
//     if (_counters[index] > 0) {
//       // Check if counter is greater than 0
//       _counters[index]--;
//       notifyListeners(); // Notify listeners to update UI
//     }
//   }
}

class SideBarProvider with ChangeNotifier {



}
