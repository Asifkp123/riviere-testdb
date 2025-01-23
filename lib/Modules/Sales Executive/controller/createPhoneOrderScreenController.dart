import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Createphoneorderscreencontroller with ChangeNotifier {
  bool _isExpanded = false;
  bool _isFloorExpanded = false;
  bool _isRoomExpanded = false;
  String? _selectedFloor;
  String? _selectedBuilding;
  String? _selectedRoom;
  String searchQuery = "";

  final List<String> buildings = [
    'Burj Khalifa',
    'Burj Al Arab',
    'Emirates Towers',
    'Jumeirah Beach Hotel',
  ];

  final List<String> floors = [
    'Route 105 A',
    'Route 105 B',
    'Route 105 C',
    'Route 205 A',
    'Route 305 A',
  ];

  final List<String> rooms = ['101 A', '101 B', '101 C', '101 D'];
  int saleCount = 0;

  void incrementSale() {
    saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (saleCount > 0) {
      saleCount--;
      notifyListeners();
    }
  }

  final TextEditingController buildingController = TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController roomController = TextEditingController();

  bool get isBuildingExpanded => _isExpanded;
  bool get isFloorExpanded => _isFloorExpanded;
  bool get isRoomExpanded => _isRoomExpanded;

  String? get selectedFloor => _selectedFloor;
  String? get selectedBuilding => _selectedBuilding;
  String? get selectedRoom => _selectedRoom;

  bool? isShowSearchList;

  void showSearchList() {
    isShowSearchList = true;
    notifyListeners();
  }

  void toggleBuildingExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  void toggleFloorExpansion() {
    _isFloorExpanded = !_isFloorExpanded;
    notifyListeners();
  }

  void toggleRoomExpansion() {
    _isRoomExpanded = !_isRoomExpanded;
    notifyListeners();
  }

  void selectBuilding(String building) {
    _selectedBuilding = building;
    _isExpanded = false;
    searchQuery = "";
    buildingController.text = building;
    notifyListeners();
  }

  void selectFloor(String? floor) {
    _selectedFloor = floor;
    _isFloorExpanded = false;
    searchQuery = "";
    floorController.text = floor ?? "";
    notifyListeners();
  }

  void selectRoom(String room) {
    _selectedRoom = room;
    _isRoomExpanded = false;
    searchQuery = "";
    roomController.text = room;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  String _dateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isDateTextVisible = true;

  String get dateValue => _dateValue;
  bool get isDateTextVisible => _isDateTextVisible;

  void updateDateReport(String newDate) {
    _dateValue = newDate;
    notifyListeners();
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
  TextEditingController datePickerControllerCorporateCustomer =
      TextEditingController();
  TextEditingController datePickerControllerCouponsBookSale =
      TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  List<String> get timeOptions => ['Morning', 'Afternoon', 'Evening'];
  String? selectedTime;

  void updateSelectedTime(String? newValue) {
    selectedTime = newValue;
    notifyListeners();
  }
}
