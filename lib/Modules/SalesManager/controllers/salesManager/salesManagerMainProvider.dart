import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/myColors.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Sales Executive/models/locationModel.dart';
import '../../../Salesman/models/SalesManPhoneOrderModel.dart';
import '../../../Salesman/models/salesDetailsModel.dart';
import '../../../Salesman/models/serviceAgreement_model.dart';
import '../../../Store Operator/modals/class.dart';
import '../../modalClass/Focrequest.dart';
import '../../modalClass/MissingAndExcessModel.dart';
import '../../modalClass/SalesManagerPhoneOrderModel.dart';
import '../../modalClass/cancelledDSRModelForSalemanager.dart';
import '../../modalClass/modalClass.dart';
import '../../modalClass/staffModel.dart';
import '../../modelsScreen/percentage_Model.dart';
import '../../views/homeScreen.dart/salesManager_Alert_Screen.dart';

class SalesManagerMainProvider with ChangeNotifier {
  SalesManagerMainProvider() {
    getCustomersDetailsSalesManager('');
    getCustomersDetailsSalesManagerInactive('');
    getAddCustomerCategory();
    fetchShiftLocationRequests();
    fetchAssignedShiftLocationRequests();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  // // controllers...........

  TextEditingController customerWhatsappController = TextEditingController();
  TextEditingController customerNameController = TextEditingController();
  TextEditingController customerBuildingLocationController =
  TextEditingController();
  TextEditingController customerBuildingNameController =
  TextEditingController();
  TextEditingController customerDeliveryDayNameController =
  TextEditingController();
  TextEditingController customerRouteController = TextEditingController();
  TextEditingController customerLocationController = TextEditingController();
  TextEditingController customerName = TextEditingController();
  TextEditingController customerMobileNumber = TextEditingController();
  TextEditingController customerEmail = TextEditingController();
  TextEditingController customerBuildingNumber = TextEditingController();
  TextEditingController customerFloor = TextEditingController();
  TextEditingController customerRoomNumber = TextEditingController();
  TextEditingController customerStreetName = TextEditingController();
  TextEditingController customerMainRoad = TextEditingController();
  TextEditingController customerLandmark = TextEditingController();
  TextEditingController customerCompanyPhoneNumber = TextEditingController();
  TextEditingController customerAuthorityName = TextEditingController();
  TextEditingController customerDesignation = TextEditingController();

  // select building........ customer....
  String? selectedBuildingName;
  int? selectedIndex;

  void setBuildingName(String name, int index) {
    selectedBuildingName = name;
    selectedIndex = index;
    customerBuildingNameController.text = name;
    notifyListeners();
  }

  // select Routes ........
  String? selectedRouteName;
  String? selectedRouteId;
  int? selectedIndexRoutes;

  void setSelectedRoute(String name, int index, String id) {
    selectedRouteName = name;
    selectedRouteId = id;
    selectedIndexRoutes = index;
    customerRouteController.text = name;
    notifyListeners();
  }

  // location selection.........
  String? selectedLocationName;
  int? selectedLocationIndex;

  void setLocationName(String name, int index) {
    selectedLocationName = name;
    selectedLocationIndex = index;
    customerLocationController.text = name;
    notifyListeners();
  }

  // whats app same as above........
  bool isSameAsMobileTwo = false;
  String whatsappNumber = '';
  String mobileNumber = '';

  // bachlor.....selection..
  bool isBachelor = false;

  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  // select existingcustomer.......
  bool isExistingCustomer = false;

  void existingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  void toggleSameAsMobileTwo(bool value) {
    isSameAsMobileTwo = value;
    whatsappNumber = isSameAsMobileTwo ? mobileNumber : '';
    notifyListeners();
  }

  // day selection drop down........
  void setDeliveryDayName(String dayName, int index) {
    customerDeliveryDayNameController.text = dayName;
    notifyListeners(); // Notify UI to update the selected day
  }

  // building location picker.....
  double enquiryBuildingLocationLatitude = 0;
  double enquiryBuildingLocationLongitude = 0;

  pickLocationLatAndLongSalesManager(LatLng location, String address) {
    enquiryBuildingLocationLatitude = location.latitude;
    enquiryBuildingLocationLongitude = location.longitude;
    customerBuildingLocationController.text = address;
    notifyListeners();
  }

  // select Customer Tab........
  final List<String> buttonName = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop",
  ];

  // Selected index for customer tab
  int _selectedIndexCustomerTab = 0;

  int get selectedIndexCustomerTab => _selectedIndexCustomerTab;

  // Category mapping
  final Map<String, String> customerCategoryKeys = {
    "Residence Customer": "RESIDENCE_CUSTOMER",
    "Watchman": "WATCHMAN",
    "Corporate Customer": "CORPORATE_CUSTOMER",
    "Shop": "SHOP",
  };

  void updateSelectedIndex(int index) {
    _selectedIndexCustomerTab = index;
    clearAllCustomerData();
    getAddCustomerCategory();
    notifyListeners();
  }

  // Add Customer type..................

  void addCustomerCategory(int selectedIndex) {
    String categoryId = DateTime
        .now()
        .millisecondsSinceEpoch
        .toString();
    String categoryName = buttonName[selectedIndex];

    Map<String, dynamic> categoryData = {
      "CUSTOMER_CATEGORY": categoryName,
      "CATEGORY_ID": categoryId,
      "TIMESTAMP": FieldValue.serverTimestamp(),
    };

    // Save to CUSTOMER_CATEGORY collection directly
    db.collection("CUSTOMER_CATEGORY").doc(categoryId).set(categoryData);

    // Update current category ID
    currentCategoryId = categoryId;
    notifyListeners();
  }

  // get getAddCustomerCategory id........
  String currentCategoryId = "";
  List<CustomerCategoryClass> customerCategoryList = [];

  Future<void> getAddCustomerCategory() async {
    try {
      var data = await db
          .collection("CUSTOMER_CATEGORY")
          .where("CUSTOMER_CATEGORY",
          isEqualTo: buttonName[selectedIndexCustomerTab])
          .get();

      if (data.docs.isNotEmpty) {
        customerCategoryList.clear();

        for (var element in data.docs) {
          Map<String, dynamic> map = element.data();
          currentCategoryId = map["CATEGORY_ID"] ?? '';
          print("Fetched Category ID: $currentCategoryId");

          customerCategoryList.add(CustomerCategoryClass(
            map["CATEGORY_ID"] ?? '',
            map["CUSTOMER_CATEGORY"] ?? '',
          ));
        }
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching categories: $e");
    }
  }

  // add Customer .............
  Future<void> addCustomersBySalesManager(String addedname, String addedphone,
      String addedRegion) async {
    String customerId = "SM" + DateTime
        .now()
        .millisecondsSinceEpoch
        .toString();
    await getAddCustomerCategory();

    Map<String, dynamic> addCustomerDetails = {
      "CUSTOMER_ID": customerId,
      "ADDED_BY_NAME": addedname,
      "ADDED_ADMIN_TYPE": 'SalesManager',
      "ADDED_BY_PHONE": addedphone,
      "BOTTLE_PRICE": '6.5',
      "REGION": addedRegion,
      "SAME_AS_MOBILE": isSameAsMobileTwo ? "YES" : "NO",
      "REGION_ID": '',
      "CUSTOMER_STATUS": 'ACTIVE',
      "ADDED_BY_DATE_MILLIS": customerId,
      "DELIVERY_DAY": customerDeliveryDayNameController.text,
      "ADDED_DATE": DateTime.now(),
      "CUSTOMER_CATEGORY": buttonName[selectedIndexCustomerTab],
      "ROUTE": customerRouteController.text,
      "ROUTE_ID": selectedRouteId,
      "CUSTOMER_NAME": customerName.text,
      "BACHELOR": isBachelor ? "YES" : "NO",
      "EXISTING_CUSTOMER": isExistingCustomer ? "YES" : "NO",
      "CUSTOMER_PHONE": customerMobileNumber.text,
      "WHATSAPP_NUMBER": customerWhatsappController.text,
      "EMAIL": customerEmail.text,
      "LOCATION": customerLocationController.text,
      "BUILDING_NAME": customerBuildingNameController.text,
      "BUILDING_NUMBER": customerBuildingNumber.text,
      "DELIVERY_DATE": customerDeliveryDayNameController.text,
      "FLOOR": customerFloor.text,
      "ROOM": customerRoomNumber.text,
      "LOCATION": customerBuildingLocationController.text,
      "LATITUDE": enquiryBuildingLocationLatitude,
      "LONGITUDE": enquiryBuildingLocationLongitude,
      "STREET_NAME": customerStreetName.text,
      "MAIN_RODE": customerMainRoad.text,
      "LANDMARK": customerLandmark.text,
      "TIMESTAMP": FieldValue.serverTimestamp(),
    };

    if (buttonName[selectedIndexCustomerTab] == "Corporate Customer") {
      addCustomerDetails.addAll({
        "COMPANY_PHONE_NUMBER": customerCompanyPhoneNumber.text,
        "AUTHORITY_NAME": customerAuthorityName.text,
        "DESIGNATION": customerDesignation.text,
      });
    }

    if (buttonName[selectedIndexCustomerTab] == "Shop") {
      addCustomerDetails.addAll({
        "SHOP_PHONE_NUMBER": customerCompanyPhoneNumber.text,
        "AUTHORITY_NAME": customerAuthorityName.text,
        "DESIGNATION": customerDesignation.text,
      });
    }

    db.collection("CUSTOMERS").doc(customerId).set(
      addCustomerDetails,
      SetOptions(merge: true),
    );
    getAddCustomerCategory();
    getCustomersDetailsSalesManager(addedRegion);
    getCustomersDetailsSalesManagerInactive(addedRegion);
    notifyListeners();
  }

  // Get Customer details...........
  List<CustomerDetailsSalesManager> customersListSalesManager = [];
  List<CustomerDetailsSalesManager> customersListSalesManagerInactive = [];

  double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  Future<void> getCustomersDetailsSalesManager(String addedRegion) async {
    try {
      var snapshot = await db
          .collection("CUSTOMERS")
          .orderBy("CUSTOMER_ID", descending: true)
          .where('REGION', isEqualTo: addedRegion)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();

      if (snapshot.docs.isNotEmpty) {
        customersListSalesManager.clear();

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          customersListSalesManager.add(CustomerDetailsSalesManager(
            customerId: data["CUSTOMER_ID"],
            customerCategoryName: data["CUSTOMER_CATEGORY"],
            customerCategoryId: data["CUSTOMER_CATEGORY_ID"],
            customerRoute: data["ROUTE"],
            customerName: data["CUSTOMER_NAME"],
            customerBachelor: data["BACHELOR"],
            existingCustomer: data["EXISTING_CUSTOMER"],
            customerMobileNumber: data["CUSTOMER_PHONE"],
            customerWhatsappNumber: data["WHATSAPP_NUMBER"],
            customerEmail: data["EMAIL"],
            customerLocation: data["LOCATION"],
            customerBuildingName: data["BUILDING_NAME"],
            customerBuildingNumber: data["BUILDING_NUMBER"],
            customerDeliveryDate: data["DELIVERY_DATE"],
            customerFloorNumber: data["FLOOR"],
            customerRoomNumber: data["ROOM"],
            customerBuildingLocation: data["BUILDING_LOCATION"],
            customerLatitude: _parseDouble(data["LATITUDE"]),
            customerLongitude: _parseDouble(data["LONGITUDE"]),
            customerStreetName: data["STREET_NAME"],
            customerMainRoad: data["MAIN_RODE"],
            customerLandmark: data["LANDMARK"],
            companyPhoneNumber: data["COMPANY_PHONE_NUMBER"],
            authorityName: data["AUTHORITY_NAME"],
            designation: data["DESIGNATION"],
            shopPhoneNumber: data["SHOP_PHONE_NUMBER"],
          ));
        }

        notifyListeners();
      }
    } catch (e) {
      print("Error fetching customers: $e");
    }
  }

  Future<void> getCustomersDetailsSalesManagerInactive(
      String addedRegion) async {
    try {
      print("🔍 Trying to fetch customers for REGION: $addedRegion");

      var snapshot = await db
          .collection("CUSTOMERS")
          .where('REGION', isEqualTo: addedRegion)
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
          .orderBy("CUSTOMER_ID", descending: true)
          .get();

      print("📦 Docs fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print(
            "⚠️ No documents found matching REGION = '$addedRegion' and STATUS = 'INACTIVE'");
      }

      customersListSalesManagerInactive.clear();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data();
        print(
            "📄 Found Customer ID: ${data["CUSTOMER_ID"]}, STATUS: ${data["CUSTOMER_STATUS"]}, REGION: ${data["REGION"]}");

        customersListSalesManagerInactive.add(CustomerDetailsSalesManager(
          customerId: data["CUSTOMER_ID"],
          customerCategoryName: data["CUSTOMER_CATEGORY"],
          customerCategoryId: data["CUSTOMER_CATEGORY_ID"],
          customerRoute: data["ROUTE"],
          customerName: data["CUSTOMER_NAME"],
          customerBachelor: data["BACHELOR"],
          existingCustomer: data["EXISTING_CUSTOMER"],
          customerMobileNumber: data["CUSTOMER_PHONE"],
          customerWhatsappNumber: data["WHATSAPP_NUMBER"],
          customerEmail: data["EMAIL"],
          customerLocation: data["LOCATION"],
          customerBuildingName: data["BUILDING_NAME"],
          customerBuildingNumber: data["BUILDING_NUMBER"],
          customerDeliveryDate: data["DELIVERY_DATE"],
          customerFloorNumber: data["FLOOR"],
          customerRoomNumber: data["ROOM"],
          customerBuildingLocation: data["BUILDING_LOCATION"],
          customerLatitude: _parseDouble(data["LATITUDE"]),
          customerLongitude: _parseDouble(data["LONGITUDE"]),
          customerStreetName: data["STREET_NAME"],
          customerMainRoad: data["MAIN_RODE"],
          customerLandmark: data["LANDMARK"],
          companyPhoneNumber: data["COMPANY_PHONE_NUMBER"],
          authorityName: data["AUTHORITY_NAME"],
          designation: data["DESIGNATION"],
          shopPhoneNumber: data["SHOP_PHONE_NUMBER"],
        ));
      }

      notifyListeners();
    } catch (e) {
      print("❌ Error fetching customers: $e");
    }
  }


  // clear Cutomer fields....
  void clearAllCustomerData() {
    customerRouteController.clear();
    isSameAsMobileTwo = false;
    customerName.clear();
    customerMobileNumber.clear();
    customerWhatsappController.clear();
    customerEmail.clear();
    customerLocationController.clear();
    customerBuildingNameController.clear();
    customerBuildingNumber.clear();
    customerDeliveryDayNameController.clear();
    customerFloor.clear();
    customerRoomNumber.clear();
    customerBuildingLocationController.clear();
    customerStreetName.clear();
    customerMainRoad.clear();
    customerLandmark.clear();

    customerCompanyPhoneNumber.clear();
    customerAuthorityName.clear();
    customerDesignation.clear();

    enquiryBuildingLocationLatitude = 0.0;
    enquiryBuildingLocationLongitude = 0.0;

    isBachelor = false;
    isExistingCustomer = false;

    notifyListeners();
  }

  // clear tab ...
  void resetCustomerTabSelection() {
    _selectedIndexCustomerTab = 0;
    clearAllCustomerData();
    notifyListeners();
  }

  // validate Building ............
  void validateAndSave(BuildContext context, String addedName,
      String addedPhone, String addedRegion) async {
    if (
    customerBuildingLocationController.text.isEmpty
    ) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select a building location"),
          backgroundColor: redF0303,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Customer added successfully!',
          style: GoogleFonts.poppins(
            color: whiteFFFF,
          ),
        ),
        backgroundColor: greenE100,
      ),
    );
  }

  void validateAndSaveNormal(BuildContext context, String addedName,
      String addedPhone, String addedRegion) async {
    if (customerName.text.isEmpty ||
        customerMobileNumber.text.isEmpty ||
        customerLocationController.text.isEmpty ||
        customerRouteController.text.isEmpty ||
        customerBuildingNameController.text.isEmpty ||
        customerStreetName.text.isEmpty ||
        customerLandmark.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all the required details before saving.'),
          backgroundColor: redF0303,
        ),
      );
      return;
    }

    await addCustomersBySalesManager(addedName, addedPhone, addedRegion);
    clearAllCustomerData();
    back(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Customer added successfully!'),
        backgroundColor: greenE100,
      ),
    );
  }


