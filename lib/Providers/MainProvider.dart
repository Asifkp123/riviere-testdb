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

  void updateMobileNumber(String number) {
    mobileNumber = number;
    if (isSameAsMobile) {
      whatsappNumber = number;
    }
    notifyListeners();
  }

  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
    notifyListeners();
  }


  bool isExpanded = false;
  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }

  String _selectedValue = '';
  String get selectedValue => _selectedValue;

  void setSelectedValue(String? value) {
    _selectedValue = value ?? '';
    notifyListeners();
  }

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isclicked= false;
  int visibleContainerCount = 0;

  void incrementPaidBottlesFOC() {
      paidBottlesFOC++;
      notifyListeners();
  }
  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
        paidBottlesFOC--;
        notifyListeners();
    }
  }
  void incrementDeposit() {
      depositQuantity++;
      notifyListeners();
  }

  void decrementDeposit() {
    if (depositQuantity > 0) {
        depositQuantity--;
        notifyListeners();
    }
  }

  void incrementFacility() {
      facilityQuantity++;
      notifyListeners();

  }

  void decrementFacility() {
    if (facilityQuantity > 0) {
        facilityQuantity--;
        notifyListeners();
    }
  }

  void incrementSale() {
      saleCount++;
      notifyListeners();
  }

  void decrementSale() {
    if (saleCount > 0) {
        saleCount--;
        notifyListeners();
    }
  }

}