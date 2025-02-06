import 'package:flutter/material.dart';

class SalesExecutiveAddEnquiryScreenController with ChangeNotifier {
  bool is220mlselected = false;
  bool is300mlselected = false;
  bool is500mlselected = false;
  bool is1Lselected = false;
  bool isHotCoolDispenser = false;
  bool isBottleRak = false;
  bool isMiniWaterDispenser = false;
  bool isManualPump = false;
  bool isTissueDoubleply = false;
  bool isDropdown = false;
  bool isCouponGenerated = false;
  bool isExpanded = false;
  int depositQuantity = 0;
  int facilityQuantity = 0;
  int sales220mlCount = 0;
  int sales300mlCount = 0;
  int sales500mlCount = 0;
  int sales1LCount = 0;
  int salesHotCoolDispenser = 0;
  int salesBottleRak = 0;
  int salesMiniWaterDispenser = 0;
  int salesManualPamp = 0;
  int salesTissueDoublePly = 0;
  int paidBottlesFOC = 0;

  Set<int> selectedManualCoupons = {};
  Set<int> selectedDigitalCoupons = {};

  void showAddFOC() {
    isExpanded = true;
    notifyListeners();
  }

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) paidBottlesFOC--;
    notifyListeners();
  }

  void addSelectedAccessory(int index) {
    if (!selectedAccessories.contains(index)) {
      selectedAccessories.add(index);
      notifyListeners();
    }
  }

  void removeSelectedBottle(int index) {
    selectedBottles.remove(index);
    notifyListeners();
  }

  void removeSelectedAccessory(int index) {
    selectedAccessories.remove(index);
    notifyListeners();
  }

  void toggleDropDown() {
    isDropdown = !isDropdown;
    notifyListeners();
  }

  void generateCoupon() {
    isCouponGenerated = true;
    notifyListeners();
  }

  void toggleManualCoupon(int index) {
    if (selectedManualCoupons.contains(index)) {
      selectedManualCoupons.remove(index);
    } else {
      selectedManualCoupons.add(index);
    }
    notifyListeners();
  }

  void toggleDigitalCoupon(int index) {
    if (selectedDigitalCoupons.contains(index)) {
      selectedDigitalCoupons.remove(index);
    } else {
      selectedDigitalCoupons.add(index);
    }
    notifyListeners();
  }

  void selectHotCoolDispenser() {
    isHotCoolDispenser = true;
    notifyListeners();
  }

  void selectBottleRak() {
    isBottleRak = true;
    notifyListeners();
  }

  void selectMiniWaterDispenser() {
    isMiniWaterDispenser = true;
    notifyListeners();
  }

  void selectManualPamp() {
    isManualPump = true;
    notifyListeners();
  }

  void selectTissueDoublePly() {
    isTissueDoubleply = true;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void unSelectHotCoolDispenser() {
    isHotCoolDispenser = false;
    notifyListeners();
  }

  void unSelectBottleRak() {
    isBottleRak = false;
    notifyListeners();
  }

  void unselectMiniWaterDispenser() {
    isMiniWaterDispenser = false;
    notifyListeners();
  }

  void unselectManualPamp() {
    isManualPump = false;
    notifyListeners();
  }

  void unselectTissueDoublePly() {
    isTissueDoubleply = false;
    notifyListeners();
  }

  void increaseDepositQuantity() {
    depositQuantity++;
    notifyListeners();
  }

  void decreaseDepositQuantity() {
    if (depositQuantity > 0) {
      depositQuantity--;
      notifyListeners();
    }
  }

  void increaseFacilityQuantity() {
    facilityQuantity++;
    notifyListeners();
  }

  void decreaseFacilityQuantity() {
    if (facilityQuantity > 0) {
      facilityQuantity--;
      notifyListeners();
    }
  }

  void increment220mlSale() {
    sales220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (sales220mlCount > 0) {
      sales220mlCount--;
      notifyListeners();
    }
  }

  void increment300mlSale() {
    sales300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (sales300mlCount > 0) {
      sales300mlCount--;
      notifyListeners();
    }
  }

  void increment500mlSale() {
    sales500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (sales500mlCount > 0) {
      sales500mlCount--;
      notifyListeners();
    }
  }

  void increment1LSale() {
    sales1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (sales1LCount > 0) {
      sales1LCount--;
      notifyListeners();
    }
  }

  void incrementHotCoolDispenserSale() {
    salesHotCoolDispenser++;
    notifyListeners();
  }

  void decrementHotCoolDispenserSale() {
    if (salesHotCoolDispenser > 0) {
      salesHotCoolDispenser--;
      notifyListeners();
    }
  }

  void incrementBottleRakSale() {
    salesBottleRak++;
    notifyListeners();
  }

  void decrementBottleRakSale() {
    if (salesBottleRak > 0) {
      salesBottleRak--;
      notifyListeners();
    }
  }

  void incrementMiniWaterDispenserSale() {
    salesMiniWaterDispenser++;
    notifyListeners();
  }

  void decrementMiniWaterDispenserSale() {
    if (salesMiniWaterDispenser > 0) {
      salesMiniWaterDispenser--;
      notifyListeners();
    }
  }

  void incrementManualPampSale() {
    salesManualPamp++;
    notifyListeners();
  }

  void decrementManualPampSale() {
    if (salesManualPamp > 0) {
      salesManualPamp--;
      notifyListeners();
    }
  }

  void incrementTissueDoublePlySale() {
    salesTissueDoublePly++;
    notifyListeners();
  }

  void decrementTissueDoublePlySale() {
    if (salesTissueDoublePly > 0) {
      salesTissueDoublePly--;
      notifyListeners();
    }
  }

  List<int> selectedBottles = [];
  List<int> selectedAccessories = [];
  // Add new methods for multiple selection
  void addSelectedBottle(int index) {
    if (!selectedBottles.contains(index)) {
      selectedBottles.add(index);
      notifyListeners();
    }
  }

  void clearSelections() {
    selectedBottles.clear();
    selectedAccessories.clear();
    notifyListeners();
  }

  int currentIndex = 0;
  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  String _selectedPTCategory = "Call Back";
  String get selectedPTCategory => _selectedPTCategory;
  void setSelectedCategory(String category) {
    _selectedPTCategory = category;
    notifyListeners();
  }
}
