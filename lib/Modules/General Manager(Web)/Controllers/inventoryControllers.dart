import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';

class InventoryControllers extends ChangeNotifier{
//Date picker for inventory Screen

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

// DateTime? selectedFromDateInventoryAll;
// DateTime? selectedToDateInventoryAll;
//
// Future<void> fromeDatepickerForInventoryAll(BuildContext context) async {
//
//   final DateTime? picked = await showDatePicker(
//     context: context,
//     initialDate: selectedFromDateInventoryAll ?? DateTime.now(),
//     firstDate: DateTime(2000),
//     lastDate: DateTime(2050),
//   );
//
//   if (picked != null && picked != selectedFromDateInventoryAll) {
//     selectedFromDateInventoryAll = picked;
//     notifyListeners();
//   }
// }
//
// Future<void> ToDatepickerForInventoryAll(BuildContext context) async {
//
//   final DateTime? picked = await showDatePicker(
//     context: context,
//     initialDate: selectedToDateInventoryAll ?? DateTime.now(),
//     firstDate: DateTime(2000),
//     lastDate: DateTime(2050),
//   );
//
//   if (picked != null && picked != selectedToDateInventoryAll) {
//     selectedToDateInventoryAll = picked;
//     notifyListeners();
//   }
// }