// get the salesExicutive only ............

  List<StaffDetailsClass> salesExecutiveListAcitve = [];
  List<StaffDetailsClass> salesMenList = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> getAllStaffActive(String region, String jobRole) async {
    try {
      _isLoading = true;
      notifyListeners();

      salesExecutiveListAcitve.clear();
      salesMenList.clear();


      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
          .where("STAFF_REGION", isEqualTo: region)
          .get();

      if (datas.docs.isNotEmpty) {
        for (var element in datas.docs) {
          Map<String, dynamic> map = element.data();

          List<String> routes = [];
          List<String> routeIds = [];

          if (map["STAFF_ROUTE"] is List) {
            routes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            routes = [map["STAFF_ROUTE"].toString()];
          }

          if (map["STAFF_ROUTE_ID"] is List) {
            routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
          } else if (map["STAFF_ROUTE_ID"] != null) {
            routeIds = [map["STAFF_ROUTE_ID"].toString()];
          }
          String addedDate = '';
          if (map['ADDED_TIME'] != null) {
            if (map['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy').format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }

// In SalesManagerMainProvider
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ??'',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"]?.toString() ?? '',
            map["STAFF_ID"]?.toString() ?? '',
            map["STAFF_REGION"]?.toString() ?? '',
            map["STAFF_REGION_ID"]?.toString() ?? '',
            map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
            map["STAFF_EMIRATES_ID"]?.toString() ?? '',
            map["STAFF_NAME"]?.toString() ?? '',
            map["STAFF_IMAGE"]?.toString() ?? '',
            map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
            map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
            map['STAFF_LATITUDE'] ?.toString() ?? '',
            map['STAFF_LONGITUDE'] ?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',addedDate,
            isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",

          );
          salesExecutiveListAcitve.add(staff);
          salesMenList.add(staff);
        }
      } else {
        print("No staff found for the given region and job role.");
      }
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // get SalesMenActive...........


  // get Count For Active and vacation....
  int activeCountSalesMen = 0;

  Future<void> getActiveAndVacationCount() async {
    QuerySnapshot activeSalesMenCount = await db
        .collection("STAFF_DETAILS")
        .where("ACTIVE_CUSTOMER", isEqualTo: "YES").where(
        "STAFF_JOB_ROLE", isEqualTo: "Salesman")
        .get();

    activeCountSalesMen = activeSalesMenCount.docs.length;
  }

  // get Driver Details........
  List<StaffDetailsClass> driverList = [];
  bool driverDataloading = false;

  Future<void> getDriver(String region,) async {
    driverDataloading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
    try {
      driverList.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver").where(
          "STAFF_REGION", isEqualTo: region)
          .get();

      if (datas.docs.isNotEmpty) {
        for (var element in datas.docs) {
          Map<String, dynamic> map = element.data();

          List<String> routes = [];
          List<String> routeIds = [];

          if (map["STAFF_ROUTE"] is List) {
            routes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            routes = [map["STAFF_ROUTE"].toString()];
          }

          if (map["STAFF_ROUTE_ID"] is List) {
            routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
          } else if (map["STAFF_ROUTE_ID"] != null) {
            routeIds = [map["STAFF_ROUTE_ID"].toString()];
          }String addedDate = '';
          if (map['ADDED_TIME'] != null) {
            if (map['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy').format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }

// In SalesManagerMainProvider
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ??'',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"]?.toString() ?? '',
            map["STAFF_ID"]?.toString() ?? '',
            map["STAFF_REGION"]?.toString() ?? '',
            map["STAFF_REGION_ID"]?.toString() ?? '',
            map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
            map["STAFF_EMIRATES_ID"]?.toString() ?? '',
            map["STAFF_NAME"]?.toString() ?? '',
            map["STAFF_IMAGE"]?.toString() ?? '',
            map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
            map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
            map['STAFF_LATITUDE'] ?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',addedDate,
            isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",
          );

          driverList.add(staff);
        }
      } else {
        print("No Driver records found in Firebase");
      }
    } catch (e) {
      print("Error fetching Driver details: $e");
    } finally {
      Future.microtask(() {
        driverDataloading = false;
        notifyListeners();
      });
    }
  }


// get saleseExecutiveActive Enquiry.......

  List<EnquiryModel> salesExecutiveEnquiryList = [];
  List<EnquiryModel> filtersalesExecutiveEnquiryList = [];
  bool isDateFilterActive = false;
  String searchQuerySalesExecutive = '';
  void searchExecutiveEnquiry(String query,) {
    searchesQuery = query.toLowerCase().trim();
    print('Search Query: "$searchesQuery"'); // Debug



    print('Full List Length: ${filtersalesExecutiveEnquiryList.length}'); // Debug

    if (searchesQuery.isEmpty) {
      filtersalesExecutiveEnquiryList = List.from(salesExecutiveEnquiryList);
    } else {
      filtersalesExecutiveEnquiryList = salesExecutiveEnquiryList.where((customer) {
        final nameMatch = (customer.customerName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch = (customer.customerPhone ?? '').toLowerCase().contains(searchQuery);
        final buildingMatch = (customer.buildingName ?? '').toLowerCase().contains(searchQuery);
        final routeMatch = (customer.route ?? '').toLowerCase().contains(searchQuery);

        print('Customer: ${customer.customerName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print('Filtered List Length: ${filtersalesExecutiveEnquiryList.length}'); // Debug
    notifyListeners();
  }
  Future<void> getSalesExecutiveEnquiry(String staffId, String status,String region,
      {bool filterByDate = false}) async {
    if (!isDateFilterActive && !filterByDate) {
      await getExecutiveCounts(staffId);
    }

    salesExecutiveEnquiryList.clear();

    // Create query base
    Query query = db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: status)
        .where("REGION", isEqualTo: region);

    QuerySnapshot querySnapshot = await query.get();

    if (querySnapshot.docs.isNotEmpty) {
      salesExecutiveEnquiryList.clear();

      // Date filtering logic
      DateTime selectedDateTime = DateFormat('dd-MM-yyyy').parse(selectedDate);
      DateTime selectedDateStart = DateTime(
          selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
          0, 0, 0);
      DateTime selectedDateEnd = DateTime(
          selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
          23, 59, 59);

      // Today and tomorrow ranges for default filtering
      DateTime now = DateTime.now();
      DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
      DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
      DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
      DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));

      int filteredCount = 0; // To count items after filtering

      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        DateTime enquiryDate = DateTime.now();
        DateTime followUpDate = DateTime.now();

        if (map['ENQUIRY_DATE'] != null) {
          Timestamp timestamp = map['ENQUIRY_DATE'];
          enquiryDate = timestamp.toDate();
        }

        if (map['FOLLOW_UP_DATE'] != null) {
          Timestamp timestamp = map['FOLLOW_UP_DATE'];
          followUpDate = timestamp.toDate();
        }

        bool includeRecord = true;

        if (isDateFilterActive) {
          // When a date is selected from the calendar
          if (status == "FOLLOW_UP") {
            // For follow-ups, filter by follow-up date
            includeRecord = followUpDate.isAfter(selectedDateStart) &&
                followUpDate.isBefore(selectedDateEnd);
          } else {
            // For enquiries and sales, filter by enquiry date
            includeRecord = enquiryDate.isAfter(selectedDateStart) &&
                enquiryDate.isBefore(selectedDateEnd);
          }
        } else if (isDateFilterActive) {
          // Default filtering for today/tomorrow
          if (status == "FOLLOW_UP") {
            // For follow-ups, filter by follow-up date
            bool isToday = followUpDate.isAfter(todayStart) &&
                followUpDate.isBefore(todayEnd);
            bool isTomorrow = followUpDate.isAfter(tomorrowStart) &&
                followUpDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          } else {
            // For enquiries and sales, filter by enquiry date (today/tomorrow)
            bool isToday = enquiryDate.isAfter(todayStart) &&
                enquiryDate.isBefore(todayEnd);
            bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
                enquiryDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          }
        }

        if (includeRecord) {
          filteredCount++;
          salesExecutiveEnquiryList.add(EnquiryModel(
            element.id,
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["DND_STATUS"] ?? "",
            map["RECENTLY_ADDED"] ?? "",
            map["VACATION_STATUS"] ?? "",
            map["ENQUIRY_STATUS"] ?? '',
            map["FOLLOWUP_STATUS"] ?? '',
            map["ROOM_NUMBER"] ?? '',
            map["FLOOR"] ?? '',
            map["REQUIRED_BOTTLES"] ?? 0,
            map["DSR_BOTTLES"] ?? 0,
            map["CUSTOMER_PRICE"] ?? 0,
            enquiryDate,
            followUpDate,  map["WHATSAPP_NUMBER"]??"",
            map["DELIVERY_DAY"]??"",
            map["EMAIL_ID"]??"",
            map["LOCATION"]??"",
            map["STREET_NAME"]??"",
            map["MAIN_ROAD"]??"",
            map["ADDED_BY_NAME"]??"",
            "", map["LATITUDE"]??"",
            map["LONGITUDE"]??"",

          ));
        }
      }

      // Update the count for the current tab
      if (status == "SAVED") {
        enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
      } else if (status == "SALE") {
        salesCount = isDateFilterActive ? filteredCount : salesCount;
        print("Sales Count ${salesCount}");
      } else if (status == "FOLLOW_UP") {
        followUpCount = isDateFilterActive ? filteredCount : followUpCount;
        print("Follow Count ${followUpCount}");
      }
      filtersalesExecutiveEnquiryList=salesExecutiveEnquiryList;
    } else {
      // If no records found, set the count to 0
      if (status == "SAVED") {
        enquiriesCount = 0;
      } else if (status == "SALE") {
        salesCount = 0;
      } else if (status == "FOLLOW_UP") {
        followUpCount = 0;
      }
    }

    notifyListeners();
  }


  // for salesExecutive expandable date picker.......

  bool _isDateVisible = true;

  bool get isDateVisible => _isDateVisible;

  void toggleDateVisibility(bool value) {
    _isDateVisible = value;
    notifyListeners();
  }

  String _selectedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

  String get selectedDate => _selectedDate;


  // Update selected date
  void updateSelectedDate(String date) {
    _selectedDate = date;
    isDateFilterActive = true;


    // After updating date, refresh the current tab data with the new date filter
    String currentStatus = "SAVED"; // Default to Enquiries tab
    if (filtersalesExecutiveEnquiryList.isNotEmpty) {
      // Try to determine which tab is currently active based on the loaded data
      if (filtersalesExecutiveEnquiryList.first.enquiryStatus == "SALE") {
        currentStatus = "SALE";
      } else if (filtersalesExecutiveEnquiryList.first.enquiryStatus == "FOLLOW_UP") {
        currentStatus = "FOLLOW_UP";
      }
    }
    getSalesExecutiveEnquiry("", currentStatus,'', filterByDate: true);
    notifyListeners();
  }

  // Count all tabs data (needed for initial load)
  Future<void> countAllTabsData(String staffId) async {
    await _getTabCount(staffId, "SAVED");
    await _getTabCount(staffId, "SALE");
    await _getTabCount(staffId, "FOLLOW_UP", isFollowUp: true);
    notifyListeners();
  }

  // Helper method to get counts for tabs
  Future<void> _getTabCount(String staffId, String status,
      {bool isFollowUp = false}) async {
    // Create query base
    Query query = db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: status);

    QuerySnapshot querySnapshot = await query.get();

    if (querySnapshot.docs.isNotEmpty) {
      // Filter for today and tomorrow if needed
      int count = 0;
      DateTime now = DateTime.now();
      DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
      DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
      DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
      DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));

      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        if (isFollowUp) {
          // For follow-ups, count based on follow-up date
          if (map['FOLLOW_UP_DATE'] != null) {
            Timestamp timestamp = map['FOLLOW_UP_DATE'];
            DateTime followUpDate = timestamp.toDate();

            bool isToday = followUpDate.isAfter(todayStart) &&
                followUpDate.isBefore(todayEnd);
            bool isTomorrow = followUpDate.isAfter(tomorrowStart) &&
                followUpDate.isBefore(tomorrowEnd);

            if (isToday || isTomorrow) {
              count++;
            }
          }
        } else {
          // For enquiries and sales, count based on today's date
          if (map['ENQUIRY_DATE'] != null) {
            Timestamp timestamp = map['ENQUIRY_DATE'];
            DateTime enquiryDate = timestamp.toDate();

            bool isToday = enquiryDate.isAfter(todayStart) &&
                enquiryDate.isBefore(todayEnd);
            bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
                enquiryDate.isBefore(tomorrowEnd);

            if (isToday || isTomorrow) {
              count++;
            }
          }
        }
      }

      // Update the appropriate count
      if (status == "SAVED") {
        enquiriesCount = count;
      } else if (status == "SALE") {
        salesCount = count;
      } else if (status == "FOLLOW_UP") {
        followUpCount = count;
      }
    } else {
      // If no records, set count to 0
      if (status == "SAVED") {
        enquiriesCount = 0;
      } else if (status == "SALE") {
        salesCount = 0;
      } else if (status == "FOLLOW_UP") {
        followUpCount = 0;
      }
    }
  }

  void clearSelectedDate() {
    _selectedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    isDateFilterActive = false;
    notifyListeners();
  }


  DateTime get selectedDateAsDateTime {
    return DateFormat('dd-MM-yyyy').parse(_selectedDate);
  }

  // get count salesExecutive..........
  int salesCount = 0;
  int followUpCount = 0;
  int enquiriesCount = 0;

  Future<void> getExecutiveCounts(String staffId,
      {bool filterByFollowUpDate = false}) async {
    String selectedDate = this.selectedDate;
    // Get SALE count
    QuerySnapshot salesSnapshot = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")

        .get();

    salesCount = salesSnapshot.docs.length;

    QuerySnapshot followUpSnapshot = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "FOLLOW_UP")

        .get();

    followUpCount = followUpSnapshot.docs.length;


    QuerySnapshot enruiriesSnapShot = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SAVED")

        .get();

    enquiriesCount = enruiriesSnapShot.docs.length;
    notifyListeners();
  }

  void resetAllCounts() {
    salesCount = 0;
    followUpCount = 0;
    enquiriesCount = 0;
    notifyListeners();
  }

  /// new Customer.......................
  // select date,...
  DateTime? selectedDateForCustomer;

  void setSelectedDateCustomer(DateTime date) {
    selectedDateForCustomer = date;
    notifyListeners();
  }

  TextEditingController dsrBottles = TextEditingController();


