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
  bool is220mlselected = false;
  bool is300mlselected = false;
  bool is500mlselected = false;
  bool is1Lselected = false;
  bool isHotCoolDispenser = false;
  bool isBottleRak = false;
  bool isMiniWaterDispenser = false;
  bool isManualPump = false;
  bool isTissueDoubleply = false;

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
  void removeSelectedBottle(int index) {
    selectedBottles.remove(index);
    notifyListeners();
  }

  List<int> selectedBottles = [];
  List<int> selectedAccessories = [];
  // Add new methods for multiple selection
  void addSelectedBottle(int index) {
    if (!selectedBottles.contains(index)) {
      selectedBottles.add(index);
      notifyListeners();
    }
  }

  void clearSelections() {
    selectedBottles.clear();
    selectedAccessories.clear();
    notifyListeners();
  }

  void selectHotCoolDispenser() {
    isHotCoolDispenser = true;
    notifyListeners();
  }

  void selectBottleRak() {
    isBottleRak = true;
    notifyListeners();
  }

  void selectMiniWaterDispenser() {
    isMiniWaterDispenser = true;
    notifyListeners();
  }

  void selectManualPamp() {
    isManualPump = true;
    notifyListeners();
  }

  void selectTissueDoublePly() {
    isTissueDoubleply = true;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void unSelectHotCoolDispenser() {
    isHotCoolDispenser = false;
    notifyListeners();
  }

  void unSelectBottleRak() {
    isBottleRak = false;
    notifyListeners();
  }

  void unselectMiniWaterDispenser() {
    isMiniWaterDispenser = false;
    notifyListeners();
  }

  void unselectManualPamp() {
    isManualPump = false;
    notifyListeners();
  }

  void unselectTissueDoublePly() {
    isTissueDoubleply = false;
    notifyListeners();
  }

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
