import 'package:flutter/material.dart';

class GeneralController extends ChangeNotifier {


  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

  // Toggle for sales exicutive active,vacation,leave  GM.........
  int _selectedSalesIndex = 0;

  int get selectedSalesIndex => _selectedSalesIndex;

  void updateSelectedSalesIndex(int index) {
    _selectedSalesIndex = index;
    notifyListeners();
  }

  // Region selection
  void updateSelection(int index) {
    notifyListeners();
  }

  //Rigio selection index
  int selectedIndex = -1;

  void setSelectedIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  // Toggle For SalesExicutive view Gm

  int _selectedToggleIndex = 0;
  int get selectedToggleIndex => _selectedToggleIndex;

  void updateToggleIndex(int index) {
    _selectedToggleIndex = index;
    notifyListeners();
  }

  //Customer Toggle

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }


}


