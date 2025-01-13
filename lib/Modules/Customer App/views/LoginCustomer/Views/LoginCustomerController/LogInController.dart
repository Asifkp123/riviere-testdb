import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart';

class LogInController extends ChangeNotifier {

  //LogIn home screen coupon expiry change container

  String number = "23";
  void updateNumber(String newValue) {
    number = newValue;
    notifyListeners();
  }

}