import 'package:flutter/material.dart';

class AdminController with ChangeNotifier {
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

  String _selectedRegion = 'Dubai';

  String get selectedRegion => _selectedRegion;

  void updateRegion(String newRegion) {
    _selectedRegion = newRegion;
    notifyListeners();
  }

  String _selectedCategory = 'Pet Bottles';

  String get selectedCategory => _selectedCategory;

  void updateCategory(String newCategory) {
    _selectedCategory = newCategory;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  String? _selectedValue;

  String? get selectedValue => _selectedValue;

  set selectedValue(String? value) {
    _selectedValue = value;
    notifyListeners();
  }
}
