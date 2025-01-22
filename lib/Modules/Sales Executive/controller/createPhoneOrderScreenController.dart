import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Createphoneorderscreencontroller with ChangeNotifier {
  bool _isExpanded = false;
  bool _isFloorExpanded = false;
  bool _isRoomExpanded = false;
  String? _selectedFloor;

  bool get isBuildingExpanded => _isExpanded;
  bool get isFloorExpanded => _isExpanded;
  bool get isRoomExpanded => _isExpanded;

  String? get selectedFloor => _selectedFloor;

  void toggleExpansion() {
    _isFloorExpanded = !_isFloorExpanded;
    notifyListeners();
  }

  void toggleRoomExpansion() {
    _isRoomExpanded = !_isRoomExpanded;
    notifyListeners();
  }

  void toggleBuildingExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  void selectFloor(String floor) {
    _selectedFloor = floor;
    _isFloorExpanded = false; // Collapse dropdown after selection
    notifyListeners();
  }

  int _saleCount = 5;

  int get saleCount => _saleCount;

  void incrementSale() {
    _saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (_saleCount > 0) {
      _saleCount--;
      notifyListeners();
    }
  }

  String? _selectedRoom;

  String? get selectedRoom => _selectedRoom;

  void selectRoom(String room) {
    _selectedRoom = room;
    _isRoomExpanded = false; // Collapse dropdown after selection
    notifyListeners();
  }

  String? _selectedBuilding;
  String? get selectedBuilding => _selectedBuilding;

  void selectBuilding(String building) {
    _selectedBuilding = building;
    _isExpanded = false; // Collapse the dropdown after selection
    notifyListeners();
  }

  String _dateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isDateTextVisible = true;

  String get dateValue => _dateValue;
  bool get isDateTextVisible => _isDateTextVisible;

  void updateDateReport(String newDate) {
    _dateValue = newDate;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  void hideDateText() {
    _isDateTextVisible = false;
    notifyListeners();
  }

  void showDateText() {
    _isDateTextVisible = true;
    notifyListeners();
  }

  TextEditingController datePickerController = TextEditingController();
  TextEditingController datePickerControllerSalesByCard =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCredit =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOnlineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOfflineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerClearance = TextEditingController();
  TextEditingController datePickerControllerMaintenanceCharge =
      TextEditingController();
  TextEditingController datePickerControllerShortageCompansation =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCash =
      TextEditingController();
  TextEditingController datePickerControllerCorporateCustomer = TextEditingController();
  TextEditingController datePickerControllerCouponsBookSale = TextEditingController();

  void updateDate(String date) {
    datePickerController.text = date;
    notifyListeners();
  }

  void updateDateSalesByCard(String date) {
    datePickerControllerSalesByCard.text = date;
    notifyListeners();
  }

  void updateDateSalesByCredit(String date) {
    datePickerControllerSalesByCredit.text = date;
    notifyListeners();
  }

  void updateDateSalesByOnlineCoupon(String date) {
    datePickerControllerSalesByOnlineCoupon.text = date;
    notifyListeners();
  }

  void updateDateSalesByOfflineCoupon(String date) {
    datePickerControllerSalesByOfflineCoupon.text = date;
    notifyListeners();
  }

  void updateDateClearance(String date) {
    datePickerControllerClearance.text = date;
    notifyListeners();
  }

  void updateDateMaintenanceCharge(String date) {
    datePickerControllerMaintenanceCharge.text = date;
    notifyListeners();
  }

  void updateDateShortageCompansation(String date) {
    datePickerControllerShortageCompansation.text = date;
    notifyListeners();
  }

  void updateDateSalesByCash(String date) {
    datePickerControllerSalesByCash.text = date;
    notifyListeners();
  }

  void updateDateCorporateCustomer(String date) {
    datePickerControllerCorporateCustomer.text = date;
    notifyListeners();
  }

  void updateDateCouponsBookSale(String date) {
    datePickerControllerCouponsBookSale.text = date;
    notifyListeners();
  }
}
