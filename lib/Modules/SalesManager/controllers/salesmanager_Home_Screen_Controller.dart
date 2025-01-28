import 'package:flutter/material.dart';

class SalesManagerHomeScreenController with ChangeNotifier {
  bool? isSubmitButtonClicked;
  void submitButtonClick() {
    isSubmitButtonClicked = true;
    notifyListeners();
  }

  List<bool> isSubmitButtonClickedList = List.filled(5, false);

  void submitButtonClickk(int index) {
    isSubmitButtonClickedList[index] = true;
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

  Map<int, bool> approvalStatus = {};


  void toggleApprovalStatus(int index) {
    approvalStatus[index] = !(approvalStatus[index] ?? false);
    notifyListeners();
  }


  bool getApprovalStatus(int index) {
    return approvalStatus[index] ?? false;
  }
}
