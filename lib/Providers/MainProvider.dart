import 'dart:developer' as developer;
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:provider/provider.dart';

import '../Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../Modules/Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../Modules/Sales Executive/models/customerDetailsModel.dart';
import '../Modules/SalesManager/modalClass/serviceAgreementModelForSalesManager.dart';
import '../Modules/SalesManager/modelsScreen/percentage_Model.dart';
import '../Modules/Salesman/models/serviceRequestSalesman.dart';

class MainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  ValueNotifier<String> changeScreenWidgets = ValueNotifier("All");
  int currentIndex = 0;
  String? count;
  String currentItem = "Dashboard";
  String currentStockTransferTab = "Pending";
  String currentTabHome = "Enquiries";
  String currentCustomersScreenTabItem = "Customers";
  String currentPhoneOrderTab = "Pending";
  String selectedPage = "All"; // Default to "All"
  int _selectedIndexOfExNav = 0; // No item selected initially

  int get selectedIndexOfExNav => _selectedIndexOfExNav;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  bool? showStoreOperatorGM;

  void showStoreOperatorScreenGM() {
    showStoreOperatorGM = true;
    notifyListeners();
  }

  void updateSelectedCustomerType(int type) {
    selectedCustomerType = type;
    notifyListeners();
  }

  int selectedCustomerType = 0;

  String currentInformationTab = 'All';

  void updateInformationTab(String tab) {
    currentInformationTab = tab;
    notifyListeners(); // Notify listeners to rebuild UI
  }

  String currentLogInformationTab = 'All';

  void updateLogInformationTab(String tab) {
    currentLogInformationTab = tab;
    notifyListeners(); // Notify listeners to rebuild UI
  }

  String currentReportTab = 'Sales';

  void updateReportTab(String tab) {
    currentReportTab = tab;
    notifyListeners(); // Notify listeners to rebuild UI
  }

  String currentAccountTab = 'All';

  void updateAccountTab(String tab) {
    currentAccountTab = tab;
    notifyListeners(); // Notify listeners to rebuild UI
  }

  bool _isDoNotDisturb = false;

  bool get isDoNotDisturb => _isDoNotDisturb;

  void toggleDoNotDisturb(bool value) {
    _isDoNotDisturb = value;
    notifyListeners();
  }

  void selectIndex(int index) {
    _selectedIndexOfExNav = index;
    notifyListeners(); // Notify listeners to rebuild
  }

  Set<int> selectedIndices = {0};

  void toggleSelection(int index) {
    if (selectedIndices.contains(index)) {
      selectedIndices.remove(index);
    } else {
      selectedIndices.add(index);
    }
    notifyListeners();
  }

  // Function to change selected page
  void changePage(String page) {
    selectedPage = page;
    notifyListeners(); // Notify listeners to update the UI
  }

  Widget currentNewPage = Center(child: Text("wertyu"));

  Widget get currentnewPage => currentNewPage;

  void updatePage(Widget page) {
    currentNewPage = page;
    notifyListeners();
  }

  clickAddButton(String page) {
    changeScreenWidgets.value = page;
    notifyListeners();
  }

  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void updateCustomersScreenTab(String item) {
    currentCustomersScreenTabItem = item;
    notifyListeners();
  }

  void updateStockTransferTab(String item) {
    currentStockTransferTab = item;
    notifyListeners();
  }

  void updateString(String item) {
    currentItem = item;
    notifyListeners();
  }

  void updateTabHome(String item) {
    currentTabHome = item;
    notifyListeners();
  }

  void updatePhoneOrderTab(String item) {
    currentPhoneOrderTab = item;
    notifyListeners();
  }

  int _quantity = 1;

  int get quantity => _quantity;

  void incrementBottleProductGuest() {
    _quantity++;
    print("Incremented: $_quantity");
    notifyListeners();
  }

  void decrementBottleProductGuest() {
    if (_quantity > 1) {
      _quantity--;
      print("Decremented: $_quantity");
      notifyListeners();
    }
  }

  int _quantityLog = 1;

  int get quantityLog => _quantityLog;

  void incrementBottleProductLogined() {
    _quantityLog++;
    print("Incremented: $_quantityLog");
    notifyListeners();
  }

  void decrementBottleProductLogined() {
    if (_quantityLog > 1) {
      _quantityLog--;
      print("Decremented: $_quantityLog");
      notifyListeners();
    }
  }

  int _quantitySub = 1;

  int get quantitySub => _quantitySub;

  void incrementBottleProductSubs() {
    _quantitySub++;
    print("Incremented: $_quantitySub");
    notifyListeners();
  }

  void decrementBottleProductSubs() {
    if (_quantitySub > 1) {
      _quantitySub--;
      print("Decremented: $_quantitySub");
      notifyListeners();
    }
  }

  // Map<String, dynamic> _currentPendingTaskTab = {'icon': Icons.add, 'label': 'Call Back'};
  //
  // Map<String, dynamic> get currentPendingTaskTab => _currentPendingTaskTab;
  //
  // void updatePendingTaskTab(Map<String, dynamic> item) {
  //   if (_currentPendingTaskTab['label'] != item['label']) {
  //     _currentPendingTaskTab = item;
  //     notifyListeners(); // Notify listeners only if the tab changes
  //   }
  // }
  String _currentPendingTaskTab = 'Call Back';

  String get currentPendingTaskTab => _currentPendingTaskTab;

  void updatePendingTaskTab(String item) {
    _currentPendingTaskTab = item;
    notifyListeners();
  }

  String _currentCustomerTab = 'Active Customers';

  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  String _selectedLocation = '';

  String get selectedLocation => _selectedLocation;

  void updateLocation(String location) {
    _selectedLocation = location;
    notifyListeners();
  }

  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;
  bool isSameAsMobileTwo = false;
  bool isExistingCustomer = false;
  bool iswatchmanExistingCustomer = false;
  bool isBachelor = false;

  void updateMobileNumber(String number) {
    mobileNumber = number;
    if (isSameAsMobile) {
      whatsappNumber = number;
    }
    notifyListeners();
  }

  bool isSameAsMobileCA = false;
  String mobileNumberCA = '';
  String whatsappNumberCA = '';

  void toggleSameAsMobileCA(bool value) {
    isSameAsMobileCA = value;
    whatsappNumber = isSameAsMobileCA ? mobileNumber : '';
    notifyListeners();
  }

  bool isBachelorSelected = false;
  bool isExistingCustomerSelected = false;

  // Toggle for Bachelor
  void toggleBachelorSelection(bool value) {
    isBachelorSelected = value;
    notifyListeners();
  }

  // Toggle for Existing Customer
  void toggleExistingCustomerSelection(bool value) {
    isExistingCustomerSelected = value;
    notifyListeners();
  }

  void toggleSameAsMobileTwo(bool value) {
    isSameAsMobileTwo = value;
    whatsappNumber = isSameAsMobileTwo ? mobileNumber : '';
    notifyListeners();
  }

  void toggleSameAsMobile(bool value) {
    print(value.toString() + "ssssssss");
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
    print(whatsappNumber);
    notifyListeners();
  }

  void watchmanExistingCustomer(bool value) {
    iswatchmanExistingCustomer = value;
    notifyListeners();
  }

  void existingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  // for saleexecutive
  bool isSaleBachelor = false;

  void toggleSaleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  bool isSaleSameAsMobile = false;
  String salemobileNumber = '';

  void toggleSaleSameAsMobile(bool value) {
    isSaleSameAsMobile = value;
    whatsappNumber = isSaleSameAsMobile ? salemobileNumber : '';
    notifyListeners();
  }

  bool isSaleExistingCustomer = false;

  void saleExistingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  ///

  bool isNewBachelor = false;

  void toggleNewCustomerBachelor(bool value) {
    isNewBachelor = value;
    notifyListeners();
  }

  bool isExistingNewCustomer = false;

  void toggleNewCustomerExisting(bool value) {
    isExistingNewCustomer = value;
    notifyListeners();
  }

  bool isVeryArgentOrder = false;

  void toggleArgentOrder(bool value) {
    isVeryArgentOrder = value;
    notifyListeners();
  }

  bool isCallCenterTeam = false;

  void toggleCallCenterTeam(bool value) {
    isCallCenterTeam = value;
    notifyListeners();
  }

  bool isSalesmanager = false;

  void toggleSalesmanager(bool value) {
    isSalesmanager = value;
    notifyListeners();
  }

  bool isExpanded = false;

  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }

  void toggleDismiss() {
    isExpanded = false;
    notifyListeners();
  }

  bool _isSMExpanded = false;

  bool get isSMExpanded => _isSMExpanded;

  void toggleSM() {
    _isSMExpanded = !_isSMExpanded;
    notifyListeners(); // Important: This updates the UI
  }

  bool _isDriverExpanded = false;

  bool get isDriverExpanded => _isDriverExpanded;

  void toggleDriver() {
    _isDriverExpanded = !_isDriverExpanded;
    notifyListeners(); // Important: This updates the UI
  }

  String _selectedRadioValue = '';

  String get selectedValue => _selectedRadioValue;

  void setSelectedValue(String? value) {
    _selectedRadioValue = value ?? '';
    notifyListeners();
  }

  ///from,to datepicker
  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;

  DateTime? get toDate => _toDate;

  Future<void> openFromDatePicker(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      _fromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> openToDatePicker(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      _toDate = pickedDate;
      notifyListeners();
    }
  }

  void clearFromDate() {
    _fromDate = null;
    notifyListeners();
  }

  void clearToDate() {
    _toDate = null;
    notifyListeners();
  }

  bool IsExpanded = false;

  void salesexpanding() {
    IsExpanded = !IsExpanded;
    notifyListeners();
  }

  /// filter chip for store manager
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  /// filter chip for driver
  String _selectedDriverFilter = 'All';

  String get selectedDriverFilter => _selectedDriverFilter;

  void setSelectedDriverFilter(String filter) {
    _selectedDriverFilter = filter;
    notifyListeners();
  }

  String currentFilter = 'Route'; // Renamed from selectedFilter
  String currentRoute = 'All'; // Renamed from selectedRoute
  String currentBottle = 'Five Gallon Bottle'; // Renamed from selectedBottle
  String currentBottleR = 'Five Gallon Bottle'; // Renamed from selectedBottle

  // Renamed from setSelectedRoute
  void updateSelectedRoute(String route) {
    currentRoute = route;
    notifyListeners(); // Notify listeners to update UI
  }

  // Renamed from setSelectedBottle
  void updateSelectedBottle(String bottle) {
    currentBottle = bottle;
    notifyListeners(); // Notify listeners to update UI
  }

  void updateSelectedBottleR(String bottle) {
    currentBottleR = bottle;
    notifyListeners(); // Notify listeners to update UI
  }

  /// filter chip for salesExecutive
  String _selectedSalesFilter = 'All';

  String get selectedSalesFilter => _selectedSalesFilter;

  void setSelectedSalesFilter(String filter) {
    _selectedSalesFilter = filter;
    notifyListeners();
  }

  String _selectedCategoryExecutive = "Active";

  String get selectedCategoryExecutive => _selectedCategoryExecutive;

  void setSelectedCategoryExecutive(String category) {
    print("yes" + _selectedCategoryExecutive);
    _selectedCategoryExecutive = category;
    notifyListeners();
  }

  String _selectedCategoryEnquiry = "Enquiries";

  String get selectedCategoryEnquiry => _selectedCategoryEnquiry;

  void setSelectedCategoryEnquiry(String category) {
    print("yes" + _selectedCategoryEnquiry);
    _selectedCategoryEnquiry = category;
    notifyListeners();
  }

  ///tabbar
  String _selectedCategory = "Inventory In";

  String get selectedCategory => _selectedCategory;

  int _selectedPageIndex = 0;

  int get selectedPageIndex => _selectedPageIndex;

  // Update the selected category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  void changeToAssignedTab(BuildContext context) {
    setRouteForAssignedToMeCategory("Assigned");
    setPageIndex(1);
    notifyListeners();
  }

  ///tabbar for inventory transfer

  // String selectedWarehouseCategory = "Warehouse";
  // void onCategorySelected(String category) {
  //   selectedWarehouseCategory = category;
  //     notifyListeners();
  // }

  ///dropdown for inventorytransfer

  final Map<String, TextEditingController> controllers = {};
  String? _selectedUnit;

  String? get selectedUnit => _selectedUnit;

  void selectUnit(String? unit) {
    _selectedUnit = unit;
    notifyListeners();
  }

  void clearControllers() {
    controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isclicked = false;
  int visibleContainerCount = 0;

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      paidBottlesFOC--;
      notifyListeners();
    }
  }

  // void incrementDeposit() {
  //   depositQuantity++;
  //   notifyListeners();
  // }
  //
  // void decrementDeposit() {
  //   if (depositQuantity > 0) {
  //     depositQuantity--;
  //     notifyListeners();
  //   }
  // }
  //
  // void incrementFacility() {
  //   facilityQuantity++;
  //   notifyListeners();
  // }
  //
  // void decrementFacility() {
  //   if (facilityQuantity > 0) {
  //     facilityQuantity--;
  //     notifyListeners();
  //   }
  // }

  /// service agreement in salesman

  final double depositPrice = 26.5;
  final double facilityPrice = 6.5;

  double totalPrice = 0.0;

  void incrementDeposit() {
    depositQuantity++;
    calculateTotalPrice();
    notifyListeners();
  }

  void decrementDeposit() {
    if (depositQuantity > 0) {
      depositQuantity--;
      calculateTotalPrice();
      notifyListeners();
    }
  }

  void incrementFacility() {
    facilityQuantity++;
    calculateTotalPrice();
    notifyListeners();
  }

  void decrementFacility() {
    if (facilityQuantity > 0) {
      facilityQuantity--;
      calculateTotalPrice();
      notifyListeners();
    }
  }

  void calculateTotalPrice() {
    totalPrice =
        (depositQuantity * depositPrice) + (facilityQuantity * facilityPrice);
  }

  Map<String, int> _productCounts = {};

  final Map<String, double> _salePrices = {
    'hot_cool_dispenser': 350.0,
    'bottle_rak': 20.0,
    'mini_water_dispenser': 30.0,
    'manual_pump': 15.0,
    'tissue': 09.0,
  };

  final Map<String, double> _facilityPrices = {
    'hot_cool_dispenser': 00.0,
    'bottle_rak': 00.0,
    'mini_water_dispenser': 00.0,
    'manual_pump': 00.0,
    'tissue': 00.0,
  };

  int getCount(String productId) => _productCounts[productId] ?? 0;

  double getSalePrice(String productId) => _salePrices[productId] ?? 0.0;

  double getFacilityPrice(String productId) =>
      _facilityPrices[productId] ?? 0.0;

  void incrementSalesMan(String productId) {
    if (_productCounts.containsKey(productId)) {
      _productCounts[productId] = _productCounts[productId]! + 1;
    } else {
      _productCounts[productId] = 1;
    }
    notifyListeners();
  }

  void decrementSalesMan(String productId) {
    if (_productCounts.containsKey(productId) &&
        _productCounts[productId]! > 0) {
      _productCounts[productId] = _productCounts[productId]! - 1;
      notifyListeners();
    }
  }

  final Map<String, String> _selectedServiceValues = {};

  String getSelectedValue(String productId) =>
      _selectedServiceValues[productId] ?? '';

  void setSelectedServiceValue(String productId, String value) {
    _selectedServiceValues[productId] = value;
    notifyListeners();
  }

  double getTotalSalePrice(String productId) {
    int count = getCount(productId);
    double salePrice = getSalePrice(productId);
    return count * salePrice;
  }

  double getTotalFacilityPrice(String productId) {
    int count = getCount(productId);
    double facilityPrice = getFacilityPrice(productId);
    return count * facilityPrice;
  }

  ///Service Agreement Tabs for SalesMan

  String _currentServiceItem = 'New';

  String get currentServiceItem => _currentServiceItem;

  void updateServiceString(String newString) {
    if (_currentServiceItem != newString) {
      _currentServiceItem = newString;
      notifyListeners(); // Make sure this triggers a rebuild
    }
  }

  void initializeCurrentItem() {
    if (_currentServiceItem.isEmpty) {
      _currentServiceItem = 'New';
      notifyListeners();
    }
  }

  ///cancel order in salesman radiobutton

  String? _selectedReason;

  String? get selectedReason => _selectedReason;

  void setSelectedReason(String? reason) {
    _selectedReason = reason;
    notifyListeners();
  }

  String? _selectedCusUnavailableReason;

  String? get selectedCusUnavailableReason => _selectedCusUnavailableReason;

  set selectedCusUnavailableReason(String? value) {
    _selectedCusUnavailableReason = value;
    notifyListeners();
  }

  /// tabbar for salesman/salesman assigned
  String _selectedSalesmanCategory = "Pending";

  String get selectedSalesmanCategory => _selectedSalesmanCategory;

  void setSelectedSalesmanCategory(String category) {
    _selectedSalesmanCategory = category;
    notifyListeners();
  }

  ///mode for salesman

  String selectedMode = "Expand";

  void onModeSelected(String mode) {
    selectedMode = mode;
    notifyListeners();
  }

  int currentPage = 1;
  int totalPages = 10;

  void previousPage() {
    if (currentPage > 1) {
      currentPage--;
      notifyListeners();
    }
  }

  void nextPage() {
    if (currentPage < totalPages) {
      currentPage++;
      notifyListeners();
    }
  }

  void setPage(int page) {
    if (page >= 1 && page <= totalPages) {
      currentPage = page;
      notifyListeners();
    }
  }

  ///----------- customer care manager(web)----------
  /// drop down
  final selectedRegionNotifier = ValueNotifier<String?>(null);
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  final selectedStatusNotifier = ValueNotifier<String?>(null);
  final selectedProductNotifier = ValueNotifier<String?>(null);
  final ScrollController _scrollController = ScrollController();

  /// date picker for new customers
  DateTime? _selectedFromDate;
  DateTime? _selectedFollowUpDate;

  DateTime? get selectedEnquiryDate => _selectedFromDate;

  DateTime? get selectedFollowUpDate => _selectedFollowUpDate;

  Future<void> selectEnquiryDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedFromDate) {
      _selectedFromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectFollowUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedFollowUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedFollowUpDate) {
      _selectedFollowUpDate = picked;
      notifyListeners();
    }
  }

  String get formattedEnquiryDate {
    if (_selectedFromDate != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedFromDate!);
    }
    return 'Enquiry Date';
  }

  String get formattedFollowUpDate {
    if (_selectedFollowUpDate != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedFollowUpDate!);
    }
    return 'Follow Up Date';
  }

  void rePlay() {
    _selectedFromDate = null;
    _selectedFollowUpDate = null;

    selectedRegionNotifier.value = null;
    selectedRouteNotifier.value = null;
    selectedStatusNotifier.value = null;

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    notifyListeners();
  }

  ///date picker for customers on vacation

  DateTime? _selectedCusFromDate;
  DateTime? _selectedCusToDate;
  DateTime? _selectedCusWeek;
  DateTime? _selectedCusMonth;

  DateTime? get selectedFromDate => _selectedCusFromDate;

  DateTime? get selectedCusToDate => _selectedCusToDate;

  DateTime? get selectedCusWeek => _selectedCusWeek;

  DateTime? get selectedCusMonth => _selectedCusMonth;

  Future<void> selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusFromDate) {
      _selectedCusFromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusToDate) {
      _selectedCusToDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusWeekDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusWeek) {
      _selectedCusWeek = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusMonthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusMonth) {
      _selectedCusMonth = picked;
      notifyListeners();
    }
  }

  DateTime? selectedReportFromDate;

  void fromDateReport(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedReportFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedReportFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedReportToDate;

  void toDateReport(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedReportToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedReportToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedSalesFromDateGM;

  void fromDateSalesGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSalesFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSalesFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedSalesToDateGM;

  void toDateSalesGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSalesToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSalesToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedServiceFromDateGM;

  void fromDateServiceGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedServiceFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedServiceFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedServiceToDateGM;

  void toDateServiceGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedServiceToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedServiceToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedCustomerFromDateGM;

  void fromDateCustomerGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedCustomerFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedCustomerFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedCustomerToDateGM;

  void toDateCustomerGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedCustomerToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedCustomerToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedComplaintsFromDateGM;

  void fromDateComplaintsGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedComplaintsFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedComplaintsFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedComplaintsToDateGM;

  void toDateComplaintsGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedComplaintsToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedComplaintsToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedEnquiryDateGM;

  void selectedNewEnquiryDateGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedEnquiryDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedEnquiryDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedFollowUpDateGM;

  void selectedNewFollowUpDateGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedFollowUpDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedFollowUpDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedEnquiryDate2;

  void selectedNewEnquiryDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedEnquiryDate2 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedEnquiryDate2 = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedFollowUpDate2;

  void selectedNewFollowUpDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedFollowUpDate2 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedFollowUpDate2 = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedFromDate1;

  void fromDateOnVacation(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedFromDate1 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      selectedFromDate1 = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedToDate1;

  clearOnVacationDates() {
    selectedToDate1 = null;
    selectedFromDate1 = null;
    notifyListeners();
  }

  void toDateOnVacation(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedToDate1 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedToDate1 = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedStartDate1;
  DateTime? selectedEndDate1;

  void weekFromDateOnVacation(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStartDate1 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStartDate1 =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
      selectedEndDate1 = selectedStartDate1!.add(Duration(days: 6));
      notifyListeners(); // Notify widgets of changes
    }
  }

  DateTime? selectedMonthDate1;

  void monthDateOnVacation(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedMonthDate1 ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Set the selected date to the first day of the selected month
      selectedMonthDate1 = DateTime(pickedDate.year, pickedDate.month, 1);
      notifyListeners(); // Notify widgets of changes
    }
  }

  // Get the first and last day of the selected month
  DateTime getMonthStartDate1() {
    if (selectedMonthDate1 != null) {
      return DateTime(selectedMonthDate1!.year, selectedMonthDate1!.month, 1);
    }
    return DateTime.now();
  }

  DateTime getMonthEndDate1() {
    if (selectedMonthDate1 != null) {
      return DateTime(
          selectedMonthDate1!.year, selectedMonthDate1!.month + 1, 0);
    }
    return DateTime.now();
  }

  DateTime? selectedOnVacFromDateGM;

  void fromDateOnVacationGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedOnVacFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedOnVacFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedOnVacToDateGM;

  void toDateOnVacationGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedOnVacToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedOnVacToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? onVacationMonthDateGM; // Selected month (DateTime) for onVacation
  String? selectedVacationWeek; // Selected week (String) for onVacation

// Method to pick a month for onVacation
  void monthDateOnVacationGM(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: onVacationMonthDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      onVacationMonthDateGM =
          pickedDate; // Store the selected month and year for onVacation
      selectedVacationWeek =
          null; // Reset selected week when a new month is selected
      notifyListeners(); // Notify widgets of changes
    }
  }

// Method to calculate weeks of the selected month for onVacation
  List<String> getWeeksInVacationMonth(DateTime selectedDate) {
    List<String> weeks = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);

    DateTime currentWeekStart = firstDayOfMonth;
    while (currentWeekStart.isBefore(lastDayOfMonth)) {
      DateTime currentWeekEnd = currentWeekStart.add(Duration(days: 6));
      if (currentWeekEnd.isAfter(lastDayOfMonth)) {
        currentWeekEnd = lastDayOfMonth;
      }
      weeks.add(
          "${DateFormat('dd MMM').format(currentWeekStart)} - ${DateFormat('dd MMM').format(currentWeekEnd)}");
      currentWeekStart = currentWeekEnd.add(Duration(days: 1));
    }
    return weeks;
  }

