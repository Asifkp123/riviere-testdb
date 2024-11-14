import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainProvider with ChangeNotifier {
  int currentIndex = 0;
  String currentItem ="";

  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void updateString(String item) {
    currentItem = item;
    notifyListeners();
  }

  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;

  // Update the mobile number and sync if needed
  void updateMobileNumber(String number) {
    mobileNumber = number;
    if (isSameAsMobile) {
      whatsappNumber = number;
    }
    notifyListeners();
  }

  // Toggle the sync and update WhatsApp number if needed
  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
    notifyListeners();
  }


  bool isExpanded = false;
  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();  // Notify all listeners (widgets) that the state has changed
  }


  String _selectedValue = '';
  String get selectedValue => _selectedValue;

  void setSelectedValue(String? value) {
    _selectedValue = value ?? '';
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

  /// filter chip for store manager
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;


  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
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
}