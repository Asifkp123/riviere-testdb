import 'package:flutter/material.dart';

class CashierControllers with ChangeNotifier {
  ///select date for coupon details

  String selectedDate = '';

  void selectDate(String date) {
    selectedDate = date;
    notifyListeners();
  }

  String selectedcashierdate = '';

  void selectCashierDate(String date) {
    selectedcashierdate = date;
    notifyListeners();
  }

}