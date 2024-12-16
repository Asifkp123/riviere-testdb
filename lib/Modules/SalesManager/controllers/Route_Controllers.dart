import 'package:flutter/material.dart';

class RouteProvider with ChangeNotifier {
  //Add Salesmen
  int _selectedIndex = -1;
  int _selectedCustomerIndex = -1;
  int _selectedExecutiveIndex = -1;
  int get selectedExecutiveIndex => _selectedExecutiveIndex;
  int get selectedIndex => _selectedIndex;
  int get selectedCustomerIndex => _selectedCustomerIndex;
  bool? selectedCustomer;
  bool? selectedExecutive;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setSelectedCustomerIndex(int index) {
    _selectedCustomerIndex = index;
    selectedCustomer = true;
    notifyListeners();
  }

  void setSelectedExecutiveIndex(int index) {
    _selectedExecutiveIndex = index;
    selectedExecutive = true;
    notifyListeners();
  }
  //next

  final List<String> _selectedItemsRoute1 = [];
  bool _isDropdownOpenRoute1 = false;

  final List<String> _selectedItemsRoute2 = [];
  bool _isDropdownOpenRoute2 = false;

  // RouteProvider();

  List<String> get selectedItemsRoute1 => _selectedItemsRoute1;
  bool get isDropdownOpenRoute1 => _isDropdownOpenRoute1;

  List<String> get selectedItemsRoute2 => _selectedItemsRoute2;
  bool get isDropdownOpenRoute2 => _isDropdownOpenRoute2;

  void toggleDropdownRoute1() {
    _isDropdownOpenRoute1 = !_isDropdownOpenRoute1;
    notifyListeners();
  }

  void toggleDropdownRoute2() {
    _isDropdownOpenRoute2 = !_isDropdownOpenRoute2;
    notifyListeners();
  }

  void toggleItemSelectionRoute1(String item) {
    if (_selectedItemsRoute1.contains(item)) {
      _selectedItemsRoute1.remove(item);
    } else {
      _selectedItemsRoute1.add(item);
    }
    notifyListeners();
  }

  void toggleItemSelectionRoute2(String item) {
    if (_selectedItemsRoute2.contains(item)) {
      _selectedItemsRoute2.remove(item);
    } else {
      _selectedItemsRoute2.add(item);
    }
    notifyListeners();
  }

  String getDisplayTextRoute1(String title) {
    if (_selectedItemsRoute1.isEmpty) {
      return title;
    } else {
      return _selectedItemsRoute1.join(', ');
    }
  }

  String getDisplayTextRoute2(String title) {
    if (_selectedItemsRoute2.isEmpty) {
      return title;
    } else {
      return _selectedItemsRoute2.join(', ');
    }
  }

  String _selectedCategory = "Customers";

  String get selectedCategory => _selectedCategory;

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  ///show more button

  int _itemCount = 4;
  final List<String> _customers = [
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
  ];

  int get itemCount => _itemCount;
  List<String> get customers => _customers;

  void loadMoreItems() {
    _itemCount = _customers.length;
    notifyListeners();
  }

  ///request for create route tabs

  String _selectedRouteCategory = "Requests";
  String get selectedRouteCategory => _selectedRouteCategory;

  int _selectedRouteCategoryPageIndex = 0;
  int get selectedRouteCategoryPageIndex => _selectedRouteCategoryPageIndex;

  void setRouteCategory(String category) {
    _selectedRouteCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedRouteCategoryPageIndex = index;
    notifyListeners();
  }
}
