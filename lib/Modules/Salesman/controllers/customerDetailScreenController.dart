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


  late final AdminProvider adminProvider;
  String? selectedRegionId;
  String? selectedRouteId;
  bool isLoading = false;

  void updateSelectedRegion(String? newValue) {
    selectedRegionId = newValue;
    notifyListeners();
  }

  void setSelectedRegion(String? regionId) {
    selectedRegionId = regionId;
    notifyListeners();
  }


  List<RouteDetails> routeDetailsList =[];

  Future<void> getRouteDetails(String regionId,BuildContext context) async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        List<RouteDetails> routes = [];

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          routes.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }

        // Update the AdminProvider's filteredRoutes1
        final adminProvider = Provider.of<AdminProvider>(context, listen: false);

        adminProvider.filteredRoutes1 = routes;
        adminProvider.notifyListeners();
      } else {
        print("No routes found for this region.");
        // Clear routes if none found
        final adminProvider = Provider.of<AdminProvider>(context, listen: false);

        adminProvider.filteredRoutes1 = [];
        adminProvider.notifyListeners();
      }
    } catch (e) {
      print("Error fetching routes by region: $e");
    }
  }

  void updateSelectedRoute(String? newValue) {
    selectedRouteId = newValue;
    notifyListeners();
  }


  TextEditingController regionCt = TextEditingController();
  TextEditingController routeCt = TextEditingController();
  TextEditingController locationCt = TextEditingController();
  TextEditingController buildingNameCt = TextEditingController();
  TextEditingController buildingNumberCt = TextEditingController();
  TextEditingController roadNameCt = TextEditingController();
  TextEditingController streetNameCt = TextEditingController();
  TextEditingController floorCt = TextEditingController();
  TextEditingController remarksCt = TextEditingController();

  void fetchEditShiftLocation(
      String customerId,
      String region,
      String route,
      String location,
      String buildingName,
      String buildingNumber,
      String roadName,
      String streetName,
      String floor,
      String remarks) {
    if (customerId.isNotEmpty) {
      selectedRegionId = region;
      routeCt.text = route;
      locationCt.text = location;
      buildingNameCt.text = buildingName;
      buildingNumberCt.text = buildingNumber;
      roadNameCt.text = roadName;
      streetNameCt.text = streetName;
      floorCt.text = floor;
      remarksCt.text = remarks;
      notifyListeners();
    } else {
      print("Failed to load shift details for customer ID $customerId");
    }
  }


}

