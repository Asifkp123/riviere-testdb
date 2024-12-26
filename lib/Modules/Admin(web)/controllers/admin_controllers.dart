import 'package:flutter/material.dart';

  class AdminController with ChangeNotifier {
  int _selectedIndex = 0;
  String _selectedCity = 'All';


  int get selectedIndex => _selectedIndex;
  String get selectedCity => _selectedCity;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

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

  ///view less or view more
  bool _isExpanded = true;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///from date to date

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  Future<void> selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDate) {
      _fromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDate) {
      _toDate = picked;
      notifyListeners();
    }
  }
}
