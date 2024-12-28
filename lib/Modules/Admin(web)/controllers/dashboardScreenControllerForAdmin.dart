import 'package:flutter/material.dart';

class DashboardScreenControllerForAdmin with ChangeNotifier {
  int? notificationsCount;

  int? customersCount;
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }

  String _selectedCategory = 'Pending';

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  String _selectedTab = 'Coupons';

  String get selectedTab => _selectedTab;

  void setSelectedTab(String tab) {
    _selectedTab = tab;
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

  List<int> _counters = [0, 0, 0]; // Example list for 3 counters

  int getCounter(int index) => _counters[index];

  void increment(int index) {
    _counters[index]++;
    notifyListeners(); // Notify listeners to update UI
  }

  void decrement(int index) {
    if (_counters[index] > 0) {
      // Check if counter is greater than 0
      _counters[index]--;
      notifyListeners(); // Notify listeners to update UI
    }
  }
}
