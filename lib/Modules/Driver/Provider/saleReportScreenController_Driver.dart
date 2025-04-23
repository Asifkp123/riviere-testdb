import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SaleReportScreenProviderForDriver with ChangeNotifier {
  String _selectedCategory = "Dashboard"; // Default value
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  String currentItem = "Creditors";
  void creditReportScreenTabString(String item) {
    currentItem = item;
    notifyListeners();
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  TextEditingController dashboardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);

  setSalesDashboardDateDefault(){
    dashboardDateCt = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  setDashboardDate(DateTime date){
    dashboardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }



}
