import 'package:flutter/widgets.dart';

class Customerdetailscreencontroller with ChangeNotifier {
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

  DateTime? _selectedfromDateforSales; // Default to current date

  // Getter
  DateTime? get selectedfromDaterorSales => _selectedfromDateforSales;

  // Method to update the date
  void fromDateforSales(DateTime? date) {
    _selectedfromDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforSales; // Default to current date

  // Getter
  DateTime? get selectedToDateforSales => _selectedToDateforSales;

  // Method to update the date
  void toDateforSales(DateTime? date) {
    _selectedToDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedfromDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrder => _selectedfromDateforPhoneOrder;

  // Method to update the date
  void fromDateforPhoneOrder(DateTime? date) {
    _selectedfromDateforPhoneOrder = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedToDateforPhoneOrder => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrder(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }

  TextEditingController marckVacationfromDate = TextEditingController();
  void clearField(){
    marckVacationfromDate.clear();
    notifyListeners();
  }

  DateTime? _selectedfromDateforPhoneOrderr; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrderr => _selectedfromDateforPhoneOrder;

  // Method to update the date
  void fromDateforPhoneOrderr(DateTime? date) {
    _selectedfromDateforPhoneOrder = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforPhoneOrderr; // Default to current date

  // Getter
  DateTime? get selectedToDateforPhoneOrderr => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrderr(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }


// Residence Customer List ..........................
  int currentIndexCustomer = 0;

  void updateIndexCustomer(int index) {
    currentIndexCustomer = index;
    notifyListeners();
  }
  String _selectedPTCategoryCustomer = "Call Back";
  String get selectedPTCategoryCustomer => _selectedPTCategoryCustomer;

  void setSelectedCategoryCustomer(String category) {
    _selectedPTCategoryCustomer = category;
    notifyListeners();
  }
  bool isExistingCustomerSalesMen = false;

  void existingCustomerSalseMen(bool value) {
    isExistingCustomerSalesMen = value;
    notifyListeners();
  }
  bool isSameAsMobileSalesMen = false;
  String whatsappNumberSalesMen = '';
  String mobileNumberSalesMen = '';

  void toggleSameAsMobileSalesMen(bool value) {
    isSameAsMobileSalesMen = value;
    whatsappNumberSalesMen = isSameAsMobileSalesMen ? mobileNumberSalesMen : '';
    notifyListeners();
  }

  // watchman
  bool isBachelorSalesMen = false;

  void toggleBachelorSalesMen(bool value) {
    isBachelorSalesMen = value;
    notifyListeners();
  }
  bool isBachelor = false;

  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }
}

