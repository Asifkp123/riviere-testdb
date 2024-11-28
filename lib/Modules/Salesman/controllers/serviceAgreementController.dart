import 'package:flutter/material.dart';

class ServiceAgreementController with ChangeNotifier {
  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }
}
