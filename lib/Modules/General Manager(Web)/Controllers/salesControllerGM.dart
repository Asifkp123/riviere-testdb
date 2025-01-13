// import 'package:ant_design_flutter/ant_design_flutter.dart';
// import 'package:flutter/material.dart';
//
// class SalesController extends ChangeNotifier{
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
//   List<List<String>> buildingName = [
//     ["The Grand Horizon Towers"],
//     ["Skyline Vista Apartments"],
//     ["Emerald Bay Residences"],
//     ["Silver Creek Condominiums"],
//     ["Maplewood Estates"],
//     ["Sunset Ridge Villas"]
//   ];
//
//
//   // void updateSelectedBuilding(BuildContext context, int index) {
//   //   final selectedBuilding = buildingName[index][0];
//   //   // You can now use this value to update any state management solution or pass it to a parent widget.
//   //   print("Selected Building: $selectedBuilding");
//   // }
//   List<String> selectedBuildings = [];
//
//   void addBuilding(String building) {
//     if (!selectedBuildings.contains(building)) {
//       selectedBuildings.add(building);
//       notifyListeners();
//     }
//   }
//
//   void removeBuilding(String building) {
//     selectedBuildings.remove(building);
//     notifyListeners();
//   }
// }

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';

class SalesControllerGM extends ChangeNotifier {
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


  List<List<String>> buildingName = [
    ["The Grand Horizon Towers"],
    ["Skyline Vista Apartments"],
    ["Emerald Bay Residences"],
    ["Silver Creek Condominiums"],
    ["Maplewood Estates"],
    ["Sunset Ridge Villas"]
  ];
  List<List<String>> buildingCount = [
    ["80"],
    ["42"],
    ["25"],
    ["38"],
    ["48"],
    ["60"]
  ];


  List<String> selectedBuildings = [];

  bool isDropdownVisible = false;

  // Toggle dropdown visibility
  void toggleDropdown() {
    isDropdownVisible = !isDropdownVisible;
    notifyListeners();
  }

  // Add a building to the selected list
  void addBuilding(String building) {
    selectedBuildings.add(building);
    notifyListeners();
  }

  // Remove a building from the selected list
  void removeBuilding(String building) {
    selectedBuildings.remove(building);
    notifyListeners();
  }

  // Clear all selected buildings
  void clearBuildings() {
    selectedBuildings.clear();
    notifyListeners();
  }



  String _selectedCategoryNormalExcess = "Normal View";  // Default value മാറ്റി
  int _pageIndex1 = 0;

  String get selectedCategoryForNormalExcess => _selectedCategoryNormalExcess;

  void setSelectedCategoryForNormalAndExcess(String category) {
    _selectedCategoryNormalExcess = category;
    notifyListeners();
  }

  int get pageIndex1 => _pageIndex1;

  void setPageIndexForNormalExcess(int index) {
    _pageIndex1 = index;
    notifyListeners();
  }


  String _currentSalesRouteTab = 'All';
  String get currentSalesRouteTab=>_currentSalesRouteTab;

  void updateSalesRouteTab(String item) {
    _currentSalesRouteTab = item;
    notifyListeners();
  }



  // Continue with selected buildings (you can modify this to handle whatever logic is needed)
  // void continueWithSelectedBuildings() {
  //   // Handle continue logic, for example, navigating to another screen
  //   print("Continuing with the selected buildings: $selectedBuildings");
  //   notifyListeners();
  // }

  ///for sales route details

  //linear progress


  bool _isFloorListVisibleGM = false;
  bool _isOrderListVisibleGM = false;

  bool get isFloorListVisibleGM => _isFloorListVisibleGM;
  bool get isOrderListVisibleGM => _isOrderListVisibleGM;

  void toggleFloorListVisibilityGM() {
    _isFloorListVisibleGM = !_isFloorListVisibleGM;
    notifyListeners();
  }

  void toggleOrderListVisibilityGM() {
    _isOrderListVisibleGM = !_isOrderListVisibleGM;
    notifyListeners();
  }

  /// for add salesman

  int? _selectedSalesManIndex;

  int? get selectedSalesManIndex => _selectedSalesManIndex;

  void selectSalesManIndex(int index) {
    _selectedSalesManIndex = index;
    notifyListeners();
  }

  /// for select the  floor
  // int? _expandedIndex;
  //
  // int? get expandedIndex => _expandedIndex;
  //
  // void toggleDropdownRoute(int index) {
  //   if (_expandedIndex == index) {
  //     _expandedIndex = null; // Collapse if already expanded
  //   } else {
  //     _expandedIndex = index; // Expand the selected dropdown
  //   }
  //   notifyListeners(); // Notify listeners to rebuild UI
  // }

  int? _expandedIndex;

  int? get expandedIndex => _expandedIndex;

  void toggleDropdownRoute(int index) {
    if (_expandedIndex == index) {
      _expandedIndex = null; // Collapse if already expanded
    } else {
      _expandedIndex = index; // Expand the selected dropdown
    }
    notifyListeners(); // Notify listeners to rebuild UI
  }
}
