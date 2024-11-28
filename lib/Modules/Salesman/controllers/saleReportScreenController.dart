import 'package:flutter/material.dart';

class SaleReportScreenController with ChangeNotifier{
 String _selectedCategory = "Dashboard"; // Default value

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }
}