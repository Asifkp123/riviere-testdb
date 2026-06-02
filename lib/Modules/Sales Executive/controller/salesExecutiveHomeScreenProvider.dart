import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class SalesExecutiveHomeScreenProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  int currentIndex = 0;
  void updateIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  String selectedFromoDate = '';
  void onTapFunction(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime(2200),
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      selectedFromoDate = DateFormat('dd-MM-yyyy').format(pickedDate);
    }
  }

  String _selectedPTCategory = "Call Back";
  String get selectedPTCategory => _selectedPTCategory;
  void setSelectedCategory(String category) {
    _selectedPTCategory = category;
    notifyListeners();
  }

  int _selectedIndexOfExNav = 0; // No item selected initially

  int get selectedIndexOfExNav => _selectedIndexOfExNav;
  void selectIndex(int index) {
    _selectedIndexOfExNav = index;
    notifyListeners(); // Notify listeners to rebuild
  }

// Default selected value

  void setSelectedFollowUpDate(DateTime date) {
    _selectedUpdatedFollowUpDate = date;
    notifyListeners();
  }

  bool isBachelor = false;
  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  bool? showEditButton = false;
  void updateShowEditButton() {
    showEditButton = true;
    notifyListeners();
  }

  bool isExistingCustomer = false;
  void existingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  bool isPetBottleCustomer = false;
  void togglePetBottleCustomer(bool value) {
    isPetBottleCustomer = value;
    notifyListeners();
  }

  bool isCorporateCreditCustomer = false;
  void cororateCreditCustomer(bool value) {
    isCorporateCreditCustomer = value;
    notifyListeners();
  }



  String watchmanMobileNumber = '';
  String watchmanWhatsappNumber = '';
  bool isSameAsWatchmanMobile = false;
  void togglewatchmanSameAsMobile(bool value) {
    isSameAsWatchmanMobile = value;
    watchmanWhatsappNumber = isSameAsWatchmanMobile ? watchmanMobileNumber : '';
    notifyListeners();
  }

  String corporateMobileNumber = '';
  String corporateWhatsappNumber = '';
  bool isSameAsCorporateMobile = false;
  void toggleCorporateSameAsMobile(bool value) {
    isSameAsCorporateMobile = value;
    corporateWhatsappNumber =
        isSameAsCorporateMobile ? corporateMobileNumber : '';
    notifyListeners();
  }

  bool isCorporateExistingCustomer = false;
  void cororateExistingCustomer(bool value) {
    isCorporateExistingCustomer = value;
    notifyListeners();
  }

  String shopMobileNumber = '';
  String shopWhatsappNumber = '';
  bool isSameAsShopMobile = false;
  void toggleShopSameAsMobile(bool value) {
    isSameAsShopMobile = value;
    shopWhatsappNumber = isSameAsShopMobile ? shopMobileNumber : '';
    notifyListeners();
  }

  bool isShopExistingCustomer = false;
  void shopExistingCustomer(bool value) {
    isShopExistingCustomer = value;
    notifyListeners();
  }

  bool iswatchmanExistingCustomer = false;
  void watchmanExistingCustomer(bool value) {
    iswatchmanExistingCustomer = value;
    notifyListeners();
  }

  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;
  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    whatsappNumber = isSameAsMobile ? mobileNumber : '';
    notifyListeners();
  }

  DateTime? _selectedUpdatedFollowUpDate;
  final DateFormat _formatter = DateFormat('dd-MM-yyyy');

  String get formattedDate => _selectedUpdatedFollowUpDate != null
      ? _formatter.format(_selectedUpdatedFollowUpDate!)
      : 'Select Date';

  void pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedUpdatedFollowUpDate = pickedDate;
      notifyListeners();
    }
  }


  bool isTextFieldNotEmpty = false;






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

  List<int> itemCountsPetBottlesTo =
      List.generate(4, (_) => 0); // Each item value store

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

  List<int> itemCountsAccessoriesTo =
      List.generate(5, (_) => 0); // Each item value store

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

  List<int> itemCountsPetBottlesFrom =
      List.generate(4, (_) => 0); // Each item value store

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

  List<int> itemCountsAccessoriesFrom =
      List.generate(5, (_) => 0); // Each item value store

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
  String get selectedCategory => _selectedCategory;
  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }



  // date Picker for sales Report DashBoard

  final TextEditingController datePickerDashBoardController = TextEditingController();
  final TextEditingController cashReportDateController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  updateDateController(String text){
    datePickerDashBoardController.text =text;

  }
  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool isDashBoardContainerVisible = false;

