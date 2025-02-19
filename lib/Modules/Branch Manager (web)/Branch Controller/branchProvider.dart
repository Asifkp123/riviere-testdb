import 'package:flutter/material.dart';

class BranchProvider extends ChangeNotifier {
  // increment and decre... function for Missing Adjustment page
  List<int> values = List.generate(5, (index) => 0);

  DateTime? selectedFromDateInSalesRout;
  DateTime? selectedToDateInSalesRout;

  Future<void> fromeDatepickerForSalesRoute(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateInSalesRout ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateInSalesRout) {
      selectedFromDateInSalesRout = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForSalesRoute(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateInSalesRout ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateInSalesRout) {
      selectedToDateInSalesRout = picked;
      notifyListeners();
    }
  }

  void increment(int index) {
    values[index]++;
    notifyListeners();
  }

  void decrement(int index) {
    if (values[index] > 0) {
      values[index]--;
    }
    notifyListeners();
  }

  List<bool> isAdjusted = List.generate(5, (index) => false);

  void markAsAdjusted(int index) {
    isAdjusted[index] = true; // Mark this index as adjusted
    notifyListeners(); // Notify widgets to rebuild
  }

// Date picker for Branch home page
  TextEditingController fromDateControllerForBrachHome =
      TextEditingController();
  TextEditingController toDateControllerForBrachHome = TextEditingController();

  DateTime? selectedFromDateBranchHome;
  DateTime? selectedToDateBranchHome;

  Future<void> fromeDatepickerForBranchHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateBranchHome) {
      selectedFromDateBranchHome = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForBranchHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateBranchHome) {
      selectedToDateBranchHome = picked;
      notifyListeners();
    }
  }

  // Date picker for Product wise sales Report page
  TextEditingController fromDateControllerForProduct = TextEditingController();
  TextEditingController toDateControllerForProduct = TextEditingController();

  DateTime? selectedFromDateProductPage;
  DateTime? selectedToDateProductPage;

  Future<void> fromeDatepickerForProductPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateProductPage) {
      selectedFromDateProductPage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForProductPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateProductPage) {
      selectedToDateProductPage = picked;
      notifyListeners();
    }
  }

  // Date picker for Missing Adjustment Missing page

  TextEditingController fromDateControllerForMissingpage =
      TextEditingController();
  TextEditingController toDateControllerForMissingpage =
      TextEditingController();

  DateTime? selectedFromDateMissingpage;
  DateTime? selectedToDateMissingpage;

  Future<void> fromeDatepickerForMissingpage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateMissingpage) {
      selectedFromDateMissingpage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForMissingpage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateMissingpage) {
      selectedToDateMissingpage = picked;
      notifyListeners();
    }
  }

  // Date picker for Service Agreements Excess page

  TextEditingController fromDateControllerForExcessgpage =
      TextEditingController();
  TextEditingController toDateControllerForExcessgpage =
      TextEditingController();

  DateTime? selectedFromDateExcesspage;
  DateTime? selectedToDateExcesspage;

  Future<void> fromeDatepickerForExcesspage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateExcesspage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateExcesspage) {
      selectedFromDateExcesspage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForExcesspage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateExcesspage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateExcesspage) {
      selectedToDateExcesspage = picked;
      notifyListeners();
    }
  }

  // Date picker for Sales Executive Branch Manager

  TextEditingController fromDateControllerForSalesExecutiveBM =
      TextEditingController();
  TextEditingController toDateControllerForSalesExecutiveBM =
      TextEditingController();

  DateTime? selectedFromDateSalesExecutiveBM;
  DateTime? selectedToDateSalesExecutiveBM;

  Future<void> fromDatePickerSalesExecutiveBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesExecutiveBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesExecutiveBM) {
      selectedFromDateSalesExecutiveBM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesExecutiveBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesExecutiveBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesExecutiveBM) {
      selectedToDateSalesExecutiveBM = picked;
      notifyListeners();
    }
  }

  // Date picker for Sales Men Branch Manager

  TextEditingController fromDateControllerForSalesMenBM =
      TextEditingController();
  TextEditingController toDateControllerForSalesMenBM = TextEditingController();

  DateTime? selectedFromDateSalesMenBM;
  DateTime? selectedToDateSalesMenBM;

  Future<void> fromDatePickerSalesMenBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesMenBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesMenBM) {
      selectedFromDateSalesMenBM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesMenBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesMenBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesMenBM) {
      selectedToDateSalesMenBM = picked;
      notifyListeners();
    }
  }

