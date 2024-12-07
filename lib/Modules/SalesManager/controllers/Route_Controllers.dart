import 'package:flutter/material.dart';

class RouteProvider with ChangeNotifier {
  final List<String> _selectedItems = [];
  bool _isDropdownOpen = false;
  final int maxSelections;
  RouteProvider({this.maxSelections = 4});
  List<String> get selectedItems => _selectedItems;
  bool get isDropdownOpen => _isDropdownOpen;

  void toggleDropdown() {
    _isDropdownOpen = !_isDropdownOpen;
    notifyListeners();
  }

  void toggleItemSelection(String item) {
    if (_selectedItems.contains(item)) {
      _selectedItems.remove(item);
    } else if (_selectedItems.length < maxSelections) {
      _selectedItems.add(item);
    }
    notifyListeners();
  }

  String getDisplayText(String title) {
    if (selectedItems.isEmpty) {
      return title;
    } else {
      return selectedItems.join(', ');
    }
  }

}