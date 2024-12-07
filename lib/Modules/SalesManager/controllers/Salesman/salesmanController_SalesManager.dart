import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SalesmanController_SalesManager with ChangeNotifier {
  //pending List Card dropdown
  bool _isFloorListVisible1 = false;
  bool _isOrderListVisible2 = false;
  void _toggleOrderList() {
    _isOrderListVisible = !_isOrderListVisible;
  }

  void _toggleFloorList() {
    (_isFloorListVisible = !_isFloorListVisible);
  }

/********************* next ****************/
  String selectedCategory2 = "Pending";

  void onCategorySelected(String category) {
    selectedCategory2 = category;
  }

  String _selectedCategory = "Dashboard"; // Default value

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  bool? isUpdateDeliveryTime;
  bool? is220mlselected;
  bool? is300mlselected;
  bool? is500mlselected;
  bool? showServiveAgreementUpdate;
  bool? isShowSearchList;
  void showSearchList() {
    isShowSearchList = true;
    notifyListeners();
  }

  void showEditButton() {
    isUpdateDeliveryTime = true;
    notifyListeners();
  }

  void showServiceAgreementUpdate() {
    showServiveAgreementUpdate = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  bool? is1Lselected;

  int _sale500mlCount = 1;

  int get sales500mlCount => _sale500mlCount;
  void increment500mlSale() {
    _sale500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (_sale500mlCount > 0) {
      _sale500mlCount--;
      notifyListeners();
    }
  }

  int _sale220mlCount = 1;

  int get sales220mlCount => _sale220mlCount;
  void increment220mlSale() {
    _sale220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (_sale220mlCount > 0) {
      _sale220mlCount--;
      notifyListeners();
    }
  }

  int _sale300mlCount = 1;

  int get sales300mlCount => _sale300mlCount;
  void increment300mlSale() {
    _sale300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (_sale300mlCount > 0) {
      _sale300mlCount--;
      notifyListeners();
    }
  }

  int _sale1LCount = 1;

  int get sales1LCount => _sale1LCount;
  void increment1LSale() {
    _sale1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (_sale1LCount > 0) {
      _sale1LCount--;
      notifyListeners();
    }
  }

  // String _selectedCategory = "Pending";
  // String _selectedMode = "Expand";

  // String get selectedCategory => _selectedCategory;
  // String get selectedMode => _selectedMode;

  // void selectCategory(String category) {
  //   _selectedCategory = category;
  //   notifyListeners();
  // }

  // String _selectedPhoneOrderCategory = "Pending";

  // String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

  // void selectPhoneOrderCategory(String category) {
  //   _selectedPhoneOrderCategory = category;
  //   notifyListeners();
  // }

  // void selectMode(String mode) {
  //   _selectedMode = mode;
  //   notifyListeners();
  // }

  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;

  bool get isFloorListVisible => _isFloorListVisible;
  bool get isOrderListVisible => _isOrderListVisible;

  void toggleFloorListVisibility() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderListVisibility() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }

  // void toggleMode() {
  //   _selectedMode = _selectedMode == "Expand" ? "Compact" : "Expand";
  //   notifyListeners();
  // }

  int _saleCount = 5;

  int get saleCount => _saleCount;

  void incrementSale() {
    _saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (_saleCount > 0) {
      _saleCount--;
      notifyListeners();
    }
  }

  int _facilityCount = 0;

  int get facilityCount => _facilityCount;

  void incrementfacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementfacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }

  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesReportFromDate; // Default to current date
  DateTime? _selectedSalesReportToDate;
  // Getter
  DateTime? get selectedSalesReportFromDate => _selectedSalesReportFromDate;
  DateTime? get selectedSalesReportToDate => _selectedSalesReportToDate;

  // Method to update the date
  void salesReportFromDate(DateTime? date) {
    _selectedSalesReportFromDate = date;
    notifyListeners();
  }

  void salesReportToDate(DateTime date) {
    _selectedSalesReportToDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsFromDate; // Default to current date

  // Getter
  DateTime? get selectedSalesDetailsFromDate => _selectedSalesDetailsFromDate;

  // Method to update the date
  void salesDetailsFromDate(DateTime? date) {
    _selectedSalesDetailsFromDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsToDate; // Default to current date

  DateTime? _selectedfromDate; // Default to current date

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate; // Default to current date

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }
}
