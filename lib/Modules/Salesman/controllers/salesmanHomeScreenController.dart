import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesmenHomescreenProvider with ChangeNotifier {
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

  void toggleModeBuildingList() {
    _selectedMode ='Compact';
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

  String _salesByCardDateValue =
      DateFormat('dd-MM-yyyy').format(DateTime.now());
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

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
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

  int _orderQuantity = 1;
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
    if (_orderQuantity > 1) {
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

  void clearSelections() {
    selectedBottles.clear();
    selectedAccessories.clear();
    notifyListeners();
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

  bool isCouponGenerated = false;

  void generateCoupon() {
    isCouponGenerated = true;
    notifyListeners();
  }

  void select200mll() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200mll() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300mll() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500mll() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1LL() {
    is1Lselected = false;
    notifyListeners();
  }

  void select300mll() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500mll() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1LL() {
    is1Lselected = true;
    notifyListeners();
  }

  // Add Product for phoneOrder Salse Details Sreerag.....

// 220ml variables
  bool _is220mlServiceAgreeSelected = false;
  int _sales220mlServiceAgreeCount = 0;

// 330ml variables
  bool _is300mlServiceAgreeSelected = false;
  int _sales300mlServiceAgreeCount = 0;

// 500ml variables
  bool _is500mlServiceAgreeSelected = false;
  int _sales500mlServiceAgreeCount = 0;

// 1.5L variables
  bool _is1LServiceAgreeSelected = false;
  int _sales1LServiceAgreeCount = 0;

// Selected frequency value
  String _selectedServiceAgreeValue = 'One Time';

// Getters
  bool get is220mlServiceAgreeSelected => _is220mlServiceAgreeSelected;

  bool get is300mlServiceAgreeSelected => _is300mlServiceAgreeSelected;

  bool get is500mlServiceAgreeSelected => _is500mlServiceAgreeSelected;

  bool get is1LServiceAgreeSelected => _is1LServiceAgreeSelected;

  String get selectedServiceAgreeValue => _selectedServiceAgreeValue;

// 220ml methods
  void unSelect220mlServiceAgree() {
    _is220mlServiceAgreeSelected = false;
    _sales220mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void select220mlServiceAgree() {
    _is220mlServiceAgreeSelected = true;
    _sales220mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void increment220mlServiceAgreeSale() {
    _sales220mlServiceAgreeCount++;
    notifyListeners();
  }

  void decrement220mlServiceAgreeSale() {
    if (_sales220mlServiceAgreeCount > 0) {
      _sales220mlServiceAgreeCount--;
      notifyListeners();
    }
  }

// 330ml methods
  void unSelect300mlServiceAgree() {
    _is300mlServiceAgreeSelected = false;
    _sales300mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void select300mlServiceAgree() {
    _is300mlServiceAgreeSelected = true;
    _sales300mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void increment300mlServiceAgreeSale() {
    _sales300mlServiceAgreeCount++;
    notifyListeners();
  }

  void decrement300mlServiceAgreeSale() {
    if (_sales300mlServiceAgreeCount > 0) {
      _sales300mlServiceAgreeCount--;
      notifyListeners();
    }
  }

// 500ml methods
  void unSelect500mlServiceAgree() {
    _is500mlServiceAgreeSelected = false;
    _sales500mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void select500mlServiceAgree() {
    _is500mlServiceAgreeSelected = true;
    _sales500mlServiceAgreeCount = 0;
    notifyListeners();
  }

  void increment500mlServiceAgreeSale() {
    _sales500mlServiceAgreeCount++;
    notifyListeners();
  }

  void decrement500mlServiceAgreeSale() {
    if (_sales500mlServiceAgreeCount > 0) {
      _sales500mlServiceAgreeCount--;
      notifyListeners();
    }
  }

// 1.5L methods
  void unSelect1LServiceAgree() {
    _is1LServiceAgreeSelected = false;
    _sales1LServiceAgreeCount = 0;
    notifyListeners();
  }

  void select1LServiceAgree() {
    _is1LServiceAgreeSelected = true;
    _sales1LServiceAgreeCount = 0;
    notifyListeners();
  }

  void increment1LServiceAgreeSale() {
    _sales1LServiceAgreeCount++;
    notifyListeners();
  }

  void decrement1LServiceAgreeSale() {
    if (_sales1LServiceAgreeCount > 0) {
      _sales1LServiceAgreeCount--;
      notifyListeners();
    }
  }

// Frequency selection method
  void setSelectedServiceAgreeValue(String? value) {
    if (value != null) {
      _selectedServiceAgreeValue = value;
      notifyListeners();
    }
  }

  int _serviceAgreeCount = 1;

  int get serviceAgreeCount => _serviceAgreeCount;

  void incrementServiceAgree() {
    _serviceAgreeCount++;
    notifyListeners();
  }

  void decrementServiceAgree() {
    if (_serviceAgreeCount > 0) {
      _serviceAgreeCount--;
      notifyListeners();
    }
  }

  String _serviceAgreeValue = '';

  String get serviceAgreeValue => _serviceAgreeValue;

  void setServiceAgreeValue(String? value) {
    _serviceAgreeValue = value ?? '';
    notifyListeners();
  }

// 300ml
  int _serviceAgree300mlCount = 1;

  int get serviceAgree300mlCount => _serviceAgree300mlCount;

  void incrementServiceAgree300ml() {
    _serviceAgree300mlCount++;
    notifyListeners();
  }

  void decrementServiceAgree300ml() {
    if (_serviceAgree300mlCount > 0) {
      _serviceAgree300mlCount--;
      notifyListeners();
    }
  }

  String _serviceAgree300mlValue = '';

  String get serviceAgree300mlValue => _serviceAgree300mlValue;

  void setServiceAgree300mlValue(String? value) {
    _serviceAgree300mlValue = value ?? '';
    notifyListeners();
  }

  // 500ml
  int _serviceAgree500mlCount = 1;

  int get serviceAgree500mlCount => _serviceAgree500mlCount;

  void incrementServiceAgree500ml() {
    _serviceAgree500mlCount++;
    notifyListeners();
  }

  void decrementServiceAgree500ml() {
    if (_serviceAgree500mlCount > 0) {
      _serviceAgree500mlCount--;
      notifyListeners();
    }
  }

  String _serviceAgree500mlValue = '';

  String get serviceAgree500mlValue => _serviceAgree500mlValue;

  void setServiceAgree500mlValue(String? value) {
    _serviceAgree500mlValue = value ?? '';
    notifyListeners();
  }

// 1Ltr
  int _serviceAgree1LCount = 1;

  int get serviceAgree1LCount => _serviceAgree1LCount;

  void incrementServiceAgree1L() {
    _serviceAgree1LCount++;
    notifyListeners();
  }

  void decrementServiceAgree1L() {
    if (_serviceAgree1LCount > 0) {
      _serviceAgree1LCount--;
      notifyListeners();
    }
  }

  String _serviceAgree1LValue = '';

  String get serviceAgree1LValue => _serviceAgree1LValue;

  void setServiceAgree1LValue(String? value) {
    _serviceAgree1LValue = value ?? '';
    notifyListeners();
  }

// index Check

  List<int> selectedBottlesServiveAgree = [];

  // Add new methods for multiple selection
  void addSelectedBottleServiceAgree(int index) {
    if (!selectedBottlesServiveAgree.contains(index)) {
      selectedBottlesServiveAgree.add(index);
      notifyListeners();
    }
  }

  void removeSelectedBottleServAgree(int index) {
    selectedBottlesServiveAgree.remove(index);
    notifyListeners();
  }

  void clearSelectionsSerAgree() {
    selectedBottlesServiveAgree.clear();

    notifyListeners();
  }

// Add Product for Accessories ServiceAgreement Sreerag.....

// Hot Cool Dispenser Sale
  bool _isHotCoolDispenserSaleSelected = false;
  int _salesHotCoolDispenserSaleCount = 0;

// Bottle Rak Sale
  bool _isBottleRakSaleSelected = false;
  int _salesBottleRakSaleCount = 0;

// Mini Water Dispenser Sale
  bool _isMiniWaterDispenserSaleSelected = false;
  int _salesMiniWaterDispenserSaleCount = 0;

// Manual Pump Sale
  bool _isManualPumpSaleSelected = false;
  int _salesManualPumpSaleCount = 0;

// Tissue Double Ply Sale
  bool _isTissueDoubleplySaleSelected = false;
  int _salesTissueDoubleplySaleCount = 0;

  bool get isHotCoolDispenserSaleSelected => _isHotCoolDispenserSaleSelected;
  bool get isBottleRakSaleSelected => _isBottleRakSaleSelected;
  bool get isMiniWaterDispenserSaleSelected =>
      _isMiniWaterDispenserSaleSelected;
  bool get isManualPumpSaleSelected => _isManualPumpSaleSelected;
  bool get isTissueDoubleplySaleSelected => _isTissueDoubleplySaleSelected;

  int get salesHotCoolDispenserSaleCount => _salesHotCoolDispenserSaleCount;
  int get salesBottleRakSaleCount => _salesBottleRakSaleCount;
  int get salesMiniWaterDispenserSaleCount => _salesMiniWaterDispenserSaleCount;
  int get salesManualPumpSaleCount => _salesManualPumpSaleCount;
  int get salesTissueDoubleplySaleCount => _salesTissueDoubleplySaleCount;

// Hot Cool Dispenser

  void selectHotCoolDispenserSale() {
    _isHotCoolDispenserSaleSelected = true;
    _salesHotCoolDispenserSaleCount = 0;
    notifyListeners();
  }

  void unSelectHotCoolDispenserSale() {
    _isHotCoolDispenserSaleSelected = false;
    _salesHotCoolDispenserSaleCount = 0;
    notifyListeners();
  }

  void incrementHotCoolDispenserSaleCount() {
    _salesHotCoolDispenserSaleCount++;
    notifyListeners();
  }

  void decrementHotCoolDispenserSaleCount() {
    if (_salesHotCoolDispenserSaleCount > 0) {
      _salesHotCoolDispenserSaleCount--;
      notifyListeners();
    }
  }

  String _hotCoolDispenserValue = '';

  String get hotCoolDispenserValue => _hotCoolDispenserValue;

  void setHotCoolDispenserValue(String? value) {
    _hotCoolDispenserValue = value ?? '';
    notifyListeners();
  }

//  Bottle Rak Sale

  void selectBottleRakSale() {
    _isBottleRakSaleSelected = true;
    _salesBottleRakSaleCount = 0;
    notifyListeners();
  }

  void unSelectBottleRakSale() {
    _isBottleRakSaleSelected = false;
    _salesBottleRakSaleCount = 0;
    notifyListeners();
  }

  void incrementBottleRakSaleCount() {
    _salesBottleRakSaleCount++;
    notifyListeners();
  }

  void decrementBottleRakSaleCount() {
    if (_salesBottleRakSaleCount > 0) {
      _salesBottleRakSaleCount--;
      notifyListeners();
    }
  }

  String _bottleRackValue = '';

  String get bottleRackValue => _bottleRackValue;

  void setBottleRackValue(String? value) {
    _bottleRackValue = value ?? '';
    notifyListeners();
  }

// Mini Water Dispenser Sale

  void selectMiniWaterDispenserSale() {
    _isMiniWaterDispenserSaleSelected = true;
    _salesMiniWaterDispenserSaleCount = 0;
    notifyListeners();
  }

  void unSelectMiniWaterDispenserSale() {
    _isMiniWaterDispenserSaleSelected = false;
    _salesMiniWaterDispenserSaleCount = 0;
    notifyListeners();
  }

  void incrementMiniWaterDispenserSaleCount() {
    _salesMiniWaterDispenserSaleCount++;
    notifyListeners();
  }

  void decrementMiniWaterDispenserSaleCount() {
    if (_salesMiniWaterDispenserSaleCount > 0) {
      _salesMiniWaterDispenserSaleCount--;
      notifyListeners();
    }
  }

  String _miniWaterDispenserValue = '';

  String get miniWaterDispenserValue => _miniWaterDispenserValue;

  void setMiniWaterDispenserValue(String? value) {
    _miniWaterDispenserValue = value ?? '';
    notifyListeners();
  }

//  Manual Pump Sale

  void selectManualPumpSale() {
    _isManualPumpSaleSelected = true;
    _salesManualPumpSaleCount = 0;
    notifyListeners();
  }

  void unSelectManualPumpSale() {
    _isManualPumpSaleSelected = false;
    _salesManualPumpSaleCount = 0;
    notifyListeners();
  }

// Methods for Manual Pump Sale
  void incrementManualPumpSaleCount() {
    _salesManualPumpSaleCount++;
    notifyListeners();
  }

  void decrementManualPumpSaleCount() {
    if (_salesManualPumpSaleCount > 0) {
      _salesManualPumpSaleCount--;
      notifyListeners();
    }
  }

  String _manualPumpValue = '';

  String get manualPumpValue => _manualPumpValue;

  void setManualPumpValue(String? value) {
    _manualPumpValue = value ?? '';
    notifyListeners();
  }

// Tissue Double Ply Sale

  void selectTissueDoubleplySale() {
    _isTissueDoubleplySaleSelected = true;
    _salesTissueDoubleplySaleCount = 0;
    notifyListeners();
  }

  void unSelectTissueDoubleplySale() {
    _isTissueDoubleplySaleSelected = false;
    _salesTissueDoubleplySaleCount = 0;
    notifyListeners();
  }

// Methods for Tissue Double Ply Sale
  void incrementTissueDoubleplySaleCount() {
    _salesTissueDoubleplySaleCount++;
    notifyListeners();
  }

  void decrementTissueDoubleplySaleCount() {
    if (_salesTissueDoubleplySaleCount > 0) {
      _salesTissueDoubleplySaleCount--;
      notifyListeners();
    }
  }

// index Check

  List<int> selectedAccessoriesServiceAgree = [];
  // Add new methods for multiple selection
  void addSelectedAccessoryServiceAgree(int index) {
    if (!selectedAccessoriesServiceAgree.contains(index)) {
      selectedAccessoriesServiceAgree.add(index);
      notifyListeners();
    }
  }

  void removeSelectedAccessoryServiceAgree(int index) {
    selectedAccessoriesServiceAgree.remove(index);
    notifyListeners();
  }

  void clearSelectionsAccessoryAgree() {
    selectedAccessoriesServiceAgree.clear();

    notifyListeners();
  }
// coupon dropdown for phoneOrder SalseDetails

  bool isDropdownPH = false;

  void toggleDropDownPh() {
    isDropdownPH = !isDropdownPH;
    notifyListeners();
  }

  // increment and decreement for shiftCustomer
  int saleCountt = 1;
  int depositQuantityy = 2;
  int facilityQuantityy = 0;

  void incrementDeposit() {
    depositQuantityy++;
    notifyListeners();
  }

  void decrementDeposit() {
    if (depositQuantityy > 2) {
      depositQuantityy--;
      notifyListeners();
    }
  }

  void incrementFacility() {
    facilityQuantityy++;
    notifyListeners();
  }

  void decrementFacility() {
    if (facilityQuantityy > 0) {
      facilityQuantityy--;
      notifyListeners();
    }
  }

  void incrementSalee() {
    saleCountt++;
    notifyListeners();
  }

  void decrementSalee() {
    if (saleCountt > 1) {
      saleCountt--;
      notifyListeners();
    }
  }

// increment and decreement for cancel
  bool _isExpanded = false;
  int _saleCountCancel = 1;

  bool get isExpanded => _isExpanded;
  int get saleCountCancel => _saleCountCancel;

  void toggleContainerVisibility() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  void incrementSaleCancel() {
    _saleCountCancel++;
    notifyListeners();
  }

  void decrementSaleCancel() {
    if (_saleCountCancel > 1) {
      _saleCountCancel--;
      notifyListeners();
    }
  }

  // incre decre cancel agreement

  int depositQuantityCancelAgre = 4;

  void incrementDepositCancelAgre() {
    depositQuantityCancelAgre++;
    notifyListeners();
  }

  void decrementDepositCancelAgre() {
    if (depositQuantityCancelAgre > 4) {
      depositQuantityCancelAgre--;
      notifyListeners();
    }
  }

  // lost Agreement
  int countLostAgreement = 1;

  void incrementLostAgreement() {
    countLostAgreement++;
    notifyListeners();
  }

  void decrementLostAgreement() {
    if (countLostAgreement > 1) {
      countLostAgreement--;
      notifyListeners();
    }
  }

  // HOt nd cool
  int countHotCool = 1;

  void incrementHot() {
    countHotCool++;
    notifyListeners();
  }

  void decrementHot() {
    if (countHotCool > 1) {
      countHotCool--;
      notifyListeners();
    }
  }

  bool _isDateVisible = true;

  bool get isDateVisible => _isDateVisible;

  void toggleDateVisibility(bool value) {
    _isDateVisible = value;
    notifyListeners();
  }

  // foc increment
  int facilityQuantityFoc = 1;

  void increaseFacilityQuantityFoc() {
    facilityQuantityFoc++;
    notifyListeners();
  }

  void decreaseFacilityQuantityFoc() {
    if (facilityQuantityFoc > 1) {
      facilityQuantityFoc--;
      notifyListeners();
    }
  }
}