// week dropdown  dropDown.....
  void clearAllSelections() {
    _selectedWeek = "All";
    _salesExecutives = "All";
    _routes = "All";
    dsrBottles.clear();

    notifyListeners();
  }

  String _selectedWeek = "All";

  String get selectedWeek => _selectedWeek;

  void setSelectedWeek(String newWeek) {
    _selectedWeek = newWeek;
    notifyListeners();
  }

  // salesExecutive dropDown......

  String _salesExecutive = "All";
  List<String> salesExecutives = ["All"];
  List<String> allRoutes = ["All"];
  List<String> routeNumbers = ["All"];
  Map<String, String> salesExecutiveMap = {};


  String get salesExecutive => _salesExecutive;

  void setSalesExecutive(String newSalesExecutive) {
    _salesExecutive = newSalesExecutive;
    _routes = "All";
    filterRoutesForSalesExecutive();
    notifyListeners();
  }

// get names.......
  Future<void> getSalesExecutiveNames() async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
      // .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      salesExecutives = ["All"];
      salesExecutiveMap.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String name = data['STAFF_NAME'] as String;
        String id = doc.id;

        salesExecutives.add(name);
        salesExecutiveMap[name] = id;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching Sales Executives: $e");
    }
  }


  //  Filter Routes Based on Sales Executive Selection .....

  Future<void> filterRoutesForSalesExecutive() async {
    try {
      if (_salesExecutive == "All") {
        await getRouteNumbers();
      } else {
        QuerySnapshot querySnapshot = await db
            .collection('STAFF_DETAILS')
            .where('STAFF_NAME', isEqualTo: _salesExecutive)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          var staffData = querySnapshot.docs.first.data() as Map<String,
              dynamic>;
          List<String> assignedRoutes = List<String>.from(
              staffData['STAFF_ROUTE'] ?? []);

          routeNumbers = ["All"];
          routeNumbers.addAll(assignedRoutes);
        } else {
          routeNumbers = ["All"]; // If no routes assigned, show "All"
        }
      }

      // reset the current route selection to "All" when changing executives
      _routes = "All";

      notifyListeners();
    } catch (e) {
      print("Error filtering routes for Sales Executive: $e");
    }
  }

  // Routes DropDown......

  String _routes = "Select Route";
  List<String> routeNumber = ["Select Route"];
  List<String> allRoutesSalesExecutive = ["Select Route"];

  String get routes => _routes;

  void setRoutes(String newRoute) {
    _routes = newRoute;
    notifyListeners();
  }

  Future<void> getRouteNumbersForSalesExecutive() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .get();

      final fetchedRoutes = querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return data['ROUTE_NO'] as String;
      }).toList();

      allRoutesSalesExecutive = ["Select Route", ...fetchedRoutes];
      routeNumber = List.from(allRoutesSalesExecutive);
      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    }
  }


  String _salesExecutives = "Select Sales Executive";
  List<String> salesExecutiveList = ["Select Sales Executive"];
  Map<String, String> salesExecutivesMap = {};
  String get salesExecutivees => _salesExecutives;

  Future<void> getSalesExecutiveName() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();

      salesExecutiveList = ["Select Sales Executive"];
      salesExecutivesMap.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String name = data['STAFF_NAME'] as String;
        String id = doc.id;

        salesExecutiveList.add(name);
        salesExecutivesMap[name] = id;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching Sales Executives: $e");
    }
  }

  Future<void> setSalesExecutives(String newValue) async {
    _salesExecutives = newValue;
    await setRoutesForSalesExecutive();
    notifyListeners();
  }





  // get routes......

  Future<void> getRouteNumbers() async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .get();

      // Store all routes in allRoutes first
      allRoutes = ["All"];
      allRoutes.addAll(querySnapshot.docs
          .map((doc) =>
      (doc.data() as Map<String,
          dynamic>)['ROUTE_NO'] as String)
          .toList());

      // Update current routeNumbers
      routeNumber = List.from(allRoutes);

      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    }
  }


  // get Customer details .............. For newCustomer Botton.........

  List<CustomerDetailsModel> salesExecutiveCustomerDetailsList = [];


  Future<void> getSalesExecutiveCustomerDetails(
      {String? addedById, bool filterById = true}) async {
    try {
      Query query = db
          .collection('CUSTOMERS')
          .where('ADDED_ADMIN_TYPE', isEqualTo: "SALES EXECUTIVE");

      if (filterById && addedById != null) {
        query = query.where('ADDED_BY_ID', isEqualTo: addedById);
      }

      QuerySnapshot querySnapshot = await query.get();

      salesExecutiveCustomerDetailsList = querySnapshot.docs.map((doc) {
        return CustomerDetailsModel.fromMap(
            doc.data() as Map<String, dynamic>, addedById ?? "");
      }).toList();

      // print("Fetched ${salesExecutiveCustomerDetailsList.length} customers");
      salesExecutiveCustomerDetailsList.forEach((customer) {
        // print("Customer: ${customer.name}");
      });

      notifyListeners();
    } catch (e) {
      print("Error fetching customers by details screen: $e");
    }
  }
  Future<void> setRoutesForSalesExecutive() async {
    try {
      if (_salesExecutives == "Select Sales Executive") {
        await getRouteNumbersForSalesExecutive();
      } else {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_NAME', isEqualTo: _salesExecutives)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          var staffData = querySnapshot.docs.first.data() as Map<String,
              dynamic>;
          List<String> assignedRoutes = List<String>.from(
              staffData['STAFF_ROUTE'] ?? []);

          routeNumber= ["Select Route"];
          routeNumber.addAll(assignedRoutes);
        } else {
          routeNumber = ["Select Route"]; // If no routes assigned, show "All"
        }
      }

      // reset the current route selection to "All" when changing executives
      _routes = "Select Route";

      notifyListeners();
    } catch (e) {
      print("Error filtering routes for Sales Executive: $e");
    }
  }
  List<CustomerDetailsModel> salesManagerCustomerDetailsList = [];


  Future<void> getSalesManagerCustomerDetails(
      {String? addedById, bool filterById = true}) async {
    try {
      Query query = FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('ADDED_ADMIN_TYPE', isEqualTo: "SalesManager").where('CUSTOMER_STATUS',isEqualTo: 'INACTIVE');

      if (filterById && addedById != null) {
        query = query.where('ADDED_BY_ID', isEqualTo: addedById);
      }

      QuerySnapshot querySnapshot = await query.get();

      salesManagerCustomerDetailsList = querySnapshot.docs.map((doc) {
        return CustomerDetailsModel.fromMap(
            doc.data() as Map<String, dynamic>, addedById ?? "");
      }).toList();

      // print("Fetched ${salesExecutiveCustomerDetailsList.length} customers");
      salesManagerCustomerDetailsList.forEach((customer) {
        print('Customer: ${customer.customerName}, CreatedAt: ${customer.createdAt},route${customer.route}');

        // print("Customer: ${customer.name}");
      });

      notifyListeners();
    } catch (e) {
      print("Error fetching customers: $e");
    }
  }

  void clearSearchCustomer() {
    _selectedWeek = "All";
    _salesExecutives = "All";
    _routes = "All";
    dsrBottles.clear();
    selectedDateForCustomer = null;


    getSalesExecutiveCustomerDetails(
      addedById: null,
      filterById: false,
    ).then((_) {
      salesExecutiveCustomerDetailsList.sort((a, b) {
        int aCount = (a.fiveGallonBottle?.totalCount ?? 0).toInt();
        int bCount = (b.fiveGallonBottle?.totalCount ?? 0).toInt();
        return aCount.compareTo(bCount);
      });
      notifyListeners();
    });
  }


  ///Fetch Submit Shift Location Request

  List<ShiftLocationRequestModel> shiftLocationRequestList = [];
  List<ShiftLocationRequestModel> filteredShiftLocationRequestList = [];

  bool shiftLocationRequestLoading = false;

  void fetchShiftLocationRequests() async {
    print("fetching shiftLocations....");
    shiftLocationRequestLoading = true;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await db
          .collection('SHIFT_LOCATION_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'PENDING')
          .get();

      shiftLocationRequestList.clear();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        DateTime requestedDate = _parseDate(data['REQUESTED_DATE']);

        ShiftLocationRequestModel request = ShiftLocationRequestModel(
          requestId: data['REQUEST_ID'] ?? '',
          customerId: data['CUSTOMER_ID'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          routeNumber: data['ROUTE_NUMBER'] ?? '',
          location: data['LOCATION'] ?? '',
          streetName: data['STREET_NAME'] ?? '',
          mainRoad: data['MAIN_ROAD'] ?? '',
          buildingName: data['BUILDING_NAME'] ?? '',
          buildingNumber: data['BUILDING_NUMBER'] ?? '',
          floor: data['FLOOR'] ?? '',
          roomNumber: data['ROOM_NUMBER'] ?? '',
          locationRemarks: data['LOCATION_REMARKS'] ?? '',
          requestStatus: data['REQUEST_STATUS'] ?? 'PENDING',
          requestedDate: requestedDate,
          addedByType: data['ADDED_BY_TYPE'] ?? '',
        );

        shiftLocationRequestList.add(request);
      }

      filteredShiftLocationRequestList = List.from(shiftLocationRequestList);
    } catch (e) {
      debugPrint("Error fetching shift location requests: $e");
    } finally {
      shiftLocationRequestLoading = false;
      notifyListeners();
    }
  }

  void filterShiftLocationRequests(String query) {
    if (query.isEmpty) {
      filteredShiftLocationRequestList = List.from(shiftLocationRequestList);
    } else {
      filteredShiftLocationRequestList = shiftLocationRequestList
          .where((request) =>
      request.region.toLowerCase().contains(query.toLowerCase()) ||
          request.location.toLowerCase().contains(query.toLowerCase()) ||
          request.buildingName.toLowerCase().contains(query.toLowerCase()) ||
          request.streetName.toLowerCase().contains(query.toLowerCase()) ||
          request.mainRoad.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<void> assignShiftLocationRequest(BuildContext context,
      String requestId,
      String addedById,
      String addedByName,
      String addedByPhone) async {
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

      // Update the request status in Firestore
      await db.collection('SHIFT_LOCATION_REQUEST').doc(requestId).update({
        'REQUEST_STATUS': 'ASSIGNED',
      });

      // Close the loading dialog
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request assigned successfully'),
          // backgroundColor: ,
        ),
      );


      // fetchShiftLocationRequests();
      fetchAssignedShiftLocationRequests();
      notifyListeners();
      assignSuccessAlertDialog(context, addedById, addedByName, addedByPhone);
    } catch (e) {
      // Close the loading dialog
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error assigning request: ${e.toString()}'),
          // backgroundColor: Colors.red,
        ),
      );
      print('Error assigning shift location request: $e');
    }
  }


  // Add these to your SalesManagerMainProvider class

  List<ShiftLocationRequestModel> assignedShiftLocationRequestList = [];
  List<ShiftLocationRequestModel> filteredAssignedShiftLocationRequestList = [];
  bool assignedShiftLocationRequestLoading = false;

// Set of expanded items
  Set<int> expandedItems = {};

// Toggle expanded state
  void toggle(int index) {
    if (expandedItems.contains(index)) {
      expandedItems.remove(index);
    } else {
      expandedItems.add(index);
    }
    notifyListeners();
  }

// Check if an item is expanded
  bool isExpanded(int index) {
    return expandedItems.contains(index);
  }

// Fetch assigned requests
  void fetchAssignedShiftLocationRequests() async {
    print("fetching assigned shiftLocations....");
    assignedShiftLocationRequestLoading = true;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await db
          .collection('SHIFT_LOCATION_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'ASSIGNED')
          .get();

      assignedShiftLocationRequestList.clear();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime requestedDate = _parseDate(data['REQUESTED_DATE']);

        ShiftLocationRequestModel request = ShiftLocationRequestModel(
          requestId: data['REQUEST_ID'] ?? '',
          customerId: data['CUSTOMER_ID'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          routeNumber: data['ROUTE_NUMBER'] ?? '',
          location: data['LOCATION'] ?? '',
          streetName: data['STREET_NAME'] ?? '',
          mainRoad: data['MAIN_ROAD'] ?? '',
          buildingName: data['BUILDING_NAME'] ?? '',
          buildingNumber: data['BUILDING_NUMBER'] ?? '',
          floor: data['FLOOR'] ?? '',
          roomNumber: data['ROOM_NUMBER'] ?? '',
          locationRemarks: data['LOCATION_REMARKS'] ?? '',
          requestStatus: data['REQUEST_STATUS'] ?? 'ASSIGNED',
          requestedDate: requestedDate,
          addedByType: data['ADDED_BY_TYPE'] ?? '',
        );

        assignedShiftLocationRequestList.add(request);
      }

      filteredAssignedShiftLocationRequestList =
          List.from(assignedShiftLocationRequestList);
    } catch (e) {
      debugPrint("Error fetching assigned shift location requests: $e");
    } finally {
      assignedShiftLocationRequestLoading = false;
      notifyListeners();
    }
  }

// Filter assigned requests
  void filterAssignedShiftLocationRequests(String query) {
    if (query.isEmpty) {
      filteredAssignedShiftLocationRequestList =
          List.from(assignedShiftLocationRequestList);
    } else {
      filteredAssignedShiftLocationRequestList =
          assignedShiftLocationRequestList
              .where((request) =>
          request.region.toLowerCase().contains(query.toLowerCase()) ||
              request.location.toLowerCase().contains(query.toLowerCase()) ||
              request.buildingName.toLowerCase().contains(
                  query.toLowerCase()) ||
              request.streetName.toLowerCase().contains(query.toLowerCase()) ||
              request.mainRoad.toLowerCase().contains(query.toLowerCase()))
              .toList();
    }
    notifyListeners();
  }

