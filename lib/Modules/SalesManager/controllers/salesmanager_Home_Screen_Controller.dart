import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SalesManagerHomeScreenController with ChangeNotifier {
  bool? isSubmitButtonClicked;
  void submitButtonClick() {
    isSubmitButtonClicked = true;
    notifyListeners();
  }

  List<bool> isSubmitButtonClickedList = List.filled(5, false);

  void submitButtonClickk(int index) {
    isSubmitButtonClickedList[index] = true;
    notifyListeners();
  }

  int _facilityQuantity = 0;

  int get facilityQuantity => _facilityQuantity;

  void incrementFacility() {
    _facilityQuantity++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityQuantity > 0) {
      _facilityQuantity--;
      notifyListeners();
    }
  }

  String _dateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isDateTextVisible = true;

  String get dateValue => _dateValue;
  bool get isDateTextVisible => _isDateTextVisible;

  void updateDateReport(String newDate) {
    _dateValue = newDate;
    notifyListeners();
  }

  void hideDateText() {
    _isDateTextVisible = false;
    notifyListeners();
  }

  void showDateText() {
    _isDateTextVisible = true;
    notifyListeners();
  }

  TextEditingController datePickerController = TextEditingController();
  TextEditingController datePickerControllerSalesByCard =
  TextEditingController();
  TextEditingController datePickerControllerSalesByCredit =
  TextEditingController();
  TextEditingController datePickerControllerSalesByOnlineCoupon =
  TextEditingController();
  TextEditingController datePickerControllerSalesByOfflineCoupon =
  TextEditingController();
  TextEditingController datePickerControllerClearance = TextEditingController();
  TextEditingController datePickerControllerMaintenanceCharge =
  TextEditingController();
  TextEditingController datePickerControllerShortageCompansation =
  TextEditingController();
  TextEditingController datePickerControllerSalesByCash =
  TextEditingController();
  TextEditingController datePickerControllerCorporateCustomer =
  TextEditingController();
  TextEditingController datePickerControllerCouponsBookSale =
  TextEditingController();

  void updateDate(String date) {
    datePickerController.text = date;
    notifyListeners();
  }

  void updateDateSalesByCard(String date) {
    datePickerControllerSalesByCard.text = date;
    notifyListeners();
  }

  void updateDateSalesByCredit(String date) {
    datePickerControllerSalesByCredit.text = date;
    notifyListeners();
  }

  void updateDateSalesByOnlineCoupon(String date) {
    datePickerControllerSalesByOnlineCoupon.text = date;
    notifyListeners();
  }

  void updateDateSalesByOfflineCoupon(String date) {
    datePickerControllerSalesByOfflineCoupon.text = date;
    notifyListeners();
  }

  void updateDateClearance(String date) {
    datePickerControllerClearance.text = date;
    notifyListeners();
  }

  void updateDateMaintenanceCharge(String date) {
    datePickerControllerMaintenanceCharge.text = date;
    notifyListeners();
  }

  void updateDateShortageCompansation(String date) {
    datePickerControllerShortageCompansation.text = date;
    notifyListeners();
  }

  void updateDateSalesByCash(String date) {
    datePickerControllerSalesByCash.text = date;
    notifyListeners();
  }

  void updateDateCorporateCustomer(String date) {
    datePickerControllerCorporateCustomer.text = date;
    notifyListeners();
  }

  void updateDateCouponsBookSale(String date) {
    datePickerControllerCouponsBookSale.text = date;
    notifyListeners();
  }

  Map<int, bool> approvalStatus = {};


  void toggleApprovalStatus(int index) {
    approvalStatus[index] = !(approvalStatus[index] ?? false);
    notifyListeners();
  }


  bool getApprovalStatus(int index) {
    return approvalStatus[index] ?? false;
  }
}
