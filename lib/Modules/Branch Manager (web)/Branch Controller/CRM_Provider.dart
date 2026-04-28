import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';

class CRM_Prov extends ChangeNotifier{

  // date picker for CRM
  DateTime? _selectedCusFromDate;
  DateTime? _selectedCusToDate;
  DateTime? _selectedCusWeek;
  DateTime? _selectedCusMonth;
  //
  DateTime? get selectedFromDate => _selectedCusFromDate;
  DateTime? get selectedCusToDate => _selectedCusToDate;
  DateTime? get selectedCusWeek => _selectedCusWeek;
  DateTime? get selectedCusMonth => _selectedCusMonth;

  Future<void> selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusFromDate) {
      _selectedCusFromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusToDate) {
      _selectedCusToDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusWeekDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusWeek) {
      _selectedCusWeek = picked;
      notifyListeners();
    }
  }

  Future<void> selectCusMonthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCusMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCusMonth) {
      _selectedCusMonth = picked;
      notifyListeners();
    }
  }



}
