import 'package:flutter/material.dart';

class ServiceAgreementController with ChangeNotifier {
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

  DateTime _selectDateExtra = DateTime.now(); // Default to current date

// Getter
  DateTime get selectDateExtra => _selectDateExtra;

// Method to update the date
  void updateSelectDateExtra(DateTime date) {
    _selectDateExtra = date;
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
}
