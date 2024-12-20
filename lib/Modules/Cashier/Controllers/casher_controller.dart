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