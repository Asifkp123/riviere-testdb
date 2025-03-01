import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesManagerHomeScreenProvider with ChangeNotifier {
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

  // whatsApp Navigation Function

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

  // phone Navigation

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

  // Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }

// assignRoute selectioln index
  int _selectedIndex = -1;

  int get selectedIndex => _selectedIndex;

  void toggleSelectedIndex(int index) {
    if (_selectedIndex == index) {
      _selectedIndex = -1;
    } else {
      _selectedIndex = index;
    }
    notifyListeners();
  }

  int _selectedIndexSalesManger = 0;

  int get selectedIndexSalesManager => _selectedIndexSalesManger;

  void onItemTapped(int index) {
    _selectedIndexSalesManger = index;
    notifyListeners();
  }
}
