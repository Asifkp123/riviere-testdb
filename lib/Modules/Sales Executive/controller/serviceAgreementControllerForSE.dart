import 'package:flutter/material.dart';

import '../../../Models/productModel.dart';

class ServiceAgreementProviderForSE with ChangeNotifier {
  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

// extra
  DateTime _selectDateExtra = DateTime.now(); // Default to current date

// Getter
  DateTime get selectDateExtra => _selectDateExtra;

// Method to update the date
  void updateSelectDateExtra(DateTime date) {
    _selectDateExtra = date;
    notifyListeners();
  }

// Return
  DateTime _selectedDateReturn = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateReturn => _selectedDateReturn;

  // Method to update the selected date
  void updateSelectedDateReturn(DateTime date) {
    _selectedDateReturn = date;
    notifyListeners();
  }

// Lost
  DateTime _selectedDateLost = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateLost => _selectedDateLost;

  // Method to update the selected date
  void updateSelectedDateLost(DateTime date) {
    _selectedDateLost = date;
    notifyListeners();
  }

// cancel
  DateTime _selectedDateCancel = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateCancel => _selectedDateCancel;

  // Method to update the selected date
  void updateSelectedDateCancel(DateTime date) {
    _selectedDateCancel = date;
    notifyListeners();
  }

  bool isExtraExpanded(int index) => _isExpandedList[index];
  bool isCancelExpanded(int index) => _isExpandedList[index];
  bool isLostExpanded(int index) => _isExpandedList[index];
  bool isReturnExpanded(int index) => _isExpandedList[index];
  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];
  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  void toggleExtra(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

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

  String _selectedCategoryy = "Extra";

  String get selectedCategoryy => _selectedCategoryy;

  void onCategorySelected(String category) {
    _selectedCategoryy = category;
    notifyListeners();
  }

  int _visibleContainerCount = 0;
  bool _isDialogVisible = false;

  int get visibleContainerCount => _visibleContainerCount;
  bool get isDialogVisible => _isDialogVisible;

  void updateVisibleContainers() {
    if (_visibleContainerCount < 5) {
      _visibleContainerCount++;
      notifyListeners();
    }
  }

  void toggleDialogVisibility(bool value) {
    _isDialogVisible = value;
    notifyListeners();
  }

  int _saleCount = 0;
  int _depositQuantity = 3;
  int _facilityQuantity = 0;

  int get saleCount => _saleCount;
  int get depositQuantity => _depositQuantity;
  int get facilityQuantity => _facilityQuantity;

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

  void incrementDeposit() {
    _depositQuantity++;
    notifyListeners();
  }

  void decrementDeposit() {
    if (_depositQuantity > 0) {
      _depositQuantity--;
      notifyListeners();
    }
  }

  void incrementFacility() {
    _facilityQuantity++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityQuantity > 0) {
      _facilityQuantity--;
      notifyListeners();
    }
  }

  int lostSaleCount = 0;
  int lostDepositQuantity = 0;
  int lostFacilityQuantity = 0;

  // Increment functions
  void incrementLostFacility() {
    lostFacilityQuantity++;
    notifyListeners();
  }

  void decrementLostFacility() {
    if (lostFacilityQuantity > 0) {
      lostFacilityQuantity--;
      notifyListeners();
    }
  }

  void incrementLostSale() {
    lostSaleCount++;
    notifyListeners();
  }

  void decrementLostSale() {
    if (lostSaleCount > 0) {
      lostSaleCount--;
      notifyListeners();
    }
  }

  void incrementLostDeposit() {
    lostDepositQuantity++;
    notifyListeners();
  }

  void decrementLostDeposit() {
    if (lostDepositQuantity > 0) {
      lostDepositQuantity--;
      notifyListeners();
    }
  }

  // Getter methods to access variables
  int getLostSaleCount() => lostSaleCount;
  int getLostDepositQuantity() => lostDepositQuantity;
  int getLostFacilityQuantity() => lostFacilityQuantity;

  int cancelSaleCount = 0;

  // Increment the cancel sale count
  void incrementCancelSale() {
    cancelSaleCount++;
    notifyListeners();
  }

  // Decrement the cancel sale count
  void decrementCancelSale() {
    if (cancelSaleCount > 0) {
      cancelSaleCount--;
      notifyListeners();
    }
  }

  // Toggle visibility state for the cancelation container
  bool _isExpanded = false;
  bool get isExpandedd => _isExpanded;

  void toggleCancelContainerVisibility() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  int _selectedIndex = 1; // Initialize with -1 to indicate no selection

  int get selectedIndex => _selectedIndex;

  void updateIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  bool isAccessoryGenerated = false;

  void notifyAgreementPdf(bool value) {
    isAccessoryGenerated = value;
    notifyListeners();
  }

  // Add this new method to check accessories and update flag
  void updateAgreementGeneratedStatus(List<ProductModel> accessoriesList) {
    bool hasSelectedAccessory = accessoriesList.any((product) => product.isSelected);
    notifyAgreementPdf(hasSelectedAccessory);
  }
  int _selectedIndexforinvoice =
      1; // Initialize with -1 to indicate no selection

  int get selectedIndexforinvoice => _selectedIndexforinvoice;

  void updateIndexforinvoice(int index) {
    _selectedIndexforinvoice = index;
    notifyListeners();
  }
}
