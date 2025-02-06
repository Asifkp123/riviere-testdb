import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class CustomerStatusScreenController with ChangeNotifier{
   bool _showSpecialOrderSection = false;

  bool get showSpecialOrderSection => _showSpecialOrderSection;

  void toggleSpecialOrderSection() {
    _showSpecialOrderSection = !_showSpecialOrderSection;
    notifyListeners();
  }

  void showSection() {
    _showSpecialOrderSection = true;
    notifyListeners();
  }

  void hideSection() {
    _showSpecialOrderSection = false;
    notifyListeners();
  }



    bool _showShortageOrderSection = false;

  bool get showShortageOrderSection => _showShortageOrderSection;

  void showShortageSection() {
    _showShortageOrderSection = true;
    notifyListeners();
  }

  void hideShortageSection() {
    _showShortageOrderSection = false;
    notifyListeners();
  }


  ///for customer

   String selectedCategory = "Customers";
   String selectedContainer = "";
   TextEditingController searchController = TextEditingController();

   void onCategorySelected(String category) {
     selectedCategory = category;
     notifyListeners();
   }

   void onContainerSelected(String container) {
     selectedContainer = container;
     notifyListeners();
   }

   void clearContainer() {
     selectedContainer = "";
     searchController.clear();
     notifyListeners();
   }



   TextEditingController carton220mlController = TextEditingController();
   TextEditingController pcs330mlController = TextEditingController();
   TextEditingController pcs500mlController = TextEditingController();
   TextEditingController pcs1_5LtrController = TextEditingController();
   TextEditingController hotCoolDispenserController = TextEditingController();
   TextEditingController bottleRakController = TextEditingController();
   TextEditingController miniWaterDispenserController = TextEditingController();
   TextEditingController fiveGallonBottleController = TextEditingController();
   TextEditingController manualPumpController = TextEditingController();
   TextEditingController tissue150DoublePlyController = TextEditingController();
   List<Map<String, dynamic>> submittedOrders = [];

   void addOrder(String name, int count) {
     final newOrder = {"name": name, "count": count.toString()};
     submittedOrders.add(newOrder);
     notifyListeners();
   }
   bool isOrderSubmitted = false;
   void setOrderSubmitted(bool value) {
     isOrderSubmitted = value;
     notifyListeners();
   }
   void clearFields() {
     carton220mlController.clear();
     pcs330mlController.clear();
     pcs500mlController.clear();
     pcs1_5LtrController.clear();
     hotCoolDispenserController.clear();
     bottleRakController.clear();
     miniWaterDispenserController.clear();
     fiveGallonBottleController.clear();
     manualPumpController.clear();
     tissue150DoublePlyController.clear();
   }

   ///for add enquiry

   bool isBachelor = false;
   bool get bachelorStatus => isBachelor;

   void toggleBachelorStatus(bool value) {
     isBachelor = value;
     notifyListeners();
   }

   bool isExistingCustomer = false;
   bool get existingCustomerStatus => isExistingCustomer;

   void toggleExistingCustomerStatus(bool value) {
     isExistingCustomer = value;
     notifyListeners();
   }

   ///for shop
   bool _isSaleExistingCustomer = false;

   bool get isSaleExistingCustomer => _isSaleExistingCustomer;

   void toggleSaleExistingCustomer(bool value) {
     _isSaleExistingCustomer = value;
     notifyListeners();
   }

   ///for watchman
   bool _isWatchmanBachelor = false;
   bool _isWatchmanExistingCustomer = false;

    bool get isWatchmanBachelor=>_isWatchmanBachelor;
    bool get isWatchmanExistingCustomer=>_isWatchmanExistingCustomer;
   // Setters
   void toggleWatchmanBachelor(bool value) {
     _isWatchmanBachelor = value;
     notifyListeners();
   }

   void toggleWatchmanExistingCustomer(bool value) {
     _isWatchmanExistingCustomer = value;
     notifyListeners();
   }

   ///for corporate
   bool _isCorporateExistingCustomer = false;
   bool get isCorporateExistingCustomer => _isCorporateExistingCustomer;

   void toggleCorporateExistingCustomer(bool value) {
     _isCorporateExistingCustomer = value;
     notifyListeners();  // This notifies listeners about the change
   }
   /// For residence customer date picker
   TextEditingController datePickerController = TextEditingController();
   String selectedDate = '';  // Add a field to store selected date

   // Method to show the date picker
   Future<void> pickEnquiryDate(BuildContext context) async {
     final DateTime? pickedDate = await showDatePicker(
       context: context,
       initialDate: datePickerController.text.isNotEmpty
           ? DateFormat('dd-MM-yyyy').parse(datePickerController.text)
           : DateTime.now(),
       firstDate: DateTime(2000),
       lastDate: DateTime(2101),
     );

     if (pickedDate != null) {
       // Update the text controller and selectedDate with the selected date
       datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
       selectedDate = datePickerController.text; // Store selected date
       notifyListeners();  // Notify listeners to update the UI
     }
   }
   ///for watchman

   TextEditingController watchmanTextEditingController = TextEditingController();
   String watchmanSelectedDate = '';  // Renamed field to store selected date

   // Method to show the date picker for watchman
   Future<void> pickWatchmanDate(BuildContext context) async {
     final DateTime? pickedDate = await showDatePicker(
       context: context,
       initialDate: watchmanTextEditingController.text.isNotEmpty
           ? DateFormat('dd-MM-yyyy').parse(watchmanTextEditingController.text)
           : DateTime.now(),
       firstDate: DateTime(2000),
       lastDate: DateTime(2101),
     );

     if (pickedDate != null) {
       // Update the text controller and watchmanSelectedDate with the selected date
       watchmanTextEditingController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
       watchmanSelectedDate = watchmanTextEditingController.text; // Store selected date
       notifyListeners();  // Notify listeners to update the UI
     }
   }

   ///for corporate
   TextEditingController corporateTextEditingController = TextEditingController();
   String corporateSelectedDate = '';  // Field to store selected date

   // Method to show the date picker for corporate
   Future<void> pickcorporateDate(BuildContext context) async {
     final DateTime? pickedDate = await showDatePicker(
       context: context,
       initialDate: corporateTextEditingController.text.isNotEmpty
           ? DateFormat('dd-MM-yyyy').parse(corporateTextEditingController.text)
           : DateTime.now(),
       firstDate: DateTime(2000),
       lastDate: DateTime(2101),
     );

     if (pickedDate != null) {
       // Update the text controller and corporateSelectedDate with the selected date
       corporateTextEditingController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
       corporateSelectedDate = corporateTextEditingController.text; // Store selected date
       notifyListeners();  // Notify listeners to update the UI
     }
   }
   /// For shop date picker
   TextEditingController shopTextEditingController = TextEditingController();
   String shopSelectedDate = '';  // Field to store selected date for shop

   // Method to show the date picker for shop
   Future<void> pickshopDate(BuildContext context) async {
     final DateTime? pickedDate = await showDatePicker(
       context: context,
       initialDate: shopTextEditingController.text.isNotEmpty
           ? DateFormat('dd-MM-yyyy').parse(shopTextEditingController.text)
           : DateTime.now(),
       firstDate: DateTime(2000),
       lastDate: DateTime(2101),
     );

     if (pickedDate != null) {

       shopTextEditingController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
       shopSelectedDate = shopTextEditingController.text;
       notifyListeners();
     }
   }

   // customer Builder remove Function

   bool isSearching = false;
   String selectedContainerr = "";

   void onSearchStarted() {
     isSearching = true;
     notifyListeners();
   }

   void onSearchEnded() {
     isSearching = false;
     notifyListeners();
   }

   void onContainerSelectedd(String container) {
     selectedContainer = container;
     notifyListeners();
   }

   void clearContainerr() {
     selectedContainer = "";
     notifyListeners();
   }

}