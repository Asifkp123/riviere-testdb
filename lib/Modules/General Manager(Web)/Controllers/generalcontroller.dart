import 'package:flutter/material.dart';

class GeneralController extends ChangeNotifier {


  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

  // Date picker for Branch home page
  TextEditingController fromDateControllerForBrachHome = TextEditingController();
  TextEditingController toDateControllerForBrachHome = TextEditingController();

  DateTime? selectedFromDateBranchHome;
  DateTime? selectedToDateBranchHome;

  Future<void> fromeDatepickerForGeneralHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateBranchHome) {
      selectedFromDateBranchHome = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForGeneralHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateBranchHome) {
      selectedToDateBranchHome = picked;
      notifyListeners();
    }
  }



}

