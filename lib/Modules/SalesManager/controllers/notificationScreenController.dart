import 'package:flutter/material.dart';

class NotificationScreenController extends ChangeNotifier {
  String _selectedCategory = "Pending";

  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
