import 'package:flutter/material.dart';

class SalesManagerHomeScreenController with ChangeNotifier {
  bool? isSubmitButtonClicked;
  void submitButtonClick() {
    isSubmitButtonClicked = true;
    notifyListeners();
  }

  int _facilityQuantity = 0;

  int get facilityQuantity => _facilityQuantity;

  void incrementFacility() {
    _facilityQuantity++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityQuantity > 0) {
      _facilityQuantity--;
      notifyListeners();
    }
  }
}
