import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:intl/intl.dart';

class SalesManagerReportProvider extends ChangeNotifier {
  // Sales by Card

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

  bool _isSalesByCardContainerVisible = false;

  bool get isSalesByCardContainerVisible => _isSalesByCardContainerVisible;

  void toggleSalesByCardContainerVisibility() {
    _isSalesByCardContainerVisible = !_isSalesByCardContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByCardToCurrentMonth() {
    datePickerSalesByCardController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByCardToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByCardController.text = DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

// -------------------------------------
  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  ///for sales by offline coupon screen

  final TextEditingController datePickerSalesByOfflineController =
      TextEditingController();

  DateTime _salesByOfflineDate = DateTime.now();

  DateTime get salesByOfflineDate => _salesByOfflineDate;

  void updateSalesByOfflineDate(DateTime newDate) {
    _salesByOfflineDate = newDate;
    datePickerSalesByOfflineController.text =
        DateFormat('dd-MM-yyyy').format(_salesByOfflineDate);

    notifyListeners();
  }

  bool _isSalesByOfflineContainerVisible = false;

  bool get isSalesByOfflineContainerVisible =>
      _isSalesByOfflineContainerVisible;

  void toggleSalesByOfflineContainerVisibility() {
    _isSalesByOfflineContainerVisible = !_isSalesByOfflineContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByOfflineToCurrentMonth() {
    datePickerSalesByOfflineController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByOfflineToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByOfflineController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  /// For Sales by Online Coupon Screen

  final TextEditingController datePickerSalesByOnlineController =
      TextEditingController();

  DateTime _salesByOnlineDate = DateTime.now();

  DateTime get salesByOnlineDate => _salesByOnlineDate;

  void updateSalesByOnlineDate(DateTime newDate) {
    _salesByOnlineDate = newDate;
    datePickerSalesByOnlineController.text =
        DateFormat('dd-MM-yyyy').format(_salesByOnlineDate);

    notifyListeners();
  }

  bool _isSalesByOnlineContainerVisible = false;

  bool get isSalesByOnlineContainerVisible => _isSalesByOnlineContainerVisible;

  void toggleSalesByOnlineContainerVisibility() {
    _isSalesByOnlineContainerVisible = !_isSalesByOnlineContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateSalesByOnlineToCurrentMonth() {
    datePickerSalesByOnlineController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateSalesByOnlineToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerSalesByOnlineController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }

  /// For Corporate Customer Screen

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

  /// For Sales by Cash Screen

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

  /// For Coupon Book for Executive Screen

  final TextEditingController datePickerCouponBookForExecutiveController =
      TextEditingController();

  DateTime _couponBookForExecutiveDate = DateTime.now();

  DateTime get couponBookForExecutiveDate => _couponBookForExecutiveDate;

  void updateCouponBookForExecutiveDate(DateTime newDate) {
    _couponBookForExecutiveDate = newDate;
    datePickerCouponBookForExecutiveController.text =
        DateFormat('dd-MM-yyyy').format(_couponBookForExecutiveDate);

    notifyListeners();
  }

  bool _isCouponBookForExecutiveContainerVisible = false;

  bool get isCouponBookForExecutiveContainerVisible =>
      _isCouponBookForExecutiveContainerVisible;

  void toggleCouponBookForExecutiveContainerVisibility() {
    _isCouponBookForExecutiveContainerVisible =
        !_isCouponBookForExecutiveContainerVisible;
    notifyListeners();
  }

// Add these new functions for updating the current and last month
  void updateCouponBookForExecutiveToCurrentMonth() {
    datePickerCouponBookForExecutiveController.text =
        DateFormat('MMMM').format(DateTime.now());
    notifyListeners();
  }

  void updateCouponBookForExecutiveToLastMonth() {
    final lastMonth = DateTime.now().subtract(const Duration(days: 30));
    datePickerCouponBookForExecutiveController.text =
        DateFormat('MMMM').format(lastMonth);
    notifyListeners();
  }
}