// Date picker for Driver Branch Manager
  TextEditingController fromDateControllerForDriverBM = TextEditingController();
  TextEditingController toDateControllerForDriverBM = TextEditingController();

  DateTime? selectedFromDateDriverBM;
  DateTime? selectedToDateDriverBM;

  Future<void> fromDatePickerDriverBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateDriverBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateDriverBM) {
      selectedFromDateDriverBM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerDriverBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateDriverBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateDriverBM) {
      selectedToDateDriverBM = picked;
      notifyListeners();
    }
  }

  // Date picker for Sales Report Tab Page

  TextEditingController fromDateControllerForSalesReportTab =
      TextEditingController();
  TextEditingController toDateControllerForSalesReportTab =
      TextEditingController();

  DateTime? selectedFromDateSalesReportTab;
  DateTime? selectedToDateSalesReportTab;

  Future<void> fromeDatepickerForSalesReportTabPage(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesReportTab ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesReportTab) {
      selectedFromDateSalesReportTab = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForSalesReportTabPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesReportTab ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesReportTab) {
      selectedToDateSalesReportTab = picked;
      notifyListeners();
    }
  }

  // Date picker for Salesmen Business Management Sales Report Tab Page

  TextEditingController fromDateControllerForSalesMenBMSalesReport =
      TextEditingController();
  TextEditingController toDateControllerForSalesMenBMSalesReport =
      TextEditingController();

  DateTime? selectedFromDateSalesMenBMSalesReport;
  DateTime? selectedToDateSalesMenBMSalesReport;

  Future<void> fromDatePickerForSalesMenBMSalesReport(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesMenBMSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesMenBMSalesReport) {
      selectedFromDateSalesMenBMSalesReport = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerForSalesMenBMSalesReport(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesMenBMSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesMenBMSalesReport) {
      selectedToDateSalesMenBMSalesReport = picked;
      notifyListeners();
    }
  }

  // Date picker for Driver Sales Report Tab Page

  TextEditingController fromDateControllerForDriverSalesReport =
      TextEditingController();
  TextEditingController toDateControllerForDriverSalesReport =
      TextEditingController();

  DateTime? selectedFromDateDriverSalesReport;
  DateTime? selectedToDateDriverSalesReport;

  Future<void> fromDatePickerForDriverSalesReport(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateDriverSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateDriverSalesReport) {
      selectedFromDateDriverSalesReport = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerForDriverSalesReport(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateDriverSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateDriverSalesReport) {
      selectedToDateDriverSalesReport = picked;
      notifyListeners();
    }
  }

  ///route for Missing Excess

  int _selectedPageIndex = 0;

  int get selectedPageIndex => _selectedPageIndex;

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  // // sales report tab bar for exicutive
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  // Sales report tab bar for Salesmen Business Management
  int _selectedSalesMenBMIndex = 0;

  int get selectedSalesMenBMIndex => _selectedSalesMenBMIndex;

  void setSelectedSalesMenBMIndex(int index) {
    _selectedSalesMenBMIndex = index;
    notifyListeners();
  }

  // Sales report tab bar for Driver
  int _selectedDriverIndex = 0;

  int get selectedDriverIndex => _selectedDriverIndex;

  void setSelectedDriverIndex(int index) {
    _selectedDriverIndex = index;
    notifyListeners();
  }

  // Tab Bar For creditors List For Sales Exicutive
  String _currentItem = 'Creditors';
  String get currentItem => _currentItem;

  // Function to update the selected tab
  void creditReportScreenTabString(String tabName) {
    _currentItem = tabName;
    notifyListeners();
  }

// Tab Bar For Salesmen Business Management
  String _currentSalesMenBMTab = 'Creditors';
  String get currentSalesMenBMTab => _currentSalesMenBMTab;

// Function to update the selected tab
  void updateSalesMenBMTab(String tabName) {
    _currentSalesMenBMTab = tabName;
    notifyListeners();
  }

  // Tab Bar For Driver
  String _currentSalesReportDriverBmTab = 'Creditors';
  String get currentSalesReportDriverBmTab => _currentSalesReportDriverBmTab;

