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


  ///transferscreen

  String? selectedRoute;

  void updateSelectedRoute(String route) {
    selectedRoute = route;
    notifyListeners();
  }

  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;



  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  /// For vehicle status,product distribution Page dropdown
  bool _isPrimaryDropdownVisible = false;
  bool _isSecondaryDropdownVisible = false;

  bool get isPrimaryDropdownVisible => _isPrimaryDropdownVisible;
  bool get isSecondaryDropdownVisible => _isSecondaryDropdownVisible;

  void togglePrimaryDropdown() {
    _isPrimaryDropdownVisible = !_isPrimaryDropdownVisible;
    notifyListeners();
  }

  void toggleSecondaryDropdown() {
    _isSecondaryDropdownVisible = !_isSecondaryDropdownVisible;
    notifyListeners();
  }



  /// increment and Decrement For Transfer To Route 102
  // increment and decrement for Tranfer PetBottles To

  List<int> itemCountsPetBottlesTo = List.generate(4, (_) => 0); // Each item value store

  void incrementPetBottlesTo(int index) {
    itemCountsPetBottlesTo[index]++;
    notifyListeners();
  }

  void decrementPetBottlesTo(int index) {
    if (itemCountsPetBottlesTo[index] > 0) {
      itemCountsPetBottlesTo[index]--;
      notifyListeners();
    }
  }

// increment and decrement for Tranfer Accessories To

  List<int> itemCountsAccessoriesTo = List.generate(5, (_) => 0); // Each item value store

  void incrementAccessoriesTo(int index) {
    itemCountsAccessoriesTo[index]++;
    notifyListeners();
  }

  void decrementAccessoriesTo(int index) {
    if (itemCountsAccessoriesTo[index] > 0) {
      itemCountsAccessoriesTo[index]--;
      notifyListeners();
    }
  }

/// increment and Decrement For Transfer From Route 102
  // increment and decrement for Tranfer PetBottles From

  List<int> itemCountsPetBottlesFrom = List.generate(4, (_) => 0); // Each item value store

  void incrementPetBottlesFrom(int index) {
    itemCountsPetBottlesFrom[index]++;
    notifyListeners();
  }

  void decrementPetBottlesFrom(int index) {
    if (itemCountsPetBottlesFrom[index] > 0) {
      itemCountsPetBottlesFrom[index]--;
      notifyListeners();
    }
  }


// increment and decrement for Tranfer Accessories From

  List<int> itemCountsAccessoriesFrom = List.generate(5, (_) => 0); // Each item value store

  void incrementAccessoriesFrom(int index) {
    itemCountsAccessoriesFrom[index]++;
    notifyListeners();
  }

  void decrementAccessoriesFrom(int index) {
    if (itemCountsAccessoriesFrom[index] > 0) {
      itemCountsAccessoriesFrom[index]--;
      notifyListeners();
    }
  }

// container remove tranferList AproveClick time
  List<int> visibleIndexes = [0, 1];

  void hideContainer(int index) {
    visibleIndexes.remove(index);
    notifyListeners();
  }

  void showContainer(int index) {
    if (!visibleIndexes.contains(index)) {
      visibleIndexes.add(index);
      notifyListeners();
    }

  }

