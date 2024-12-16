import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FinanceManagerController  with ChangeNotifier {

  /// tab for CorporateCustomers

  String _selectedTab = 'All';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  ///view less / view more
  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

}