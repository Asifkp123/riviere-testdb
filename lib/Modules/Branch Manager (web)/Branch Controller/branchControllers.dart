import 'package:flutter/material.dart';

class BranchController extends ChangeNotifier {


  // increment and decre... function for Missing Adjustment page
  List<int> values = List.generate(
      5, (index) => 0); // Initial values set to 0 for 5 items

  // Increment function for a specific index
  void increment(int index) {
    values[index]++;
    notifyListeners(); // Notify widgets to rebuild
  }

  // Decrement function for a specific index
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
  TextEditingController fromDateControllerForBrachHome = TextEditingController();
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

  TextEditingController fromDateControllerForMissingpage = TextEditingController();
  TextEditingController toDateControllerForMissingpage = TextEditingController();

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

  TextEditingController fromDateControllerForExcessgpage = TextEditingController();
  TextEditingController toDateControllerForExcessgpage = TextEditingController();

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


  // Date picker for Sales Report Tab Page

  TextEditingController fromDateControllerForSalesReportTab = TextEditingController();
  TextEditingController toDateControllerForSalesReportTab = TextEditingController();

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
    notifyListeners(); //
  }

  // Tab Bar For creditors List For Sales Exicutive

  String _currentItem = 'Creditors';
  String get currentItem => _currentItem;

  // Function to update the selected tab
  void creditReportScreenTabString(String tabName) {
    _currentItem = tabName;
    notifyListeners();
  }

   // Tab bar for Missing And ExcessPage
  String _selectedCategoryForMissingExcess = "Missing";
  int _pageIndex = 0;

  String get selectedCategoryForMissingExcessPage => _selectedCategoryForMissingExcess;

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

  String _selectedCategoryNormalExcess = "Normal View";  // Default value മാറ്റി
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


}

