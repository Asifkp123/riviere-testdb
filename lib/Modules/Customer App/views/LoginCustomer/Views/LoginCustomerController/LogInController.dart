import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart';

class LoginProvider extends ChangeNotifier {
  //LogIn home screen coupon expiry change container

  int number = 25;
  void updateNumber(int newValue) {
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
  // loginx app day selection...
  String _selectedDay = '';

  String get selectedDay => _selectedDay;

  void selectDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }
  // sub app day selection...
  String _selectedDaySubApp = '';

  String get selectedDaySubApp => _selectedDaySubApp;

  void selectDaySubApp(String day) {
    _selectedDaySubApp = day;
    notifyListeners();
  }
}
