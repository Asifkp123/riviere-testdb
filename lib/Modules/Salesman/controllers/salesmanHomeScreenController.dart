import 'package:flutter/material.dart';

class Salesmanhomescreencontroller with ChangeNotifier {
  String selectedCategory = "Pending";
  String selectedMode = "Expand";
  void onCategorySelected(String category) {

    selectedCategory = category;
    notifyListeners();
  }

  void onModeSelected(String mode) {
   
      selectedMode = mode;
    notifyListeners();

  }
}
