import 'package:flutter/material.dart';

class GeneralController extends ChangeNotifier {


  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

  String selectedFilter = "ALL";


  void updateFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }


  String selectedcredit = "ALL";


  void updateCreditfilt(String filter) {
    selectedcredit = filter;
    notifyListeners();
  }



  String selectedcustfilt = "ALL";


  void updateCustfilt(String filter) {
    selectedcustfilt = filter;
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }


  int _selectedIndex = -1;

  int get selectedIndex => _selectedIndex;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool isSelected(int index) {
    return _selectedIndex == index;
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


  // for  product wise  sales report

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

  /// filterbutton for homescreen

  String selectedFilterBtn = "ALL";


  void updateFilterBtn(String filter) {
    selectedFilterBtn = filter;
    notifyListeners();
  }




  DateTime? selectedStatusFromDate;
  void fromDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }
  DateTime? selectedStatusToDate;

  void toDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }



  String selectedFiltersts = "ALL";


  void updateFilterStatus(String filter) {
    selectedFiltersts = filter;
    notifyListeners();
  }



  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }



}

