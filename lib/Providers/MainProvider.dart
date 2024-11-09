import 'package:flutter/cupertino.dart';

class MainProvider with ChangeNotifier {
  int currentIndex = 0;
  String currentItem ="";

  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void updateString(String item) {
    currentItem = item;
    notifyListeners();
  }

  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;

  // Update the mobile number and sync if needed
  void updateMobileNumber(String number) {
    mobileNumber = number;
    if (isSameAsMobile) {
      whatsappNumber = number;
    }
    notifyListeners();
  }

  // Toggle the sync and update WhatsApp number if needed
  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
    notifyListeners();
  }


  bool isExpanded = false;
  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();  // Notify all listeners (widgets) that the state has changed
  }


  String _selectedValue = '';
  String get selectedValue => _selectedValue;

  void setSelectedValue(String? value) {
    _selectedValue = value ?? '';
    notifyListeners();
  }



}