// Function to update the selected tab
  void updateSalesReportDriverBmTab(String tabName) {
    _currentSalesReportDriverBmTab = tabName;
    notifyListeners();
  }

  // Tab bar for Missing And ExcessPage
  String _selectedCategoryForMissingExcess = "Missing";
  int _pageIndex = 0;

  String get selectedCategoryForMissingExcessPage =>
      _selectedCategoryForMissingExcess;

  void setSelectedCattegory(String category) {
    if (_selectedCategoryForMissingExcess != category) {
      _selectedCategoryForMissingExcess = category;
      notifyListeners();
    }
  }

  int get pageIndex => _pageIndex;

  void setPageIndexForMissingExcess(int index) {
    if (_pageIndex != index) {
      _pageIndex = index;
      notifyListeners();
    }
  }

  // Tab Bar For Normal And Staics

  String _selectedCategoryNormalExcess = "Normal View"; // Default value മാറ്റി
  int _pageIndex1 = 0;

  String get selectedCategoryForNormalExcess => _selectedCategoryNormalExcess;

  void setSelectedCategoryForNormalAndExcess(String category) {
    _selectedCategoryNormalExcess = category;
    notifyListeners();
  }

  int get pageIndex1 => _pageIndex1;

  void setPageIndexForNormalExcess(int index) {
    _pageIndex1 = index;
    notifyListeners();
  }

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  Future<void> selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDate) {
      _fromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDate) {
      _toDate = picked;
      notifyListeners();
    }
  }

  DateTime? _fromDateact;
  DateTime? _toDateact;

  DateTime? get fromDateact => _fromDateact;
  DateTime? get toDateact => _toDateact;

  Future<void> selectFromDateAct(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDateact ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDateact) {
      _fromDateact = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDateAct(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateact ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateact) {
      _toDateact = picked;
      notifyListeners();
    }
  }

  DateTime? _fromDatesal;
  DateTime? _toDateasal;

  DateTime? get fromDatesal => _fromDatesal;
  DateTime? get toDatesal => _toDateasal;

  Future<void> selectFromDateSal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDatesal ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDatesal) {
      _fromDatesal = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDateSal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateasal ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateasal) {
      _toDateasal = picked;
      notifyListeners();
    }
  }

  DateTime? _fromDatephn;
  DateTime? _toDateaphn;

  DateTime? get fromDatephn => _fromDatephn;
  DateTime? get toDatephn => _toDateaphn;

  Future<void> selectFromDatePhn(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDatephn ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDatephn) {
      _fromDatephn = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDatePhn(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateaphn ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateaphn) {
      _toDateaphn = picked;
      notifyListeners();
    }
  }

  bool isExpanded = false;

  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }

  String selectedFilter = "ALL";

  void updateFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

// Toggle for sales exicutive active,vacation,leave
  int _selectedSalesIndex = 0;

  int get selectedSalesIndex => _selectedSalesIndex;

  void updateSelectedSalesIndex(int index) {
    _selectedSalesIndex = index;
    notifyListeners();
  }

  // Toggle for salesmen BM active, vacation, leave
  int _selectedSalesmenBmIndex = 0;

  int get selectedSalesmenBmIndex => _selectedSalesmenBmIndex;

  void updateSelectedSalesmenBmIndex(int index) {
    _selectedSalesmenBmIndex = index;
    notifyListeners();
  }

  // Toggle for driver BM active, vacation, leave
  int _selectedDriverBmIndex = 0;

  int get selectedDriverBmIndex => _selectedDriverBmIndex;

  void updateSelectedDriverBmIndex(int index) {
    _selectedDriverBmIndex = index;
    notifyListeners();
  }

  // Toggle For SalesExicutive view

  int _selectedToggleIndex = 0;
  int get selectedToggleIndex => _selectedToggleIndex;

  void updateToggleIndex(int index) {
    _selectedToggleIndex = index;
    notifyListeners();
  }

  // Linear progress for Sales Branch Manager

  bool _isFloorListVisibleSalesBM = false;
  bool _isOrderListVisibleSalesBM = false;

  bool get isFloorListVisibleSalesBM => _isFloorListVisibleSalesBM;
  bool get isOrderListVisibleSalesBM => _isOrderListVisibleSalesBM;

  void toggleFloorListVisibilitySalesBM() {
    _isFloorListVisibleSalesBM = !_isFloorListVisibleSalesBM;
    notifyListeners();
  }

  void toggleOrderListVisibilitySalesBM() {
    _isOrderListVisibleSalesBM = !_isOrderListVisibleSalesBM;
    notifyListeners();
  }
}