// container remove wareHouseList AproveClick time
  List<int> visibleIndexesWare = [0, 1];

  void hideContainerWare(int index) {
    visibleIndexesWare.remove(index);
    notifyListeners();
  }

  void showContainerWare(int index) {
    if (!visibleIndexesWare.contains(index)) {
      visibleIndexesWare.add(index);
      notifyListeners();
    }
  }

  ///for customer
  String _selectedCategory = "Customers";
  String _selectedContainer = "";
  TextEditingController _searchController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  String get selectedContainer => _selectedContainer;
  TextEditingController get searchController => _searchController;
  bool get isSearching => _searchController.text.isNotEmpty;

  void onContainerSelected(String container) {
    _selectedContainer = container;
    notifyListeners();
  }

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void clearContainer() {
    _selectedContainer = "";
    _searchController.clear();
    notifyListeners();
  }

  // date Picker for sales Report DashBoard

  final TextEditingController datePickerDashBoardController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool _isDashBoardContainerVisible = false;

  bool get isDashBoardContainerVisible => _isDashBoardContainerVisible;

  void toggleDashBoardContainerVisibility() {
    _isDashBoardContainerVisible = !_isDashBoardContainerVisible;
    notifyListeners();
  }


  // salse by card
  final TextEditingController datePickerSalesByCardController = TextEditingController();

  DateTime _salesByCardDate = DateTime.now();

  DateTime get salesByCardDate => _salesByCardDate;

  void updateSalesByCardDate(DateTime newDate) {
    _salesByCardDate = newDate;
    notifyListeners();
  }

  bool _isContainerVisible = false;

  bool get isContainerVisible => _isContainerVisible;

  void toggleContainerVisibility() {
    _isContainerVisible = !_isContainerVisible;
    notifyListeners();
  }

// sales credit
  final TextEditingController datePickerSalesByCreditController = TextEditingController();

  DateTime _salesByCreditDate = DateTime.now();

  DateTime get salesByCreditDate => _salesByCreditDate;

  void updateSalesByCreditDate(DateTime newDate) {
    _salesByCreditDate = newDate;
    notifyListeners();
  }

  bool _isSalesByCreditContainerVisible = false;

  bool get isSalesByCreditContainerVisible => _isSalesByCreditContainerVisible;

  void toggleSalesByCreditContainerVisibility() {
    _isSalesByCreditContainerVisible = !_isSalesByCreditContainerVisible;
    notifyListeners();
  }

  // salse byOnline Coupons
  final TextEditingController datePickerSalesByOnlineCouponController = TextEditingController();

  DateTime _salesByOnlineCouponDate = DateTime.now();

  DateTime get salesByOnlineCouponDate => _salesByOnlineCouponDate;

  void updateSalesByOnlineCouponDate(DateTime newDate) {
    _salesByOnlineCouponDate = newDate;
    notifyListeners();
  }

  bool _isSalesByOnlineCouponContainerVisible = false;

  bool get isSalesByOnlineCouponContainerVisible => _isSalesByOnlineCouponContainerVisible;

  void toggleSalesByOnlineCouponContainerVisibility() {
    _isSalesByOnlineCouponContainerVisible = !_isSalesByOnlineCouponContainerVisible;
    notifyListeners();
  }

  // salse by ofline

  final TextEditingController datePickerSalesByOfflineCouponController = TextEditingController();

  DateTime _salesByOfflineCouponDate = DateTime.now();

  DateTime get salesByOfflineCouponDate => _salesByOfflineCouponDate;

  void updateSalesByOfflineCouponDate(DateTime newDate) {
    _salesByOfflineCouponDate = newDate;
    notifyListeners();
  }

  bool _isSalesByOfflineCouponContainerVisible = false;

  bool get isSalesByOfflineCouponContainerVisible => _isSalesByOfflineCouponContainerVisible;

  void toggleSalesByOfflineCouponContainerVisibility() {
    _isSalesByOfflineCouponContainerVisible = !_isSalesByOfflineCouponContainerVisible;
    notifyListeners();
  }

  // corporate customer

  final TextEditingController datePickerCorporateCustomerController = TextEditingController();

  DateTime _corporateCustomerDate = DateTime.now();

  DateTime get corporateCustomerDate => _corporateCustomerDate;

  void updateCorporateCustomerDate(DateTime newDate) {
    _corporateCustomerDate = newDate;
    notifyListeners();
  }

  bool _isCorporateCustomerContainerVisible = false;

  bool get isCorporateCustomerContainerVisible => _isCorporateCustomerContainerVisible;

  void toggleCorporateCustomerContainerVisibility() {
    _isCorporateCustomerContainerVisible = !_isCorporateCustomerContainerVisible;
    notifyListeners();
  }

  // Coupons Book Sale controller

  final TextEditingController datePickerCouponsBookSaleController = TextEditingController();

  DateTime _couponsBookSaleDate = DateTime.now();

  DateTime get couponsBookSaleDate => _couponsBookSaleDate;

  void updateCouponsBookSaleDate(DateTime newDate) {
    _couponsBookSaleDate = newDate;
    notifyListeners();
  }

  bool _isCouponsBookSaleContainerVisible = false;

  bool get isCouponsBookSaleContainerVisible => _isCouponsBookSaleContainerVisible;

  void toggleCouponsBookSaleContainerVisibility() {
    _isCouponsBookSaleContainerVisible = !_isCouponsBookSaleContainerVisible;
    notifyListeners();
  }

