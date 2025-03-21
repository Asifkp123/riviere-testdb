import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StoreOperator_provider with ChangeNotifier {
  ///navigation
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }


  /// Route_ForStoreManager Page dropdown
  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;

  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  String _selectedRoute = 'Select Route';

  String get selectedRoute => _selectedRoute;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    notifyListeners();
  }

  bool _isRouteSelected = false;
  bool get isRouteSelected => _isRouteSelected;

  void setRouteSelection(bool isSelected) {
    _isRouteSelected = isSelected;
    notifyListeners();
  }

  ///count for Pending & Approved

  int _selectedTabIndex = 0;

  int get selectedTabIndex => _selectedTabIndex;

  void updateTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }








}