notifyDateCt(){
  datePickerDashBoardController.clear();
  print("notyddddddddddddd");
  notifyListeners();

}
  void toggleDashBoardContainerVisibility(bool value) {
    isDashBoardContainerVisible = value;
    notifyListeners();
  }

  // salse by card

  final TextEditingController datePickerSalesByCardController =
      TextEditingController();

  DateTime _salesByCardDate = DateTime.now();

  DateTime get salesByCardDate => _salesByCardDate;

  void updateSalesByCardDate(DateTime newDate) {
    _salesByCardDate = newDate;
    datePickerSalesByCardController.text =
        DateFormat('dd-MM-yyyy').format(_salesByCardDate);
    notifyListeners();
  }

  bool _isContainerVisible = false;

  bool get isContainerVisible => _isContainerVisible;

  void toggleContainerVisibility() {
    _isContainerVisible = !_isContainerVisible;
    notifyListeners();
  }

  void updateToCurrentMonth() {
    datePickerSalesByCardController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByCardController.text = DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  // Sales by Credit

  final TextEditingController datePickerSalesByCreditController =
      TextEditingController();

  DateTime _salesByCreditDate = DateTime.now();

  DateTime get salesByCreditDate => _salesByCreditDate;

  void updateSalesByCreditDate(DateTime newDate) {
    _salesByCreditDate = newDate;
    datePickerSalesByCreditController.text =
        DateFormat('dd-MM-yyyy').format(_salesByCreditDate);

    notifyListeners();
  }

  bool _isSalesByCreditContainerVisible = false;

  bool get isSalesByCreditContainerVisible => _isSalesByCreditContainerVisible;

  void toggleSalesByCreditContainerVisibility() {
    _isSalesByCreditContainerVisible = !_isSalesByCreditContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByCreditToCurrentMonth() {
    datePickerSalesByCreditController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByCreditToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByCreditController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Sales by Online Coupon
  final TextEditingController datePickerSalesByOnlineCouponController =
      TextEditingController();

  DateTime _salesByOnlineCouponDate = DateTime.now();

  DateTime get salesByOnlineCouponDate => _salesByOnlineCouponDate;

  void updateSalesByOnlineCouponDate(DateTime newDate) {
    _salesByOnlineCouponDate = newDate;
    datePickerSalesByOnlineCouponController.text =
        DateFormat('dd-MM-yyyy').format(_salesByOnlineCouponDate);
    notifyListeners();
  }

  bool _isSalesByOnlineCouponContainerVisible = false;

  bool get isSalesByOnlineCouponContainerVisible =>
      _isSalesByOnlineCouponContainerVisible;

  void toggleSalesByOnlineCouponContainerVisibility() {
    _isSalesByOnlineCouponContainerVisible =
        !_isSalesByOnlineCouponContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByOnlineCouponToCurrentMonth() {
    datePickerSalesByOnlineCouponController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByOnlineCouponToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByOnlineCouponController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  // Digital Coupon Sales
  final TextEditingController datePickerDigitalCouponSalesController =
      TextEditingController();

  DateTime _digitalCouponSalesDate = DateTime.now();

  DateTime get digitalCouponSalesDate => _digitalCouponSalesDate;

  void updateDigitalCouponSalesDate(DateTime newDate) {
    _digitalCouponSalesDate = newDate;
    datePickerDigitalCouponSalesController.text =
        DateFormat('dd-MM-yyyy').format(_digitalCouponSalesDate);
    notifyListeners();
  }

  bool _isDigitalCouponSalesContainerVisible = false;

  bool get isDigitalCouponSalesContainerVisible =>
      _isDigitalCouponSalesContainerVisible;

  void toggleDigitalCouponSalesContainerVisibility() {
    _isDigitalCouponSalesContainerVisible =
        !_isDigitalCouponSalesContainerVisible;
    notifyListeners();
  }

// New functions for updating the current and last month
  void updateDigitalCouponSalesToCurrentMonth() {
    datePickerDigitalCouponSalesController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateDigitalCouponSalesToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerDigitalCouponSalesController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  // Sales by Offline Coupon
  final TextEditingController datePickerSalesByOfflineCouponController =
      TextEditingController();

  DateTime _salesByOfflineCouponDate = DateTime.now();

  DateTime get salesByOfflineCouponDate => _salesByOfflineCouponDate;

  void updateSalesByOfflineCouponDate(DateTime newDate) {
    _salesByOfflineCouponDate = newDate;
    datePickerSalesByOfflineCouponController.text =
        DateFormat('dd-MM-yyyy').format(_salesByOfflineCouponDate);

    notifyListeners();
  }

  bool _isSalesByOfflineCouponContainerVisible = false;

  bool get isSalesByOfflineCouponContainerVisible =>
      _isSalesByOfflineCouponContainerVisible;

  void toggleSalesByOfflineCouponContainerVisibility() {
    _isSalesByOfflineCouponContainerVisible =
        !_isSalesByOfflineCouponContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByOfflineCouponToCurrentMonth() {
    datePickerSalesByOfflineCouponController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByOfflineCouponToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByOfflineCouponController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  // Corporate Customer

  final TextEditingController datePickerCorporateCustomerController =
      TextEditingController();

  DateTime _corporateCustomerDate = DateTime.now();

  DateTime get corporateCustomerDate => _corporateCustomerDate;

  void updateCorporateCustomerDate(DateTime newDate) {
    _corporateCustomerDate = newDate;
    datePickerCorporateCustomerController.text =
        DateFormat('dd-MM-yyyy').format(_corporateCustomerDate);
    notifyListeners();
  }

  bool _isCorporateCustomerContainerVisible = false;

  bool get isCorporateCustomerContainerVisible =>
      _isCorporateCustomerContainerVisible;

  void toggleCorporateCustomerContainerVisibility() {
    _isCorporateCustomerContainerVisible =
        !_isCorporateCustomerContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateCorporateCustomerToCurrentMonth() {
    datePickerCorporateCustomerController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateCorporateCustomerToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerCorporateCustomerController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Coupons Book Sale controller

  final TextEditingController datePickerCouponsBookSaleController =
      TextEditingController();

  DateTime _couponsBookSaleDate = DateTime.now();

  DateTime get couponsBookSaleDate => _couponsBookSaleDate;

  void updateCouponsBookSaleDate(DateTime newDate) {
    _couponsBookSaleDate = newDate;
    datePickerCouponsBookSaleController.text =
        DateFormat('dd-MM-yyyy').format(_couponsBookSaleDate);
    notifyListeners();
  }

  bool _isCouponsBookSaleContainerVisible = false;

  bool get isCouponsBookSaleContainerVisible =>
      _isCouponsBookSaleContainerVisible;

  void toggleCouponsBookSaleContainerVisibility() {
    _isCouponsBookSaleContainerVisible = !_isCouponsBookSaleContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateCouponsBookSaleToCurrentMonth() {
    datePickerCouponsBookSaleController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateCouponsBookSaleToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerCouponsBookSaleController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Sales By Cash controller

  final TextEditingController datePickerSalesByCashController =
      TextEditingController();

  DateTime _salesByCashDate = DateTime.now();

  DateTime get salesByCashDate => _salesByCashDate;

  void updateSalesByCashDate(DateTime newDate) {
    _salesByCashDate = newDate;
    datePickerSalesByCashController.text =
        DateFormat('dd-MM-yyyy').format(_salesByCashDate);
    notifyListeners();
  }

  bool _isSalesByCashContainerVisible = false;

  bool get isSalesByCashContainerVisible => _isSalesByCashContainerVisible;

  void toggleSalesByCashContainerVisibility() {
    _isSalesByCashContainerVisible = !_isSalesByCashContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByCashToCurrentMonth() {
    datePickerSalesByCashController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByCashToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByCashController.text = DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Sales Report Controller

  final TextEditingController datePickerSalesReportController =
      TextEditingController();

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

  final TextEditingController datePickerMaintenanceChargeController =
      TextEditingController();

  DateTime _maintenanceChargeDate = DateTime.now();

  DateTime get maintenanceChargeDate => _maintenanceChargeDate;

  void updateMaintenanceChargeDate(DateTime newDate) {
    _maintenanceChargeDate = newDate;
    datePickerMaintenanceChargeController.text =
        DateFormat('dd-MM-yyyy').format(_maintenanceChargeDate);
    notifyListeners();
  }

  bool _isMaintenanceChargeContainerVisible = false;

  bool get isMaintenanceChargeContainerVisible =>
      _isMaintenanceChargeContainerVisible;

  void toggleMaintenanceChargeContainerVisibility() {
    _isMaintenanceChargeContainerVisible =
        !_isMaintenanceChargeContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateMaintenanceChargeToCurrentMonth() {
    datePickerMaintenanceChargeController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateMaintenanceChargeToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerMaintenanceChargeController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Penalty Controller

  final TextEditingController datePickerPenaltyController =
      TextEditingController();

  DateTime _penaltyDate = DateTime.now();

  DateTime get penaltyDate => _penaltyDate;

  void updatePenaltyDate(DateTime newDate) {
    _penaltyDate = newDate;
    datePickerPenaltyController.text =
        DateFormat('dd-MM-yyyy').format(_penaltyDate);
    notifyListeners();
  }

  bool _isPenaltyContainerVisible = false;

  bool get isPenaltyContainerVisible => _isPenaltyContainerVisible;

  void togglePenaltyContainerVisibility() {
    _isPenaltyContainerVisible = !_isPenaltyContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updatePenaltyToCurrentMonth() {
    datePickerPenaltyController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updatePenaltyToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerPenaltyController.text = DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// Company Adjustment Controller

  final TextEditingController datePickerCompanyAdjustmentController =
      TextEditingController();

  DateTime _companyAdjustmentDate = DateTime.now();

  DateTime get companyAdjustmentDate => _companyAdjustmentDate;

  void updateCompanyAdjustmentDate(DateTime newDate) {
    _companyAdjustmentDate = newDate;
    datePickerCompanyAdjustmentController.text =
        DateFormat('dd-MM-yyyy').format(_companyAdjustmentDate);
    notifyListeners();
  }

  bool _isCompanyAdjustmentContainerVisible = false;

  bool get isCompanyAdjustmentContainerVisible =>
      _isCompanyAdjustmentContainerVisible;

  void toggleCompanyAdjustmentContainerVisibility() {
    _isCompanyAdjustmentContainerVisible =
        !_isCompanyAdjustmentContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateCompanyAdjustmentToCurrentMonth() {
    datePickerCompanyAdjustmentController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateCompanyAdjustmentToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerCompanyAdjustmentController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }




  /// fetch credit Amount..........
  double totalCreditAmount = 0.0;
  bool isLoadingCreditAmount = false;

  double totalCreditPaidAmount = 0.0;

  Future<void> fetchCreditAmount(String from,String staffID) async {

    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');

    String? staffId;
    if(from=='BM_EXECUTIVE'){
      staffId = staffID;
    }else{
      staffId = prefs.getString('userId');
    }
    totalCreditAmount = 0.0;
print("regionId : $regionId");
print("staffId : $staffId");
    try {
      // Firestore aggregation query
      final aggregateQuery = await db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_ID', isEqualTo: staffId)
          .aggregate(sum('PENDING_AMOUNT'))
          .get();

      totalCreditAmount = (aggregateQuery.getSum('PENDING_AMOUNT') ?? 0).toDouble();

      print("Total Credit Amount (Aggregation): $totalCreditAmount");

    } catch (e) {
      print("Error fetching credit amount: $e");
    }

    isLoadingCreditAmount = false;
    notifyListeners();
  }

  Future<void> fetchTotalPaidCreditAmount(String from,String staffID) async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    String? staffId;
    if(from=='BM_EXECUTIVE'){
      staffId = staffID;
    }else{
      staffId = prefs.getString('userId');
    }
    totalCreditPaidAmount = 0.0;

    try {
      final totalBottleQuery = db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_ID', isEqualTo: staffId);

      final aggregateQuery = totalBottleQuery.aggregate(sum('RECEIVED_AMOUNT')); // Correct aggregation syntax

      final snapshot = await aggregateQuery.get(); // Get the AggregateQuerySnapshot

      double receivedAmount = snapshot.getSum('RECEIVED_AMOUNT') ?? 0.0;

      print("Total Credit Amount: $totalCreditPaidAmount");
      final shortageTakenQuery = await db
          .collection('CASHIER_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
          .get();

      double shortageTakenAmount =
      (shortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0).toDouble();

      print("Shortage Taken Amount: $shortageTakenAmount");

      totalCreditPaidAmount = receivedAmount + shortageTakenAmount;

    } catch (e) {
      print("Error fetching credit amount: $e");
      totalCreditPaidAmount = 0.0; // Reset on error
    }

    notifyListeners();
  }}
