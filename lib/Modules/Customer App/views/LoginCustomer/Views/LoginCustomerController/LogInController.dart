import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart';

class LogInController extends ChangeNotifier {

  //LogIn home screen coupon expiry change container

  String number = "23";
  void updateNumber(String newValue) {
    number = newValue;
    notifyListeners();
  }


  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

}