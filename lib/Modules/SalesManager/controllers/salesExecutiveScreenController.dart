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


  String _selectedCategory = "Enquiries";

  String get selectedCategory => _selectedCategory;

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedPhoneOrderCategory = "Pending";
  String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

   int _selectedPhoneOrderCategoryPageIndex = 0;
  int get selectedPhoneOrderCategoryIndex => _selectedPhoneOrderCategoryPageIndex;

  // Update the selected category
  void setPhoneOrderCategory(String category) {
    _selectedPhoneOrderCategory = category;
    notifyListeners();
  }
  void setPageIndex(int index) {
    _selectedPhoneOrderCategoryPageIndex = index;
    notifyListeners();
  }
}
