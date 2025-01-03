import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../Modules/SalesManager/modelsScreen/percentage_Model.dart';

class MainProvider with ChangeNotifier {
  ValueNotifier<String> changeScreenWidgets = ValueNotifier("All");
  int currentIndex = 0;
  String? count;
  String currentItem = "";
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

  void selectIndex(int index) {
    _selectedIndexOfExNav = index;
    notifyListeners(); // Notify listeners to rebuild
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

  String _currentServiceTab = 'New';
  String get currentServiceTab=>_currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab=>_currentCustomerTab;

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
  bool isBachelor = false;
  void updateMobileNumber(String number) {
    mobileNumber = number;
    if (isSameAsMobile) {
      whatsappNumber = number;
    }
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
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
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

  // Update the selected page index (for page navigation)
  void setPageIndex(int index) {
    _selectedPageIndex = index;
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
    ProgressBarItem(percentage1: 70.0, percentage2: 40.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 30.0),
    ProgressBarItem(percentage1: 40.0, percentage2: 00.0, percentage3: 30.0),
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

  bool showDateRow = false;

  void toggleDateRowVisibility() {
    showDateRow = !showDateRow;
    notifyListeners();
  }

  String _selectedServiceTechCategory = "All";
  String get selectedServiceTechCategory => _selectedServiceTechCategory;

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
}
