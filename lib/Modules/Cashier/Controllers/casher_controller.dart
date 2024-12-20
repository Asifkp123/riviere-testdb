import 'package:flutter/material.dart';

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

}