import 'package:flutter/material.dart';

class DashboardScreenControllerForAdmin with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }





  bool? showRouteBottleStoreWeb;

  void showRouteBottleStoreWebScreen() {
    showRouteBottleStoreWeb = true;
    notifyListeners();
  }

  void backToPreviousScreen() {
    showRouteBottleStoreWeb = false;
    notifyListeners();
  }
}
