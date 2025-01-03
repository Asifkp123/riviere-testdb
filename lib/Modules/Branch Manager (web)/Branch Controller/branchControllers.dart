import 'package:flutter/material.dart';

class BranchController extends ChangeNotifier{


  // increment and decre... function for Missing Adjustment page

  int value = 0;
  bool isProcessing = false;

  // Increment function
  void increment() {
    value++;
    notifyListeners();
  }

  // Decrement function
  void decrement() {
    isProcessing = true;
    if (value > 0) {
      value--;
    }
    notifyListeners();

}


// Date picker for Branch home page
  TextEditingController fromDateControllerForBrachHome = TextEditingController();
  TextEditingController toDateControllerForBrachHome = TextEditingController();

  DateTime? selectedFromDateBranchHome;
  DateTime? selectedToDateBranchHome;

  Future<void> fromeDatepickerForBranchHome(BuildContext context) async {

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

  Future<void> ToDatepickerForBranchHome(BuildContext context) async {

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

  // Date picker for Product wise sales Report page
  TextEditingController fromDateControllerForProduct = TextEditingController();
  TextEditingController toDateControllerForProduct = TextEditingController();

  DateTime? selectedFromDateProductPage;
  DateTime? selectedToDateProductPage;

  Future<void> fromeDatepickerForProductPage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateProductPage) {
      selectedFromDateProductPage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForProductPage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateProductPage) {
      selectedToDateProductPage = picked;
      notifyListeners();
    }
  }



  // Date picker for Missing Adjustment Missing page

  TextEditingController fromDateControllerForMissingpage= TextEditingController();
  TextEditingController toDateControllerForMissingpage = TextEditingController();

  DateTime? selectedFromDateMissingpage;
  DateTime? selectedToDateMissingpage;

  Future<void> fromeDatepickerForMissingpage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateMissingpage) {
      selectedFromDateMissingpage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForMissingpage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateMissingpage) {
      selectedToDateMissingpage = picked;
      notifyListeners();
    }
  }



  // Date picker for Service Agreements Excess page

  TextEditingController fromDateControllerForExcessgpage= TextEditingController();
  TextEditingController toDateControllerForExcessgpage = TextEditingController();

  DateTime? selectedFromDateExcesspage;
  DateTime? selectedToDateExcesspage;

  Future<void> fromeDatepickerForExcesspage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateExcesspage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateExcesspage) {
      selectedFromDateExcesspage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForExcesspage(BuildContext context) async {

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateExcesspage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateExcesspage) {
      selectedToDateExcesspage = picked;
      notifyListeners();
    }
  }

  ///route for Missing Excess

  String _selectedRouteCategoryForBranchMissingOrExcessAdjust = "Missing";
  String get selectedRouteCategoryForMissingOrExcessAdjust =>
      _selectedRouteCategoryForBranchMissingOrExcessAdjust;

  final int _selectedRoutePageIndexForMissingOrExcessAdjust = 0;
  int get selectedRoutePageIndexForMissingOrExcessAdjust =>
      _selectedRoutePageIndexForMissingOrExcessAdjust;

  void setRouteCategoryForMissingOrExcessAdjust(String category) {
    _selectedRouteCategoryForBranchMissingOrExcessAdjust = category;
    notifyListeners();
  }
  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

}
