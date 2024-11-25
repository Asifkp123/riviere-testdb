import 'package:flutter/material.dart';

class Salesmanhomescreencontroller with ChangeNotifier {
  String _selectedCategory = "Pending";
  String _selectedMode = "Expand";

  String get selectedCategory => _selectedCategory;
  String get selectedMode => _selectedMode;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void selectMode(String mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;

  bool get isFloorListVisible => _isFloorListVisible;
  bool get isOrderListVisible => _isOrderListVisible;

  void toggleFloorList() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderList() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }
}
