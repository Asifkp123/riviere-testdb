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
}