// Sales By Cash controller

  final TextEditingController datePickerSalesByCashController = TextEditingController();

  DateTime _salesByCashDate = DateTime.now();

  DateTime get salesByCashDate => _salesByCashDate;

  void updateSalesByCashDate(DateTime newDate) {
    _salesByCashDate = newDate;
    notifyListeners();
  }

  bool _isSalesByCashContainerVisible = false;

  bool get isSalesByCashContainerVisible => _isSalesByCashContainerVisible;

  void toggleSalesByCashContainerVisibility() {
    _isSalesByCashContainerVisible = !_isSalesByCashContainerVisible;
    notifyListeners();
  }

// Sales Report Controller

  final TextEditingController datePickerSalesReportController = TextEditingController();

  DateTime _salesReportDate = DateTime.now();

  DateTime get salesReportDate => _salesReportDate;

  void updateSalesReportDate(DateTime newDate) {
    _salesReportDate = newDate;
    notifyListeners();
  }

  bool _isSalesReportContainerVisible = false;

  bool get isSalesReportContainerVisible => _isSalesReportContainerVisible;

  void toggleSalesReportContainerVisibility() {
    _isSalesReportContainerVisible = !_isSalesReportContainerVisible;
    notifyListeners();
  }

  // Maintenance Charge Controller

  final TextEditingController datePickerMaintenanceChargeController = TextEditingController();

  DateTime _maintenanceChargeDate = DateTime.now();

  DateTime get maintenanceChargeDate => _maintenanceChargeDate;

  void updateMaintenanceChargeDate(DateTime newDate) {
    _maintenanceChargeDate = newDate;
    notifyListeners();
  }

  bool _isMaintenanceChargeContainerVisible = false;

  bool get isMaintenanceChargeContainerVisible => _isMaintenanceChargeContainerVisible;

  void toggleMaintenanceChargeContainerVisibility() {
    _isMaintenanceChargeContainerVisible = !_isMaintenanceChargeContainerVisible;
    notifyListeners();
  }

  // Penalty Controller

  final TextEditingController datePickerPenaltyController = TextEditingController();

  DateTime _penaltyDate = DateTime.now();

  DateTime get penaltyDate => _penaltyDate;

  void updatePenaltyDate(DateTime newDate) {
    _penaltyDate = newDate;
    notifyListeners();
  }

  bool _isPenaltyContainerVisible = false;

  bool get isPenaltyContainerVisible => _isPenaltyContainerVisible;

  void togglePenaltyContainerVisibility() {
    _isPenaltyContainerVisible = !_isPenaltyContainerVisible;
    notifyListeners();
  }


  // Company Adjustment Controller

  final TextEditingController datePickerCompanyAdjustmentController = TextEditingController();

  DateTime _companyAdjustmentDate = DateTime.now();

  DateTime get companyAdjustmentDate => _companyAdjustmentDate;

  void updateCompanyAdjustmentDate(DateTime newDate) {
    _companyAdjustmentDate = newDate;
    notifyListeners();
  }

  bool _isCompanyAdjustmentContainerVisible = false;

  bool get isCompanyAdjustmentContainerVisible => _isCompanyAdjustmentContainerVisible;

  void toggleCompanyAdjustmentContainerVisibility() {
    _isCompanyAdjustmentContainerVisible = !_isCompanyAdjustmentContainerVisible;
    notifyListeners();
  }



}
