import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Constants/myColors.dart';

// class StoreManagerProvider with ChangeNotifier {
//
//   /// Selected category
//   String _selectedCategory = "Inventory In";
//
//   String get selectedCategory => _selectedCategory;
//
//   void setSelectedCategory(String category) {
//     _selectedCategory = category;
//     notifyListeners();
//   }
//
//
//   ///navigation
//   int _selectedIndex = 0;
//
//   int get selectedIndex => _selectedIndex;
//
//   void setSelectedIndex(int index) {
//     _selectedIndex = index;
//     notifyListeners();
//   }
//
//   /// Route_ForStoreManager Page dropdown
//
//   bool _isDropdownVisible = false;
//   bool _isDropdownVisible2 = false;
//
//   bool get isDropdownVisible => _isDropdownVisible;
//   bool get isDropdownVisible2 => _isDropdownVisible2;
//
//   void toggleDropdown() {
//     _isDropdownVisible = !_isDropdownVisible;
//     notifyListeners();
//   }
//
//   void toggleDropdown2() {
//     _isDropdownVisible2 = !_isDropdownVisible2;
//     notifyListeners();
//   }
// }

class StoreManagerProvider with ChangeNotifier {
  /// Selected category
  String _selectedCategory = "Inventory In";
  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  ///navigation
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  /// Route_ForStoreManager Page dropdown
  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;



  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  /// Inventory Management
  String? _selectedUnit;
  final Map<String, TextEditingController> _controllers = {};

  String? get selectedUnit => _selectedUnit;

  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },

    ],
    'Production Unit AUH': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Purchase': [],
  };

  /// Inventory Out Management
  String? _selectedOutUnit;
  final Map<String, TextEditingController> _outControllers = {};

  String? get selectedOutUnit => _selectedOutUnit;

  final List<String> outProductionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Scrap",
  ];

  final Map<String, List<Map<String, dynamic>>> outInventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon_out',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Scrap': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
  };


  StoreManagerProvider() {
    _initControllers();
  }

  void _initControllers() {
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _controllers[item['controllerId']] = TextEditingController();
        }
      }
    });

    outInventoryItems.forEach((unit,  items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _outControllers[item['controllerId']] = TextEditingController();
        }
      }
    });
  }

  TextEditingController? getController(String controllerId) {
    return _controllers[controllerId];
  }
  TextEditingController? getOutController(String controllerId) {
    return _outControllers[controllerId];
  }


  void setSelectedUnit(String? unit) {
    _selectedUnit = unit;
    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  void setSelectedOutUnit(String? unit) {
    _selectedOutUnit = unit;
    _outControllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  @override
  void dispose() {
    _controllers.forEach((_, controller) => controller.dispose());
    _outControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }


  String _selectedRoute = '';
  bool _isRouteSelected = false;

  String get selectedRoute => _selectedRoute;
  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  void clearSelectedRoute() {
    _selectedRoute = '';
    _isRouteSelected = false;
    notifyListeners();
  }

  ///for route seletcing for transfer
  String? _selectedRouteForTransfer; // Renamed variable for clarity

  String? get selectedRouteForTransfer => _selectedRouteForTransfer;

  void selectRouteForTransfer(String route) {
    _selectedRouteForTransfer = route;
    notifyListeners();
  }

}