// Also add this helper method if not already present
  DateTime _parseDate(dynamic date) {
    if (date is Timestamp) {
      return date.toDate();
    } else if (date is String) {
      return DateTime.parse(date);
    }
    return DateTime.now();
  }


  List<StaffModel> salesManagerList = [];

  Future<StaffModel?> fetchSalesManagerDetails() async {
    final QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
        .get();

    salesManagerList = snapshot.docs
        .map((doc) => StaffModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();

    // Optional: Print to verify
    for (var staff in salesManagerList) {
      print('Name: ${staff.name}');
      print('Phone: ${staff.phoneNumber}');
      print('Region: ${staff.region}');

      print('----------------------');
    }
  }

  List<CustomerDetailsSalesManager> filteredCustomersList = [];
  String searchQuery='';
  void searchCustomersForSalesManagerCustomers(String query, bool isActive) {
    searchQuery = query.toLowerCase().trim();
    print('Search Query: "$searchQuery"'); // Debug

    final fullList = isActive
        ? customersListSalesManager
        : customersListSalesManagerInactive;

    print('Full List Length: ${fullList.length}'); // Debug

    if (searchQuery.isEmpty) {
      filteredCustomersList = List.from(fullList);
    } else {
      filteredCustomersList = fullList.where((customer) {
        final nameMatch = (customer.customerName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch = (customer.customerMobileNumber ?? '').toLowerCase().contains(searchQuery);
        final buildingMatch = (customer.customerBuildingName ?? '').toLowerCase().contains(searchQuery);
        final routeMatch = (customer.customerRoute ?? '').toLowerCase().contains(searchQuery);

        print('Customer: ${customer.customerName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print('Filtered List Length: ${filteredCustomersList.length}'); // Debug
    notifyListeners();
  }
  List<StaffDetailsClass> filteredSalesManList = [];
  String searchesQuery='';
  void searchSalesForSalesManagerCustomers(String query, bool isActive) {
    searchesQuery = query.toLowerCase().trim();
    print('Search Query: "$searchesQuery"'); // Debug

    final fullList = isActive
        ? salesMenList
        : salesMenList;

    print('Full List Length: ${fullList.length}'); // Debug

    if (searchesQuery.isEmpty) {
      filteredSalesManList = List.from(fullList);
    } else {
      filteredSalesManList = fullList.where((customer) {
        final nameMatch = (customer.staffName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch = (customer.staffPhoneNumber ?? '').toLowerCase().contains(searchQuery);
        final buildingMatch = (customer.staffId ?? '').toLowerCase().contains(searchQuery);
        final routeMatch = (customer.staffRegion ?? '').toLowerCase().contains(searchQuery);

        print('Customer: ${customer.staffName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print('Filtered List Length: ${filteredSalesManList.length}'); // Debug
    notifyListeners();
  }

  DateTime? fromDateCustomer;
  DateTime? toDateCustomer;
  void pickDate(BuildContext context, bool isFromDate, Function(DateTime) onDateSelected) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      if (isFromDate) {
        fromDateCustomer = picked;
        notifyListeners();
      }
      onDateSelected(picked);
    }
  }

  String phoneOrderSelectDatetimesm="";
  DateTime? phoneOrderSelectDatetime;
  phoneDateSelected(String pickedDate){
    phoneOrderSelectDatetimesm=pickedDate;
    notifyListeners();
  }
  TextEditingController searchControllerSalesMan = TextEditingController();
  Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetailsforSalesmgr(String route,String regionId,String query) async {
    print("jnfjffnfnjfnfjfnfjn : "+route);
    try {
      final phoneSnapshot = await db
          .collection('CUSTOMERS')
      // .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE", isEqualTo: route)
          .where('CUSTOMER_PHONE', isEqualTo: query.trim())
      // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
      // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
          .get();
      if (phoneSnapshot.docs.first.exists) {
        debugPrint('Customer with phone  exist');
        try{
          return CustomerDetailsModel.fromMap(phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
        }
        catch(e){
        }
      } else {
        debugPrint('Customer with phone does not exist');
        return null;
      }

    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    }
    return null;
  }
  int phoneOrderDsrSaleCountSM=0;
  void incrementPhoneOrderSaleSM() {
    phoneOrderDsrSaleCountSM++;
    notifyListeners();
  }
  void decrementPhoneOrderSaleSM() {
    if (phoneOrderDsrSaleCountSM > 0) {
      phoneOrderDsrSaleCountSM--;
      notifyListeners();
    }
  }
  createPhoneOrderBySalesManager(CustomerDetailsModel customerData,String addedById,String addedByName,String addedByPhone,String fromWhere,String addedRegion) async {
    HashMap<String, Object> phoneMap = HashMap();
    String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";
    phoneMap["PHONE_ORDER_ID"]=key;
    phoneMap["ADDED_DATE"]=DateTime.now();
    phoneMap["ADDED_DATE_MILLI"]=DateTime.now().millisecondsSinceEpoch;
    phoneMap["CUSTOMER_NAME"]=customerData.customerName;
    phoneMap["CUSTOMER_PHONE"]=customerData.customerPhone;
    phoneMap["CUSTOMER_ID"]=customerData.customerId;
    phoneMap["CUSTOMER_PRICE"]=customerData.customerPrice;
    phoneMap["CUSTOMER_CATEGORY"]=customerData.classification;
    phoneMap["DSR_BOTTLE"]=customerData.requiredBottles;
    phoneMap["BUILDING_NAME"]=customerData.buildingName;
    phoneMap["BUILDING_NUMBER"]=customerData.buildingNumber;
    phoneMap["FLOOR"]=customerData.floor;
    phoneMap["ROOM_NUMBER"]=customerData.roomNumber;
    phoneMap["REGION"]=customerData.region;
    phoneMap["REGION_ID"]=customerData.regionId;
    phoneMap["ROUTE_NUMBER"]=addedRegion;
    phoneMap["DELIVERED_TIME_CREATED"]="YES";

    phoneMap["ORDER_BY_DATE"]=phoneOrderSelectDatetime!;
    phoneMap["ORDER_BY_DATE_MILLI"]=phoneOrderSelectDatetime!.millisecondsSinceEpoch;
    phoneMap["ORDER_BY_NAME"]=addedByName;
    phoneMap["ORDER_BY_ID"]=addedById;
    phoneMap["ORDER_BY_PHONE"]=addedByPhone;
    phoneMap["ORDER_BY_DESIGNATION"]=fromWhere;
    phoneMap["FIVE_GALLON_BOTTLE"]=phoneOrderDsrSaleCountSM;
    phoneMap["CUSTOMER_LATITUDE"]=customerData.latitude;
    phoneMap["CUSTOMER_LONGITUDE"]=customerData.longitude;
    phoneMap["PHONE_ORDER_STATUS"]="PENDING";
    phoneMap["DND_STATUS"]=customerData.dndStatus;
    phoneMap["CUSTOMER_STATUS"]=customerData.customerStatus;
    await db.collection("PHONE_ORDERS").doc(key).set({
      ...phoneMap,
      "VIEWED_BY": null,
    });
    notifyListeners();
  }
  List<SalesManagerPhoneOrderModel>saleManagerPhoneOrdersList=[];
  List<SalesManagerPhoneOrderModel>filterSaleManagerPhoneOrdersList=[];
  fetchPhoneOrdersForSalesManager(String routeNumber,String orderStatus) async {
    print("gfffffffff");
    saleManagerPhoneOrdersList.clear();
    filterSaleManagerPhoneOrdersList.clear();
    DateTime now =DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month,now.day);
    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final querySnapshot;
    switch(orderStatus){
      case "PENDING":
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate).orderBy("ADDED_DATE",descending: true).get();
        break;
      case "COMPLETED":
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            // .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            // .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate).orderBy("COMPLETED_BY_DATE",descending: true)
            .get();
        break;
      default:
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            // .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
            // .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate).orderBy("CANCELLED_DATE",descending: true)
            .get();
        break;
    }

    if(querySnapshot.docs.isNotEmpty){
      saleManagerPhoneOrdersList.clear();
      filterSaleManagerPhoneOrdersList.clear();
      for(var element in querySnapshot.docs){
        Map<dynamic,dynamic>map=element.data();
        DateTime orderDate = DateTime.now();
        if (map['ORDER_BY_DATE'] != null) {
          Timestamp timestamp = map['ORDER_BY_DATE'];
          orderDate = timestamp.toDate();
        }
        DateTime dateTime = DateTime.now();
        String dateTimeString = "";
        switch (orderStatus) {
          case "PENDING":
            dateTimeString = "ADDED_DATE";
            break;
          case "COMPLETED":
            dateTimeString = "COMPLETED_BY_DATE";
            break;
          default:
            dateTimeString = "CANCELLED_DATE";
            break;
        }
        if (map.containsKey(dateTimeString) && map[dateTimeString] is Timestamp) {
          dateTime = (map[dateTimeString] as Timestamp).toDate();
        }

        saleManagerPhoneOrdersList.add(SalesManagerPhoneOrderModel(
            map["PHONE_ORDER_ID"]??"",
            map["CUSTOMER_ID"]??"",
            map["CUSTOMER_NAME"]??"",
            map["CUSTOMER_CATEGORY"]??"",
            map["CUSTOMER_PHONE"]??"",
            map["PHONE_ORDER_STATUS"]??"",
            map["REGION"]??"",
            map["REGION_ID"]??"",
            map["BUILDING_NAME"]??"",
            map["BUILDING_NUMBER"]??"",
            map["BUILDING_ID"]??"",
            map["ROOM_NUMBER"]??"",
            map["ROUTE_NUMBER"]??"",
            map["FLOOR"]??"",
            map["DELIVERY_TIME"]??"",
            map["CUSTOMER_STATUS"]??"",
            map["DND_STATUS"]??"",
            orderDate,
            map['FIVE_GALLON_BOTTLE']??0,
            map["CUSTOMER_PRICE"]??0,
            map["REASON"]??'',
            map["CANCELLATION_TYPE"]??'',dateTime
        ));
      }
      filterSaleManagerPhoneOrdersList=saleManagerPhoneOrdersList;
      notifyListeners();
    }

  }

List<CancelledDsrModelForSalesManager>cancelledDsrList=[];
fetchCancelledDsr(DateTime startDate,DateTime endDate,String regionId) async {
  cancelledDsrList.clear();
  final querySnapshot = await db.collection('BILLS')
      .where("STATUS",isEqualTo:"CANCELLED")
      .where("REGION_ID",isEqualTo:regionId)
      .where("ORDER_TYPE",isEqualTo:"DSR")
      .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
      .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
  if(querySnapshot.docs.isNotEmpty){
    cancelledDsrList.clear();
    for(var element in querySnapshot.docs){
      Map<dynamic,dynamic>map=element.data();
      DateTime addedDate=DateTime.now();
      if (map['ADDED_BY_DATE'] != null) {
        Timestamp timestamp = map['ADDED_BY_DATE'];
        addedDate= timestamp.toDate();
      }
      cancelledDsrList.add(CancelledDsrModelForSalesManager(
          element.id,
          map["CUSTOMER_CATEGORY"]??"",
          map["CANCELLATION_TYPE"]??"",
          map["REASON"]??"",
          map["BUILDING_NAME"]??"",
          map["BUILDING_ID"]??"",
          map["BUILDING_NUMBER"]??"",
          map["FLOOR"]??"",
          map["ROOM_NUMBER"]??"",
          map["REGION"]??"",
          map["REGION_ID"]??"",
          map["ROUTE_NUMBER"]??"",
          map["DSR_BOTTLES"]??0,
          map["CUSTOMER_PRICE"]??0,
          map["CUSTOMER_ID"]??'',
          map["CUSTOMER_NAME"]??'',
          map["CUSTOMER_PHONE"]??'',
          addedDate,
        map["WHATSAPP_NUMBER"]??"",
        map["DELIVERY_DAY"]??"",
        map["EMAIL_ID"]??"",
        map["LOCATION"]??"",
        map["STREET_NAME"]??"",
        map["MAIN_ROAD"]??"",
        map["ADDED_BY_NAME"]??"",
        "", map["LATITUDE"]??"",
        map["LONGITUDE"]??"",));

    }
    notifyListeners();

  }

}
  List<MissingAndExcessModel>missingProductsList=[];
int totalMissingRequestsCount=0;
int totalCompanyAdjustedCount=0;
  Future<void> fetchMissingProducts(DateTime startDate, DateTime endDate, String regionId,String routeNumber) async {
     totalMissingRequestsCount=0;
     totalCompanyAdjustedCount=0;
    try {
      missingProductsList.clear();
      var querySnapshot;
      final results = await Future.wait([
        db.collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: "Shortage")
            .count().get(),
        db.collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ORDER_STATUS", isEqualTo: "APPROVED")
            .count().get(),
      ]);
      totalMissingRequestsCount = results[0].count ?? 0;
      totalCompanyAdjustedCount = results[1].count ?? 0;
      notifyListeners();
      if(routeNumber=="All"){
        querySnapshot = await db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("TYPE", isEqualTo: "Shortage")
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }else{
        querySnapshot = await db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("TYPE", isEqualTo: 'Shortage')
            .where("ROUTE_NUMBER",arrayContains:routeNumber)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }
      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_BY_DATE'] is Timestamp) {
          addedDate = (data['ADDED_BY_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        missingProductsList.add(
          MissingAndExcessModel(
            doc.id,
            routeNumber,
            data["ORDER_STATUS"] ?? "",
            data["TYPE"] ?? "",
            productList,
            addedDate,
          ),
        );
      }
      notifyListeners();
    } catch (e, stacktrace) {
      debugPrint('🔥 Error in fetchMissingAndExcess: $e');
    }
  }

  String missingToDate="";
  setMissingTodDate(DateTime date){
    missingToDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  clearMissingControllers(){
    missingToDate=DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDate=DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDateTime=null;
    selectedRoute="All";
    notifyListeners();
  }
  String missingFromDate="";
  DateTime? missingFromDateTime=DateTime.now();
  setMissingFromDate(DateTime date){
    missingToDate="";
    missingFromDateTime=date;
    missingFromDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  List<MissingAndExcessModel>excessProductsList=[];
  Future<void> fetchExcessProducts(DateTime startDate, DateTime endDate, String regionId,String routeNumber) async {
    try {
      excessProductsList.clear();
      var querySnapshot;
      if(routeNumber=="All"){
        querySnapshot = await db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("TYPE", isEqualTo: "Excess")
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }else{
        print("dnjsnncuhnuhcnuh");
        querySnapshot = await db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("TYPE", isEqualTo: 'Excess')
            .where("ROUTE_NUMBER",arrayContains:routeNumber)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_BY_DATE'] is Timestamp) {
          addedDate = (data['ADDED_BY_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        excessProductsList.add(
          MissingAndExcessModel(
            doc.id,
            routeNumber,
            data["ORDER_STATUS"] ?? "",
            data["TYPE"] ?? "",
            productList,
            addedDate,
          ),
        );
      }
      notifyListeners();
    }catch(e){}
  }
String excessToDate="";
  setExcessTodDate(DateTime date){
    excessToDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  clearExcessControllers(){
    excessToDate=DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDate=DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDateTime=null;
    selectedRoute="All";
    notifyListeners();
  }
  String excessFromDate="";
  DateTime? excessFromDateTime=DateTime.now();
  setExcessFromDate(DateTime date){
    excessToDate="";
    excessFromDateTime=date;
    excessFromDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
///  product wise sales report

  String salesReportFromDate="";
  DateTime? salesReportFromDateTime=DateTime.now();
  String salesReportToDate="";
  setSalesReportFromDate(DateTime date){
    salesReportToDate="";
    salesReportFromDateTime=date;
    salesReportFromDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setSalesReportToDate(DateTime date){
    salesReportToDate=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  num fiveGallonBottleCountForSm = 0;
  List<ProductDetail> productReportPetBottlesForSm = [];
  List<ProductDetail> productReportAccessoriesForSm = [];
  bool productReportIsLoadingForSm = false;
  Future<void> fetchProductSalesReportForSm({
    required String regionId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      productReportIsLoadingForSm = true;
      productReportPetBottlesForSm.clear();
      productReportAccessoriesForSm.clear();
      fiveGallonBottleCountForSm = 0;
      notifyListeners();
      // Fetch product categories
      final productCategories = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", whereIn: ['Pet Bottles', 'Accessories'])
          .get();

      final petBottlesMap = <String, ProductDetail>{};
      final accessoriesMap = <String, ProductDetail>{};
      final productsByCategory = {
        'Pet Bottles': <Map<String, dynamic>>[],
        'Accessories': <Map<String, dynamic>>[],
      };

      for (var doc in productCategories.docs) {
        final category = doc['PRODUCT_CATEGORY_NAME'];
        final id = doc['PRODUCT_ID'];
        final name = doc['PRODUCT_NAME'];
        final image = doc['PRODUCT_IMAGE'] ?? '';

        final detail = ProductDetail(
          productId: id,
          productName: name,
          imageUrl: image,
          count: 0,
          productTotal: 0,
        );

        if (category == 'Pet Bottles') {
          petBottlesMap[id] = detail;
        } else if (category == 'Accessories') {
          accessoriesMap[id] = detail;
        }

        productsByCategory[category]?.add({
          'productId': id,
          'productName': name,
          'imageUrl': image,
        });
      }
      final billSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      if (billSnapshot.docs.isNotEmpty) {
        for (var bill in billSnapshot.docs) {
          final billData = bill.data();

          // 5 Gallon Bottles
          final bottleData = billData["FIVE_GALLON_BOTTLE"];
          if (bottleData is Map<String, dynamic>) {
            fiveGallonBottleCountForSm += (bottleData["TOTAL_COUNT"] ?? 0) is int
                ? bottleData["TOTAL_COUNT"]
                : (bottleData["TOTAL_COUNT"] ?? 0).toInt();
          }

          final productData = billData["PRODUCTS"];
          if (productData is Map<String, dynamic>) {
            for (var category in ['Pet Bottles', 'Accessories']) {
              for (var product in productsByCategory[category]!) {
                final name = product['productName'];
                final id = product['productId'];
                final image = product['imageUrl'];

                if (productData.containsKey(name)) {
                  final info = productData[name];
                  final quantity = (info['QUANTITY'] ?? 0).toInt();
                  final plan = info['PLAN'] ?? '';
                  final price = (info['PRICE'] ?? 0).toDouble();

                  if (quantity > 0) {
                    final mapToUpdate = category == 'Pet Bottles'
                        ? petBottlesMap
                        : accessoriesMap;

                    final existing = mapToUpdate[id]!;

                    final isSale = plan == 'Sale' || (category == 'Pet Bottles' && plan == 'Facility');
                    final additionalTotal = isSale ? quantity * price : 0.0;

                    mapToUpdate[id] = existing.copyWith(
                      productId:id,
                      productName:name,
                      imageUrl: image,
                      count: (existing.count + quantity).toInt(),
                      productTotal: existing.productTotal + additionalTotal,
                    );
                  }
                }
              }
            }
          }
        }
      }
      productReportPetBottlesForSm.addAll(petBottlesMap.values);
      productReportAccessoriesForSm.addAll(accessoriesMap.values);
      productReportIsLoadingForSm = false;
      notifyListeners();
    } catch (e) {
      productReportIsLoadingForSm = false;
      notifyListeners();
      debugPrint("Error in fetchProductSalesReportForSm: $e");
    }
  }
  double totalProductSaleAmount=0;

   productWiseSalesTotalAmount(String regionId, DateTime startDate, DateTime endDate) async {
     totalProductSaleAmount = 0.0;

    final billSnapshot = await db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    if (billSnapshot.docs.isEmpty) return totalProductSaleAmount;
    totalProductSaleAmount = billSnapshot.docs.fold(0.0, (total, bill) {
      final billData = bill.data();
      double billTotal = 0.0;
      final bottleData = billData["FIVE_GALLON_BOTTLE"];
      if (bottleData is Map<String, dynamic>) {
        int bottleCount = (bottleData["TOTAL_COUNT"] ?? 0) is int
            ? bottleData["TOTAL_COUNT"]
            : (bottleData["TOTAL_COUNT"] ?? 0).toInt();
        billTotal += bottleCount * 6.5;
      }
      final productData = billData["PRODUCTS"];
      if (productData is Map<String, dynamic>) {
        productData.forEach((productName, info) {
          final int quantity = (info['QUANTITY'] ?? 0).toInt();
          final String plan = info['PLAN'] ?? '';
          final double price = (info['PRICE'] ?? 0).toDouble();
          bool isPetBottle = productName.contains('Pet Bottles') || productName.contains('Pet Bottles');
          if (quantity > 0 && (plan == 'Sale' || (isPetBottle && plan == 'Facility'))) {
            billTotal += quantity * price;
          }
        });
      }
      return total + billTotal;
    });
    print("dkmsjnjcni $totalProductSaleAmount");
    notifyListeners();
  }

  Future<Map<String, String?>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route =  prefs.getString('route');
    String? region =   prefs.getString('region');
    String? regionId = prefs.getString('regionId');

    return {
      'userId': userId,
      'userName': userName,
      'phoneNumber': phoneNumber,
      'route': route,
      'region': region,
      'regionId': regionId,
    };
  }

List<RoutesForSalesManagerModel>salesManagerRoutes=[];
  String selectedRoute="";
  void selectRouteNumber(String value) {
    selectedRoute = value;
    String today = DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDate = today;
    missingToDate = today;
    excessFromDate = today;
    excessToDate = today; // Assuming you meant to set this as well
    notifyListeners();
  }

  Future<void> fetchSalesMangerRoutes(String regionId) async {
    print("regionID" +regionId);
    try {
      salesManagerRoutes.clear();
      salesManagerRoutes.add(RoutesForSalesManagerModel(
        "",
        "All",
        "", '',
      ),);
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        salesManagerRoutes.add(
          RoutesForSalesManagerModel(
            data["ROUTE_ID"] ?? "",
            data["ROUTE_NAME"] ?? "",
            data["REGION_NAME"] ?? "",
            regionId,
          ),
        );
      }
print("dnhnsubhudsbbv : ${salesManagerRoutes.length}");
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Error fetching sales manager routes: $e");
    }
  }
  void incrementMissing(ProductsForSalesManagerModel product) {
    product.quantity++;
    notifyListeners();
  }
  void decrementMissing(ProductsForSalesManagerModel product) {
    if (product.quantity>0) {
      product.quantity--;
    }
    notifyListeners();
  }
  Future<void> sendMissingApprovalRequest(String docId) async {
    try {
      int index = missingProductsList.indexWhere((e) => e.docId == docId);
      if (index == -1) {
        print("Document with ID $docId not found.");
        return;
      }

      missingProductsList[index].orderStatus = "IN_REVIEW";
      DateTime now = DateTime.now();
      final userData = await getUserData();
      final map = <String, dynamic>{
        "APPROVAL_REQUEST_DATE": now,
        "APPROVAL_REQUEST_DATE_MILLI": now.millisecondsSinceEpoch,
        "APPROVAL_REQUEST_ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
        "APPROVAL_REQUEST_ADDED_BY_NAME": userData["userName"] ?? "",
        "APPROVAL_REQUEST_ADDED_BY_ID": userData["userId"] ?? "",
        "ORDER_STATUS": "IN_REVIEW",
        "OTHER_PRODUCTS": missingProductsList[index].productsList
            .map((product) => {
          "productId": product.productId,
          "category": product.category,
          "productName": product.productName,
          "quantity": product.quantity,
          "price": product.price,
        })
            .toList(), // Convert to List<Map<String, dynamic>>
      };
      await db.collection("SHORTAGE_OR_EXCESS").doc(docId).update(map);
      notifyListeners();
    } catch (e) {
      print("Error sending approval request: $e");
    }
  }




  ///  Fetch  salesManager data.........

  StaffDetailsClass? currentStaff;


  bool isLoadingForList = false;
  String error = '';


  Future<bool> checkSalesManager(String phoneNumber) async {
    isLoadingForList = true;
    error = '';
    notifyListeners();

    try {

      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: phoneNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
          .get();

      if (staffSnapshot.docs.isEmpty) {
        error = 'No sales manager found with this mobile number';
        isLoadingForList = false;
        notifyListeners();
        return false;
      }

      DocumentSnapshot staffDoc = staffSnapshot.docs.first;
      Map<String, dynamic> staffData = staffDoc.data() as Map<String, dynamic>;
      String addedDate = '';
      if (staffData['ADDED_TIME'] != null) {
        if (staffData['ADDED_TIME'] is Timestamp) {
          addedDate = DateFormat('dd-MM-yyyy').format((staffData['ADDED_TIME'] as Timestamp).toDate());
        } else if (staffData['ADDED_TIME'] is String) {
          addedDate = staffData['ADDED_TIME'];
        }
      }

// In SalesManagerMainProvider
      final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
      // print('Fetched manager data .............: $staffData');
      currentStaff = StaffDetailsClass(
          '', // transferToRouteNumber
          '', // section
          '', // transferToRouteId
          staffData['STAFF_JOB_ROLE'] ?? '',
          staffData['STAFF_ID'] ?? '',
          staffData['STAFF_REGION'] ?? '',
          staffData['STAFF_REGION_ID'] ?? '',
          staffData['STAFF_EMPLOYEE_ID'] ?? '',
          staffData['STAFF_EMIRATES_ID'] ?? '',
          staffData['STAFF_NAME'] ?? '',
          staffData['STAFF_IMAGE'] ?? '',
          staffData['STAFF_PHONE_NUMBER'] ?? '',
          staffData['STAFF_WHATSAPP_NUMBER'] ?? '',
          '', // stafflatitude
          '', // stafflongitude
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',addedDate,
          isDeactivated: false
      );

      // await getSalesManagerRoutes();

      isLoadingForList = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = 'Login failed: $e';
      isLoadingForList = false;
      notifyListeners();
      return false;
    }
  }

  // fetch routes ....

  List<Map<String, dynamic>> routesForListing = [];
  Map<String, Map<String, int>> routeCustomerCounts = {};

  Future<void> getSalesManagerRoutes(String regionId) async {


    try {
      // String regionId = currentStaff!.staffRegionId;

      QuerySnapshot routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();


      routesForListing = routesSnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
      filteredRoutesForListing = List.from(routesForListing);


      await getCustomerCountsByRouteAndDay(regionId);

      notifyListeners();
    } catch (e) {
      error = 'Routes not get.............: $e';
      notifyListeners();
    }
  }


//  customer details fetch ......
  String convertDayToShortFormat(String fullDay) {
    switch(fullDay) {
      case 'Sunday': return 'Sun';
      case 'Monday': return 'Mon';
      case 'Tuesday': return 'Tue';
      case 'Wednesday': return 'Wed';
      case 'Thursday': return 'Thu';
      case 'Saturday': return 'Sat';
      default: return '';
    }
  }

  Future getCustomerCountsByRouteAndDay(String regionId) async {
    try {
      routeCustomerCounts = {};

      // print("Routes for listing//////////////////////////////////: ${routesForListing.length}");

      for (var route in routesForListing) {
        String routeNumber = route['ROUTE_NO'] ??
            route['ROUTE_NUMBER'] ??
            route['ROUTE_NO_NUMBER'] ?? "";

        // print("Processing route: $routeNumber");

        if (routeNumber.isNotEmpty) {
          routeCustomerCounts[routeNumber] = {
            'Sun': 0,
            'Mon': 0,
            'Tue': 0,
            'Wed': 0,
            'Thu': 0,
            'Sat': 0,
          };
        }
      }

      // String regionId = currentStaff!.staffRegionId;
      QuerySnapshot customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();


      for (var customerDoc in customersSnapshot.docs) {
        Map<String, dynamic> customerData = customerDoc.data() as Map<String, dynamic>;

        String routeNumber = customerData['ROUTE_NUMBER'] ?? '';
        String deliveryDay = customerData['DELIVERY_DAY'] ?? '';

        routeNumber = routeNumber.trim();
        deliveryDay = deliveryDay.trim();

        String shortDay = convertDayToShortFormat(deliveryDay);

        if (routeNumber.isNotEmpty &&
            shortDay.isNotEmpty) {
          if (!routeCustomerCounts.containsKey(routeNumber)) {
            routeCustomerCounts[routeNumber] = {
              'Sun': 0,
              'Mon': 0,
              'Tue': 0,
              'Wed': 0,
              'Thu': 0,
              'Sat': 0,
            };
          }

          if (routeCustomerCounts[routeNumber]!.containsKey(shortDay)) {
            routeCustomerCounts[routeNumber]![shortDay] =
                (routeCustomerCounts[routeNumber]![shortDay] ?? 0) + 1;
            // print("Updated count for $routeNumber on $shortDay: ${routeCustomerCounts[routeNumber]![shortDay]}");
          } else {
            // print("Invalid day: $shortDay");
          }
        } else {
          print("Skipping customer with empty route or invalid day");
        }
      }

      // print("Final route counts: $routeCustomerCounts");

      notifyListeners();
    } catch (e) {
      error = 'Error fetching customer counts: $e';
      print("ERROR: $error");
      notifyListeners();
    }
  }


  // search function...
  TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> filteredRoutesForListing = [];

  void searchRoutes(String searchText) {
    if (searchText.isEmpty) {
      filteredRoutesForListing = List.from(routesForListing);
    } else {
      filteredRoutesForListing = routesForListing.where((route) {
        String routeNumber = route['ROUTE_NO'] ??
            route['ROUTE_NUMBER'] ??
            route['ROUTE_NO_NUMBER'] ?? "";
        return routeNumber.toLowerCase().contains(searchText.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  // fetch executive , salesMen , Driver ......

  // executive....

  List<StaffDetailsClass> executivesForRoute = [];

  Future<void> getExecutivesForRoute(String routeNumber) async {
    print("----- getExecutivesForRoute CALLED -----");
    print("Route Number: $routeNumber");

    try {
      executivesForRoute.clear();
      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .get();

      print("Executives found: ${executivesSnapshot.docs.length}");

      executivesForRoute = executivesSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // print("Executive Data: $data");

        List<String> routes = [];
        if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'] is List) {
          routes = List<String>.from(data['STAFF_ROUTE']);
        }

        List<String> routeIds = [];
        if (data['STAFF_ROUTE_ID'] != null && data['STAFF_ROUTE_ID'] is List) {
          routeIds = List<String>.from(data['STAFF_ROUTE_ID']);
        }String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }


        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ??'',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID']?.toString() ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          routes,
          routeIds,
          data['ACTIVE_CUSTOMER'] ?? '',addedDate,
          isDeactivated: data['IS_DEACTIVATED'] == true,
        );
      }).toList();

      print("Mapped Executives: ${executivesForRoute.length}");
      filteredExecutivesForRoute=executivesForRoute;
      notifyListeners();
    } catch (e) {
      error = 'Failed to fetch executives for route $routeNumber: $e';
      print(error);
      notifyListeners();
    }
  }


  List<StaffDetailsClass> salesMenForRoute = [];

  Future<void> salesMenForRouteSelect(String routeNumber) async {
    try {
      salesMenForRoute.clear();

      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .get();
      // print("Searching for route number: $routeNumber");
      salesMenForRoute = executivesSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Extract route arrays safely
        List<String> routes = [];
        if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'] is List) {
          routes = List<String>.from(data['STAFF_ROUTE']);
        }

        List<String> routeIds = [];
        if (data['STAFF_ROUTE_ID'] != null && data['STAFF_ROUTE_ID'] is List) {
          routeIds = List<String>.from(data['STAFF_ROUTE_ID']);
        }
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }

        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          (data['TRANSFER_TO_ROUTE_NUMBER'] ?? '').toString(),
          data['SECTION'] ??'',
          (data['TRANSFER_TO_ROUTE_ID'] ?? '').toString(),
          (data['STAFF_JOB_ROLE'] ?? '').toString(),
          (data['STAFF_ID'] ?? '').toString(),
          (data['STAFF_REGION'] ?? '').toString(),
          (data['STAFF_REGION_ID'] ?? '').toString(),
          (data['STAFF_EMPLOYEE_ID'] ?? '').toString(),
          (data['STAFF_EMIRATES_ID'] ?? '').toString(),
          (data['STAFF_NAME'] ?? '').toString(),
          (data['STAFF_IMAGE'] ?? '').toString(),
          (data['STAFF_PHONE_NUMBER'] ?? '').toString(),
          (data['STAFF_WHATSAPP_NUMBER'] ?? '').toString(),
          (data['STAFF_LATITUDE'] ?? '').toString(),
          (data['STAFF_LONGITUDE'] ?? '').toString(),
          routes,
          routeIds,
          (data['ACTIVE_CUSTOMER'] ?? '').toString(),addedDate,
          isDeactivated: data['IS_DEACTIVATED'] == true,
        );
      }).toList();

      debugPrint(
          "Found ${salesMenForRoute.length} salesman for route $routeNumber");

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching salesmen: $e");
      error = 'Failed to fetch executives for route $routeNumber: $e';
      notifyListeners();
    }
  }

  // Driver......

  List<StaffDetailsClass> driverForRoute = [];

  Future<void> driverForRouteSelect(String routeNumber) async {
    print("Selected route: $routeNumber");
    try {
      driverForRoute.clear();
      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .get();

      print("Drivers found: ${executivesSnapshot.docs.length}");

      driverForRoute = executivesSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Extract route arrays........
        List<String> routes = [];
        if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'] is List) {
          routes = List<String>.from(data['STAFF_ROUTE']);
        }

        List<String> routeIds = [];
        if (data['STAFF_ROUTE_ID'] != null && data['STAFF_ROUTE_ID'] is List) {
          routeIds = List<String>.from(data['STAFF_ROUTE_ID']);
        }
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }


        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ??'',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          routes,
          routeIds,
          data['ACTIVE_CUSTOMER'] ?? '',
          addedDate,
          isDeactivated: data['IS_DEACTIVATED'] == true,
        );
      }).toList();

      notifyListeners();
    } catch (e) {
      error = 'Failed to fetch executives for route $routeNumber: $e';
      print(error);
      notifyListeners();
    }
  }



/// Progress bar functions..........

  List<int>totalProgressItems=[];
  List<int>deliveredProgressItems=[];
  List<int>pendingProgressItems=[];
  List<int>cancelledProgressItems=[];
  int totalCancelledBottles=0;
  int totalBuildings = 0;
  int totalCancelledBuildings = 0;
  int totalDeliveredBuilding = 0;
  int totalPendingBuilding = 0;
  int totalCustomersCount=0;
  int completedCustomersCount=0;
  int cancelledCustomersCount=0;
  double totalBottlesCount=0;
  double totalCompletedBottlesCount=0;
  double totalCancelledBottlesCount=0;
  int totalPhoneOrders=0;
  int completedPhoneOrders=0;
  int cancelledPhoneOrders=0;

  double smCurrentPercent = 0;
  void updatePercentage() {
    smCurrentPercent = 0;
    if (completedCustomersCount > 0) {
      smCurrentPercent = ((completedCustomersCount+cancelledCustomersCount) / totalCustomersCount)*100;
    } else {
      smCurrentPercent = 0;
    }
    notifyListeners();
  }

  fetchTodayOverView(String route,DateTime startDate, DateTime endDate) async {
    totalCancelledBottles=0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    String today = DateFormat('EEEE').format(DateTime.now());
    final results = await Future.wait([
      db.collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("DELIVERY_DAY", isEqualTo: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .get(),
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("STATUS", isEqualTo: "COMPLETED")
          .get(),
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("STATUS", isEqualTo: "CANCELLED")
          .get(),

    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];

    final Set<String> uniqueBuildings = {};


    for (final doc in customersQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        // Only count each building ID once
        if (!uniqueBuildings.contains(bid)) {
          uniqueBuildings.add(bid);
          totalBuildings++;
        }
      }
    }

// Track unique completed building IDs
    final Set<String> uniqueCompletedBuildings = {};


    for (final doc in completedBillsQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCompletedBuildings.contains(bid)) {
          uniqueCompletedBuildings.add(bid);
          totalDeliveredBuilding++;
        }
      }
    }
    final Set<String> uniqueCancelledBuildings = {};


    for (final doc in cancelledBillsQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCancelledBuildings.contains(bid)) {
          uniqueCancelledBuildings.add(bid);
          totalCancelledBuildings++;
        }
      }
    }
    totalDeliveredBuilding=totalDeliveredBuilding+totalCancelledBuildings;
    totalPendingBuilding=totalBuildings-totalDeliveredBuilding;
    totalProgressItems=[
      totalCustomersCount,
      totalBottlesCount.toInt(),
      totalPhoneOrders,
      totalPetBottles
    ];
    cancelledProgressItems=[
      cancelledCustomersCount,
      totalCancelledBottlesCount.toInt(),
      cancelledPhoneOrders,
      0
    ];
    deliveredProgressItems=[
      completedCustomersCount,
      totalCompletedBottlesCount.toInt(),
      completedPhoneOrders,0
    ];
    pendingProgressItems=[
      totalCustomersCount-(completedCustomersCount+cancelledCustomersCount),
      (totalBottlesCount-(totalCompletedBottlesCount+totalCancelledBottlesCount)).toInt(),
      totalPhoneOrders-(completedPhoneOrders+cancelledPhoneOrders),0

    ];
    notifyListeners();
  }

  int totalPetBottles = 0;
  fetchPetBottlesOverview(String route) async {
    totalPetBottles = 0;
    final String today = DateFormat('EEEE').format(DateTime.now());
    final querySnap = await db
        .collection('CUSTOMERS')
        .where('ROUTE_NUMBER', isEqualTo: route)
        .where('DELIVERY_DAY', isEqualTo: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();
    if (querySnap.docs.isEmpty) return 0;
    for (final doc in querySnap.docs) {
      final productsRaw = doc.data()['PRODUCTS'];
      if (productsRaw is! Map) continue;               // skip if malformed
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottles += products.values
          .where((p) =>
      (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
          (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
  }
  Future<void> fetchTodayDeliveriesCount(String rote, DateTime startDate, DateTime endDate) async {
    totalCustomersCount=0;
    completedCustomersCount=0;
    cancelledCustomersCount=0;
    totalBottlesCount=0;
    totalCompletedBottlesCount=0;
    totalCancelledBottlesCount=0;
    totalPhoneOrders=0;
    completedPhoneOrders=0;
    cancelledPhoneOrders=0;

    String today = DateFormat('EEEE').format(DateTime.now());
    final results = await Future.wait([
      db.collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("DELIVERY_DAY", isEqualTo: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .count()
          .get(),
      db.collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("DELIVERY_DAY", isEqualTo: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .aggregate(sum('DSR_BOTTLES'))
          .get(),

      // Query 3: Get customers for today
      db.collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .where("DELIVERY_DAY", isEqualTo: today)
          .get(),

      // Query 4: Get bills for date range
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),

      // Query 5: Get completed bottles count
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .aggregate(sum('DSR_BOTTLES'))
          .get(),

      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),

      // Query 7: Get cancelled bottles count
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .aggregate(sum('DSR_BOTTLES'))
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .count()
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
          .count()
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
          .count()
          .get(),

    ]);

    // Extract results with proper casting
    final customersCount = results[0] as AggregateQuerySnapshot;
    final totalBottleQuery = results[1] as AggregateQuerySnapshot;
    final querySnapshot = results[2] as QuerySnapshot;
    final billQuerySnapshot = results[3] as QuerySnapshot;
    final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
    final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
    final cancelBillCancelledBottleQuery = results[6] as AggregateQuerySnapshot;
    final totalPhoneOrderCount = results[7] as AggregateQuerySnapshot;
    final completedPhoneOrderCount = results[8] as AggregateQuerySnapshot;
    final cancelledPhoneOrderCount = results[9] as AggregateQuerySnapshot;
    totalPhoneOrders=totalPhoneOrderCount.count??0;
    completedPhoneOrders=completedPhoneOrderCount.count??0;
    cancelledPhoneOrders=cancelledPhoneOrderCount.count??0;
    // Process results
    totalCustomersCount = customersCount.count ?? 0;
    totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();

    List<String> billCustomerIds = billQuerySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return (data["CUSTOMER_ID"] ?? "").toString();
    }).where((id) => id.isNotEmpty).toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();
    /// cancelled
    List<Map<String, dynamic>> cancelRawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();
    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return (data["CUSTOMER_ID"] ?? "").toString();
    }).where((id) => id.isNotEmpty).toList();
    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();
    completedCustomersCount = filteredCustomers.length;
    totalCompletedBottlesCount = billCompletedBottleQuery.getSum('DSR_BOTTLES') ?? 0;
    cancelledCustomersCount = cancelFilteredCustomers.length;
    totalCancelledBottlesCount = cancelBillCancelledBottleQuery.getSum('DSR_BOTTLES') ?? 0;
    updatePercentage();
    fetchTodayOverView(rote,startDate,endDate);
    fetchPetBottlesOverview(rote);
    notifyListeners();
  }


///////////////




 /// Building Settings......

  List<CustomerModel> buildingSettingsList = [];

  Future<void> getBuildingSettings(String routeNumber) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String region = prefs.getString('region') ?? '';
      String regionId = prefs.getString('regionId') ?? '';

      if (regionId.isEmpty) {
        print('Region ID is empty');
        notifyListeners();
        return;
      }

      QuerySnapshot buildingsSnapshot = await db
          .collection('CUSTOMERS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();


      buildingSettingsList = buildingsSnapshot.docs
          .map((doc) => CustomerModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

   notifyListeners();
    } catch (e) {
      print('Error fetching buildings: $e');
    }
  }

  // update building section...

  Future<void> updateBuildingSection(String buildingId, String buildingRoute, String newSection) async {
    try {

      final buildingData = db
          .collection('BUILDINGS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .where('ROUTE', isEqualTo: buildingRoute);
      final querySnapshot = await buildingData.get();

      if (querySnapshot.docs.isNotEmpty) {
        await  db
            .collection('BUILDINGS')
            .doc(querySnapshot.docs[0].id)
            .set({
          'SECTION': 'Section $newSection',
          'UPDATED_BY_TYPE': currentStaff?.staffJobRole,
          'UPDATED_BY': currentStaff?.staffId,
          'UPDATED_TIME': DateTime.now(),
        }, SetOptions(merge: true));


        final index = buildingSettingsList.indexWhere(
                (building) => building.buildingId == buildingId
        );

        // if (index != -1) {
        //   buildingSettingsList[index].section = 'Section $newSection';
        //   notifyListeners();
        // }

        print('Building section updated successfully to Section $newSection');
      } else {
        print('No matching building found with ID: $buildingId and Route: $buildingRoute');
      }
    } catch (e) {
      print('Error updating building section: $e');
      throw e;
    }
  }



  // fetch salesMen...
  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';

  Future<void> getSalesmen() async {
    try {
      String regionId = currentStaff!.staffRegionId;
      List<String> routeIds = currentStaff!.staffRouteId;
      String routeId = routeIds.isNotEmpty ? routeIds[0] : '';

      // print("Querying with regionId: $regionId, routeId: $routeId");

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          // .where('STAFF_ROUTE_ID', arrayContains: routeId)
          .where('ACTIVE_CUSTOMER', isEqualTo: 'YES')
          .where('SECTION', whereIn: ['Section A', 'Section B'])
          .get();

      // print("Query returned ${querySnapshot.docs.length} documents");

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        // print("Document data: ${data['STAFF_NAME']} - ${data['SECTION']}");

        String section = data['SECTION'] ?? '';
        String name = data['STAFF_NAME'] ?? '';

        if (section == 'Section A' && sectionASalesmanName.isEmpty) {
          sectionASalesmanName = name;
          // print("Set Section A: $name");
        } else if (section == 'Section B' && sectionBSalesmanName.isEmpty) {
          sectionBSalesmanName = name;
          // print("Set Section B: $name");
        }

        if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
          break;
        }
      }

      print("FINAL Section A: '$sectionASalesmanName'");
      print("FINAL Section B: '$sectionBSalesmanName'");
      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
      print('Stack trace: ${StackTrace.current}');
    }
  }




  /// fetch buildings and floors .......


  Map<String, bool> _expandedBuildings = {};
  Map<String, Map<String, bool>> _expandedFloors = {};

  bool isBuildingExpanded(String buildingName) {
    return _expandedBuildings[buildingName] ?? false;
  }


  void toggleBuilding(String buildingName) {
    _expandedBuildings[buildingName] = !(_expandedBuildings[buildingName] ?? false);
    notifyListeners();
  }


  bool isFloorExpanded(String buildingName, String floorName) {
    if (!_expandedFloors.containsKey(buildingName)) {
      _expandedFloors[buildingName] = {};
    }
    return _expandedFloors[buildingName]![floorName] ?? false;
  }

  void toggleFloor(String buildingName, String floorName) {
    if (!_expandedFloors.containsKey(buildingName)) {
      _expandedFloors[buildingName] = {};
    }
    _expandedFloors[buildingName]![floorName] = !(_expandedFloors[buildingName]![floorName] ?? false);
    notifyListeners();
  }


  List<CustomerModel> buildingNames = [];
  Map<String, List<CustomerModel>> floorsByBuilding = {};

  Future<void> getBuildingsAndFloorsByRoute(String routeNumber) async {
    try {

      buildingNames.clear();
      floorsByBuilding.clear();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';
      String region = prefs.getString('region') ?? '';

      if (regionId.isEmpty) {
        print('Region ID is empty');
        notifyListeners();
        return;
      }

      QuerySnapshot customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      Map<String, CustomerModel> uniqueBuildingsMap = {};

      for (var doc in customersSnapshot.docs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          CustomerModel customer = CustomerModel.fromJson(data);


          String buildingId = customer.buildingId ?? '';

          if (!uniqueBuildingsMap.containsKey(buildingId)) {
            uniqueBuildingsMap[buildingId] = customer;

            if (!floorsByBuilding.containsKey(buildingId)) {
              floorsByBuilding[buildingId] = [];
            }
          }


          floorsByBuilding[buildingId]!.add(customer);
        } catch (e) {

        }
      }


      buildingNames = uniqueBuildingsMap.values.toList();

      // for prograss bar count
      // buildingsCount = buildingNames.length;

      notifyListeners();
    } catch (e) {
      print('errorr Building .......... : $e');
      notifyListeners();
    }
  }

  List<FloorModel> getFloorsList(String buildingId) {

    List<CustomerModel> customers = floorsByBuilding[buildingId] ?? [];

    Map<String, List<CustomerModel>> customersGroupedByFloor = {};

    for (var customer in customers) {
      String floorNumber = customer.floor;

      if (!customersGroupedByFloor.containsKey(floorNumber)) {
        customersGroupedByFloor[floorNumber] = [];
      }
      customersGroupedByFloor[floorNumber]!.add(customer);
    }


    List<FloorModel> floorsList = [];

    customersGroupedByFloor.forEach((floorNumber, floorCustomers) {
      int dsrBottles = 0;


      if (floorCustomers.isNotEmpty) {
        dsrBottles = floorCustomers.fold(0,
                (sum, customer) => sum + (customer.dsrBottles ?? 0));
      }

      floorsList.add(FloorModel(
        name: floorNumber,
        customers: floorCustomers,
        dsrBottles: dsrBottles,
      ));
    });

    return floorsList;
  }

  // dsr Total function ...
  int getTotalDSRBottlesForBuilding(String buildingId) {
    List<CustomerModel> customers = floorsByBuilding[buildingId] ?? [];
    int totalBottles = 0;

    for (var customer in customers) {
      totalBottles += customer.dsrBottles ?? 0;
    }

    return totalBottles;
  }



  Future<int> getPhoneOrdersCount(String addedId) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('PHONE_ORDERS')
        .where('ORDER_BY_ID', isEqualTo: addedId)
        .get();

    return querySnapshot.docs.length;
  }
  List<String> allRoutesSalesExecutiveChange = ["Select Route"];
  List<String> routeNumberChange = [];




  final Map<int, String> _buildingSections = {};

  // Get section for a building, default is empty (center/black)
  String getSection(int buildingNumber) {
    return _buildingSections[buildingNumber] ?? "";
  }

  // Set section for a building
  void setSection(int buildingNumber, String section) {
    _buildingSections[buildingNumber] = section;
    notifyListeners();
  }
  String _changeroutes = "Select Route";
  String get changeroutes => _changeroutes;

  void setChangeRoutes(String newRoute) {
    _changeroutes = newRoute;
    notifyListeners();
  }
  Map<String, String> routeIdMap = {};
  Future<void> getRouteNumbersForChange(String addedRegion) async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where('REGION_NAME', isEqualTo: addedRegion)
          .get();

      final fetchedRoutes = <String>[];
      routeIdMap.clear(); // Clear previous map

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNo = data['ROUTE_NO']?.toString() ?? '';
        if (routeNo.isNotEmpty) {
          fetchedRoutes.add(routeNo);
          routeIdMap[routeNo] = doc.id;
        }
      }

      allRoutesSalesExecutiveChange = ["Select Route", ...fetchedRoutes];
      routeNumberChange = List.from(allRoutesSalesExecutiveChange);

      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    }
  }

  Future<void> updateStaffRoute({
    required String staffId,
  }) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Get the selected route and route ID (make sure you have a route ID map)
    final selectedRoute = changeroutes;
    final selectedRouteId = routeIdMap[selectedRoute] ?? '';

    await firestore.collection('STAFF_DETAILS').doc(staffId).update({
      'STAFF_ROUTE': [selectedRoute],
      'STAFF_ROUTE_ID': [selectedRouteId],
    });
}
List<StaffDetailsClass> filteredExecutivesForRoute = [];
  DateTime? selectedDates;
  // Other existing properties (buildingsCount, progressBars, etc.)

  void setSelectedDate(DateTime date) {
    selectedDates = DateTime(date.year, date.month, date.day); // Normalize to date only
    // filterExecutivesByDate();
    notifyListeners();
  }
  final DateFormat dateFormatter = DateFormat('yyyy-MM-dd'); //
  void filterExecutivesByDate() {
    print('Total executives in executivesForRoute: ${executivesForRoute.length}');
    executivesForRoute.forEach((exec) {
      print('Executive: ${exec.staffName}, addedDate: ${exec.addedDate}');
    });

    if (selectedDates == null) {
      filteredExecutivesForRoute = executivesForRoute;
    } else {
      filteredExecutivesForRoute = executivesForRoute.where((executive) {
        try {
          if (executive.addedDate == null || executive.addedDate.isEmpty) {
            print('Empty or null addedDate for executive ${executive.staffName}');
            return false;
          }
          final executiveDate = dateFormatter.parse(executive.addedDate);
          final normalizedExecutiveDate = DateTime(
            executiveDate.year,
            executiveDate.month,
            executiveDate.day,
          );
          // Create normalizedSelectedDate with null-checked selectedDates
          final normalizedSelectedDate = DateTime(
            selectedDates!.year, // Use ! since we know selectedDates is non-null here
            selectedDates!.month,
            selectedDates!.day,
          );
          bool isMatch = normalizedExecutiveDate == normalizedSelectedDate;
          if (isMatch) {
            print('Match found for ${executive.staffName} on ${dateFormatter.format(normalizedExecutiveDate)}');
          }
          return isMatch;
        } catch (e) {
          print('Error parsing date for executive ${executive.staffName}: $e, addedDate: ${executive.addedDate}');
          return false;
        }
      }).toList();
      print('Filtered executives count: ${filteredExecutivesForRoute.length} for date ${dateFormatter.format(selectedDates!)}');
    }
    notifyListeners();
  }
  List<FOCCombinedModel> combinedList = [];
  String countFOC = "";

  int getFOCCount() {
    return originalList.length; // This directly returns the count of enquiries
  }

  Future<void> fetchFOCData(String addedRegion) async {
    try {
      combinedList.clear();

      QuerySnapshot focSnapshot = await db
          .collection('FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .get();

      if (focSnapshot.docs.isNotEmpty) {
        for (var focDoc in focSnapshot.docs) {
          final focData = focDoc.data() as Map<String, dynamic>;
          final customerId = focData['CUSTOMER_ID'] as String?;

          Map<String, dynamic>? enquiryData;

          if (customerId != null) {
            final enquirySnapshot = await db
                .collection('ENQUIRIES')
                .where('CUSTOMER_ID', isEqualTo: customerId)
                .where('REGION', isEqualTo: addedRegion)
                .get();

            if (enquirySnapshot.docs.isNotEmpty) {
              enquiryData = enquirySnapshot.docs.first.data() as Map<String, dynamic>;
            }
          }

          final combined = FOCCombinedModel.fromData(
            focData: focData,
            enquiryData: enquiryData,
          );

          combinedList.add(combined);
        }
      } else {
        print("No FOC requests found for region: $addedRegion");
      }

      originalList = List.from(combinedList); // 🔥 Important
      notifyListeners();
      countFOC = getFOCCount().toString();

      // Print the count
      print("Total FOC: $countFOC");
    } catch (e) {
      print("Error fetching data: $e");
    }
  }

  String? _selectedRoute;

  List<FOCCombinedModel> _filteredList = [];

  List<FOCCombinedModel> get originalList =>
      _selectedRoute == null ? combinedList : _filteredList;

  set originalList(List<FOCCombinedModel> value) {
    combinedList = value;
    _filteredList = value;

    notifyListeners();
  }

  void setSelectedRoutes(String? routeName) {
    _selectedRoute = routeName;
    if (routeName == null) {
      _filteredList = combinedList;
    } else {
      _filteredList = combinedList
          .where((item) => item.routeNumber == routeName)
          .toList();
    }
    notifyListeners();
  }
  List<FOCCombinedModel> filteredData = [];
  DateTime? fromDate;
  DateTime? toDate;

  void filterData() {
    print("🚨 filterData() called");

    // Ensure proper handling of null fromDate/toDate
    List<FOCCombinedModel> tempFilteredData = combinedList.where((item) {
      if (item.requestDate == null) {
        print("❌ Request date is null for item: $item");
        return false;
      }

      // Log the requestDate before parsing
      print("Item requestDate: ${item.requestDate}");

      DateTime? itemRequestDate;
      try {
        // Try parsing the request date to DateTime
        itemRequestDate = DateFormat('dd/MM/yyyy').parse(item.requestDate!);
        print("Successfully parsed item requestDate: $itemRequestDate");
      } catch (e) {
        print("❌ Failed to parse date: ${item.requestDate}");
        return false;
      }

      // Create a DateTime object that only considers year, month, and day (ignores time part)
      DateTime itemDate = DateTime(itemRequestDate.year, itemRequestDate.month, itemRequestDate.day);

      // Print out item date
      print('Item Date: $itemDate');

      // Print out fromDate and toDate before comparison
      print('From Date: $fromDate');
      print('To Date: $toDate');

      // Compare with fromDate if it's not null
      if (fromDate != null) {
        DateTime from = DateTime(fromDate!.year, fromDate!.month, fromDate!.day); // Ignore time
        if (itemDate.isBefore(from)) {
          print("❌ Item date $itemDate is before fromDate $from");
          return false; // Only allow items that are on or after the fromDate
        }
      }

      // Compare with toDate if it's not null
      if (toDate != null) {
        DateTime to = DateTime(toDate!.year, toDate!.month, toDate!.day); // Ignore time
        if (itemDate.isAfter(to)) {
          print("❌ Item date $itemDate is after toDate $to");
          return false; // Only allow items that are on or before the toDate
        }
        // If item date is exactly the toDate, include it
        if (itemDate.isAtSameMomentAs(to)) {
          print("✅ Item date $itemDate is equal to toDate $to");
          return true; // Item date matches the toDate
        }
      }

      return true;
    }).toList();

    filteredData = tempFilteredData;

    // // Update originalList to reflect filtered data
    _filteredList = filteredData; // Update originalList to trigger UI update

    // Notify listeners that data has been filtered
    notifyListeners();

    // Print out the filtered list length
    print("✅ Filtered items count: ${filteredData.length}");
  }

  List<EnquiryModel> filteredEnquirySM = [];
  List<EnquiryModel> enquirySM = [];
  String countString = "";

  int getEnquiryCount() {
    return filteredEnquirySM.length; // This directly returns the count of enquiries
  }
  bool isEnquiryLoading=false;
  Future<void> fetchEnquiries(String regionId) async {
    isEnquiryLoading = true;
    notifyListeners();
    filteredEnquirySM.clear();
    enquirySM.clear();


    QuerySnapshot querySnapshot = await db
        .collection("ENQUIRIES")
        .where("REGION", isEqualTo: regionId)
        .get();

    for (var doc in querySnapshot.docs) {
      var map = doc.data() as Map<String, dynamic>;

      enquirySM.add(EnquiryModel(
        doc.id,
        map["CUSTOMER_CATEGORY"] ?? "",
        map["BUILDING_NAME"] ?? "",
        map["BUILDING_ID"] ?? "",
        map["CUSTOMER_NAME"] ?? "",
        map["CUSTOMER_PHONE"] ?? "",
        map["CUSTOMER_ID"] ?? "",
        map["ROUTE_NUMBER"] ?? "",
        map["BUILDING_NUMBER"] ?? "",
        map["DND_STATUS"] ?? "",
        map["RECENTLY_ADDED"] ?? "",
        map["VACATION_STATUS"] ?? "",
        map["ENQUIRY_STATUS"] ?? "",
        map["FOLLOWUP_STATUS"] ?? "",
        map["ROOM_NUMBER"] ?? "",
        map["FLOOR"] ?? "",
        map["DSR_BOTTLES"] ?? 0,
        map["REQUIRED_BOTTLES"] ?? 0,
        map["CUSTOMER_PRICE"] ?? 0,
        (map["ENQUIRY_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
        (map["FOLLOW_UP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
        map["WHATSAPP_NUMBER"] ?? "",
        map["DELIVERY_DAY"] ?? "",
        map["EMAIL_ID"] ?? "",
        map["LOCATION"] ?? "",
        map["STREET_NAME"] ?? "",
        map["MAIN_ROAD"] ?? "",
        map["ADDED_BY_NAME"] ?? "",
        "", // Reserved field
        map["LATITUDE"]??0,
        map["LONGITUDE"]??0,
      ));
    }

    filteredEnquirySM = List.from(enquirySM);
    isEnquiryLoading=false;
    notifyListeners();

    // Update countString directly after fetching enquiries
    countString = getEnquiryCount().toString();

    // Print the count
    print("Total enquiries: $countString");
  }



  List<SalesManPhoneOrderModel>saleExecutiveDriverPhoneOrdersList=[];
  List<SalesManPhoneOrderModel>filterSaleExecutiveDriverPhoneOrdersList=[];
  fetchPhoneOrdersForSaleExecutiveforDriver(String routeNumber,String orderStatus) async {
    saleExecutiveDriverPhoneOrdersList.clear();
    filterSaleExecutiveDriverPhoneOrdersList.clear();
    DateTime now =DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month,now.day);
    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final querySnapshot;
    switch(orderStatus){
      case "PENDING":
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate).orderBy("ADDED_DATE",descending: true).get();
        break;
      case "COMPLETED":
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate).orderBy("COMPLETED_BY_DATE",descending: true).get();
        break;
      default:
        querySnapshot= await db.collection("PHONE_ORDERS").where("ROUTE_NUMBER",isEqualTo:routeNumber)
            .where("PHONE_ORDER_STATUS",isEqualTo:orderStatus)
            .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate).orderBy("CANCELLED_DATE",descending: true).get();
        break;
    }

    if(querySnapshot.docs.isNotEmpty){
      saleExecutiveDriverPhoneOrdersList.clear();
      filterSaleExecutiveDriverPhoneOrdersList.clear();
      for(var element in querySnapshot.docs){
        Map<dynamic,dynamic>map=element.data();
        DateTime orderDate = DateTime.now();
        if (map['ORDER_BY_DATE'] != null) {
          Timestamp timestamp = map['ORDER_BY_DATE'];
          orderDate = timestamp.toDate();
        }
        DateTime dateTime = DateTime.now();
        String dateTimeString = "";
        switch (orderStatus) {
          case "PENDING":
            dateTimeString = "ADDED_DATE";
            break;
          case "COMPLETED":
            dateTimeString = "COMPLETED_BY_DATE";
            break;
          default:
            dateTimeString = "CANCELLED_DATE";
            break;
        }
        if (map.containsKey(dateTimeString) && map[dateTimeString] is Timestamp) {
          dateTime = (map[dateTimeString] as Timestamp).toDate();
        }

        saleExecutiveDriverPhoneOrdersList.add(SalesManPhoneOrderModel(
          map["PHONE_ORDER_ID"]??"",
          map["CUSTOMER_ID"]??"",
          map["CUSTOMER_NAME"]??"",
          map["CUSTOMER_CATEGORY"]??"",
          map["CUSTOMER_PHONE"]??"",
          map["PHONE_ORDER_STATUS"]??"",
          map["REGION"]??"",
          map["REGION_ID"]??"",
          map["BUILDING_NAME"]??"",
          map["BUILDING_NUMBER"]??"",
          map["BUILDING_ID"]??"",
          map["ROOM_NUMBER"]??"",
          map["ROUTE_NUMBER"]??"",
          map["FLOOR"]??"",
          map["DELIVERY_TIME"]??"",
          map["CUSTOMER_STATUS"]??"",
          map["DND_STATUS"]??"",
          orderDate,
          map['FIVE_GALLON_BOTTLE']??0,
          map["CUSTOMER_PRICE"]??0,
          map["REASON"]??'',
          map["CANCELLATION_TYPE"]??'',dateTime,
          map["WHATSAPP_NUMBER"]??"",
          map["DELIVERY_DAY"]??"",
          map["EMAIL_ID"]??"",
          map["LOCATION"]??"",
          map["STREET_NAME"]??"",
          map["MAIN_ROAD"]??"",
          map["ADDED_BY_NAME"]??"",
          "", map["LATITUDE"]??"",
          map["LONGITUDE"]??"",
        ));
      }
      filterSaleExecutiveDriverPhoneOrdersList=saleExecutiveDriverPhoneOrdersList;
      notifyListeners();
    }

  }
  List<EnquiryModel> driverEnquiryList = [];
  List<EnquiryModel> filterdriverEnquiryList = [];
  Future<void> getDriverCounts(String staffId,
      {bool filterByFollowUpDate = false}) async {
    String selectedDate = this.selectedDate;
    // Get SALE count
    QuerySnapshot salesSnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")

        .get();

    salesCount = salesSnapshot.docs.length;

    QuerySnapshot followUpSnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "FOLLOW_UP")

        .get();

    followUpCount = followUpSnapshot.docs.length;


    QuerySnapshot enruiriesSnapShot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SAVED")

        .get();

    enquiriesCount = enruiriesSnapShot.docs.length;
    notifyListeners();
  }
  Future<void> getDriverEnquiry(String staffId, String status,String region,
      {bool filterByDate = false}) async {
    if (!isDateFilterActive && !filterByDate) {
      await getDriverCounts(staffId);
    }

    driverEnquiryList.clear();

    // Create query base
    Query query = FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: status)
        .where("REGION", isEqualTo: region);

    QuerySnapshot querySnapshot = await query.get();

    if (querySnapshot.docs.isNotEmpty) {
      driverEnquiryList.clear();

      // Date filtering logic
      DateTime selectedDateTime = DateFormat('dd-MM-yyyy').parse(selectedDate);
      DateTime selectedDateStart = DateTime(
          selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
          0, 0, 0);
      DateTime selectedDateEnd = DateTime(
          selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
          23, 59, 59);

      // Today and tomorrow ranges for default filtering
      DateTime now = DateTime.now();
      DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
      DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
      DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
      DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));

      int filteredCount = 0; // To count items after filtering

      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        DateTime enquiryDate = DateTime.now();
        DateTime followUpDate = DateTime.now();

        if (map['ENQUIRY_DATE'] != null) {
          Timestamp timestamp = map['ENQUIRY_DATE'];
          enquiryDate = timestamp.toDate();
        }

        if (map['FOLLOW_UP_DATE'] != null) {
          Timestamp timestamp = map['FOLLOW_UP_DATE'];
          followUpDate = timestamp.toDate();
        }

        bool includeRecord = true;

        if (isDateFilterActive) {
          // When a date is selected from the calendar
          if (status == "FOLLOW_UP") {
            // For follow-ups, filter by follow-up date
            includeRecord = followUpDate.isAfter(selectedDateStart) &&
                followUpDate.isBefore(selectedDateEnd);
          } else {
            // For enquiries and sales, filter by enquiry date
            includeRecord = enquiryDate.isAfter(selectedDateStart) &&
                enquiryDate.isBefore(selectedDateEnd);
          }
        } else if (isDateFilterActive) {
          // Default filtering for today/tomorrow
          if (status == "FOLLOW_UP") {
            // For follow-ups, filter by follow-up date
            bool isToday = followUpDate.isAfter(todayStart) &&
                followUpDate.isBefore(todayEnd);
            bool isTomorrow = followUpDate.isAfter(tomorrowStart) &&
                followUpDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          } else {
            // For enquiries and sales, filter by enquiry date (today/tomorrow)
            bool isToday = enquiryDate.isAfter(todayStart) &&
                enquiryDate.isBefore(todayEnd);
            bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
                enquiryDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          }
        }

        if (includeRecord) {
          filteredCount++;
          driverEnquiryList.add(EnquiryModel(
            element.id,
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["DND_STATUS"] ?? "",
            map["RECENTLY_ADDED"] ?? "",
            map["VACATION_STATUS"] ?? "",
            map["ENQUIRY_STATUS"] ?? '',
            map["FOLLOWUP_STATUS"] ?? '',
            map["ROOM_NUMBER"] ?? '',
            map["FLOOR"] ?? '',
            map["REQUIRED_BOTTLES"] ?? 0,
            map["DSR_BOTTLES"] ?? 0,
            map["CUSTOMER_PRICE"] ?? 0,
            enquiryDate,
            followUpDate,  map["WHATSAPP_NUMBER"]??"",
            map["DELIVERY_DAY"]??"",
            map["EMAIL_ID"]??"",
            map["LOCATION"]??"",
            map["STREET_NAME"]??"",
            map["MAIN_ROAD"]??"",
            map["ADDED_BY_NAME"]??"",
            "", map["LATITUDE"]??"",
            map["LONGITUDE"]??"",

          ));
        }
      }

      // Update the count for the current tab
      if (status == "SAVED") {
        enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
      } else if (status == "SALE") {
        salesCount = isDateFilterActive ? filteredCount : salesCount;
        print("Sales Count ${salesCount}");
      } else if (status == "FOLLOW_UP") {
        followUpCount = isDateFilterActive ? filteredCount : followUpCount;
        print("Follow Count ${followUpCount}");
      }
      filterdriverEnquiryList=driverEnquiryList;
    } else {
      // If no records found, set the count to 0
      if (status == "SAVED") {
        enquiriesCount = 0;
      } else if (status == "SALE") {
        salesCount = 0;
      } else if (status == "FOLLOW_UP") {
        followUpCount = 0;
      }
    }

    notifyListeners();
  }



  // fetch customer inside salesmen , executive,...........

  List<CustomerModel> customerListForExecutive = [];
  List<CustomerModel> customerListForSalesMen = [];

  Future<void> fetchCustomersByStaffId(String staffId, bool isExecutive, String regionId) async {
    try {

      if (isExecutive) {
        customerListForExecutive.clear();
      } else {
        customerListForSalesMen.clear();
      }

      final customersRef = FirebaseFirestore.instance.collection("CUSTOMERS");
      QuerySnapshot querySnapshot;

      querySnapshot = await customersRef
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        CustomerModel customer = CustomerModel.fromJson(data);

        if (isExecutive) {
          customerListForExecutive.add(customer);
        } else {
          customerListForSalesMen.add(customer);
        }
      }

      // print("Loaded ${isExecutive ? customerListForExecutive.length : customerListForSalesMen.length} customers for staffId: $staffId");

      notifyListeners();
    } catch (error) {
      print("Error fetching customersssssssssssssss: $error");
    }
  }

  Future<void> loadCustomersIfNeeded(String staffId, bool isExecutive, String regionId) async {
    bool dataExists = isExecutive ?
    customerListForExecutive.isNotEmpty :
    customerListForSalesMen.isNotEmpty;

    if (!dataExists) {
      return fetchCustomersByStaffId(staffId, isExecutive, regionId);
    }
    return Future.value();
  }

  // search customer ......
  String searchQueryyy = '';
  bool isSearching = false;
  List<CustomerModel> filteredCustomerListForExecutive = [];
  List<CustomerModel> filteredCustomerListForSalesMen = [];
  void searchCustomers(String query) {
    searchQueryyy = query.toLowerCase();
    isSearching = searchQueryyy.isNotEmpty;

    if (isSearching) {
      filteredCustomerListForExecutive = customerListForExecutive
          .where((customer) =>
      customer.customerName?.toLowerCase().contains(searchQueryyy) == true ||
          customer.routeNumber?.toLowerCase().contains(searchQueryyy) == true)
          .toList();

      filteredCustomerListForSalesMen = customerListForSalesMen
          .where((customer) =>
      customer.customerName?.toLowerCase().contains(searchQueryyy) == true ||
          customer.routeNumber?.toLowerCase().contains(searchQueryyy) == true)
          .toList();
    } else {

      filteredCustomerListForExecutive = List.from(customerListForExecutive);
      filteredCustomerListForSalesMen = List.from(customerListForSalesMen);
    }

    notifyListeners();
  }


  /// Stock transfer pending and approve data ........ function ......
  ///
  ///
  int currentTabIndex = 0;

  void setTabIndex(int index) {
    currentTabIndex = index;
    searchQuery = '';
    initializeFilteredLists();
    notifyListeners();
  }

  List<StockTransferClass> loadedOnlyList = [];
  List<StockTransferClass> unloadedOnlyList = [];
  List<StockTransferClass> loadedAndUnloadedList = [];
  List<StockTransferClass> approvedLoadedList = [];
  List<StockTransferClass> approvedUnloadedList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];
  void initializeFilteredLists() {
    // Initialize pending filtered lists
    filteredLoadedOnlyList = List.from(loadedOnlyList);
    filteredUnloadedOnlyList = List.from(unloadedOnlyList);
    filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);


    filteredApprovedLoadedList = List.from(approvedLoadedList);
    filteredApprovedUnloadedList = List.from(approvedUnloadedList);
    filteredApprovedLoadedAndUnloadedList = List.from(approvedLoadedAndUnloadedList);
  }
  String getStringValueForApprove(dynamic value) {
    if (value == null) {
      return '';
    } else if (value is Timestamp) {
      // Convert Timestamp to String
      return value.toDate().toString();
    } else {
      return value.toString();
    }
  }

  List<StockTransferClass> filteredLoadedOnlyList = [];
  List<StockTransferClass> filteredUnloadedOnlyList = [];
  List<StockTransferClass> filteredLoadedAndUnloadedList = [];

  List<StockTransferClass> filteredApprovedLoadedList = [];
  List<StockTransferClass> filteredApprovedUnloadedList = [];
  List<StockTransferClass> filteredApprovedLoadedAndUnloadedList = [];

  void searchStockTransfers(String query) {
    searchQuery = query.toLowerCase().trim();
    print("Search query: '$searchQuery'");

    if (currentTabIndex == 0) {
      if (searchQuery.isEmpty) {
        filteredLoadedOnlyList = List.from(loadedOnlyList);
        filteredUnloadedOnlyList = List.from(unloadedOnlyList);
        filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);
        notifyListeners();
        return;
      }

      bool isRouteSearch = false;
      if (searchQuery.contains(RegExp(r'[0-9]'))) {
        isRouteSearch = true;
      }

    }
    }


  Future<void> getStockTransferPending(String staffId,String regionId) async {
    try {

      loadedOnlyList.clear();
      unloadedOnlyList.clear();
      loadedAndUnloadedList.clear();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, seconds: 59, minutes: 59));


      QuerySnapshot allPendingSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where("DAILY_CLOSING_STATUS", isEqualTo: "Pending")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('SALES_EXECUTIVE_ID', isEqualTo: staffId)
      // .where('APPROVED_USER_TYPE', isEqualTo: "Driver")
          .get();
      print("Total pending transfers: ${allPendingSnapshot.docs.length}");

      List<QueryDocumentSnapshot> filteredDocs = [];


      for (var doc in allPendingSnapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null) continue;

        dynamic docRouteNumber = data['ROUTE_NUMBER'];
        String transferTo = data['TRANSFER_TO'] ?? '';
        String transferType = data['TRANSFER_TYPE'] ?? '';
        String addedByType = data['ADDED_BY_TYPE'] ?? '';

        bool isMatch = false;


        if (addedByType == "Driver") {
          isMatch = true;
        }

        else
        if (docRouteNumber is String && docRouteNumber == routeNumber) {
          isMatch = true;
        }
        else if (docRouteNumber is List &&
            docRouteNumber.contains(routeNumber)) {
          isMatch = true;
        }

        if (transferTo == "Sales Executive" && isMatch) {
          filteredDocs.add(doc);
        }

        else if (transferTo == "Route" && isMatch) {
          filteredDocs.add(doc);
        }
      }

      Map<String, List<StockTransferClass>> groupedByTransferId = {};

      for (var doc in filteredDocs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null || !data.containsKey('TRANSFER_ID')) {
          continue;
        }

        String transferId = data['TRANSFER_ID'];
        String transferType = data['TRANSFER_TYPE'] ?? '';

        Map<String, dynamic> otherProductsMap = {};
        if (data['OTHER_PRODUCTS'] != null) {
          if (data['OTHER_PRODUCTS'] is List) {
            List<dynamic> productsList = List<dynamic>.from(
                data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap =
            Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
          }
        }

        dynamic routeNumberData = data['ROUTE_NUMBER'];
        String routeNumberValue;

        if (routeNumberData is List && routeNumberData.isNotEmpty) {
          routeNumberValue = routeNumberData[0].toString();
        } else if (routeNumberData is String) {
          routeNumberValue = routeNumberData;
        } else {
          routeNumberValue = '';
        }

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          routeNumber: routeNumberValue,
          regionName: data['REGION_NAME'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          transferType: transferType,
          transferId: transferId,
          id: data['ID'] ?? '',
          fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'] ?? '',
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
          addedDate: getStringValue(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? '',
          approvedDate: getStringValue(data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'] ?? '',
          approvedUserType: data['APPROVED_USER_TYPE'] ??
              data['APPROVED_USER TYPE'] ?? '',
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ??
              0,
          unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ??
              0,
          executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
        );

        // Add to grouped map
        if (!groupedByTransferId.containsKey(transferId)) {
          groupedByTransferId[transferId] = [];
        }
        groupedByTransferId[transferId]!.add(stockTransfer);
      }

      for (var transferId in groupedByTransferId.keys) {
        var transferItems = groupedByTransferId[transferId]!;

        bool hasLoaded = transferItems.any((item) =>
        item.transferType == "LOADED");
        bool hasUnloaded = transferItems.any((item) =>
        item.transferType == "UNLOADED");

        if (hasLoaded && hasUnloaded) {
          loadedAndUnloadedList.addAll(transferItems);
        } else if (hasLoaded) {
          var loadedItems = transferItems
              .where((item) => item.transferType == "LOADED")
              .toList();
          loadedOnlyList.addAll(loadedItems);
        } else if (hasUnloaded) {
          var unloadedItems = transferItems
              .where((item) => item.transferType == "UNLOADED")
              .toList();
          unloadedOnlyList.addAll(unloadedItems);
        }
      }

      filteredLoadedOnlyList = List.from(loadedOnlyList);
      filteredUnloadedOnlyList = List.from(unloadedOnlyList);
      filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);

      print("Loaded only list: ${loadedOnlyList.length}");
      print("Unloaded only list: ${unloadedOnlyList.length}");
      print("Loaded and unloaded list: ${loadedAndUnloadedList.length}");

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error getting stock transfers for pending: $e");
      print(stackTrace);
    }
  }
  String? getStringValue(dynamic value) {
    if (value == null) return '';
    if (value is Timestamp)
      return value.toDate().millisecondsSinceEpoch.toString();
    return value.toString();
  }
  void filterStockTransfersBySource(String filterType) {

    String currentSearchQuery = searchQuery;


    filteredLoadedOnlyList = List.from(loadedOnlyList);
    filteredUnloadedOnlyList = List.from(unloadedOnlyList);
    filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);


    if (filterType == 'Warehouse') {

      filteredLoadedOnlyList = filteredLoadedOnlyList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredLoadedAndUnloadedList = filteredLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();
    }
    else if (filterType == 'Route') {

      filteredLoadedOnlyList = filteredLoadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredLoadedAndUnloadedList = filteredLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();
    }

    if (currentSearchQuery.isNotEmpty) {
      searchStockTransfers(currentSearchQuery);
    }
    currentSourceFilterForPending = filterType;

    notifyListeners();
  }

  DateTime getFormattedDateTime(dynamic firestoreDate) {
    try {

      if (firestoreDate is DateTime) {
        return firestoreDate;
      }

      else if (firestoreDate is Timestamp) {
        return firestoreDate.toDate();
      }


      else if (firestoreDate is int) {
        return DateTime.fromMillisecondsSinceEpoch(firestoreDate);
      }


      else if (firestoreDate is String && firestoreDate.isNotEmpty) {

        try {

          return DateTime.parse(firestoreDate);
        } catch (_) {
          try {

            final parts = firestoreDate.split(' at ');
            if (parts.length == 2) {
              final datePart = parts[0];
              String timePart = parts[1];

              // Parse date
              final dateComponents = datePart.split(' ');
              final month = _getMonthNumber(dateComponents[0]);
              final day = int.parse(dateComponents[1].replaceAll(',', ''));
              final year = int.parse(dateComponents[2]);

              // Parse time
              final timeComponents = timePart.split(' ');
              final timePieces = timeComponents[0].split(':');
              int hour = int.parse(timePieces[0]);
              final minute = int.parse(timePieces[1]);
              final second = int.parse(timePieces[2]);

              // Adjust for AM/PM
              if (timeComponents[1] == 'PM' && hour < 12) {
                hour += 12;
              } else if (timeComponents[1] == 'AM' && hour == 12) {
                hour = 0;
              }


              return DateTime(year, month, day, hour, minute, second);
            }
          } catch (_) {

            print('Failed to parse date string: $firestoreDate');
          }
        }
      }


      return DateTime.now();
    } catch (e) {
      print('Error parsing date: $e');
      return DateTime.now();
    }
  }
  String currentSourceFilterForPending = "All";
  String getSourceEmptyMessageForPending(String sourceType) {
    if (sourceType == "Warehouse") {
      return "No warehouse items found";
    } else if (sourceType == "Route") {
      return "No route items found";
    } else {
      return "No items found";
    }
  }
  int _getMonthNumber(String monthName) {
    final months = {
      'January': 1, 'February': 2, 'March': 3, 'April': 4,
      'May': 5, 'June': 6, 'July': 7, 'August': 8,
      'September': 9, 'October': 10, 'November': 11, 'December': 12
    };
    return months[monthName] ?? 1;
  }
  String formatDateForUI(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  String formatTimeForUI(DateTime date) {
    final hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return "$displayHour:$minute $period";
  }
  Map<String, bool> _itemLoadingStatus = {};
  bool isItemLoading(String itemId) {
    return _itemLoadingStatus[itemId] ?? false;
  }

  Map<String, bool> approvingItems = {};
  bool isItemBeingApproved(String itemId) {
    return approvingItems[itemId] == true;
  }

  /// Stock transfer end .............


}