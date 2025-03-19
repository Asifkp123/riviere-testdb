import 'package:cloud_firestore/cloud_firestore.dart';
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


  ///region dropdown for customerDetails




  List<RouteDetails> routeDetailsList = [];





  TextEditingController regionCt = TextEditingController();
  TextEditingController routeCt = TextEditingController();
  TextEditingController locationCt = TextEditingController();
  TextEditingController buildingNameCt = TextEditingController();
  TextEditingController buildingNumberCt = TextEditingController();
  TextEditingController roadNameCt = TextEditingController();
  TextEditingController streetNameCt = TextEditingController();
  TextEditingController floorCt = TextEditingController();
  TextEditingController remarksCt = TextEditingController();

  // Future<void> fetchEditShiftLocation(
  //     String customerId,
  //     String region,
  //     String route,
  //     String location,
  //     String buildingName,
  //     String buildingNumber,
  //     String roadName,
  //     String streetName,
  //     String floor,
  //     String remarks,
  //     {BuildContext? context}) async {
  //   if (customerId.isNotEmpty) {
  //     // First update the region ID
  //     selectedRegionId = region;
  //
  //     // If context is provided, trigger route loading
  //     if (context != null) {
  //       await getRouteDetails(region, context);
  //     }
  //
  //     // Then update the route ID from the route text
  //     // This might need additional logic depending on how your route IDs work
  //     selectedRouteId = null; // Reset first
  //
  //     // Fill other text controllers
  //     routeCt.text = route;
  //     locationCt.text = location;
  //     buildingNameCt.text = buildingName;
  //     buildingNumberCt.text = buildingNumber;
  //     roadNameCt.text = roadName;
  //     streetNameCt.text = streetName;
  //     floorCt.text = floor;
  //     remarksCt.text = remarks;
  //
  //     // Find the matching route ID based on route name/text if needed
  //     if (context != null) {
  //       final adminProvider = Provider.of<AdminProvider>(context, listen: false);
  //       for (var routeDetail in adminProvider.filteredRoutes1) {
  //         if (routeDetail.routeName == route || routeDetail.routeNo == route) {
  //           selectedRouteId = routeDetail.routeId;
  //           break;
  //         }
  //       }
  //     }
  //
  //     // Ensure UI updates
  //     notifyListeners();
  //   } else {
  //     print("Failed to load shift details for customer ID $customerId");
  //   }
  // }


  // void initCustomerData( customerData, BuildContext context) {
  //
  //   selectedRegionId = null;
  //   selectedRouteId = null;
  //
  //   selectedRegionId = customerData.regionId;
  //
  //   // Future.microtask(() {
  //   //   fetchEditShiftLocation(
  //   //       customerData.customerId,
  //   //       customerData.regionId,
  //   //       customerData.route,
  //   //       customerData.location,
  //   //       customerData.buildingName,
  //   //       customerData.buildingNumber,
  //   //       customerData.mainRoad,
  //   //       customerData.streetName,
  //   //       customerData.floor,
  //   //       customerData.remarks,
  //   //       context: context
  //   //   );
  //   // });
  // }

  // Add this function to your CustomerdetailscreenProvider class
  Future<void> submitShiftLocation(BuildContext context, String customerId) async {
    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      // Get the AdminProvider instance to access the selected region and route
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);

      // Create a map of the updated location data
      final Map<String, dynamic> updateData = {
        'STREET_NAME': streetNameCt.text.trim(),
        'MAIN_ROAD': roadNameCt.text.trim(),
        'BUILDING_NAME': buildingNameCt.text.trim(),
        'BUILDING_NUMBER': buildingNumberCt.text.trim(),
        'FLOOR': floorCt.text.trim(),
        'LOCATION_REMARKS': remarksCt.text.trim(),
        // 'REGION': adminProvider.selectedRegionId,
        'ROUTE_NUMBER': adminProvider.selectedRoute,
        // 'LOCATION': adminProvider.selectedLocationName,
        'LAST_UPDATED': DateTime.now(),
      };

      // Update in Firestore
      await FirebaseFirestore.instance.collection('CUSTOMERS').doc(customerId).update(updateData);

      // Close loading dialog
      Navigator.pop(context);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location updated successfully'),
          backgroundColor: Colors.green,
        ),
      );

      // Clear form fields
      clearLocationFormFields();

      // Close the form page
      Navigator.pop(context);
    } catch (e) {
      // Close loading dialog
      Navigator.pop(context);

      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating location: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
      print('Error updating location: $e');
    }
  }

// Add this helper method to clear form fields
  void clearLocationFormFields() {
    streetNameCt.clear();
    roadNameCt.clear();
    buildingNameCt.clear();
    buildingNumberCt.clear();
    floorCt.clear();
    remarksCt.clear();
    locationCt.clear();
    routeCt.clear();
    notifyListeners();
  }


}

