import 'package:flutter/widgets.dart';

class SalesExecutiveHomeScreenController with ChangeNotifier {
  int _depositCount = 0;
  int _saleCount = 0;
  int _facilityCount = 0;

  int get depositCount => _depositCount;
  int get saleCount => _saleCount;
  int get facilityCount => _facilityCount;

  void incrementDeposit() {
    _depositCount++;
    notifyListeners();
  }

  void decrementDeposit() {
    if (_depositCount > 0) {
      _depositCount--;
      notifyListeners();
    }
  }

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

  void incrementFacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }


  ///transferscreen

  String? selectedRoute;

  void updateSelectedRoute(String route) {
    selectedRoute = route;
    notifyListeners();
  }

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

  /// For vehicle status,product distribution Page dropdown
  bool _isPrimaryDropdownVisible = false;
  bool _isSecondaryDropdownVisible = false;

  bool get isPrimaryDropdownVisible => _isPrimaryDropdownVisible;
  bool get isSecondaryDropdownVisible => _isSecondaryDropdownVisible;

  void togglePrimaryDropdown() {
    _isPrimaryDropdownVisible = !_isPrimaryDropdownVisible;
    notifyListeners();
  }

  void toggleSecondaryDropdown() {
    _isSecondaryDropdownVisible = !_isSecondaryDropdownVisible;
    notifyListeners();
  }

}
