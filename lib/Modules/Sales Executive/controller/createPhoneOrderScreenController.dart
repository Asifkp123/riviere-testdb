import 'package:flutter/material.dart';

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
}
