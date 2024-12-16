import 'package:flutter/material.dart';

class NotificationScreenController extends ChangeNotifier {
  String _selectedCategory = "Pending";

  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners(); // Notify listeners about the state change
  }
}
