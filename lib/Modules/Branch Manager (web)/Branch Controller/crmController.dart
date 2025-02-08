// import 'package:ant_design_flutter/ant_design_flutter.dart';
// import 'package:flutter/material.dart';
//
// class CRMController extends ChangeNotifier{
//   //Date picker for inventory Screen
//
//   DateTime? _selectedFromDate;
//   DateTime? _selectedToDate;
//
//   DateTime? get selectedFromDate => _selectedFromDate;
//   DateTime? get selectedToDate => _selectedToDate;
//
//   String get formattedSelectedFromDate => _selectedFromDate != null
//       ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
//       : "From Date";
//
//   String get formattedSelectedToDate => _selectedToDate != null
//       ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
//       : "To Date";
//
//   Future<void> selectFromDate(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: _selectedFromDate ?? DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     if (pickedDate != null) {
//       _selectedFromDate = pickedDate;
//       notifyListeners();
//     }
//   }
//
//   Future<void> selectToDate(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: _selectedToDate ?? DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     if (pickedDate != null) {
//       _selectedToDate = pickedDate;
//       notifyListeners();
//     }
//   }
//
//
//
// }

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class CRMProvider extends ChangeNotifier {
  // date picker for CRM
  DateTime? _selectedCusFromDate;
  DateTime? _selectedCusToDate;
  DateTime? _selectedCusWeek;
  DateTime? _selectedCusMonth;
  //
  DateTime? get selectedcusFromDate => _selectedCusFromDate;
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

  // Date and Time Variables
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? _selectedWeekStartDate;
  DateTime? _selectedMonthDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;
  DateTime? get selectedWeekStartDate => _selectedWeekStartDate;
  DateTime? get selectedMonthDate => _selectedMonthDate;

  // Formatted Date Outputs
  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  String get formattedSelectedWeekStartDate => _selectedWeekStartDate != null
      ? "${_selectedWeekStartDate!.day}/${_selectedWeekStartDate!.month}/${_selectedWeekStartDate!.year}"
      : "Select Week";

  String get formattedSelectedMonthDate => _selectedMonthDate != null
      ? "${_selectedMonthDate!.month}/${_selectedMonthDate!.year}"
      : "Select Month";

  // Method to select From Date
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

  // Method to select To Date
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

  // Method to select Week
  Future<void> selectWeek(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedWeekStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      // Calculate the start of the week (e.g., Monday of the selected week)
      DateTime startOfWeek =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));

      // Set the selected start of the week
      _selectedWeekStartDate = startOfWeek;
      notifyListeners();
    }
  }

  // Method to select Month
  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonthDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonthDate = pickedDate;
      notifyListeners();
    }
  }
}
