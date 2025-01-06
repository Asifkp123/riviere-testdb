import 'package:flutter/material.dart';

class DashboardScreenControllerForBM with ChangeNotifier {
  final List<String> jobRoles = ['Job Role 1', 'Job Role 2', 'Job Role 3'];
  String _selectedJobRole = 'Job Role 1';
  late TabController _tabController;

  String get selectedJobRole => _selectedJobRole;

  TabController get tabController => _tabController;

  void initTabController(TickerProvider vsync) {
    _tabController = TabController(length: 2, vsync: vsync);
    notifyListeners();
  }

  void disposeTabController() {
    _tabController.dispose();
  }

  void selectJobRole(String jobRole) {
    _selectedJobRole = jobRole;
    notifyListeners();
  }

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

  String _currentServiceTab = 'New';
  String get currentServiceTab => _currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }

  String _selectedEmployee = 'All';

  String get selectedEmployee => _selectedEmployee;

  void setSelectedEmployee(String employee) {
    _selectedEmployee = employee;
    notifyListeners();
  }

  String _selectedCategory = 'Pending';

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTabOne = 'Pending';

  String get selectedCompanyAdjustmentTabOne =>
      _selectedCompanyAdjustmentTabOne;

  void setSelectedCompanyAdjustmentTabOne(String category) {
    _selectedCompanyAdjustmentTabOne = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTabTwo = 'Pending';

  String get selectedCompanyAdjustmentTabTwo =>
      _selectedCompanyAdjustmentTabTwo;

  void setSelectedCompanyAdjustmentTabTwo(String category) {
    _selectedCompanyAdjustmentTabTwo = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTab = 'Missing Adjustment';

  String get selectedCompanyAdjustmentTab => _selectedCompanyAdjustmentTab;

  void setSelectedCompanyAdjustmentTab(String category) {
    _selectedCompanyAdjustmentTab = category;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  String _selectedAllRegion = 'All';

  String get selectedAllRegion => _selectedAllRegion;

  void setSelectedAllRegion(String city) {
    _selectedAllRegion = city;
    notifyListeners();
  }

  String _selectedSalesman = 'All';
  String _selectedSalesExecutive = 'All';
  String _selectedDriver = 'All';
  String _selectedStoreOperator = 'All';
  String _selectedCCAgent = 'All';
  String _selectedCashier = 'All';
  String _selectedHeadCashier = 'All';
  String _selectedFinanceManager = 'All';
  String _selectedServiceTechnician = 'All';
  String _selectedSalesManager = 'All';
  String _selectedCCManager = 'All';
  String _selectedStoreManager = 'All';
  String _selectedBranchManager = 'All';

  // Getters for each role
  String get selectedSalesman => _selectedSalesman;
  String get selectedSalesExecutive => _selectedSalesExecutive;
  String get selectedDriver => _selectedDriver;
  String get selectedStoreOperator => _selectedStoreOperator;
  String get selectedCCAgent => _selectedCCAgent;
  String get selectedCashier => _selectedCashier;
  String get selectedHeadCashier => _selectedHeadCashier;
  String get selectedFinanceManager => _selectedFinanceManager;
  String get selectedServiceTechnician => _selectedServiceTechnician;
  String get selectedSalesManager => _selectedSalesManager;
  String get selectedCCManager => _selectedCCManager;
  String get selectedStoreManager => _selectedStoreManager;
  String get selectedBranchManager => _selectedBranchManager;

  // Setters for each role
  void setSelectedSalesman(String value) {
    _selectedSalesman = value;
    notifyListeners();
  }

  void setSelectedSalesExecutive(String value) {
    _selectedSalesExecutive = value;
    notifyListeners();
  }

  void setSelectedDriver(String value) {
    _selectedDriver = value;
    notifyListeners();
  }

  void setSelectedStoreOperator(String value) {
    _selectedStoreOperator = value;
    notifyListeners();
  }

  void setSelectedCCAgent(String value) {
    _selectedCCAgent = value;
    notifyListeners();
  }

  void setSelectedCashier(String value) {
    _selectedCashier = value;
    notifyListeners();
  }

  void setSelectedHeadCashier(String value) {
    _selectedHeadCashier = value;
    notifyListeners();
  }

  void setSelectedFinanceManager(String value) {
    _selectedFinanceManager = value;
    notifyListeners();
  }

  void setSelectedServiceTechnician(String value) {
    _selectedServiceTechnician = value;
    notifyListeners();
  }

  void setSelectedSalesManager(String value) {
    _selectedSalesManager = value;
    notifyListeners();
  }

  void setSelectedCCManager(String value) {
    _selectedCCManager = value;
    notifyListeners();
  }

  void setSelectedStoreManager(String value) {
    _selectedStoreManager = value;
    notifyListeners();
  }

  void setSelectedBranchManager(String value) {
    _selectedBranchManager = value;
    notifyListeners();
  }

  String _selectedTab = 'Coupons';

  String get selectedTab => _selectedTab;

  void setSelectedTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool? showCustomerDetails;
  bool? showAddProduct;
  bool? showAddCoupon;
  bool? showEnquiryDetail;
  bool? showRouteDetail;
  bool? showServiceAgreement;
  bool? showMissingAdjustment;
  bool? showProductSalesReport;
  bool? showBuildSettings;

  void showBuildSettingsScreen() {
    showBuildSettings = true;
    notifyListeners();
  }

  void showProductSalesReportScreen() {
    showProductSalesReport = true;
    notifyListeners();
  }

  void showServiceAgreementScreen() {
    showServiceAgreement = true;
    notifyListeners();
  }

  void showMissingAdjustmentScreen() {
    showMissingAdjustment = true;
    notifyListeners();
  }

  void showRouteScreen() {
    showRouteDetail = true;
    notifyListeners();
  }

  void showAddCouponScreen() {
    showAddCoupon = true;
    notifyListeners();
  }

  void showEnquiryDetailScreen() {
    showEnquiryDetail = true;
    notifyListeners();
  }

  void showCustomerDetailScreen() {
    showCustomerDetails = true;
    notifyListeners();
  }

  void showAddProductScreen() {
    showAddProduct = true;
    notifyListeners();
  }

  void backToRoutScreen() {
    showServiceAgreement = false;
    showMissingAdjustment = false;
    showProductSalesReport = false;
    showBuildSettings = false;
    notifyListeners();
  }

  void backToPreviousScreen() {
    showRouteDetail = false;
    showEnquiryDetail = false;
    showAddCoupon = false;
    showAddProduct = false;
    showCustomerDetails = false;
    notifyListeners();
  }

  List<int> _counters = [0, 0, 0]; // Example list for 3 counters

  int getCounter(int index) => _counters[index];

  void increment(int index) {
    _counters[index]++;
    notifyListeners(); // Notify listeners to update UI
  }

  void decrement(int index) {
    if (_counters[index] > 0) {
      // Check if counter is greater than 0
      _counters[index]--;
      notifyListeners(); // Notify listeners to update UI
    }
  }
}

class SideBarController with ChangeNotifier {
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
}
