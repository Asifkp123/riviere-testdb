import 'package:flutter/material.dart';

class SalesExecutiveScreenController with ChangeNotifier {
  String _selectedTab = 'Dashboard';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  String _driverScreenSelectedTab = 'Active';

  String get driverScreenSelectedTab => _driverScreenSelectedTab;
  void driverScreenSelectTab(String tab) {
    _driverScreenSelectedTab = tab;
    notifyListeners();
  }
}
