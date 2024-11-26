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

  void toggleFloorListVisibility() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderListVisibility() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }




   int _saleCount = 0;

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
}
