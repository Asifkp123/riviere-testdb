import 'package:flutter/material.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';

import '../../Branch Manager (web)/views/HomeScreen/Route.dart';

class CashierControllers with ChangeNotifier {
  ///select date for coupon details

  String selectedDate = '';

  void selectDate(String date) {
    selectedDate = date;
    notifyListeners();
  }

  String selectedCashierDate = '';

  void selectCashierDate(String date) {
    selectedCashierDate = date;
    notifyListeners();
  }

  final Map<int, bool> _visibilityStates = {};


  void toggleVisibility(int index) {
    if (_visibilityStates.containsKey(index)) {
      _visibilityStates[index] = !_visibilityStates[index]!;
    } else {
      _visibilityStates[index] = true;
    }
    notifyListeners();
  }


  bool isVisible(int index) {
    return _visibilityStates[index] ?? false;
  }
/// allocated coupon selection
  final List<String> _selectedCoupons = [];

  List<String> get selectedCoupons => _selectedCoupons;

  void toggleCouponSelection(String couponCode) {
    if (_selectedCoupons.contains(couponCode)) {
      _selectedCoupons.remove(couponCode); // Deselect coupon
    } else {
      _selectedCoupons.add(couponCode); // Select coupon
    }
    notifyListeners(); // Notify listeners to update UI
  }

  // Clear selected coupons
  void clearSelection() {
    _selectedCoupons.clear();
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  // bool isCashier = false;
  //
  // void toggleCashier(bool value) {
  //   isCashier = value;
  //   notifyListeners();
  // }

  final Map<int, bool> isCashier = {};


  void toggleCashier(int index) {
    if (isCashier.containsKey(index)) {
      isCashier[index] = !isCashier[index]!;
    } else {
      isCashier[index] = true;
    }
    notifyListeners();
  }


  bool isVisiblecashier(int index) {
    return isCashier[index]??false;
  }

  List<Map<String, dynamic>> _tabs = [
    {"title": "Route 115 - A", "page": CashierHomeScreen()},
    {"title": "Route 116 - B", "page": CashierHomeScreen()},
    {"title": "Route 116 - C", "page": CashierHomeScreen()},
    {"title": "Route 116 - C", "page": CashierHomeScreen()},
    {"title": "Route 116 - C", "page": CashierHomeScreen()},
    {"title": "Route 116 - C", "page": CashierHomeScreen()},
  ];

  List<Map<String, dynamic>> get tabs => _tabs;

  void addTab(String title, Widget page) {
    _tabs.add({"title": title, "page": page});
    notifyListeners();
  }

  void closeTab(int index) {
    _tabs.removeAt(index);
    notifyListeners();
  }


  List<Map<String, String>> _items = [
    {"route": "Route No :105 A", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :106 B", "salesman": "John Doe, Jane Smith"},
    {"route": "Route No :107 C", "salesman": "Alice, Bob"},
    {"route": "Route No :108 D", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :109 F", "salesman": "John Doe, Jane Smith"},
  ];

  List<Map<String, String>> get items => _items;

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners(); // Notify listeners to rebuild the UI
  }



}