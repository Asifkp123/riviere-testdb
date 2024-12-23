import 'package:flutter/material.dart';

class InventoryScreenController extends ChangeNotifier {
  int _currentTab = 0;
  String? _selectedUnit;
  final Map<String, TextEditingController> _controllers = {};

  int get currentTab => _currentTab;
  String? get selectedUnit => _selectedUnit;
  Map<String, TextEditingController> get controllers => _controllers;

  void changeTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  void changeSelectedUnit(String? newValue) {
    _selectedUnit = newValue;
    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  void disposeControllers() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
  }
}