// Method to set the selected week for onVacation
  void setSelectedVacationWeek(String week) {
    selectedVacationWeek = week; // Assign the selected week for onVacation
    notifyListeners(); // Notify widgets of changes
  }

  DateTime? selectedPhOrdFromDateGM;

  void fromDatePhoneOrderGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPhOrdFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPhOrdFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedPhOrdToDateGM;

  void toDatePhOrdGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPhOrdToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPhOrdToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedPhoneOrderMonthDateGM; // Selected month (DateTime)
  String? selectedPhoneOrderWeek; // Selected week (String)

// Method to pick a month for the phone order page
  void phoneOrderMonthPicker(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: selectedPhoneOrderMonthDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPhoneOrderMonthDateGM =
          pickedDate; // Store the selected month and year
      selectedPhoneOrderWeek =
          null; // Reset selected week when a new month is selected
      notifyListeners(); // Notify widgets of changes
    }
  }

// Method to calculate weeks for the selected month for the phone order page
  List<String> calculatePhoneOrderWeeks(DateTime selectedDate) {
    List<String> weeks = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);

    DateTime currentWeekStart = firstDayOfMonth;
    while (currentWeekStart.isBefore(lastDayOfMonth)) {
      DateTime currentWeekEnd = currentWeekStart.add(Duration(days: 6));
      if (currentWeekEnd.isAfter(lastDayOfMonth)) {
        currentWeekEnd = lastDayOfMonth;
      }
      weeks.add(
          "${DateFormat('dd MMM').format(currentWeekStart)} - ${DateFormat('dd MMM').format(currentWeekEnd)}");
      currentWeekStart = currentWeekEnd.add(Duration(days: 1));
    }
    return weeks;
  }

// Method to set the selected week for the phone order page
  void setSelectedPhoneOrderWeek(String week) {
    selectedPhoneOrderWeek = week;
    notifyListeners(); // Notify widgets of changes
  }

  DateTime? selectedTicketFromDateGM;

  void fromDateTicketGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedTicketFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedTicketFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedTicketToDateGM;

  void toDateTicketGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedTicketToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedTicketToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedTicketStartDateGM;
  DateTime? selectedTicketEndDateGM;

  void weekFromDateTicketGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedTicketStartDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedTicketStartDateGM =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
      selectedTicketEndDateGM =
          selectedTicketStartDateGM!.add(Duration(days: 6));
      notifyListeners(); // Notify widgets of changes
    }
  }

  DateTime? selectedTicketMonthDateGM;

  // DateTime? selectedTicketStartDateGM;
  // DateTime? selectedTicketEndDateGM;
  //
  // void weekFromDateTicketGM(BuildContext context) async {
  //   DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDate: selectedTicketStartDateGM ?? DateTime.now(),
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime(2100),
  //   );
  //   if (pickedDate != null) {
  //     selectedTicketStartDateGM = pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
  //     selectedTicketEndDateGM = selectedTicketStartDateGM!.add(Duration(days: 6));
  //     notifyListeners(); // Notify widgets of changes
  //   }
  // }

  // Selected month (DateTime)
  String? selectedWeek; // Selected week (String)

  // Method to pick a month
  void monthDateTicketGM(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: selectedTicketMonthDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedTicketMonthDateGM =
          pickedDate; // Store the selected month and year
      selectedWeek = null; // Reset selected week when a new month is selected
      notifyListeners(); // Notify widgets of changes
    }
  }

  // Method to calculate weeks of the selected month
  List<String> getWeeksInMonth(DateTime selectedDate) {
    List<String> weeks = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);

    DateTime currentWeekStart = firstDayOfMonth;
    while (currentWeekStart.isBefore(lastDayOfMonth)) {
      DateTime currentWeekEnd = currentWeekStart.add(Duration(days: 6));
      if (currentWeekEnd.isAfter(lastDayOfMonth)) {
        currentWeekEnd = lastDayOfMonth;
      }
      weeks.add(
          "${DateFormat('dd MMM').format(currentWeekStart)} - ${DateFormat('dd MMM').format(currentWeekEnd)}");
      currentWeekStart = currentWeekEnd.add(Duration(days: 1));
    }
    return weeks;
  }

  // Method to set the selected week
  void setSelectedWeek(String week) {
    selectedWeek = week;
    notifyListeners(); // Notify widgets of changes
  }

  DateTime? selectedSplitFromDate;

  void fromDateSplitAccount(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedSplitToDate;

  void toDateSplitAccount(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedSplitStartDate;
  DateTime? selectedSplitEndDate;

  void weekFromDateSplitAccount(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitStartDate =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
      selectedSplitEndDate = selectedSplitStartDate!.add(Duration(days: 6));
      notifyListeners(); // Notify widgets of changes
    }
  }

  DateTime? selectedSplitMonthDate;

  void monthDateSplitAccount(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitMonthDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Set the selected date to the first day of the selected month
      selectedSplitMonthDate = DateTime(pickedDate.year, pickedDate.month, 1);
      notifyListeners(); // Notify widgets of changes
    }
  }

  // Get the first and last day of the selected month
  DateTime getSplitMonthStartDate() {
    if (selectedSplitMonthDate != null) {
      return DateTime(
          selectedSplitMonthDate!.year, selectedSplitMonthDate!.month, 1);
    }
    return DateTime.now();
  }

  DateTime getSplitMonthEndDate() {
    if (selectedSplitMonthDate != null) {
      return DateTime(
          selectedSplitMonthDate!.year, selectedSplitMonthDate!.month + 1, 0);
    }
    return DateTime.now();
  }

  // Split Account Date Section In GM

  DateTime? selectedSplitFromDateGM;

  void fromDateSplitAccountGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitFromDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitFromDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedSplitToDateGM;

  void toDateSplitAccountGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedSplitToDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitToDateGM = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime?
      selectedSplitAmountMonthDateGM; // Selected month (DateTime) for split amount
  String? selectedSplitAmountWeek; // Selected week (String) for split amount

