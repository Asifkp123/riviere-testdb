import 'package:cloud_firestore/cloud_firestore.dart';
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
 final TextEditingController _routesearchController = TextEditingController();
  final TextEditingController _execsearchController = TextEditingController();


  TextEditingController get routesearchController => _routesearchController;
  TextEditingController get execsearchController => _execsearchController;



  void clearSearchControllers() {
    _routesearchController.clear();
    _execsearchController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _routesearchController.dispose();
    _execsearchController.dispose();
    super.dispose();
  }

  void updateTabIndex(int index) {
    _selectedTabIndex = index;
    clearSearchControllers();
    notifyListeners();

  }

  void resetNavigation() {
    _selectedIndex = 0;
    // We don't reset _selectedTabIndex here to maintain tab selection after navigation
    clearSearchControllers();
    notifyListeners();
  }
}
