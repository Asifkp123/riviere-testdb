import 'package:flutter/material.dart';

class SaleReportScreenController_Driver with ChangeNotifier {
  String _selectedCategory = "Dashboard"; // Default value

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  String currentItem = "Creditors";
  void creditReportScreenTabString(String item) {
    currentItem = item;
    notifyListeners();
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }
}