// Method to pick a month for split amount
  void monthDateSplitAmount(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: selectedSplitAmountMonthDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedSplitAmountMonthDateGM =
          pickedDate; // Store the selected month and year for split amount
      selectedSplitAmountWeek =
          null; // Reset selected week when a new month is selected
      notifyListeners(); // Notify widgets of changes
    }
  }

// Method to calculate weeks of the selected month for split amount
  List<String> getWeeksInSplitAmountMonth(DateTime selectedDate) {
    List<String> weeks = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);

    DateTime currentWeekStart = firstDayOfMonth;
    while (currentWeekStart.isBefore(lastDayOfMonth)) {
      DateTime currentWeekEnd = currentWeekStart.add(Duration(days: 6));
      if (currentWeekEnd.isAfter(lastDayOfMonth)) {
        currentWeekEnd = lastDayOfMonth;
      }
      weeks.add(
          "${DateFormat('dd MMM').format(currentWeekStart)} - ${DateFormat('dd MMM').format(currentWeekEnd)}");
      currentWeekStart = currentWeekEnd.add(Duration(days: 1));
    }
    return weeks;
  }

// Method to set the selected week for split amount
  void setSelectedSplitAmountWeek(String week) {
    selectedSplitAmountWeek = week;
    notifyListeners(); // Notify widgets of changes
  }

  DateTime? selectedCashierDate;

  void dateCashier(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedCashierDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedCashierDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedPendingTaskFromDate;

  void fromDatePendingTask(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPendingTaskFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPendingTaskFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedPendingTaskToDate;

  void toDatePendingtask(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPendingTaskToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPendingTaskToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedPendingStartDate;
  DateTime? selectedPendingEndDate;

  void weekFromDatePendingTask(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPendingStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedPendingStartDate =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
      selectedPendingEndDate = selectedPendingStartDate!.add(Duration(days: 6));
      notifyListeners(); // Notify widgets of changes
    }
  }

  DateTime? selectedPendingMonthDate;

  void monthDatePendingTask(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedPendingMonthDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Set the selected date to the first day of the selected month
      selectedPendingMonthDate = DateTime(pickedDate.year, pickedDate.month, 1);
      notifyListeners(); // Notify widgets of changes
    }
  }

  // Get the first and last day of the selected month
  DateTime getPendingMonthStartDate() {
    if (selectedPendingMonthDate != null) {
      return DateTime(
          selectedPendingMonthDate!.year, selectedPendingMonthDate!.month, 1);
    }
    return DateTime.now();
  }

  DateTime getPendingMonthEndDate() {
    if (selectedPendingMonthDate != null) {
      return DateTime(selectedPendingMonthDate!.year,
          selectedPendingMonthDate!.month + 1, 0);
    }
    return DateTime.now();
  }

  DateTime? selectedServiceReportFromDate;

  void fromDateServiceReport(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedServiceReportFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedServiceReportFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedServiceReportToDate;

  void toDateServiceReport(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedServiceReportToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedServiceReportToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedStatusFromDate;

  void fromDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedStatusToDate;

  void toDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedFromDateNew;

  void selectedLocFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedFromDateNew ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedFromDateNew = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedToDateNew;

  void selectedLocToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedToDateNew ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedToDateNew = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedStartDate;
  DateTime? selectedEndDate;

  void selectLocWeekFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStartDate =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));
      selectedEndDate = selectedStartDate!.add(Duration(days: 6));
      notifyListeners(); // Notify widgets of changes
    }
  }

  DateTime? selectedMonthDateNew;

  void selectedLocMonthDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedMonthDateNew ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Set the selected date to the first day of the selected month
      selectedMonthDateNew = DateTime(pickedDate.year, pickedDate.month, 1);
      notifyListeners(); // Notify widgets of changes
    }
  }

  // Get the first and last day of the selected month
  DateTime getMonthStartDate() {
    if (selectedMonthDateNew != null) {
      return DateTime(
          selectedMonthDateNew!.year, selectedMonthDateNew!.month, 1);
    }
    return DateTime.now();
  }

  DateTime getMonthEndDate() {
    if (selectedMonthDateNew != null) {
      return DateTime(
          selectedMonthDateNew!.year, selectedMonthDateNew!.month + 1, 0);
    }
    return DateTime.now();
  }

  DateTime? selectedShiftFromDate;

  void selectedLocFromDateGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedShiftFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedShiftFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedShiftToDate;

  void selectedLocToDateGM(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedShiftToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedShiftToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedLocShiftedMonthDateGM; // Selected month (DateTime)
  String? selectedLocShiftedWeek; // Selected week (String)

// Method to pick a month for the LocShifted page
  void locShiftedMonthPicker(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: selectedLocShiftedMonthDateGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedLocShiftedMonthDateGM =
          pickedDate; // Store the selected month and year
      selectedLocShiftedWeek =
          null; // Reset selected week when a new month is selected
      notifyListeners(); // Notify widgets of changes
    }
  }

// Method to calculate weeks for the selected month for the LocShifted page
  List<String> calculateLocShiftedWeeks(DateTime selectedDate) {
    List<String> weeks = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);

    DateTime currentWeekStart = firstDayOfMonth;
    while (currentWeekStart.isBefore(lastDayOfMonth)) {
      DateTime currentWeekEnd = currentWeekStart.add(Duration(days: 6));
      if (currentWeekEnd.isAfter(lastDayOfMonth)) {
        currentWeekEnd = lastDayOfMonth;
      }
      weeks.add(
          "${DateFormat('dd MMM').format(currentWeekStart)} - ${DateFormat('dd MMM').format(currentWeekEnd)}");
      currentWeekStart = currentWeekEnd.add(Duration(days: 1));
    }
    return weeks;
  }

