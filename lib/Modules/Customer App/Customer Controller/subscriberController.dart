import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';

class SubscriberController extends ChangeNotifier{


  /// date picker for mark vacation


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

  ///for  vacation withdrawal instruction

  int? _selectedIndex;

  int? get selectedIndex => _selectedIndex;

  void selectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }



  // Bottom Navigation Bar For SubscriberApp
  int _subscriberCurrentIndex = 0;
  int get subscriberCurrentIndex => _subscriberCurrentIndex;

  void updateSubscriberAppBottomBarIndex(int index) {
    _subscriberCurrentIndex = index;
    notifyListeners();
  }


  // SubScriberApp home screen coupon expiry change container

  int numberForSub = 25;
  void updateNumber(int newValue) {
    numberForSub = newValue;
    notifyListeners();
  }
}