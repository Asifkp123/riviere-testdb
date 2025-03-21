import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/models/routessModel.dart';

import '../../Admin(web)/models/adminModels.dart';

class CustomerdetailscreenProvider with ChangeNotifier {

  final FirebaseFirestore db = FirebaseFirestore.instance;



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
  void clearField() {
    marckVacationfromDate.clear();
    notifyListeners();
  }

  DateTime? _selectedfromDateforPhoneOrderr; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrderr =>
      _selectedfromDateforPhoneOrder;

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

  // Add Enquiry
  String currentIndexEnquiry = "";

  void updateIndexCustomerEnquiry(String  type) {
    currentIndexEnquiry = type;
    notifyListeners();
  }

  bool isButtonClicked = false;

  // Toggle the state of the button click
  void toggleButton() {
    isButtonClicked = !isButtonClicked;
    notifyListeners();
  }

  // flowUp List Fuctions

  bool? showEditButton = false;
  void updateShowEditButton() {
    showEditButton = true;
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
      initialDate: _selectedUpdatedFollowUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedUpdatedFollowUpDate = pickedDate;
      notifyListeners();
    }
  }
  String selectedContainer = '';
  bool isSearchBarFocused = false;
  final TextEditingController searchController = TextEditingController();

  CustomerSearchProvider() {
    searchController.addListener(_onSearchChanged);
  }

  void setSearchBarFocus(bool isFocused) {
    isSearchBarFocused = isFocused;
    notifyListeners();
  }

  void onContainerSelected(String containerName) {
    selectedContainer = containerName;
    notifyListeners();
  }

  void clearContainer() {
    selectedContainer = '';
    notifyListeners();
  }

  void _onSearchChanged() {
    notifyListeners();
  }

  bool get shouldShowContainers {
    return isSearchBarFocused && selectedContainer.isEmpty;
  }

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }


  ///Submit Shift Location Request

  TextEditingController regionCt = TextEditingController();
  TextEditingController routeCt = TextEditingController();
  TextEditingController locationCt = TextEditingController();
  TextEditingController buildingNameCt = TextEditingController();
  TextEditingController buildingNumberCt = TextEditingController();
  TextEditingController roomNumberCt = TextEditingController();
  TextEditingController roadNameCt = TextEditingController();
  TextEditingController streetNameCt = TextEditingController();
  TextEditingController floorCt = TextEditingController();
  TextEditingController remarksCt = TextEditingController();

  Future<void> submitShiftLocation(BuildContext context, String requestId,String customerId,
      String regionId,String addedById,String addedByPhone,String addedByType,String addedByName) async {
    try {

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      final adminProvider = Provider.of<AdminProvider>(context, listen: false);


      final Map<String, dynamic> requestData = {
        'REQUEST_ID': requestId,
        'CUSTOMER_ID': customerId,
        'REGION': adminProvider.selectedBuildingRegion,
        'REGION_ID':regionId,
        'ROUTE_NUMBER': adminProvider.selectedBuildingRoute,
        'LOCATION': adminProvider.selectedBuildingLocation,
        'STREET_NAME': streetNameCt.text.trim(),
        'MAIN_ROAD': roadNameCt.text.trim(),
        'BUILDING_NAME': buildingNameCt.text.trim(),
        'BUILDING_NUMBER': buildingNumberCt.text.trim(),
        'FLOOR': floorCt.text.trim(),
        'ROOM_NUMBER': roomNumberCt.text.trim(),
        'LOCATION_REMARKS': remarksCt.text.trim(),
        'REQUEST_STATUS': 'PENDING',
        'REQUESTED_DATE': DateTime.now(),
        'ADDED_BY_TYPE':addedByType,
        'ADDED_BY_NAME':addedByName,
        'ADDED_BY_PHONE':addedByPhone,
        'ADDED_BY_ID':addedById
      };


      await db
          .collection('SHIFT_LOCATION_REQUEST')
          .doc(requestId)
          .set(requestData);


      Navigator.pop(context);


      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shift Location Request send successfully'),
          backgroundColor: Colors.green,
        ),
      );

      clearLocationFormFields(context);

      Navigator.pop(context);
    } catch (e) {

      Navigator.pop(context);


      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sending shift location request: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
      print('Error submitting location shift request: $e');
    }
  }

  ///Clear Submit Shift Location Request

  void clearLocationFormFields(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    streetNameCt.clear();
    roadNameCt.clear();
    regionCt.clear();
    adminProvider.updateBuildingRegion('');
    adminProvider.updateBuildingRoute('');
    adminProvider.updateBuildingLocation('');
    routeCt.clear();
    locationCt.clear();
    buildingNameCt.clear();
    buildingNumberCt.clear();
    floorCt.clear();
    roomNumberCt.clear();
    remarksCt.clear();
    locationCt.clear();
    routeCt.clear();
    notifyListeners();
  }



}