// Method to set the selected week for the LocShifted page
  void setSelectedLocShiftedWeek(String week) {
    selectedLocShiftedWeek = week;
    notifyListeners(); // Notify widgets of changes
  }

  String get formattedCusFromDate {
    if (_selectedCusFromDate != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedCusFromDate!);
    }
    return 'From Date';
  }

  String get formattedCusToDate {
    if (_selectedCusToDate != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedCusToDate!);
    }
    return 'To Date';
  }

  String get formattedCusWeek {
    if (_selectedCusWeek != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedCusWeek!);
    }
    return 'Select Week';
  }

  String get formattedCusMonth {
    if (_selectedCusMonth != null) {
      return DateFormat('dd/MM/yyyy').format(_selectedCusMonth!);
    }
    return 'Select Month';
  }

  void rePlayCus() {
    _selectedCusFromDate = null;
    _selectedCusToDate = null;
    _selectedCusWeek = null;
    _selectedCusMonth = null;

    selectedRegionNotifier.value = null;
    selectedRouteNotifier.value = null;

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    notifyListeners();
  }

  void rePlayPhone() {
    _selectedCusFromDate = null;
    _selectedCusToDate = null;
    _selectedCusWeek = null;
    _selectedCusMonth = null;

    selectedRegionNotifier.value = null;
    selectedRouteNotifier.value = null;
    selectedProductNotifier.value = null;

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    notifyListeners();
  }

  /// Selected category for pending task
  String _selectedPTCategory = "Call Back";

  String get selectedPTCategory => _selectedPTCategory;

  void setSelectedCategory(String category) {
    _selectedPTCategory = category;
    notifyListeners();
  }

  ///navigation
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  /// Selected category for pending task assignedtocallcenter
  String _selectedPTACCategory = "Tickets Raised";

  String get selectedPTACCategory => _selectedPTACCategory;

  void setSelectedPTACCCategory(String category) {
    _selectedPTACCategory = category;
    notifyListeners();
  }

  ///provider for customers in SalesManager

  bool _isWhatsAppSame = false;

  bool get isWhatsAppSame => _isWhatsAppSame;

  void setWhatsAppSame(bool value) {
    _isWhatsAppSame = value;
    notifyListeners();
  }

  ///date picker from/to date for Customers in Salesmanager
  DateTime? fromDateCustomer;
  DateTime? toDateCustomer;

  Future<void> pickDate(BuildContext context, bool isFromDate) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2100);

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: isFromDate
          ? fromDateCustomer ?? initialDate
          : toDateCustomer ?? initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (selectedDate != null) {
      if (isFromDate) {
        fromDateCustomer = selectedDate;
      } else {
        toDateCustomer = selectedDate;
      }
      notifyListeners();
    }
  }

  void clearDates() {
    fromDateCustomer = null;
    toDateCustomer = null;
    notifyListeners();
  }

  /// customer home screen tabs
  String _selectedCustomerCategory = "Active Customers";

  String get selectedCustomerCategory => _selectedCustomerCategory;

  final int _selectedCustomerPageIndex = 0;

  int get selectedCustomerPageIndex => _selectedCustomerPageIndex;

  // Update the selected category
  void setCustomerCategory(String category) {
    _selectedCustomerCategory = category;
    notifyListeners();
  }

  String _selectedDriverCategory = "Active ";

  String get selectedDriverCategory => _selectedDriverCategory;

  final int _selectedDriverPageIndex = 0;

  int get selectedDriverPageIndex => _selectedDriverPageIndex;

  // Update the selected category
  void setDriverCategory(String category) {
    _selectedDriverCategory = category;
    notifyListeners();
  }

  String _selectedExecutiveCategory = "Active ";

  String get selectedExecutiveCategory => _selectedExecutiveCategory;

  void SetExecutiveCategory(String category) {
    _selectedExecutiveCategory = category;
    notifyListeners();
  }

  /// counter for customer in sales manager
  int _counter = 0;

  int get counter => _counter;

  void increment() {
    _counter++;
    notifyListeners();
  }

  void decrement() {
    if (_counter > 0) {
      _counter--;
    }
    notifyListeners();
  }

  //salesman homescreen
  /// customer home screen tabs
  String _selectedSalesMenCategory = "Active";

  String get selectedSalesMenCategory => _selectedSalesMenCategory;

  final int _selectedSalesMenPageIndex = 0;

  int get selectedSalesMenPageIndex => _selectedSalesMenPageIndex;

  void setSalesMenCategory(String category) {
    _selectedSalesMenCategory = category;
    notifyListeners();
  }

  ///tabs for routehomeScreen in SalesManager

  /// customer home screen tabs
  String _selectedRouteCategory = "Normal View";

  String get selectedRouteCategory => _selectedRouteCategory;
  String _selectedFocScreenCategory = "Pending";

  String get selectedFocScreenCategory => _selectedFocScreenCategory;
  final int _selectedRoutePageIndex = 0;

  int get selectedRoutePageIndex => _selectedRoutePageIndex;

  void setRouteCategory(String category) {
    _selectedRouteCategory = category;
    notifyListeners();
  }

  void setFocScreenCategory(String category) {
    _selectedFocScreenCategory = category;
    notifyListeners();
  }

  String _selectedRouteCategoryForMissingOrExcessAdjust = "Missing";

  String get selectedRouteCategoryForMissingOrExcessAdjust =>
      _selectedRouteCategoryForMissingOrExcessAdjust;

  final int _selectedRoutePageIndexForMissingOrExcessAdjust = 0;

  int get selectedRoutePageIndexForMissingOrExcessAdjust =>
      _selectedRoutePageIndexForMissingOrExcessAdjust;

  void setRouteCategoryForMissingOrExcessAdjust(String category) {
    _selectedRouteCategoryForMissingOrExcessAdjust = category;
    notifyListeners();
  }

  String _selectedRouteCategoryForAssignedToMe = "Pending";

  String get selectedRouteCategoryForAssignedToMe =>
      _selectedRouteCategoryForAssignedToMe;

  final int _selectedRouteForAssignedToMePageIndex = 0;

  int get selectedRouteForAssignedToMePageIndex =>
      _selectedRouteForAssignedToMePageIndex;

  void setRouteForAssignedToMeCategory(String category) {
    _selectedRouteCategoryForAssignedToMe = category;
    notifyListeners();
  }

  ///validation Error
  final Map<String, String?> _errorMessages = {};

  String? getErrorMessage(String fieldKey) => _errorMessages[fieldKey];

  void updateErrorMessage(
      String fieldKey, String? Function(String?) validator, String value) {
    final errorMessage = validator(value);
    if (_errorMessages[fieldKey] != errorMessage) {
      _errorMessages[fieldKey] = errorMessage;
      notifyListeners();
    }
  }

  bool validateAllFields(List<String> fieldKeys) {
    bool isValid = true;
    for (var key in fieldKeys) {
      if (_errorMessages[key] != null) {
        isValid = false;
        break;
      }
    }
    return isValid;
  }

  void clearAllErrors() {
    _errorMessages.clear();
    notifyListeners();
  }

  double currentPercent = 18.00;

  void updatePercent(double newPercent) {
    currentPercent = newPercent;
    notifyListeners();
  }

  List<ProgressBarItem> progressBars = [
    ProgressBarItem(percentage1: 60.0, percentage2: 00.0, percentage3: 40.0),
    ProgressBarItem(percentage1: 10.0, percentage2: 60.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 20.0, percentage2: 60.0, percentage3: 20.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 40.0, percentage3: 20.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 40.0, percentage3: 00.0),
  ];

  /// Route

  List<ProgressBarItem> progressBarsForRoute = [
    ProgressBarItem(percentage1: 28.0, percentage2: 00.0, percentage3: 32.0),
    ProgressBarItem(percentage1: 60.0, percentage2: 112.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 200.0, percentage2: 60.0, percentage3: 300.0),
    ProgressBarItem(percentage1: 60.0, percentage2: 00.0, percentage3: 122.0),
  ];

  List<ProgressBarItem> routeProgressBars = [
    ProgressBarItem(percentage1: 60.0, percentage2: 00.0, percentage3: 40.0),
    ProgressBarItem(percentage1: 50.0, percentage2: 00.0, percentage3: 50.0),
    ProgressBarItem(percentage1: 20.0, percentage2: 00.0, percentage3: 80.0),
    ProgressBarItem(percentage1: 70.0, percentage2: 10.0, percentage3: 20.0),
    ProgressBarItem(percentage1: 55.0, percentage2: 20.0, percentage3: 25.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 60.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 10.0, percentage3: 50.0),
    ProgressBarItem(percentage1: 55.0, percentage2: 05.0, percentage3: 40.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 60.0),
  ];
  List<String> routeName = [
    "Route 1",
    "Route 2",
    "Route 3",
    "Route 4",
    "Route 5",
    "Route 6",
    "Route 7",
    "Route 8",
    "Route 9",
  ];

  // Method to update a specific progress bar item
  void setPercentages(int index, double p1, double p2, double p3) {
    progressBars[index].percentage1 = p1;
    progressBars[index].percentage2 = p2;
    progressBars[index].percentage3 = p3;
    notifyListeners(); // Notify the UI to update
  }

  String selectedCategoryForAssignedToMe = "New";

  void onCategorySelected(String category) {
    selectedCategoryForAssignedToMe = category;
    notifyListeners();
  }

  void selectCategory(String category) {
    selectedCategoryForAssignedToMe = category;
    onCategorySelected(category);
    notifyListeners();
  }

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DateTime? selectedFromDateSalesManager;
  DateTime? selectedToDateSalesManager;

  Future<void> selectFromDate(BuildContext context) async {
    final dateProvider = Provider.of<MainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateSalesManager) {
      dateProvider.salesManagerFromDate(picked); // Update the date via provider
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final dateProvider = Provider.of<MainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateSalesManager) {
      dateProvider.salesManagerToDate(picked); // Update the date via provider
    }
  }

  TextEditingController salesManagerHomeScreenFromDateController =
      TextEditingController();
  TextEditingController salesManagerHomeScreenToDateController =
      TextEditingController();

  DateTime? salesManagerHomeScreenSelectedFromDate;
  DateTime? salesManagerHomeScreenSelectedToDate;

  Future<void> salesManagerHomeScreenSelectFromDate(
      BuildContext context) async {
    final dateProvider = Provider.of<MainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.salesManagerHomeScreenSelectedFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null &&
        picked != dateProvider.salesManagerHomeScreenSelectedFromDate) {
      dateProvider.salesManagerHomeScreenUpdateFromDate(
          picked); // Update the date via provider
    }
  }

  Future<void> salesManagerHomeScreenSelectToDate(BuildContext context) async {
    final dateProvider = Provider.of<MainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.salesManagerHomeScreenSelectedToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null &&
        picked != dateProvider.salesManagerHomeScreenSelectedToDate) {
      dateProvider.salesManagerHomeScreenUpdateToDate(
          picked); // Update the date via provider
    }
  }

  void salesManagerHomeScreenUpdateFromDate(DateTime? date) {
    salesManagerHomeScreenSelectedFromDate = date;
    notifyListeners();
  }

  void salesManagerHomeScreenUpdateToDate(DateTime? date) {
    salesManagerHomeScreenSelectedToDate = date;
    notifyListeners();
  }

  void salesManagerFromDate(DateTime? date) {
    selectedFromDateSalesManager = date;
    notifyListeners();
  }

  void salesManagerToDate(DateTime? date) {
    selectedToDateSalesManager = date;
    notifyListeners();
  }

  int bottleCount = 0;

  void incrementBottle(int count) {
    bottleCount++;
    notifyListeners();
  }

  void decrementBottle(int count) {
    if (bottleCount > 0) {
      bottleCount--;
    }
    notifyListeners();
  }

  String _selectedSalesManagerCategory = "New";

  String get selectedSalesManagerCategory => _selectedSalesManagerCategory;

  int _selectedSalesManagerPageIndex = 0;

  int get selectedSalesManagerPageIndex => _selectedSalesManagerPageIndex;

  void setSalesManagerCategory(String category) {
    _selectedSalesManagerCategory = category;
    notifyListeners();
  }

  // Update the selected page index (for page navigation)
  void setSalesManagerPageIndex(int index) {
    _selectedSalesManagerPageIndex = index;
    notifyListeners();
  }

  List<ServiceAgreementModelForSalesmanager> serviceAgreementsBySalesManager =
      [];
  List<ServiceAgreementModelForSalesmanager>
      filterserviceAgreementsBySalesManager = [];
  void toggleExtra(int index) {
    for (int i = 0; i < serviceAgreementsBySalesManager.length; i++) {
      serviceAgreementsBySalesManager[i].isExpanded =
          i == index ? !serviceAgreementsBySalesManager[i].isExpanded : false;
    }
    notifyListeners();
  }

  bool isExtraExpanded(int index) => _isExpandedList[index];
  bool isCancelExpanded(int index) => _isExpandedList[index];
  bool isLostExpanded(int index) => _isExpandedList[index];
  bool isReturnExpanded(int index) => _isExpandedList[index];
  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  void toggleLost(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleReturn(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleCancel(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  String serviceAgreementCategory = "Extra";

  String _selectDateExtra = ''; // Default to current date

// Getter
  String get selectDateExtra => _selectDateExtra;
  void updateSelectDateExtra(DateTime date) {
    _selectDateExtra = DateFormat('dd/MM/yyyy').format(date);
    notifyListeners();
  }

  List<String> regionRoutes = ['ALL'];
  String? selectedRoute;
  Future<List<String>> fetchRoutesForRegion(String addedByRegionID) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('REGION_ID', isEqualTo: addedByRegionID)
          .get();

      final routes = <String>{};
      for (var doc in querySnapshot.docs) {
        final route = doc.data()['ROUTE_NUMBER'] as String?;
        if (route != null && route.isNotEmpty) {
          routes.add(route);
        }
      }

      final routeList = routes.toList()..sort();
      print('Fetched routes for region $addedByRegionID: $routeList');
      return routeList.isNotEmpty ? routeList : ['No Routes Available'];
    } catch (e) {
      print('Error fetching routes for region $addedByRegionID: $e');
      return ['Error Fetching Routes'];
    }
  }

  void setSelectedRoute(String? route) {
    if (route != null && regionRoutes.contains(route)) {
      selectedRoute = route;
      notifyListeners();
    }
  }

  String searchesQuery = '';
  void clearRouteFilter() {
    selectedRouteForFetch = "All";
    notifyListeners();
  }

  void searchServiceAgreementsSalesManagerCustomers(String query) {
    searchesQuery = query.toLowerCase().trim();
    print('Search Query: "$searchesQuery"'); // Debug

    print(
        'Full List Length: ${serviceAgreementsBySalesManager.length}'); // Debug

    if (searchesQuery.isEmpty) {
      if (currentRouteFilter != null && currentRouteFilter != "All") {
        filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
            .where((e) => e.route == currentRouteFilter)
            .toList();
      } else if (currentExecutiveFilterId != null &&
          currentExecutiveFilterId != "All") {
        filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
            .where((e) => e.addedById == currentExecutiveFilterId)
            .toList();
      } else {
        filterserviceAgreementsBySalesManager = [
          ...serviceAgreementsBySalesManager
        ];
      }
    } else {
      List<ServiceAgreementModelForSalesmanager> baseList = serviceAgreementsBySalesManager;
      if (currentRouteFilter != null && currentRouteFilter != "All") {
        baseList = serviceAgreementsBySalesManager
            .where((e) => e.route == currentRouteFilter)
            .toList();
      } else if (currentExecutiveFilterId != null &&
          currentExecutiveFilterId != "All") {
        baseList = serviceAgreementsBySalesManager
            .where((e) => e.addedById == currentExecutiveFilterId)
            .toList();
      }
      filterserviceAgreementsBySalesManager =
          baseList.where((customer) {
        final nameMatch =
            (customer.customerName ?? '').toLowerCase().contains(searchesQuery);
        final phoneMatch =
            (customer.customerPhone ?? '').toLowerCase().contains(searchesQuery);
        final codeMatch =
            (customer.customerCode ?? '').toLowerCase().contains(searchesQuery);
        final idMatch =
            (customer.customerId ?? '').toLowerCase().contains(searchesQuery);
        return nameMatch || phoneMatch || codeMatch || idMatch;
      }).toList();
    }

    print(
        'Filtered List Length: ${filterserviceAgreementsBySalesManager.length}'); // Debug
    notifyListeners();
  }

  void searchServiceAgreementsSalesManagerCustomersGM(String query) {
    searchesQuery = query.toLowerCase().trim();
    if (searchesQuery.isEmpty) {
      filterserviceAgreementsBySalesManager = [
        ...serviceAgreementsBySalesManager
      ];
    } else {
      filterserviceAgreementsBySalesManager =
          serviceAgreementsBySalesManager.where((customer) {
        final nameMatch =
            (customer.customerName ?? '').toLowerCase().contains(searchesQuery);
        final phoneMatch =
            (customer.customerPhone ?? '').toLowerCase().contains(searchesQuery);
        final codeMatch =
            (customer.customerCode ?? '').toLowerCase().contains(searchesQuery);
        final idMatch =
            (customer.customerId ?? '').toLowerCase().contains(searchesQuery);
        return nameMatch || phoneMatch || codeMatch || idMatch;
      }).toList();
    }

    notifyListeners();
  }

  bool isLoadingService = false;
  int serviceAgreementPageSize = 20;
  int serviceAgreementCurrentPageIndex = 0;
  int serviceAgreementTotalPages = 0;
  int serviceAgreementDocCount = 0;
  final Map<int, DocumentSnapshot> _serviceAgreementPageCursors = {};
  String _lastServiceAgreementFilterSignature = '';
  TextEditingController agreementSearchController = TextEditingController();
  bool hideTotalCountBox = true;

  void setHideTotalCount(bool value) {
    hideTotalCountBox = !hideTotalCountBox;
    notifyListeners();
  }

  int countNewSA = 0;
  int countExtraSA = 0;
  int countReturnSA = 0;
  int countLostSA = 0;
  int countCancelSA = 0;

  Future<void> fetchServiceAgreementCountsForSalesManager(
    String addedByRegionId,
    DateTime startDate,
    DateTime endDate, {
    String? selectedRoute,
    String? selectedExecutiveId,
  }) async {
    try {
      final startOfDay = DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
      final endOfDay = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);

      var baseQuery = FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: addedByRegionId)
          .where('ADDED_BY_DATE_MILLIS', isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where('ADDED_BY_DATE_MILLIS', isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);

      if (selectedRoute != null && selectedRoute != "All") {
        baseQuery = baseQuery.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
      }

      if (selectedExecutiveId != null && selectedExecutiveId != "All") {
        baseQuery =
            baseQuery.where("ADDED_BY_ID", isEqualTo: selectedExecutiveId);
      }

      final queryWithOrder =
          baseQuery.orderBy('ADDED_BY_DATE_MILLIS', descending: true);

      final countNew = await queryWithOrder
          .where("AGREEMENT_TYPE", isEqualTo: "NEW")
          .count()
          .get();
      final countExtra = await queryWithOrder
          .where("AGREEMENT_TYPE", isEqualTo: "EXTRA")
          .count()
          .get();
      final countReturn = await queryWithOrder
          .where("AGREEMENT_TYPE", isEqualTo: "RETURN")
          .count()
          .get();
      final countLost = await queryWithOrder
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .count()
          .get();
      final countCancel = await queryWithOrder
          .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
          .count()
          .get();

      countNewSA = countNew.count ?? 0;
      countExtraSA = countExtra.count ?? 0;
      countReturnSA = countReturn.count ?? 0;
      countLostSA = countLost.count ?? 0;
      countCancelSA = countCancel.count ?? 0;
      notifyListeners();
    } catch (e) {
      print("Error fetching total counts: $e");
    }
  }

  /// old fucntion
