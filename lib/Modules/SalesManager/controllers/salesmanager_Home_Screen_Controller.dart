import 'package:flutter/material.dart';

class SalesManagerHomeScreenController with ChangeNotifier {
  bool? isSubmitButtonClicked;
  void submitButtonClick() {
    isSubmitButtonClicked = true;
    notifyListeners();
  }
}
