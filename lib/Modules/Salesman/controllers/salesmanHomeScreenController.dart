import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesmenHomescreenController with ChangeNotifier {
  bool? isUpdateDeliveryTime;
  bool? is220mlselected;
  bool? is300mlselected;
  bool? is500mlselected;
  bool? isHotCoolDispenser;

  bool? isMiniWaterDispenser;
  bool? isManualPump;
  bool? isTissueDoubleply;
  bool? showServiveAgreementUpdate;
  bool? isShowSearchList;
  bool? isShowContactButtons;

  void showContactButtons() {
    isShowContactButtons = true;
    notifyListeners();
  }
  // bool? isShowSearchList;
  void showSearchList() {
    isShowSearchList = true;
    notifyListeners();
  }

  void showEditButton() {
    isUpdateDeliveryTime = true;
    notifyListeners();
  }

  void showServiceAgreementUpdate() {
    showServiveAgreementUpdate = true;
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

  bool? is1Lselected;

  int _sale500mlCount = 1;

  int get sales500mlCount => _sale500mlCount;
  void increment500mlSale() {
    _sale500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (_sale500mlCount > 0) {
      _sale500mlCount--;
      notifyListeners();
    }
  }

  int _sale220mlCount = 1;

  int get sales220mlCount => _sale220mlCount;
  void increment220mlSale() {
    _sale220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (_sale220mlCount > 0) {
      _sale220mlCount--;
      notifyListeners();
    }
  }

  int _sale300mlCount = 1;

  int get sales300mlCount => _sale300mlCount;
  void increment300mlSale() {
    _sale300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (_sale300mlCount > 0) {
      _sale300mlCount--;
      notifyListeners();
    }
  }

  int _sale1LCount = 1;

  int get sales1LCount => _sale1LCount;
  void increment1LSale() {
    _sale1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (_sale1LCount > 0) {
      _sale1LCount--;
      notifyListeners();
    }
  }

  void selectHotCoolDispenser() {
    isHotCoolDispenser = true;
    notifyListeners();
  }

  void unSelectHotCoolDispenser() {
    isHotCoolDispenser = false;
    notifyListeners();
  }

  int _saleHotCoolDispenser = 1;

  int get salesHotCoolDispenser => _saleHotCoolDispenser;
  void incrementHotCoolDispenserSale() {
    _saleHotCoolDispenser++;
    notifyListeners();
  }

  void decrementHotCoolDispenserSale() {
    if (_saleHotCoolDispenser > 0) {
      _saleHotCoolDispenser--;
      notifyListeners();
    }
  }
  bool? isBottleRak;
  void selectBottleRak() {
    isBottleRak = true;
    notifyListeners();
  }

  void unSelectBottleRak() {
    isBottleRak = false;
    notifyListeners();
  }
  int _saleBottleRak = 1;

  int get salesBottleRak => _saleBottleRak;
  void incrementBottleRakSale() {
    _saleBottleRak++;
    notifyListeners();
  }

  void decrementBottleRakSale() {
    if (_saleBottleRak > 0) {
      _saleBottleRak--;
      notifyListeners();
    }
  }
  void selectMiniWaterDispenser() {
    isMiniWaterDispenser = true;
    notifyListeners();
  }

  void unselectMiniWaterDispenser() {
    isMiniWaterDispenser = false;
    notifyListeners();
  }
  int _saleMiniWaterDispenser = 1;

  int get salesMiniWaterDispenser => _saleMiniWaterDispenser;
  void incrementMiniWaterDispenserSale() {
    _saleMiniWaterDispenser++;
    notifyListeners();
  }

  void decrementMiniWaterDispenserSale() {
    if (_saleMiniWaterDispenser > 0) {
      _saleMiniWaterDispenser--;
      notifyListeners();
    }
  }
  void selectManualPamp() {
    isManualPump = true;
    notifyListeners();
  }

  void unselectManualPamp() {
    isManualPump = false;
    notifyListeners();
  }
  int _saleManualPamp = 1;

  int get salesManualPamp => _saleManualPamp;
  void incrementManualPampSale() {
    _saleManualPamp++;
    notifyListeners();
  }

  void decrementManualPampSale() {
    if (_saleManualPamp > 0) {
      _saleManualPamp--;
      notifyListeners();
    }
  }
  void selectTissueDoublePly() {
    isTissueDoubleply = true;
    notifyListeners();
  }

  void unselectTissueDoublePly() {
    isTissueDoubleply = false;
    notifyListeners();
  }
  int _saleTissueDoublePly = 1;

  int get salesTissueDoublePly => _saleTissueDoublePly;
  void incrementTissueDoublePlySale() {
    _saleTissueDoublePly++;
    notifyListeners();
  }

  void decrementTissueDoublePlySale() {
    if (_saleTissueDoublePly > 0) {
      _saleTissueDoublePly--;
      notifyListeners();
    }
  }

  String _selectedMode = "Expand";


  String get selectedMode => _selectedMode;
    String _selectedCategory = "Pending";
 String get selectedCategory => _selectedCategory;
  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedPhoneOrderCategory = "Pending";

  String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

  void selectPhoneOrderCategory(String category) {
    _selectedPhoneOrderCategory = category;
    notifyListeners();
  }

  void selectMode(String mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;

  bool get isFloorListVisible => _isFloorListVisible;
  bool get isOrderListVisible => _isOrderListVisible;

  void toggleFloorListVisibility() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderListVisibility() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }

  void toggleMode() {
    _selectedMode = _selectedMode == "Expand" ? "Compact" : "Expand";
    notifyListeners();
  }

  int _saleCount = 5;

  int get saleCount => _saleCount;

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

  int _returnCount = 0;

  int get returnCount => _returnCount;

  void incrementReturn() {
    _returnCount++;
    notifyListeners();
  }

  void decrementReturn() {
    if (_returnCount > 0) {
      _returnCount--;
      notifyListeners();
    }
  }


  int _facilityCount = 0;

  int get facilityCount => _facilityCount;

  void incrementfacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementfacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }

  int _lostCount = 0;
  int get lostCount => _lostCount;

  void incrementLost() {
    _lostCount++;
    notifyListeners();
  }

  void decrementLost() {
    if (_lostCount > 0) {
      _lostCount--;
      notifyListeners();
    }
  }


  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesReportFromDate; // Default to current date

  // Getter
  DateTime? get selectedSalesReportFromDate => _selectedSalesReportFromDate;

  // Method to update the date
  void salesReportFromDate(DateTime? date) {
    _selectedSalesReportFromDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsFromDate; // Default to current date

  // Getter
  DateTime? get selectedSalesDetailsFromDate => _selectedSalesDetailsFromDate;

  // Method to update the date
  void salesDetailsFromDate(DateTime? date) {
    _selectedSalesDetailsFromDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsToDate; // Default to current date

  // Getter
  DateTime? get selectedSalesDetailsToDate => _selectedSalesDetailsToDate;

  // Method to update the date
  void salesDetailsToDate(DateTime? date) {
    _selectedSalesDetailsToDate = date;
    notifyListeners();
  }

  DateTime? _selectedfromDate; // Default to current date

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate; // Default to current date

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  String _selectedValue = "Root No :101 A"; // Default value

  String get selectedValue => _selectedValue;

  void setSelectedValue(String newValue) {
    _selectedValue = newValue;
    notifyListeners();
  }

// date picker remove function SalesCard

  String _salesByCardDateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isSalesByCardDateTextVisible = true;

  String get salesByCardDateValue => _salesByCardDateValue;
  bool get isSalesByCardDateTextVisible => _isSalesByCardDateTextVisible;

  void updateSalesByCardDateReport(String newDate) {
    _salesByCardDateValue = newDate;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  void hideSalesByCardDateText() {
    _isSalesByCardDateTextVisible = false;
    notifyListeners();
  }

  void showSalesByCardDateText() {
    _isSalesByCardDateTextVisible = true;
    notifyListeners();
  }

  String currentTabPhoneOrder = 'Pending';

  void selectCategoryPhoneOrder(String category) {
    currentTabPhoneOrder = category;
    notifyListeners();
  }

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri, mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri, mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
    }


  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }
  int _orderQuantity = 0;
  double _totalAmount = 0.0;
  String _selectedType = "Sale"; // Add this variable to store the selected type

  int get orderQuantity => _orderQuantity;
  double get totalAmount => _totalAmount;
  String get selectedType => _selectedType; // Getter for selectedType

  // Method to update selected type
  void selectType(String type) {
    _selectedType = type;
    notifyListeners();
  }

  void addOrder() {
    _orderQuantity++;
    _updateTotalAmount();
    notifyListeners();
  }

  void removeOrder() {
    if (_orderQuantity > 0) {
      _orderQuantity--;
      _updateTotalAmount();
      notifyListeners();
    }
  }
  void _updateTotalAmount() {
    _totalAmount = _orderQuantity * 50.0;
  }

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  ///for salesman customer add sales details

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int salesCount = 0;
  int paidBottlesFOC = 0;
  int totalFOC = 2;

  int get getDepositQuantity => depositQuantity;
  int get getFacilityQuantity => facilityQuantity;
  int get getSaleCount => salesCount;
  int get getPaidBottlesFOC => paidBottlesFOC;
  int get getTotalFOC => totalFOC;

  void increasePaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decreasePaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      paidBottlesFOC--;
      notifyListeners();
    }
  }

  void increaseTotalFOC() {
    totalFOC++;
    notifyListeners();
  }

  void decreaseTotalFOC() {
    if (totalFOC > 0) {
      totalFOC--;
      notifyListeners();
    }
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

  void increaseSaleCount() {
    salesCount++;
    notifyListeners();
  }

  void decreaseSaleCount() {
    if (salesCount > 0) {
      salesCount--;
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

  void removeSelectedBottle(int index) {
    selectedBottles.remove(index);
    notifyListeners();
  }

  void addSelectedAccessory(int index) {
    if (!selectedAccessories.contains(index)) {
      selectedAccessories.add(index);
      notifyListeners();
    }
  }

  void removeSelectedAccessory(int index) {
    selectedAccessories.remove(index);
    notifyListeners();
  }

  // You might want to add methods to get selected items' details
  List<String> getSelectedBottleNames() {
    return selectedBottles.map((index) => ['200 ml x 1 Carton', '300 ml x 24 Pcs', '500 ml x 24 Pcs', '1.5 Ltr x 12 Pcs'][index]).toList();
  }

  List<String> getSelectedAccessoryNames() {
    return selectedAccessories.map((index) => ['Hot & Cool Dispenser', 'Bottle Rak', 'Mini Water Dispenser', 'Manual Pump', 'Tissue 1*5 150 double ply'][index]).toList();
  }

  void onItemTapped(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  String _selectedDatee = "";

  String get selectedDatee => _selectedDatee;

  void setSelectedDate(String date) {
    _selectedDatee = date;
    notifyListeners();
    }
  // void onItemTapped(int index) {
  //   _selectedIndex = index;
  //   notifyListeners();
  // }
  // List<String> selectedBottles = [];
  //
  // void addBottle(String bottle) {
  //   if (!selectedBottles.contains(bottle)) {
  //     selectedBottles.add(bottle);
  //     notifyListeners();
  //   }
  // }
  //
  // void removeBottle(String bottle) {
  //   selectedBottles.remove(bottle);
  //   notifyListeners();
  // }
  //
  // void clearSelection() {
  //   selectedBottles.clear();
  //   notifyListeners();
  // }
  //
  // List<String> selectedAccessories = [];
  //
  // void addAccessories(String bottle) {
  //   if (!selectedAccessories.contains(bottle)) {
  //     selectedAccessories.add(bottle);
  //     notifyListeners();
  //   }
  // }
  //
  // void removeAccessories(String bottle) {
  //   selectedAccessories.remove(bottle);
  //   notifyListeners();
  // }
  //
  // void clearAccessoriesSelection() {
  //   selectedAccessories.clear();
  //   notifyListeners();
  // }


  bool isDropdown = false;

  void toggleDropDown() {
    isDropdown = !isDropdown;
    notifyListeners();
  }

  Set<int> selectedManualCoupons = {}; // Track selected manual coupons
  Set<int> selectedDigitalCoupons = {}; // Track selected digital coupons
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
  bool isCouponGenerated=false;
  void generateCoupon(){
    isCouponGenerated=true;
    notifyListeners();
  }




}
// Set<int> selectedPetBottles = {}; // Track selected manual coupons
// Set<int> selectedAccessories = {}; // Track selected digital coupons
// void togglePetBottles(int index) {
//   if (selectedPetBottles.contains(index)) {
//     selectedPetBottles.remove(index);
//   } else {
//     selectedPetBottles.add(index);
//   }
//   notifyListeners();
// }
//
// void toggleAccessories(int index) {
//   if (selectedAccessories.contains(index)) {
//     selectedAccessories.remove(index);
//   } else {
//     selectedAccessories.add(index);
//   }
//   notifyListeners();
// }