//   Future<void> fetchServiceAgreementsForSalesManager(
//       String addedByRegionId,
//       String agreementType,
//       DateTime startDate,
//       DateTime endDate,
//       ) async {
//     fetchServiceAgreementCountsForSalesManager(
//         addedByRegionId, startDate, endDate);
//     print("typeeeeeeeeeeeeeeeeeeeee" + agreementType);
//     print("regionId..................." + addedByRegionId);
//     print("Searching from: $startDate"); // Debug
//     print("Searching to: $endDate");
//     try {
//       // Clear previous data
//       isLoadingService = true;
//       notifyListeners();
//       serviceAgreementsBySalesManager.clear();
//       filterserviceAgreementsBySalesManager.clear();
//
//       final billQuerySnapshot = await FirebaseFirestore.instance
//           .collection("SERVICE_AGREEMENTS")
//           .where("REGION_ID", isEqualTo: addedByRegionId)
//           .where("AGREEMENT_TYPE", isEqualTo: agreementType)
//           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
//           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
//           .orderBy('ADDED_BY_DATE', descending: true)
//           .get();
//
//       // Process documents if available
//       if (billQuerySnapshot.docs.isNotEmpty) {
//         for (var doc in billQuerySnapshot.docs) {
//           print("Document Data: ${doc.data()}"); // Debug print
//           final map = doc.data();
//
//           // Parse products (only 'Accessories' category)
//           final Map<String, ProductsModel> products = {};
//           if (map['PRODUCTS'] != null &&
//               map['PRODUCTS'] is Map<String, dynamic>) {
//             final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
//             for (var entry in productsMap.entries) {
//               final value = entry.value;
//               if (value is Map<String, dynamic> &&
//                   value["CATEGORY"] == 'Accessories') {
//                 products[entry.key] = ProductsModel.fromMap(value);
//               }
//             }
//           }
//
//           // Parse five gallon bottle info
//           FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
//             deposit: 0,
//             facility: 0,
//             totalPrice: 0,
//             totalCount: 0,
//             depositPrice: 0,
//             facilityPrice: 0,
//           );
//           if (map['FIVE_GALLON_BOTTLE'] != null &&
//               map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
//             try {
//               fiveGallonBottle =
//                   FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
//             } catch (e) {
//               print('Error parsing FIVE_GALLON_BOTTLE: $e');
//             }
//           }
//           int safeInt(dynamic value) {
//             if (value == null) return 0;
//             if (value is int) return value;
//             if (value is double) return value.toInt();
//             if (value is String) return int.tryParse(value) ?? 0;
//             return 0;
//           }
//
//           double safeDouble(dynamic value) {
//             if (value == null) return 0.0;
//             if (value is double) return value;
//             if (value is int) return value.toDouble();
//             if (value is String) return double.tryParse(value) ?? 0.0;
//             return 0.0;
//           }
//
//           // Create and add service agreement
//           serviceAgreementsBySalesManager
//               .add(ServiceAgreementModelForSalesmanager(
//             agreementId: map["AGREEMENT_ID"] ?? '',
//             billId: map["BILL_ID"] ?? '',
//             customerId: map["CUSTOMER_ID"] ?? '',
//             customerName: map["CUSTOMER_NAME"] ?? '',
//             customerPhone: map["CUSTOMER_PHONE"] ?? '',
//             agreementType: map["AGREEMENT_TYPE"] ?? '',
//             buildingName: map["BUILDING_NAME"] ?? '',
//             buildingNumber: map["BUILDING_NUMBER"] ?? '',
//             buildingId: map["BUILDING_ID"] ?? '',
//             region: map["REGION"] ?? '',
//             landMark: map["LANDMARK"] ?? "",
//             roomNumber: map["ROOM_NUMBER"] ?? '',
//             route: map["ROUTE_NUMBER"] ?? '',
//             floor: map["FLOOR"] ?? '',
//             addedDate: (map["ADDED_BY_DATE"] as Timestamp).toDate(),
//             fiveGallonBottle: fiveGallonBottle,
//             products: products,
//             isExpanded: false,
//             totalPrice: safeDouble(map["TOTAL_PRICE"]),
//             serviceDay: map["DELIVERY_DAY"] ?? '',
//             email: map["EMAIL_ID"] ?? '',
//             addedByName: map['ADDED_BY_NAME'] ?? '',
//             addedBy: map['ADDED_ADMIN_TYPE'] ?? '',
//             regionId: map["REGION_ID"] ?? '',
//             trn: map['TRN_NUMBER'] ?? '',
//             focBottles: safeInt(map["FOC_BOTTLES"]),
//           ));
//         }
//
//         // Copy to filtered list
//         filterserviceAgreementsBySalesManager = [
//           ...serviceAgreementsBySalesManager
//         ];
//         print(
//             "Total Agreements Fetched: ${serviceAgreementsBySalesManager.length}");
//         print(
//             "Filtered Agreements Count: ${filterserviceAgreementsBySalesManager.length}");
//       } else {
//         print(
//             "No service agreements found for region: $addedByRegionId : $agreementType");
//       }
//     } catch (e) {
//       print("Error fetching service agreements: $e");
//       regionRoutes = ['Error Fetching Routes'];
//       selectedRoute = null;
//     } finally {
//       isLoadingService = false;
//       notifyListeners();
//     }
//   }

  String? currentRouteFilter;
  String? currentExecutiveFilterId;
  String? currentExecutiveFilterName;
  DateTime? currentStartDate;
  DateTime? currentEndDate;
  String? currentRegionId;

  // Future<void> fetchServiceAgreementsForSalesManager(
  //   String addedByRegionId,
  //   String agreementType,
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   currentRegionId = addedByRegionId;
  //   currentStartDate = startDate;
  //   currentEndDate = endDate;

  //   fetchServiceAgreementCountsForSalesManager(
  //       addedByRegionId, startDate, endDate,
  //       selectedRoute: currentRouteFilter,
  //       selectedExecutiveId: currentExecutiveFilterId);

  //   print("typeeeeeeeeeeeeeeeeeeeee" + agreementType);
  //   print("regionId..................." + addedByRegionId);
  //   print("Searching from: $startDate");
  //   print("Searching to: $endDate");

  //   try {
  //     isLoadingService = true;
  //     notifyListeners();

  //     serviceAgreementsBySalesManager.clear();
  //     filterserviceAgreementsBySalesManager.clear();

  //     final billQuerySnapshot = await FirebaseFirestore.instance
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("REGION_ID", isEqualTo: addedByRegionId)
  //         .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //         .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //         .orderBy('ADDED_BY_DATE', descending: true)
  //         .get();

  //     final docs = billQuerySnapshot.docs.where((doc) {
  //       final type = doc.data()['AGREEMENT_TYPE'];
  //       return ["NEW", "EXTRA", "LOST", "CANCEL", "RETURN"].contains(type);
  //     }).toList();

  //     /// SAFE INT
  //     int safeInt(dynamic value) {
  //       if (value == null) return 0;
  //       if (value is int) return value;
  //       if (value is double) return value.toInt();
  //       if (value is String) return int.tryParse(value) ?? 0;
  //       return 0;
  //     }

  //     /// SAFE DOUBLE
  //     double safeDouble(dynamic value) {
  //       if (value == null) return 0.0;
  //       if (value is double) return value;
  //       if (value is int) return value.toDouble();
  //       if (value is String) return double.tryParse(value) ?? 0.0;
  //       return 0.0;
  //     }

  //     /// SAFE STRING (Fix for List<dynamic>)
  //     String safeString(dynamic value) {
  //       if (value == null) return '';
  //       if (value is String) return value;
  //       if (value is List) return value.join(', ');
  //       return value.toString();
  //     }

  //     /// SAFE TIMESTAMP (Fix for null Timestamp)
  //     DateTime safeTimestamp(dynamic value) {
  //       if (value == null) return DateTime.now();
  //       if (value is Timestamp) return value.toDate();
  //       if (value is DateTime) return value;
  //       return DateTime.now();
  //     }

  //     if (billQuerySnapshot.docs.isNotEmpty) {
  //       for (var doc in billQuerySnapshot.docs) {
  //         final map = doc.data();

  //         try {
  //           // Parse products (only 'Accessories' category)
  //           final Map<String, ProductsModel> products = {};

  //           if (map['PRODUCTS'] != null &&
  //               map['PRODUCTS'] is Map<String, dynamic>) {
  //             final productsMap = map['PRODUCTS'] as Map<String, dynamic>;

  //             for (var entry in productsMap.entries) {
  //               final value = entry.value;

  //               if (value is Map<String, dynamic> &&
  //                   value["CATEGORY"] == 'Accessories') {
  //                 products[entry.key] = ProductsModel.fromMap(value);
  //               }
  //             }
  //           }

  //           /// FIVE GALLON BOTTLE
  //           FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
  //             deposit: 0,
  //             facility: 0,
  //             totalPrice: 0,
  //             totalCount: 0,
  //             depositPrice: 0,
  //             facilityPrice: 0,
  //           );

  //           if (map['FIVE_GALLON_BOTTLE'] != null &&
  //               map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
  //             try {
  //               fiveGallonBottle =
  //                   FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
  //             } catch (e) {
  //               print('Error parsing FIVE_GALLON_BOTTLE: $e');
  //             }
  //           }

  //           /// ADD AGREEMENT

  //           serviceAgreementsBySalesManager
  //               .add(ServiceAgreementModelForSalesmanager(
  //             agreementId: safeString(map["AGREEMENT_ID"]),
  //             billId: safeString(map["BILL_ID"]),
  //             customerId: safeString(map["CUSTOMER_ID"]),
  //             customerName: safeString(map["CUSTOMER_NAME"]),
  //             customerPhone: safeString(map["CUSTOMER_PHONE"]),
  //             agreementType: safeString(map["AGREEMENT_TYPE"]),
  //             buildingName: safeString(map["BUILDING_NAME"]),
  //             buildingNumber: safeString(map["BUILDING_NUMBER"]),
  //             buildingId: safeString(map["BUILDING_ID"]),
  //             region: safeString(map["REGION"]),
  //             landMark: safeString(map["LANDMARK"]),
  //             roomNumber: safeString(map["ROOM_NUMBER"]),
  //             route: safeString(map["ROUTE_NUMBER"]),
  //             floor: safeString(map["FLOOR"]),
  //             addedDate:
  //                 safeTimestamp(map["ADDED_BY_DATE"] ?? map["ADDED_DATE"]),
  //             fiveGallonBottle: fiveGallonBottle,
  //             products: products,
  //             isExpanded: false,
  //             totalPrice: safeDouble(map["TOTAL_PRICE"]),
  //             serviceDay: map["DELIVERY_DAY"] is List
  //                 ? List<dynamic>.from(map["DELIVERY_DAY"])
  //                 : (map["DELIVERY_DAY"] != null
  //                     ? [map["DELIVERY_DAY"].toString()]
  //                     : []),
  //             email: safeString(map["EMAIL_ID"]),
  //             addedByName: safeString(map['ADDED_BY_NAME']),
  //             addedBy: safeString(map['ADDED_ADMIN_TYPE']),
  //             regionId: safeString(map["REGION_ID"]),
  //             trn: safeString(map['TRN_NUMBER']),
  //             focBottles: safeInt(map["FOC_BOTTLES"]),
  //             addedById: map['ADDED_BY_ID'] ?? '',
  //             productStatus: safeString(map["PRODUCT_STATUS"]),
  //           ));
  //         } catch (e) {
  //           log("Error parsing service agreement: $e");
  //           continue;
  //         }
  //       }

  //       /// COPY TO FILTER LIST
  //       if (currentRouteFilter != null && currentRouteFilter != "All") {
  //         filterserviceAgreementsBySalesManager =
  //             serviceAgreementsBySalesManager
  //                 .where((e) => e.route == currentRouteFilter)
  //                 .toSet()
  //                 .toList();
  //       } else if (currentExecutiveFilterId != null &&
  //           currentExecutiveFilterId != "All") {
  //         filterserviceAgreementsBySalesManager =
  //             serviceAgreementsBySalesManager
  //                 .where((e) => e.addedById == currentExecutiveFilterId)
  //                 .toSet()
  //                 .toList();
  //       } else {
  //         filterserviceAgreementsBySalesManager = [
  //           ...serviceAgreementsBySalesManager
  //         ];
  //       }
  //       print(
  //           "Total Agreements Fetched: ${serviceAgreementsBySalesManager.length}");
  //       print(
  //           "Filtered Agreements Count: ${filterserviceAgreementsBySalesManager.length}");
  //     } else {
  //       print(
  //           "No service agreements found for region: $addedByRegionId : $agreementType");
  //     }
  //   } catch (e) {
  //     print("Error fetching service agreements: $e");

  //     regionRoutes = ['Error Fetching Routes'];
  //     selectedRoute = null;
  //   } finally {
  //     isLoadingService = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchServiceAgreementsForSalesManager(
    String addedByRegionId,
    String agreementType,
    DateTime startDate,
    DateTime endDate, {
    int page = 0,
    String? queryText,
  }) async {
    currentRegionId = addedByRegionId;
    currentStartDate = startDate;
    currentEndDate = endDate;

    fetchServiceAgreementCountsForSalesManager(
        addedByRegionId, startDate, endDate,
        selectedRoute: currentRouteFilter,
        selectedExecutiveId: currentExecutiveFilterId);

    print("fetchServiceAgreementsForSalesManager called");
    print("regionId: $addedByRegionId");
    print("agreementType: $agreementType");
    print("startDate: $startDate");
    print("endDate: $endDate");

    final startOfDay = DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    final endOfDay = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);

    final signature = [
      addedByRegionId,
      agreementType,
      startDate.toIso8601String(),
      endDate.toIso8601String(),
      queryText ?? '',
    ].join('|');

    if (signature != _lastServiceAgreementFilterSignature) {
      _serviceAgreementPageCursors.clear();
      _lastServiceAgreementFilterSignature = signature;
    }

    try {
      isLoadingService = true;
      notifyListeners();

      serviceAgreementsBySalesManager.clear();
      filterserviceAgreementsBySalesManager.clear();

      int startPage = 0;
      DocumentSnapshot? startAfterDoc;
      for (int p = page - 1; p >= 0; p--) {
        if (_serviceAgreementPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _serviceAgreementPageCursors[p];
          break;
        }
      }

      List<QueryDocumentSnapshot> targetPageDocs = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        Query query = FirebaseFirestore.instance
            .collection('SERVICE_AGREEMENTS')
            .where('REGION_ID', isEqualTo: addedByRegionId)
            .where('AGREEMENT_TYPE', isEqualTo: agreementType);

        query = query
            .where("ADDED_BY_DATE_MILLIS",
                isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
            .where("ADDED_BY_DATE_MILLIS",
                isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch)
            .orderBy("ADDED_BY_DATE_MILLIS", descending: true)
            .limit(serviceAgreementPageSize);

        if (startAfterDoc != null) {
          query = query.startAfterDocument(startAfterDoc);
        }

        final snapshot = await query.get();

        if (snapshot.docs.isEmpty) {
          ranOutOfData = true;
          break;
        }

        _serviceAgreementPageCursors[p] = snapshot.docs.last;
        startAfterDoc = snapshot.docs.last;

        if (p == page) {
          targetPageDocs = snapshot.docs;
        }
      }

      Query countQuery = FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('REGION_ID', isEqualTo: addedByRegionId)
          .where('AGREEMENT_TYPE', isEqualTo: agreementType);

      countQuery = countQuery
          .where("ADDED_BY_DATE_MILLIS",
              isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where("ADDED_BY_DATE_MILLIS",
              isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);

      final countSnapshot = await countQuery.count().get();
      serviceAgreementDocCount = countSnapshot.count ?? 0;
      serviceAgreementTotalPages =
          (serviceAgreementDocCount / serviceAgreementPageSize).ceil().clamp(1, 999999);
      serviceAgreementCurrentPageIndex = page;

      final allDocs = targetPageDocs;
      print('Total docs: ${allDocs.length}');

      /// SAFE INT
      int safeInt(dynamic value) {
        if (value == null) return 0;
        if (value is int) return value;
        if (value is double) return value.toInt();
        if (value is String) return int.tryParse(value) ?? 0;
        return 0;
      }

      /// SAFE DOUBLE
      double safeDouble(dynamic value) {
        if (value == null) return 0.0;
        if (value is double) return value;
        if (value is int) return value.toDouble();
        if (value is String) return double.tryParse(value) ?? 0.0;
        return 0.0;
      }

      /// SAFE STRING
      String safeString(dynamic value) {
        if (value == null) return '';
        if (value is String) return value;
        if (value is List) return value.join(', ');
        return value.toString();
      }

      /// SAFE TIMESTAMP
      DateTime safeTimestamp(dynamic value) {
        if (value == null) return DateTime.now();

        if (value is Timestamp) {
          return value.toDate();
        }

        if (value is DateTime) {
          return value;
        }

        if (value is int) {
          return DateTime.fromMillisecondsSinceEpoch(value);
        }

        if (value is String && value.trim().isNotEmpty) {
          try {
            return DateFormat('yyyy-MM-dd HH:mm:ss')
                .parse(value);
          } catch (_) {}
        }

        return DateTime.now();
      }

      if (allDocs.isNotEmpty) {
        for (var doc in allDocs) {
          final map = doc.data() as Map<String, dynamic>;

          try {
            final Map<String, ProductsModel> products = {};

            if (map['PRODUCTS'] != null &&
                map['PRODUCTS'] is Map<String, dynamic>) {
              final productsMap = map['PRODUCTS'] as Map<String, dynamic>;

              for (var entry in productsMap.entries) {
                final value = entry.value;

                if (value is Map<String, dynamic> &&
                    value["CATEGORY"] == 'Accessories') {
                  products[entry.key] = ProductsModel.fromMap(value);
                }
              }
            }

            FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
              deposit: 0,
              facility: 0,
              totalPrice: 0,
              totalCount: 0,
              depositPrice: 0,
              facilityPrice: 0,
            );

            if (map['FIVE_GALLON_BOTTLE'] != null &&
                map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
              try {
                fiveGallonBottle =
                    FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
              } catch (e) {
                print("Error parsing FIVE_GALLON_BOTTLE: $e");
              }
            }

            serviceAgreementsBySalesManager
                .add(ServiceAgreementModelForSalesmanager(
              agreementId: safeString(map["AGREEMENT_ID"]),
              billId: safeString(map["BILL_ID"]),
              customerId: safeString(map["CUSTOMER_ID"]),
              customerName: safeString(map["CUSTOMER_NAME"]),
              customerPhone: safeString(map["CUSTOMER_PHONE"]),
              agreementType: safeString(map["AGREEMENT_TYPE"]),
              buildingName: safeString(map["BUILDING_NAME"]),
              buildingNumber: safeString(map["BUILDING_NUMBER"]),
              buildingId: safeString(map["BUILDING_ID"]),
              region: safeString(map["REGION"]),
              landMark: safeString(map["LANDMARK"]),
              roomNumber: safeString(map["ROOM_NUMBER"]),
              route: safeString(map["ROUTE_NUMBER"]),
              floor: safeString(map["FLOOR"]),
              addedDate:  safeTimestamp(map["ADDED_BY_DATE"] ?? map["ADDED_DATE"] ?? map["ADDED_BY_DATE_MILLIS"]),
              fiveGallonBottle: fiveGallonBottle,
              products: products,
              isExpanded: false,
              totalPrice: safeDouble(map["TOTAL_PRICE"]),
              serviceDay: map["DELIVERY_DAY"] is List
                  ? List<dynamic>.from(map["DELIVERY_DAY"])
                  : (map["DELIVERY_DAY"] != null
                      ? [map["DELIVERY_DAY"].toString()]
                      : []),
              email: safeString(map["EMAIL_ID"]),
              addedByName: safeString(map['ADDED_BY_NAME']),
              addedBy: safeString(map['ADDED_ADMIN_TYPE']),
              regionId: safeString(map["REGION_ID"]),
              trn: safeString(map['TRN_NUMBER']),
              focBottles: safeInt(map["FOC_BOTTLES"]),
              addedById: map['ADDED_BY_ID'] ?? '',
              productStatus: safeString(map["PRODUCT_STATUS"]),
              customerCode: safeString(map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"]),
            ));
          } catch (e) {
            log("Error parsing service agreement doc: $e");
            continue;
          }
        }

        print(
            "serviceAgreementsBySalesManager count: ${serviceAgreementsBySalesManager.length}");

        if (currentRouteFilter != null && currentRouteFilter != "All") {
          filterserviceAgreementsBySalesManager =
              serviceAgreementsBySalesManager
                  .where((e) => e.route == currentRouteFilter)
                  .toSet()
                  .toList();
          print(
              "Filtered by route ($currentRouteFilter): ${filterserviceAgreementsBySalesManager.length}");
        } else if (currentExecutiveFilterId != null &&
            currentExecutiveFilterId != "All") {
          filterserviceAgreementsBySalesManager =
              serviceAgreementsBySalesManager
                  .where((e) => e.addedById == currentExecutiveFilterId)
                  .toSet()
                  .toList();
          print(
              "Filtered by executive ($currentExecutiveFilterId): ${filterserviceAgreementsBySalesManager.length}");
        } else {
          filterserviceAgreementsBySalesManager = [
            ...serviceAgreementsBySalesManager
          ];
          print(
              "No filter applied. filterserviceAgreementsBySalesManager count: ${filterserviceAgreementsBySalesManager.length}");
        }

        // Client-side search filtering by customer name or phone
        if (queryText != null && queryText.trim().isNotEmpty) {
          final searchLower = queryText.toLowerCase().trim();
          filterserviceAgreementsBySalesManager = filterserviceAgreementsBySalesManager.where((item) {
            final nameMatch = (item.customerName ?? '').toLowerCase().contains(searchLower);
            final phoneMatch = (item.customerPhone ?? '').toLowerCase().contains(searchLower);
            return nameMatch || phoneMatch;
          }).toList();
          print('Client-side search "$queryText" → ${filterserviceAgreementsBySalesManager.length} results');
        }
      } else {
        print(
            "No matching documents found for regionId: $addedByRegionId, agreementType: $agreementType");
      }
    } catch (e) {
      log("Error fetching service agreements: $e");
      regionRoutes = ['Error Fetching Routes'];
      selectedRoute = null;
    } finally {
      isLoadingService = false;
      notifyListeners();
    }
  }

  /// for gm regionfiltter...........
  List<Map<String, String>> regions = [];
  String selectedRegion = "All";
  String selectedRegionId = "";
  bool isLoadingRegions = false;
  DocumentSnapshot? _lastServiceAgreementDoc;
  bool hasMoreServiceAgreements = true;
  bool isLoadingMoreServiceAgreements = false;
  Future<void> fetchRegionsForGM() async {
    try {
      isLoadingRegions = true;
      notifyListeners();

      regions.clear();
      regions.add({"name": "All", "id": "all"});

      final querySnapshot = await FirebaseFirestore.instance
          .collection("REGIONS")
          .orderBy("REGION_NAME")
          .get();

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        regions.add({
          "name": data["REGION_NAME"] ?? "",
          "id": data["REGION_ID"] ?? doc.id,
        });
      }

      print("Regions Fetched: ${regions.length}");
    } catch (e) {
      print("Error fetching regions: $e");
    } finally {
      isLoadingRegions = false;
      notifyListeners();
    }
  }

  void selectRegion(String regionName, String regionId) {
    selectedRegion = regionName;
    selectedRegionId = regionId;
    notifyListeners();
  }

  /// fot gm.........
  Future fetchServiceAgreementsForGM(
      String agreementType, DateTime startDate, DateTime endDate,
      {bool isLoadMore = false}) async {
    print("Agreement Type: $agreementType");
    print("Selected Region ID: $selectedRegionId");
    print("Selected Route: $selectedRouteForFetch");
    print("Current Search Query: '$searchesQuery'");
    try {
      if (isLoadMore) {
        isLoadingMoreServiceAgreements = true;
      } else {
        isLoadingService = true;
        serviceAgreementsBySalesManager.clear();
        filterserviceAgreementsBySalesManager.clear();
        _lastServiceAgreementDoc = null;
        hasMoreServiceAgreements = true;
      }
      notifyListeners();

      Query query = FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("AGREEMENT_TYPE", isEqualTo: agreementType)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);

      if (selectedRegionId.isNotEmpty && selectedRegionId != "all") {
        query = query.where("REGION_ID", isEqualTo: selectedRegionId);
      }
      if (selectedRouteForFetch != "All" && selectedRouteForFetch.isNotEmpty) {
        query = query.where("ROUTE_NUMBER", isEqualTo: selectedRouteForFetch);
        print("Applying route filter: $selectedRouteForFetch");
      }
      query = query.orderBy('ADDED_BY_DATE', descending: true).limit(3);

      if (isLoadMore && _lastServiceAgreementDoc != null) {
        query = query.startAfterDocument(_lastServiceAgreementDoc!);
      }

      final billQuerySnapshot = await query.get();

      if (billQuerySnapshot.docs.isNotEmpty) {
        _lastServiceAgreementDoc = billQuerySnapshot.docs.last;

        if (billQuerySnapshot.docs.length < 3) {
          hasMoreServiceAgreements = false;
        }

        for (var doc in billQuerySnapshot.docs) {
          final map = doc.data() as Map<String, dynamic>;

          final Map<String, ProductsModel> products = {};
          if (map['PRODUCTS'] != null && map['PRODUCTS'] is Map) {
            final productsMap = map['PRODUCTS'] as Map<dynamic, dynamic>;
            for (var entry in productsMap.entries) {
              final value = entry.value;
              if (value is Map && value["CATEGORY"] == 'Accessories') {
                products[entry.key.toString()] = ProductsModel.fromMap(
                    Map<String, dynamic>.from(value as Map));
              }
            }
          }

          FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
            deposit: 0,
            facility: 0,
            totalPrice: 0,
            totalCount: 0,
            depositPrice: 0,
            facilityPrice: 0,
          );

          if (map['FIVE_GALLON_BOTTLE'] != null &&
              map['FIVE_GALLON_BOTTLE'] is Map) {
            try {
              fiveGallonBottle =
                  FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
            } catch (e) {
              print('Error parsing FIVE_GALLON_BOTTLE: $e');
            }
          }

          int safeInt(dynamic value) {
            if (value == null) return 0;
            if (value is int) return value;
            if (value is double) return value.toInt();
            if (value is String) return int.tryParse(value) ?? 0;
            return 0;
          }

          double safeDouble(dynamic value) {
            if (value == null) return 0.0;
            if (value is double) return value;
            if (value is int) return value.toDouble();
            if (value is String) return double.tryParse(value) ?? 0.0;
            return 0.0;
          }

          String safeString(dynamic value) {
            if (value == null) return '';
            if (value is String) return value;
            if (value is List) return value.join(', ');
            return value.toString();
          }

          serviceAgreementsBySalesManager
              .add(ServiceAgreementModelForSalesmanager(
            agreementId: map["AGREEMENT_ID"] ?? '',
            billId: map["BILL_ID"] ?? '',
            customerId: map["CUSTOMER_ID"] ?? '',
            customerName: map["CUSTOMER_NAME"] ?? '',
            customerPhone: map["CUSTOMER_PHONE"] ?? '',
            agreementType: map["AGREEMENT_TYPE"] ?? '',
            buildingName: map["BUILDING_NAME"] ?? '',
            buildingNumber: map["BUILDING_NUMBER"] ?? '',
            buildingId: map["BUILDING_ID"] ?? '',
            region: map["REGION"] ?? '',
            landMark: map["LANDMARK"] ?? "",
            roomNumber: map["ROOM_NUMBER"] ?? '',
            route: map["ROUTE_NUMBER"] ?? '',
            floor: map["FLOOR"] ?? '',
            addedDate: (map["ADDED_BY_DATE"] as Timestamp).toDate(),
            fiveGallonBottle: fiveGallonBottle,
            products: products,
            isExpanded: false,
            totalPrice: safeDouble(map["TOTAL_PRICE"]),
            serviceDay: map["DELIVERY_DAY"] is List
                ? List<dynamic>.from(map["DELIVERY_DAY"])
                : (map["DELIVERY_DAY"] != null
                    ? [map["DELIVERY_DAY"].toString()]
                    : []),
            email: map["EMAIL_ID"] ?? '',
            addedByName: map['ADDED_BY_NAME'] ?? '',
            addedBy: map['ADDED_ADMIN_TYPE'] ?? '',
            regionId: map["REGION_ID"] ?? '',
            trn: map['TRN_NUMBER'] ?? '',
            focBottles: safeInt(map["FOC_BOTTLES"]),
            addedById: map['ADDED_BY_ID'] ?? '',
            customerCode: safeString(map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"]),
          ));
        }

        filterserviceAgreementsBySalesManager = [
          ...serviceAgreementsBySalesManager
        ];
        if (searchesQuery.isNotEmpty && searchesQuery.trim().isNotEmpty) {
          filterserviceAgreementsBySalesManager =
              filterserviceAgreementsBySalesManager.where((customer) {
            final nameMatch = (customer.customerName ?? '')
                .toLowerCase()
                .contains(searchesQuery);
            final phoneMatch = (customer.customerPhone ?? '')
                .toLowerCase()
                .contains(searchesQuery);
            return nameMatch || phoneMatch;
          }).toList();
        }
      } else {
        hasMoreServiceAgreements = false;
        print(" No more service agreements found");
      }
    } catch (e) {
      print(" Error fetching: $e");
    } finally {
      isLoadingService = false;
      isLoadingMoreServiceAgreements = false;
      notifyListeners();
    }
  }

  /// for bm route select time ...........

  Future<void> fetchServiceAgreementsForSalesManagerBMRoute(
    String addedByRegionId,
    String routeNumber,
    String agreementType,
    DateTime startDate,
    DateTime endDate, {
    int page = 0,
    String? queryText,
  }) async {
    print("routeid..................." + routeNumber);
    final startOfDay = DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    final endOfDay = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);

    final signature = [
      addedByRegionId,
      routeNumber,
      agreementType,
      startDate.toIso8601String(),
      endDate.toIso8601String(),
      queryText ?? '',
    ].join('|');

    if (signature != _lastServiceAgreementFilterSignature) {
      _serviceAgreementPageCursors.clear();
      _lastServiceAgreementFilterSignature = signature;
    }

    try {
      // Clear previous data
      isLoadingService = true;
      notifyListeners();
      serviceAgreementsBySalesManager.clear();
      filterserviceAgreementsBySalesManager.clear();

      int startPage = 0;
      DocumentSnapshot? startAfterDoc;
      for (int p = page - 1; p >= 0; p--) {
        if (_serviceAgreementPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _serviceAgreementPageCursors[p];
          break;
        }
      }

      List<QueryDocumentSnapshot> targetPageDocs = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        Query query = FirebaseFirestore.instance
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: addedByRegionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("AGREEMENT_TYPE", isEqualTo: agreementType);

        query = query
            .where("ADDED_BY_DATE_MILLIS",
                isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
            .where("ADDED_BY_DATE_MILLIS",
                isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch)
            .orderBy("ADDED_BY_DATE_MILLIS", descending: true)
            .limit(serviceAgreementPageSize);

        if (startAfterDoc != null) {
          query = query.startAfterDocument(startAfterDoc);
        }

        final snapshot = await query.get();

        if (snapshot.docs.isEmpty) {
          ranOutOfData = true;
          break;
        }

        _serviceAgreementPageCursors[p] = snapshot.docs.last;
        startAfterDoc = snapshot.docs.last;

        if (p == page) {
          targetPageDocs = snapshot.docs;
        }
      }

      Query countQuery = FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: addedByRegionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("AGREEMENT_TYPE", isEqualTo: agreementType);

      countQuery = countQuery
          .where("ADDED_BY_DATE_MILLIS",
              isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where("ADDED_BY_DATE_MILLIS",
              isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);

      final countSnapshot = await countQuery.count().get();
      serviceAgreementDocCount = countSnapshot.count ?? 0;
      serviceAgreementTotalPages =
          (serviceAgreementDocCount / serviceAgreementPageSize).ceil().clamp(1, 999999);
      serviceAgreementCurrentPageIndex = page;

      /// SAFE INT
      int safeInt(dynamic value) {
        if (value == null) return 0;
        if (value is int) return value;
        if (value is double) return value.toInt();
        if (value is String) return int.tryParse(value) ?? 0;
        return 0;
      }

      /// SAFE DOUBLE
      double safeDouble(dynamic value) {
        if (value == null) return 0.0;
        if (value is double) return value;
        if (value is int) return value.toDouble();
        if (value is String) return double.tryParse(value) ?? 0.0;
        return 0.0;
      }

      /// SAFE STRING
      String safeString(dynamic value) {
        if (value == null) return '';
        if (value is String) return value;
        if (value is List) return value.join(', ');
        return value.toString();
      }

      /// SAFE TIMESTAMP
      DateTime safeTimestamp(dynamic value) {
        if (value == null) return DateTime.now();

        if (value is Timestamp) {
          return value.toDate();
        }

        if (value is DateTime) {
          return value;
        }

        if (value is int) {
          return DateTime.fromMillisecondsSinceEpoch(value);
        }

        if (value is String && value.trim().isNotEmpty) {
          try {
            return DateFormat('yyyy-MM-dd HH:mm:ss')
                .parse(value);
          } catch (_) {}
        }

        return DateTime.now();
      }

      // Process documents if available
      if (targetPageDocs.isNotEmpty) {
        for (var doc in targetPageDocs) {
          final map = doc.data() as Map<String, dynamic>;

          // Parse products (only 'Accessories' category)
          final Map<String, ProductsModel> products = {};
          if (map['PRODUCTS'] != null &&
              map['PRODUCTS'] is Map<String, dynamic>) {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            for (var entry in productsMap.entries) {
              final value = entry.value;
              if (value is Map<String, dynamic> &&
                  value["CATEGORY"] == 'Accessories') {
                products[entry.key] = ProductsModel.fromMap(value);
              }
            }
          }

          // Parse five gallon bottle info
          FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
            deposit: 0,
            facility: 0,
            totalPrice: 0,
            totalCount: 0,
            depositPrice: 0,
            facilityPrice: 0,
          );
          if (map['FIVE_GALLON_BOTTLE'] != null &&
              map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
            try {
              fiveGallonBottle =
                  FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
            } catch (e) {
              print('Error parsing FIVE_GALLON_BOTTLE: $e');
            }
          }

          // Create and add service agreement
          serviceAgreementsBySalesManager
              .add(ServiceAgreementModelForSalesmanager(
            agreementId: safeString(map["AGREEMENT_ID"]),
            billId: safeString(map["BILL_ID"]),
            customerId: safeString(map["CUSTOMER_ID"]),
            customerName: safeString(map["CUSTOMER_NAME"]),
            customerPhone: safeString(map["CUSTOMER_PHONE"]),
            agreementType: safeString(map["AGREEMENT_TYPE"]),
            buildingName: safeString(map["BUILDING_NAME"]),
            buildingNumber: safeString(map["BUILDING_NUMBER"]),
            buildingId: safeString(map["BUILDING_ID"]),
            region: safeString(map["REGION"]),
            landMark: safeString(map["LANDMARK"]),
            roomNumber: safeString(map["ROOM_NUMBER"]),
            route: safeString(map["ROUTE_NUMBER"]),
            floor: safeString(map["FLOOR"]),
            addedDate: safeTimestamp(map["ADDED_BY_DATE"] ?? map["ADDED_DATE"] ?? map["ADDED_BY_DATE_MILLIS"]),
            fiveGallonBottle: fiveGallonBottle,
            products: products,
            isExpanded: false,
            totalPrice: safeDouble(map["TOTAL_PRICE"]),
            serviceDay: map["DELIVERY_DAY"] is List
                ? List<dynamic>.from(map["DELIVERY_DAY"])
                : (map["DELIVERY_DAY"] != null
                    ? [map["DELIVERY_DAY"].toString()]
                    : []),
            email: safeString(map["EMAIL_ID"]),
            addedByName: safeString(map['ADDED_BY_NAME']),
            addedBy: safeString(map['ADDED_ADMIN_TYPE']),
            regionId: safeString(map["REGION_ID"]),
            trn: safeString(map['TRN_NUMBER']),
            focBottles: safeInt(map["FOC_BOTTLES"]),
            addedById: map['ADDED_BY_ID'] ?? '',
            customerCode: safeString(map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"]),
          ));
        }

        // Copy to filtered list
        filterserviceAgreementsBySalesManager = [
          ...serviceAgreementsBySalesManager
        ];

        // Client-side search filtering by customer name or phone
        if (queryText != null && queryText.trim().isNotEmpty) {
          final searchLower = queryText.toLowerCase().trim();
          filterserviceAgreementsBySalesManager = filterserviceAgreementsBySalesManager.where((item) {
            final nameMatch = (item.customerName ?? '').toLowerCase().contains(searchLower);
            final phoneMatch = (item.customerPhone ?? '').toLowerCase().contains(searchLower);
            return nameMatch || phoneMatch;
          }).toList();
          print('Client-side search "$queryText" → ${filterserviceAgreementsBySalesManager.length} results');
        }
      } else {
        print(
            "No service agreements found for region: $routeNumber : $agreementType");
      }
    } catch (e) {
      print("Error fetching service agreements: $e");
      regionRoutes = ['Error Fetching Routes'];
      selectedRoute = null;
    } finally {
      isLoadingService = false;
      notifyListeners();
    }
  }

  /// Fetch all service agreement types together without clearing data between calls
  // Future<void> fetchAllServiceAgreementTypesForAdmin(
  //   String addedByRegionId,
  //   String routeNumber,
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   print("Fetching all service agreement types for admin route: $routeNumber");
  //   try {
  //     // Clear previous data only once at the beginning
  //     isLoadingService = true;
  //     notifyListeners();
  //     serviceAgreementsBySalesManager.clear();
  //     filterserviceAgreementsBySalesManager.clear();

  //     List<String> agreementTypes = ["NEW", "EXTRA", "RETURN", "LOST", "CANCEL"];

  //     // Fetch all types in parallel
  //     List<Future<QuerySnapshot>> futures = [];
  //     for (String type in agreementTypes) {
  //       final future = FirebaseFirestore.instance
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: addedByRegionId)
  //           .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //           .where("AGREEMENT_TYPE", isEqualTo: type)
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .orderBy('ADDED_BY_DATE', descending: true)
  //           .get();
  //       futures.add(future);
  //     }

  //     // Wait for all queries to complete
  //     List<QuerySnapshot> results = await Future.wait(futures);

  //     // Process all results
  //     for (int i = 0; i < results.length; i++) {
  //       final QuerySnapshot billQuerySnapshot = results[i];
  //       final String agreementType = agreementTypes[i];

  //       if (billQuerySnapshot.docs.isNotEmpty) {
  //         for (var doc in billQuerySnapshot.docs) {
  //           final map = doc.data();

  //           // Parse products (only 'Accessories' category)
  //           final Map<String, ProductsModel> products = {};
  //           if (map['PRODUCTS'] != null &&
  //               map['PRODUCTS'] is Map<String, dynamic>) {
  //             final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
  //             for (var entry in productsMap.entries) {
  //               final value = entry.value;
  //               if (value is Map<String, dynamic> &&
  //                   value["CATEGORY"] == 'Accessories') {
  //                 products[entry.key] = ProductsModel.fromMap(value);
  //               }
  //             }
  //           }

  //           // Parse five gallon bottle info
  //           FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
  //             deposit: 0,
  //             facility: 0,
  //             totalPrice: 0,
  //             totalCount: 0,
  //             depositPrice: 0,
  //             facilityPrice: 0,
  //           );
  //           if (map['FIVE_GALLON_BOTTLE'] != null &&
  //               map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
  //             try {
  //               fiveGallonBottle =
  //                   FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
  //             } catch (e) {
  //               print('Error parsing FIVE_GALLON_BOTTLE: $e');
  //             }
  //           }

  //           // Create and add service agreement
  //           serviceAgreementsBySalesManager
  //               .add(ServiceAgreementModelForSalesmanager(
  //             agreementId: map["AGREEMENT_ID"] ?? '',
  //             billId: map["BILL_ID"] ?? '',
  //             customerId: map["CUSTOMER_ID"] ?? '',
  //             customerName: map["CUSTOMER_NAME"] ?? '',
  //             customerPhone: map["CUSTOMER_PHONE"] ?? '',
  //             agreementType: map["AGREEMENT_TYPE"] ?? '',
  //             buildingName: map["BUILDING_NAME"] ?? '',
  //             buildingNumber: map["BUILDING_NUMBER"] ?? '',
  //             buildingId: map["BUILDING_ID"] ?? '',
  //             region: map["REGION"] ?? '',
  //             landMark: map["LANDMARK"] ?? "",
  //             roomNumber: map["ROOM_NUMBER"] ?? '',
  //             route: map["ROUTE_NUMBER"] ?? '',
  //             floor: map["FLOOR"] ?? '',
  //             addedDate: (map["ADDED_BY_DATE"] as Timestamp).toDate(),
  //             fiveGallonBottle: fiveGallonBottle,
  //             products: products,
  //             isExpanded: false,
  //             totalPrice: map["TOTAL_PRICE"] ?? 0,
  //             serviceDay: map["DELIVERY_DAY"] is List ? List<dynamic>.from(map["DELIVERY_DAY"]) : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"].toString()] : []),
  //             email: map["EMAIL_ID"] ?? '',
  //             addedByName: map['ADDED_BY_NAME'] ?? '',
  //             addedBy: map['ADDED_ADMIN_TYPE'] ?? '',
  //             regionId: map["REGION_ID"] ?? '',
  //             trn: map['TRN_NUMBER'] ?? '',
  //             focBottles: map["FOC_BOTTLES"] ?? 0,
  //             addedById: map['ADDED_BY_ID'] ?? '',
  //           ));
  //         }
  //       } else {
  //         print("No service agreements found for region: $routeNumber : $agreementType");
  //       }
  //     }

  //     // Copy all accumulated data to filtered list
  //     filterserviceAgreementsBySalesManager = [
  //       ...serviceAgreementsBySalesManager
  //     ];

  //     // Update count variables for each agreement type
  //     _updateCountsFromFilteredList();

  //     print("Total service agreements fetched: ${serviceAgreementsBySalesManager.length}");

  //   } catch (e) {
  //     print("Error fetching all service agreements: $e");
  //     regionRoutes = ['Error Fetching Routes'];
  //     selectedRoute = null;
  //   } finally {
  //     isLoadingService = false;
  //     notifyListeners();
  //   }
  // }

  void _updateCountsFromFilteredList() {
    countNewSA = filterserviceAgreementsBySalesManager
        .where((e) => e.agreementType == "NEW")
        .length;
    countExtraSA = filterserviceAgreementsBySalesManager
        .where((e) => e.agreementType == "EXTRA")
        .length;
    countReturnSA = filterserviceAgreementsBySalesManager
        .where((e) => e.agreementType == "RETURN")
        .length;
    countLostSA = filterserviceAgreementsBySalesManager
        .where((e) => e.agreementType == "LOST")
        .length;
    countCancelSA = filterserviceAgreementsBySalesManager
        .where((e) => e.agreementType == "CANCEL")
        .length;
  }

  filterServiceAgreementsRouteWise(String routeNumber,
      {String? addedByRegionId, DateTime? startDate, DateTime? endDate}) {
    currentRouteFilter = routeNumber;
    currentExecutiveFilterId = null;
    currentExecutiveFilterName = null;

    if (routeNumber == "All") {
      filterserviceAgreementsBySalesManager =
          List.from(serviceAgreementsBySalesManager);
    } else {
      filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
          .where((e) => e.route == routeNumber)
          .toSet()
          .toList();
    }

    if (addedByRegionId != null && startDate != null && endDate != null) {
      fetchServiceAgreementCountsForSalesManager(
          addedByRegionId, startDate, endDate,
          selectedRoute: routeNumber);
    } else if (currentRegionId != null &&
        currentStartDate != null &&
        currentEndDate != null) {
      fetchServiceAgreementCountsForSalesManager(
          currentRegionId!, currentStartDate!, currentEndDate!,
          selectedRoute: routeNumber);
    } else {
      _updateCountsFromFilteredList();
    }
    notifyListeners();
  }

  filterServiceAgreementsExecutiveWise(String executive, String displayName,
      {String? addedByRegionId, DateTime? startDate, DateTime? endDate}) {
    currentRouteFilter = null;
    currentExecutiveFilterId = executive;
    currentExecutiveFilterName = displayName;

    if (displayName == "All") {
      filterserviceAgreementsBySalesManager =
          List.from(serviceAgreementsBySalesManager);
    } else {
      filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
          .where((e) => e.addedById == executive)
          .toSet()
          .toList();
    }

    if (addedByRegionId != null && startDate != null && endDate != null) {
      fetchServiceAgreementCountsForSalesManager(
          addedByRegionId, startDate, endDate,
          selectedExecutiveId: executive);
    } else if (currentRegionId != null &&
        currentStartDate != null &&
        currentEndDate != null) {
      fetchServiceAgreementCountsForSalesManager(
          currentRegionId!, currentStartDate!, currentEndDate!,
          selectedExecutiveId: executive);
    } else {
      _updateCountsFromFilteredList();
    }
    notifyListeners();
  }

  filterServiceAgreementsRegionBM(String routeNumber, String regionId) {
    if (routeNumber == "All") {
      filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager;
    } else {
      filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
          .where((e) => e.route == routeNumber && e.regionId == regionId)
          .toSet()
          .toList();
    }
    notifyListeners();
  }

  String selectedRouteForFetch = "All";
  void filterServiceAgreementsRegionGM(String routeNumber) {
    selectedRouteForFetch = routeNumber;
    if (routeNumber == "All") {
      filterserviceAgreementsBySalesManager = [
        ...serviceAgreementsBySalesManager
      ];
    } else {
      filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager
          .where((e) => e.route == routeNumber)
          .toList();
    }

    if (searchesQuery.isNotEmpty && searchesQuery.trim().isNotEmpty) {
      filterserviceAgreementsBySalesManager =
          filterserviceAgreementsBySalesManager.where((customer) {
        final nameMatch =
            (customer.customerName ?? '').toLowerCase().contains(searchesQuery);
        return nameMatch;
      }).toList();
      print(
          'Route filter + Search: ${filterserviceAgreementsBySalesManager.length} results');
    } else {
      print(
          'Route filter only: ${filterserviceAgreementsBySalesManager.length} results');
    }

    notifyListeners();
  }

  TextEditingController searchCustomerController = TextEditingController();
  void clearSearch() {
    searchesQuery = '';
    searchCustomerController.clear();
    filterserviceAgreementsBySalesManager = [
      ...serviceAgreementsBySalesManager
    ];
    notifyListeners();
  }

  bool showDateRow = false;

  void toggleDateRowVisibility() {
    showDateRow = !showDateRow;
    notifyListeners();
  }

  bool showDateRowHomeScreen = false;

  void toggleDateRowVisibilityHomeScreen() {
    showDateRowHomeScreen = !showDateRowHomeScreen;
    notifyListeners();
  }

  String? _error;
  String? get error => _error;
  String _selectedServiceTechCategory = "All";

  String get selectedServiceTechCategory => _selectedServiceTechCategory;
  String _searchQuery = "";
  String get searchQuery => _searchQuery;
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearchQuery() {
    _searchQuery = "";
    notifyListeners();
  }

  int _selectedServiceTechPageIndex = 0;

  int get selectedServiceTechPageIndex => _selectedServiceTechPageIndex;

  void setServiceTechCategory(String category) {
    _selectedServiceTechCategory = category;
    notifyListeners();
  }

  // Update the selected page index (for page navigation)
  void setServiceTechPageIndex(int index) {
    _selectedServiceTechPageIndex = index;
    notifyListeners();
  }

  //for salesman add enquiry
  int currentSaleIndex = 0;

  void updateSaleIndex(int index) {
    currentSaleIndex = index;
    notifyListeners();
  }

  void onItemTapped(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> refreshData() async {
    setLoading(true); // Set loading state to true

    await Future.delayed(Duration(seconds: 1));

    setLoading(false);
  }

  List<ServiceRequestSalesMan> listServiceRequestSalesMan = [];
  TextEditingController productnumberController = TextEditingController();
  void onBarcodeScanned(String barcode, BuildContext context, String shopID,
      String userRoute) async {
    print("Scanning barcode...");
    try {
      // Reference to Firestore products collection
      final collection = FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .where("SERVICE_REQUEST_ID", isEqualTo: shopID);

      // Query product by barcode and route
      final querySnapshot = await collection
          .where('ITEM_CODE', isEqualTo: barcode)
          .where('BARCODE_ID', isEqualTo: barcode)
          .where('ROUTE', isEqualTo: userRoute) // Add route filter
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final productData = querySnapshot.docs.first.data();
        print("Product Details: $productData");
        List<Map<String, dynamic>> chargesList = [];
        if (productData['CHARGES'] != null && productData['CHARGES'] is List) {
          chargesList = (productData['CHARGES'] as List)
              .map((item) => Map<String, dynamic>.from(item))
              .toList();
        }
        // Create ServiceRequestSalesMan instance from productData
        ServiceRequestSalesMan newProduct = ServiceRequestSalesMan(
          serviceRequestId: productData['SERVICE_REQUEST_ID'] ?? '',
          customerId: productData['CUSTOMER_ID'] ?? '',
          customerCode: productData['CUSTOMER_CODE'] ?? '',
          requestStatus: productData['REQUEST_STATUS'] ?? '',
          createdDate: productData['CREATED_DATE'] ?? Timestamp.now(),
          pickedupDate: productData['PICKED_UP_TIMESTAMP'] ?? Timestamp.now(),
          serviceDate: productData['ESTIMATED_SERVICE_TIME'] ?? Timestamp.now(),
          returnDate: productData['ESTIMATED_RETURN_TIME'] ?? Timestamp.now(),
          inProgressDate: productData['INPROGRESS_TIME'] ?? Timestamp.now(),
          completedDate: productData['COMPLETED_TIME'] ?? Timestamp.now(),
          approvalAwaitDate:
              productData['APPROVALREQUEST_TIME'] ?? Timestamp.now(),
          postponedDate: productData['POSTPONED_TIME'] ?? Timestamp.now(),
          serviceDateTime: productData['SERVICE_TIME'] ?? Timestamp.now(),
          servicePendingDate:
              productData['SERVICEPENDING_TIME'] ?? Timestamp.now(),
          createdDateMillis: productData['CREATED_DATE_MILLIS'] ?? 0,
          complaintTitle: productData['COMPLAINT_TITLE'] ?? '',
          complaintDetails: productData['COMPLAINT_DETAILS'] ?? '',
          servicePhoto: productData['SERVICE_PHOTO'] ?? '',
          customerName: productData['CUSTOMER_NAME'] ?? '',
          customerPhone: productData['CUSTOMER_PHONE'] ?? '',
          customerType: productData['CUSTOMER_TYPE'] ?? '',
          buildingname: productData['BUILDING_NAME'] ?? '',
          buildingno: productData['ROOM_NUMBER'] ?? '',
          routeno: productData['ROUTE'] ?? '',
          floorno: productData['FLOOR'] ?? '',
          addedByName: productData['ADDED_ADMIN_NAME'] ?? '',
          roomNo: productData['ROOM_NUMBER'] ?? '',
          whatsappnum: productData['WHATSAPP_NUMBER'] ?? '',
          email: productData['EMAIL'] ?? '',
          location: productData['LOCATION'] ?? '',
          street: productData['STREET_NAME'] ?? '',
          mainroad: productData['MAIN_ROAD'] ?? '',
          salesmanName: productData['ADDED_BY_NAME'] ?? '',
          salesexeutiveName: productData['ADDED_BY_NAME'] ?? '',
          region: productData['REGION'] ?? '',
          customerPrice: (productData['CUSTOMER_PRICE'] as double?) ?? 0.0,
          deliveryDay: productData['DELIVERY_DAY'] ?? "",
          serialNumber: productData['SERIAL_NUMBER'] ?? "",
          charges: chargesList,
          postponedReason: productData['POSTPONED_REASON'] ?? "",
          statusDate: productData['STATUS_DATE'] ?? Timestamp.now(),
          trn: productData['TRN_NUMBER'] ?? '',
          customerMessage: productData['CUSTOMER_MESSAGE'] ?? '',
          acknowledgmentStatus: 'PENDING',
        );

        // Add the new product to the listServiceRequestSalesMan
        listServiceRequestSalesMan.add(newProduct);
        notifyListeners(); // Notify listeners to update the UI if necessary

        // Navigate to the ServiceDetailsScreen2
        Navigator.pop(context);
      } else {
        print("No product found for barcode: $barcode or route: $userRoute");

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                "No product found for barcode: $barcode or route: $userRoute"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );

        // Wait for the snackbar to finish, then navigate back
        Future.delayed(const Duration(seconds: 3), () {
          Navigator.pop(context);
        });
      }
    } catch (e) {
      print("Error fetching product details: $e");

      // Show snackbar and navigate back after it
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error fetching product details. Please try again."),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );

      // Wait for the snackbar to finish, then navigate back
      Future.delayed(const Duration(seconds: 3), () {
        Navigator.pop(context);
      });
    }
  }

  ValueNotifier<String?> selectedCategoryNotifier =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedSecondNotifier = ValueNotifier<String?>(null);

  List<String> firstDropDownList = [
    "Call Back",
    "Assigned to Call Center",
    "Cancelled & Rescheduled\n Phone Orders"
  ];
  List<IconData> firstDropDownListImage = [
    Icons.call_outlined,
    Icons.headset_mic_outlined,
    Icons.cancel_outlined,
  ];

  int selectedFirstTabIndex = 0;

  void selectFirstIndex(int index, String cat) {
    selectedFirstTabIndex = index;
    selectedCategoryNotifier.value = cat;
    notifyListeners();
  }

  int selectedTabIndex = 0;

  setFirstFilter(String category, BuildContext context) {
    final pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);
    selectedCategoryNotifier.value = category;
    print(category);
    print("categorycategory");
    if (category == "Cancelled & Rescheduled\n Phone Orders") {
      print("eksdmkamksdklasssaqwasasqwqwsadasdasdas");
      pendingTasksProvider.phoneOrderStatusSelectionForTable == "Cancelled";
      pendingTasksProvider.selectedPhoneOrderCancelledScheduledNotifier.value =
          "Cancelled";
      pendingTasksProvider.selectedCallTypeNotifier.value = "Cancelled";
    }
    notifyListeners();
  }

  setSecondFilter(String category, int index) {
    selectedTabIndex = index;
    selectedSecondNotifier.value = category;

    notifyListeners();
  }

  Future<void> addProductsToStocksSubcollection() async {
    try {
      final FirebaseFirestore db = FirebaseFirestore.instance;

      print('🔍 Step 1: Fetching PRODUCTS collection...');
      final productsSnapshot = await db.collection('PRODUCTS').get();
      if (productsSnapshot.docs.isEmpty) {
        print('❌ Products collection no data ');
        return;
      }
      print('✅ Found ${productsSnapshot.docs.length} products\n');

      print('🔍 Step 2: Fetching STOCKS collection...');
      final stocksSnapshot = await db.collection('STOCKS').get();
      if (stocksSnapshot.docs.isEmpty) {
        print('❌ Stocks collection NO data');
        return;
      }
      print('✅ Found ${stocksSnapshot.docs.length} stock documents\n');

      // Main PRODUCTS map create
      print('🔍 Step 3: Creating products map...');
      final Map<String, Map<String, dynamic>> mainProductsMap = {};
      for (var productDoc in productsSnapshot.docs) {
        final data = productDoc.data();
        final productId = data['PRODUCT_ID'] ?? '';
        if (productId.isNotEmpty) {
          mainProductsMap[productId] = data;
          print('  📦 ${data['PRODUCT_NAME']} (ID: $productId)');
        }
      }
      print('✅ Products map created with ${mainProductsMap.length} items\n');

      int batchCount = 0;
      int createdCount = 0;
      int updatedCount = 0;
      int skippedStocks = 0;
      WriteBatch batch = db.batch();

      print('🔍 Step 4: Processing each STOCK document...\n');

      for (var stockDoc in stocksSnapshot.docs) {
        final stockId = stockDoc.id;
        final stockData = stockDoc.data();
        final stockName = stockData['TYPE_NAME'] ?? stockId;

        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        print('📂 STOCK: $stockName (ID: $stockId)');

        // Existing PRODUCTS subcollection check
        print('  🔍 Checking existing PRODUCTS subcollection...');
        final existingProductsSnapshot = await db
            .collection('STOCKS')
            .doc(stockId)
            .collection('PRODUCTS')
            .get();

        print(
            '  📊 Found ${existingProductsSnapshot.docs.length} existing products');

        // Existing products map
        final Map<String, DocumentSnapshot> existingProductsMap = {};
        for (var doc in existingProductsSnapshot.docs) {
          existingProductsMap[doc.id] = doc;
          final existingData = doc.data() as Map<String, dynamic>?;
          print('    ├─ ${existingData?['NAME'] ?? doc.id} (existing)');
        }

        print('  🔄 Comparing with main PRODUCTS...');
        int stockCreated = 0;
        int stockUpdated = 0;

        for (var productId in mainProductsMap.keys) {
          final productData = mainProductsMap[productId]!;
          final productName = productData['PRODUCT_NAME'] ?? productId;

          final productRef = db
              .collection('STOCKS')
              .doc(stockId)
              .collection('PRODUCTS')
              .doc(productId);

          final productPayload = {
            'NAME': productData['PRODUCT_NAME'] ?? '',
            'PRODUCT_ID': productId,
            'PRODUCT_CATEGORY_ID': productData['PRODUCT_CATEGORY_ID'] ?? '',
            'PRODUCT_CATEGORY_NAME': productData['PRODUCT_CATEGORY_NAME'] ?? '',
            'PRODUCT_IMAGE': productData['PRODUCT_IMAGE'] ?? '',
            // 'PRODUCT_IMAGE_BASE64': productData['PRODUCT_IMAGE_BASE64'] ?? '',
            'PRODUCT_DESCRIPTION': productData['PRODUCT_DESCRIPTION'] ?? '',
            'STOCK': 0,
            'MINIMUM_STOCK': 0,
            'TOTAL_STOCK': 0,
            'LAST_UPDATE': FieldValue.serverTimestamp(),
          };

          if (existingProductsMap.containsKey(productId)) {
            // Update existing
            batch.update(productRef, productPayload);
            print('    ├─ 🔄 UPDATE: $productName');
            updatedCount++;
            stockUpdated++;
          } else {
            // Add new
            batch.set(productRef, productPayload);
            print('    ├─ ➕ ADD NEW: $productName');
            createdCount++;
            stockCreated++;
          }

          batchCount++;

          // Batch limit check
          if (batchCount >= 500) {
            print('\n  ⏳ Committing batch of 500 operations...');
            await batch.commit();
            print('  ✅ Batch committed successfully!\n');
            batch = db.batch();
            batchCount = 0;
          }
        }

        print(
            '  ✅ Stock completed: +$stockCreated new, ~$stockUpdated updated');
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
      }

      // Final batch commit
      if (batchCount > 0) {
        print('⏳ Committing final batch of $batchCount operations...');
        await batch.commit();
        print('✅ Final batch committed!\n');
      }

      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      print('🎉 SYNC COMPLETED SUCCESSFULLY!');
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      print('📊 Summary:');
      print('   ➕ New Products Added: $createdCount');
      print('   🔄 Existing Products Updated: $updatedCount');
      print('   📦 Total Operations: ${createdCount + updatedCount}');
      print('   📂 Stock Documents Processed: ${stocksSnapshot.docs.length}');
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    } catch (error, stackTrace) {
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      print('❌ ERROR OCCURRED!');
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      print('Error: $error');
      print('Stack Trace: $stackTrace');
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    }
  }

  Future<void> updateNameInProductsSubcollection() async {
    try {
      final FirebaseFirestore db = FirebaseFirestore.instance;
      final productsSnapshot = await db.collection('PRODUCTS').get();

      if (productsSnapshot.docs.isEmpty) {
        print('Products collection no data');
        return;
      }

      final stocksSnapshot = await db.collection('STOCKS').get();

      if (stocksSnapshot.docs.isEmpty) {
        print('Stocks collection no data ');
        return;
      }

      print('Total Products: ${productsSnapshot.docs.length}');
      print('Total Stock Documents: ${stocksSnapshot.docs.length}');

      final Map<String, String> productNameMap = {};
      for (var productDoc in productsSnapshot.docs) {
        final data = productDoc.data();
        final productId = data['PRODUCT_ID'] ?? '';
        final productName = data['PRODUCT_NAME'] ?? '';
        if (productId.isNotEmpty) {
          productNameMap[productId] = productName;
        }
      }

      int batchCount = 0;
      int updatedCount = 0;
      WriteBatch batch = db.batch();

      for (var stockDoc in stocksSnapshot.docs) {
        final stockId = stockDoc.id;

        final productsSubSnapshot = await db
            .collection('STOCKS')
            .doc(stockId)
            .collection('PRODUCTS')
            .get();

        for (var productSubDoc in productsSubSnapshot.docs) {
          final productId = productSubDoc.id;

          if (productNameMap.containsKey(productId)) {
            final productName = productNameMap[productId]!;
            batch.update(productSubDoc.reference, {
              'NAME': productName,
            });

            batchCount++;
            updatedCount++;

            if (batchCount >= 500) {
              await batch.commit();
              print('✅ Committed batch of $batchCount updates');
              batch = db.batch();
              batchCount = 0;
            }
          }
        }
      }

      if (batchCount > 0) {
        await batch.commit();
        print('✅ Committed final batch of $batchCount updates');
      }

      print(
          '\n🎉 Total $updatedCount products NAME field updated successfully!');
    } catch (error) {
      print('❌ Error: $error');
    }
  }

  String _selectedShortageSubTab = "Pending";

  String get selectedShortageSubTab => _selectedShortageSubTab;

  void setShortageSubTab(String tab) {
    _selectedShortageSubTab = tab;
    notifyListeners();
  }

  void resetShortageToDefault() {
    _selectedShortageSubTab = "Pending";
    notifyListeners();
  }

  bool isExistingCustomerTab = true;
  void changeCustomerTabStatus(bool status) {
    isExistingCustomerTab = status;
    notifyListeners();
  }
}
