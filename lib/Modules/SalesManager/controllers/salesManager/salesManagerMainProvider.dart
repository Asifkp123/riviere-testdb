import 'package:riviere/Services/firestore_logger.dart';
// ignore_for_file: file_names, avoid_print, unused_local_variable

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as excelLib;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;
import 'package:http/http.dart' as http;
import 'package:riviere/utils/api_urls.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Models/couponModel.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/models/SalesManPhoneOrderModel.dart';
import '../../../Salesman/models/salesDetailsModel.dart';
import '../../../Store Operator/modals/class.dart';
import '../../modalClass/Focrequest.dart';
import '../../modalClass/MissingAndExcessModel.dart';
import '../../modalClass/SalesManagerPhoneOrderModel.dart';
import '../../modalClass/buildingdetailsfrorSM.dart';
import '../../modalClass/cancelledDSRModelForSalemanager.dart';
import '../../modalClass/deliveryOrdelModel.dart';
import '../../modalClass/modalClass.dart';
import '../../modalClass/staffModel.dart';
import '../../modelsScreen/percentage_Model.dart';
import '../../views/homeScreen.dart/salesManager_Alert_Screen.dart';
import '../Route_Controllers.dart';
import '../salesExecutiveScreenController.dart';

class SalesManagerMainProvider with ChangeNotifier {
  SalesManagerMainProvider() {
    getAllProductsNameForReport();
    // getCustomersDetailsSalesManager('');
    // getCustomersDetailsSalesManagerInactive('');
    // getAddCustomerCategory();
    // fetchShiftLocationRequests();
    // fetchAssignedShiftLocationRequests();
  }

  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      return parsed ?? 0;
    }
    return 0;
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  /// home controllers
  DateTime homeSelectedDate = DateTime.now(); // Define this in your State class
  DateTime homeCurrentMonth = DateTime.now();

  setCurrentDate(DateTime selectDate) {
    homeSelectedDate = selectDate;
    notifyListeners();
  }

  setCurrentMonth(DateTime selectDate) {
    homeCurrentMonth = selectDate;
    notifyListeners();
  }

  /// route deepdive controllers...........

  DateTime routeSelectedDate =
      DateTime.now(); // Define this in your State class
  DateTime routeCurrentMonth = DateTime.now();

  DateTime? routeSelectedFromDate;
  DateTime? routeSelectedToDate;

  setRouteCurrentDate(DateTime selectDate) {
    routeSelectedDate = selectDate;
    notifyListeners();
  }

  setRouteCurrentMonth(DateTime selectDate) {
    routeCurrentMonth = selectDate;
    notifyListeners();
  }

  setRouteSelectedFromDate(DateTime? date) {
    routeSelectedFromDate = date;
    notifyListeners();
  }

  setRouteSelectedToDate(DateTime? date) {
    routeSelectedToDate = date;
    notifyListeners();
  }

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
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCustomerCategory',
    );
    try {
    String categoryId = DateTime.now().millisecondsSinceEpoch.toString();
    String categoryName = buttonName[selectedIndex];

    Map<String, dynamic> categoryData = {
      "CUSTOMER_CATEGORY": categoryName,
      "CATEGORY_ID": categoryId,
      "TIMESTAMP": FieldValue.serverTimestamp(),
    };

    db.collection("CUSTOMER_CATEGORY").doc(categoryId).set(categoryData);

    session.trackWrite("CUSTOMER_CATEGORY", categoryId, 1);

    // Update current category ID
    currentCategoryId = categoryId;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  // get getAddCustomerCategory id........
  String currentCategoryId = "";
  List<CustomerCategoryClass> customerCategoryList = [];

  Future<void> getAddCustomerCategory() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAddCustomerCategory',
    );
    try {
      var data = await db
          .collection("CUSTOMER_CATEGORY")
          .where("CUSTOMER_CATEGORY",
              isEqualTo: buttonName[selectedIndexCustomerTab])
          .get();
      
      session.trackRead("CUSTOMER_CATEGORY","CUSTOMER_CATEGORY == ${buttonName[selectedIndexCustomerTab]}", data.docs.length);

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
    } finally {
      session.end();
    }
  }

  String _selectedCustomerCategory = "Enquiries";

  String get selectedCustomerCategory => _selectedCustomerCategory;

  void onCategoryCustomerSelected(String category) {
    _selectedCustomerCategory = category;
    notifyListeners();
  }

  // add Customer .............
  Future<void> addCustomersBySalesManager(
      String addedname, String addedphone, String addedRegion) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCustomersBySalesManager',
    );
    try {
    String customerId = "SM${DateTime.now().millisecondsSinceEpoch}";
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
    session.trackWrite("CUSTOMERS", customerId, 1);
    getAddCustomerCategory();
    getCustomersDetailsSalesManager(addedRegion);
    getCustomersDetailsSalesManagerInactive(addedRegion);
    notifyListeners();
    } finally {
      session.end();
    }
  }

  // Get Customer details...........
  List<CustomerDetailsSalesManager> customersListSalesManager = [];
  List<CustomerDetailsSalesManager> customersListSalesManagerInactive = [];

  List<CustomerDetailsSalesManager> fil = [];
  double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  DocumentSnapshot? lastCustomerDoc;
  bool hasMoreCustomerData = true;
  bool isCustomerLoading = false;
  int customerLimit = 10;
  Future<void> getCustomersDetailsSalesManager(String addedRegion,
      {bool isRefresh = true}) async {
    if (isCustomerLoading) return;

    isCustomerLoading = true;
    notifyListeners();

    if (isRefresh) {
      customersListSalesManager.clear();
      lastCustomerDoc = null;
      hasMoreCustomerData = true;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomersDetailsSalesManager',
    );
    try {
      var query = db
          .collection("CUSTOMERS")
          .orderBy("CUSTOMER_ID", descending: true)
          .where('REGION', isEqualTo: addedRegion)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .limit(customerLimit);

      if (lastCustomerDoc != null) {
        query = query.startAfterDocument(lastCustomerDoc!);
      }

      var snapshot = await query.get();
      session.trackRead("CUSTOMERS", "CUSTOMER_ID == ${addedRegion}", snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          customersListSalesManager.add(CustomerDetailsSalesManager(
            customerId: _parseStringValue(data["CUSTOMER_ID"]),
            customerCategoryName: _parseStringValue(data["CUSTOMER_CATEGORY"]),
            customerCategoryId:
                _parseStringValue(data["CUSTOMER_CATEGORY_ID"]) ?? '',
            customerRoute: _parseStringValue(data["ROUTE_NUMBER"]),
            customerName: _parseStringValue(data["CUSTOMER_NAME"]),
            customerBachelor: _parseStringValue(data["BACHELOR"]),
            existingCustomer: _parseStringValue(data["EXISTING_CUSTOMER"]),
            customerMobileNumber: _parseStringValue(data["CUSTOMER_PHONE"]),
            customerWhatsappNumber: _parseStringValue(data["WHATSAPP_NUMBER"]),
            customerEmail: _parseStringValue(data["EMAIL_ID"]),
            customerLocation: _parseStringValue(data["LOCATION"]),
            customerBuildingName: _parseStringValue(data["BUILDING_NAME"]),
            customerBuildingNumber: _parseStringValue(data["BUILDING_NUMBER"]),
            customerDeliveryDate: _parseStringValue(data["DELIVERY_DAY"]),
            customerFloorNumber: _parseStringValue(data["FLOOR"]),
            customerRoomNumber: _parseStringValue(data["ROOM_NUMBER"]),
            customerBuildingLocation:
                _parseStringValue(data["BUILDING_LOCATION"]),
            customerLatitude: _parseDouble(data["LATITUDE"]),
            customerLongitude: _parseDouble(data["LONGITUDE"]),
            customerStreetName: _parseStringValue(data["STREET_NAME"]),
            customerMainRoad: _parseStringValue(data["MAIN_ROAD"]),
            customerLandmark: _parseStringValue(data["LANDMARK"]),
            companyPhoneNumber: _parseStringValue(data["COMPANY_PHONE_NUMBER"]),
            authorityName: _parseStringValue(data["AUTHORITY_NAME"]),
            designation: _parseStringValue(data["DESIGNATION"]),
            shopPhoneNumber: _parseStringValue(data["SHOP_PHONE_NUMBER"]),
          ));
        }
        lastCustomerDoc = snapshot.docs.last;
      } else {
        hasMoreCustomerData = false;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching customers: $e");
    } finally {
      session.end();
    }

    isCustomerLoading = false;
    notifyListeners();
  }

  String? _parseStringValue(dynamic value) {
    if (value == null) return null;

    if (value is String) {
      return value;
    } else if (value is List && value.isNotEmpty) {
      return value.first?.toString();
    } else if (value is List && value.isEmpty) {
      return null;
    } else {
      return value.toString();
    }
  }

  // Future<void> getCustomersDetailsSalesManagerInactive(
  //     String addedRegion) async {
  //   try {
  //     print("🔍 Trying to fetch customers for REGION: $addedRegion");
  //
  //     var snapshot = await db
  //         .collection("CUSTOMERS")
  //         .where('REGION', isEqualTo: addedRegion)
  //         .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
  //         .orderBy("CUSTOMER_ID", descending: true)
  //         .get();
  //
  //     print("📦 Docs fetched: ${snapshot.docs.length}");
  //
  //     if (snapshot.docs.isEmpty) {
  //       print(
  //           "⚠️ No documents found matching REGION = '$addedRegion' and STATUS = 'INACTIVE'");
  //     }
  //
  //     customersListSalesManagerInactive.clear();
  //
  //     for (var doc in snapshot.docs) {
  //       Map<String, dynamic> data = doc.data();
  //       print(
  //           "📄 Found Customer ID: ${data["CUSTOMER_ID"]}, STATUS: ${data["CUSTOMER_STATUS"]}, REGION: ${data["REGION"]}");
  //
  //       customersListSalesManagerInactive.add(CustomerDetailsSalesManager(
  //         customerId: data["CUSTOMER_ID"],
  //         customerCategoryName: data["CUSTOMER_CATEGORY"],
  //         customerCategoryId: data["CUSTOMER_CATEGORY_ID"],
  //         customerRoute: data["ROUTE"],
  //         customerName: data["CUSTOMER_NAME"],
  //         customerBachelor: data["BACHELOR"],
  //         existingCustomer: data["EXISTING_CUSTOMER"],
  //         customerMobileNumber: data["CUSTOMER_PHONE"],
  //         customerWhatsappNumber: data["WHATSAPP_NUMBER"],
  //         customerEmail: data["EMAIL"],
  //         customerLocation: data["LOCATION"],
  //         customerBuildingName: data["BUILDING_NAME"],
  //         customerBuildingNumber: data["BUILDING_NUMBER"],
  //         customerDeliveryDate: data["DELIVERY_DATE"],
  //         customerFloorNumber: data["FLOOR"],
  //         customerRoomNumber: data["ROOM"],
  //         customerBuildingLocation: data["BUILDING_LOCATION"],
  //         customerLatitude: _parseDouble(data["LATITUDE"]),
  //         customerLongitude: _parseDouble(data["LONGITUDE"]),
  //         customerStreetName: data["STREET_NAME"],
  //         customerMainRoad: data["MAIN_RODE"],
  //         customerLandmark: data["LANDMARK"],
  //         companyPhoneNumber: data["COMPANY_PHONE_NUMBER"],
  //         authorityName: data["AUTHORITY_NAME"],
  //         designation: data["DESIGNATION"],
  //         shopPhoneNumber: data["SHOP_PHONE_NUMBER"],
  //       ));
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ Error fetching customers444444444444: $e");
  //   }
  // }
  void resetCustomerFiltersAndRefresh(String region) {
    // Reset dropdowns and input
    setRoutes("Select Route");
    setSalesExecutives("Select Sales Executive");
    dsrBottles.clear();
    selectedDateForCustomer = null;
  }

  void filterCustomerListSalesManagerInactive() {
    List<CustomerDetailsSalesManager> list = [
      ...customersListSalesManagerInactive
    ]; // Use master list always

    String dsrBottleValue = dsrBottles.text.trim();

    list = list.where((customer) {
      // ---------------- ROUTE FILTER ----------------
      if (_routes != null && _routes!.isNotEmpty && _routes != "Select Route") {
        if (customer.customerRoute != _routes) return false;
      }

      // ------------- SALES EXECUTIVE FILTER ----------
      if (_salesExecutives!.isNotEmpty &&
          _salesExecutives != "Select Sales Executive") {
        if (customer.authorityName != _salesExecutives) return false;
      }

      // ----------------- DSR BOTTLE FILTER ----------
      if (dsrBottleValue.isNotEmpty) {
        if ((customer.customerCategoryId ?? "") != dsrBottleValue) return false;
      }

      return true; // PASSED all filters
    }).toList();

    // SORT DESC
    list.sort((a, b) => (b.customerId ?? '').compareTo(a.customerId ?? ''));

    customersListSalesManagerInactive = list;
    notifyListeners();
  }

  DocumentSnapshot? lastCustomerDocInactive;
  bool hasMoreCustomerDataInactive = true;
  bool isCustomerLoadingInactive = false;
  int customerLimitInactive = 10;

  Future<void> getCustomersDetailsSalesManagerInactive(
      String addedRegion, {bool isRefresh = true}) async {
    if (isCustomerLoadingInactive) return;

    isCustomerLoadingInactive = true;
    notifyListeners();

    if (isRefresh) {
      customersListSalesManagerInactive.clear();
      lastCustomerDocInactive = null;
      hasMoreCustomerDataInactive = true;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomersDetailsSalesManagerInactive',
    );
    try {
      print("🔍 Trying to fetch inactive customers for REGION: $addedRegion");

      var query = db
          .collection("CUSTOMERS")
          .where('REGION', isEqualTo: addedRegion)
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
          .orderBy("CUSTOMER_ID", descending: true)
          .limit(customerLimitInactive);

      if (lastCustomerDocInactive != null) {
        query = query.startAfterDocument(lastCustomerDocInactive!);
      }

      var snapshot = await query.get();
      session.trackRead("CUSTOMERS", "CUSTOMER_STATUS == 'INACTIVE' && REGION == $addedRegion", snapshot.docs.length);

      print("📦 Docs fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          customersListSalesManagerInactive.add(CustomerDetailsSalesManager(
            customerId: data["CUSTOMER_ID"],
            customerCategoryName: data["CUSTOMER_CATEGORY"],
            customerCategoryId: data["DSR_BOTTLES"].toString(),
            customerRoute: data["ROUTE_NUMBER"],
            customerName: data["CUSTOMER_NAME"],
            customerBachelor: data["BACHELOR"],
            existingCustomer: data["EXISTING_CUSTOMER"],
            customerMobileNumber: data["CUSTOMER_PHONE"],
            customerWhatsappNumber: data["WHATSAPP_NUMBER"],
            customerEmail: data["EMAIL"],
            customerLocation: data["LOCATION"],
            customerBuildingName: data["BUILDING_NAME"],
            customerBuildingNumber: data["BUILDING_NUMBER"],
            customerDeliveryDate:
                (data["ADDED_BY_DATE"] as Timestamp?)?.toDate().toIso8601String(),
            customerFloorNumber: data["FLOOR"],
            customerRoomNumber: data["ROOM"],
            customerBuildingLocation: data["BUILDING_LOCATION"],
            customerLatitude: _parseDouble(data["LATITUDE"]),
            customerLongitude: _parseDouble(data["LONGITUDE"]),
            customerStreetName: data["STREET_NAME"],
            customerMainRoad: data["MAIN_RODE"],
            customerLandmark: data["LANDMARK"],
            companyPhoneNumber: data["COMPANY_PHONE_NUMBER"],
            authorityName: data["ADDED_BY_NAME"],
            designation: data["DESIGNATION"],
            shopPhoneNumber: data["SHOP_PHONE_NUMBER"],
          ));
        }
        lastCustomerDocInactive = snapshot.docs.last;
      } else {
        hasMoreCustomerDataInactive = false;
      }

      notifyListeners();
    } catch (e) {
      print("❌ Error fetching inactive customers: $e");
    } finally {
      session.end();
    }

    isCustomerLoadingInactive = false;
    notifyListeners();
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
    if (customerBuildingLocationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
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
        const SnackBar(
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
      const SnackBar(
        content: Text('Customer added successfully!'),
        backgroundColor: greenE100,
      ),
    );
  }

// get the salesExicutive only ............

  List<StaffDetailsClass> salesExecutiveListAcitve = [];
  List<StaffDetailsClass> filterSalesExecutiveListActive = [];
  List<StaffDetailsClass> salesExecutiveListVacation = [];
  List<StaffDetailsClass> filterSalesExecutiveListVacation = [];
  List<StaffDetailsClass> salesExecutiveListInactive = [];
  List<StaffDetailsClass> filterSalesExecutiveListInactive = [];
  int inactiveCountSalesMen = 0;
  List<StaffDetailsClass> salesMenList = [];

  // Full list for search (no pagination limit)
  List<StaffDetailsClass> allSalesExecutivesForSearch = [];
  bool _isLoadingForSearch = false;
  bool get isLoadingForSearch => _isLoadingForSearch;

  Future<void> fetchAllStaffForSearch(String region, String jobRole) async {
    if (_isLoadingForSearch) return;
    _isLoadingForSearch = true;
    allSalesExecutivesForSearch.clear();
    notifyListeners();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllStaffForSearch',
    );
    try {
      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
          .where("STAFF_REGION", isEqualTo: region)
          .get();

      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == $jobRole && STAFF_REGION == $region", datas.docs.length);

      for (var element in datas.docs) {
        final map = element.data();

        final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
        final bool isSpareBool = rawIsSpare == true ||
            rawIsSpare?.toString().toLowerCase() == "true" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

        final dynamic rawIsDeact = map["IS_DEACTIVATED"];
        final bool isDeactBool = rawIsDeact == true ||
            rawIsDeact?.toString().toLowerCase() == "true";

        final String rawStatus = (map["STATUS"] ??
                (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                    ? "INACTIVE"
                    : "ACTIVE"))
            .toString()
            .trim()
            .toUpperCase();

        final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
            rawStatus == "INACTIVE" ||
            rawStatus == "DEACTIVATED" ||
            isDeactBool;

        final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
        final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

        final staff = StaffDetailsClass(
          map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          map['SECTION'] ?? '',
          map['TRANSFER_TO_ROUTE_ID'] ?? '',
          map["STAFF_JOB_ROLE"]?.toString() ?? '',
          map["STAFF_ID"]?.toString() ?? '',
          map["STAFF_REGION"]?.toString() ?? '',
          map["STAFF_REGION_ID"]?.toString() ?? '',
          map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
          map["STAFF_EMIRATES_ID"]?.toString() ?? '',
          map["STAFF_NAME"]?.toString() ?? '',
          map["STAFF_IMAGE_BASE64"]?.toString() ?? map["STAFF_IMAGE"]?.toString() ?? '',
          map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
          map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
          map['STAFF_LATITUDE']?.toString() ?? '',
          map['STAFF_LONGITUDE']?.toString() ?? '',
          (map["STAFF_ROUTE"] is List)
              ? List<String>.from(map["STAFF_ROUTE"])
              : (map["STAFF_ROUTE"] != null
                  ? [map["STAFF_ROUTE"].toString()]
                  : []),
          (map["STAFF_ROUTE_ID"] is List)
              ? List<String>.from(map["STAFF_ROUTE_ID"])
              : (map["STAFF_ROUTE_ID"] != null
                  ? [map["STAFF_ROUTE_ID"].toString()]
                  : []),
          map["ACTIVE_CUSTOMER"]?.toString() ?? '',
          map['VACATION_STATUS'] ?? '',
          (map['ADDED_TIME'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate())
              : (map['ADDED_TIME'] ?? ''),
          (map['VACATION_FROM'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['VACATION_FROM'] as Timestamp).toDate())
              : '',
          (map['VACATION_TO'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['VACATION_TO'] as Timestamp).toDate())
              : '',
          double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
          isDeactivated: isDeact,
          isSpareStaff: isSpare,
          spareStaffStatus: spareStatus,
        );
        allSalesExecutivesForSearch.add(staff);
      }
    } catch (e) {
      print("Error fetching all staff for search: $e");
    } finally {
      session.end();
      _isLoadingForSearch = false;
      notifyListeners();
    }
  }

  bool _isLoading = false;
  bool _isLoadingEmployee = false;

  bool get isLoading => _isLoading;
  bool get isLoadingStaff => _isLoadingEmployee;

  // Future<void> getAllStaffActive(String region, String jobRole) async {
  //   try {
  //     _isLoadingEmployee = true;
  //     notifyListeners();
  //
  //     salesExecutiveListAcitve.clear();
  //     filterSalesExecutiveListActive.clear();
  //
  //     var datas = await db
  //         .collection("STAFF_DETAILS")
  //         .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
  //         .where("STAFF_REGION", isEqualTo: region)
  //         .get();
  //
  //     if (datas.docs.isNotEmpty) {
  //       salesExecutiveListAcitve.clear();
  //       filterSalesExecutiveListActive.clear();
  //       for (var element in datas.docs) {
  //         Map<String, dynamic> map = element.data();
  //         if (map['VACATION_STATUS']?.toString() == "On Vacation") {
  //           continue;
  //         }
  //         List<String> routes = [];
  //         List<String> routeIds = [];
  //
  //         if (map["STAFF_ROUTE"] is List) {
  //           routes = List<String>.from(map["STAFF_ROUTE"]);
  //         } else if (map["STAFF_ROUTE"] != null) {
  //           routes = [map["STAFF_ROUTE"].toString()];
  //         }
  //
  //         if (map["STAFF_ROUTE_ID"] is List) {
  //           routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
  //         } else if (map["STAFF_ROUTE_ID"] != null) {
  //           routeIds = [map["STAFF_ROUTE_ID"].toString()];
  //         }
  //         String addedDate = '';
  //         if (map['ADDED_TIME'] != null) {
  //           if (map['ADDED_TIME'] is Timestamp) {
  //             addedDate = DateFormat('dd-MM-yyyy').format((map['ADDED_TIME'] as Timestamp).toDate());
  //           } else if (map['ADDED_TIME'] is String) {
  //             addedDate = map['ADDED_TIME'];
  //           }
  //         }
  //         String vacationFrom = '';
  //         String vacationTo = '';
  //
  //         if (map['VACATION_FROM'] != null && map['VACATION_FROM'] is Timestamp) {
  //           vacationFrom = DateFormat('dd-MM-yyyy').format((map['VACATION_FROM'] as Timestamp).toDate());
  //         }
  //
  //         if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
  //           vacationTo = DateFormat('dd-MM-yyyy').format((map['VACATION_TO'] as Timestamp).toDate());
  //         }
  //
  //         final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
  //         StaffDetailsClass staff = StaffDetailsClass(
  //           map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
  //           map['SECTION'] ??'',
  //           map['TRANSFER_TO_ROUTE_ID'] ?? '',
  //           map["STAFF_JOB_ROLE"]?.toString() ?? '',
  //           map["STAFF_ID"]?.toString() ?? '',
  //           map["STAFF_REGION"]?.toString() ?? '',
  //           map["STAFF_REGION_ID"]?.toString() ?? '',
  //           map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
  //           map["STAFF_EMIRATES_ID"]?.toString() ?? '',
  //           map["STAFF_NAME"]?.toString() ?? '',
  //           map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
  //           map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
  //           map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
  //           map['STAFF_LATITUDE'] ?.toString() ?? '',
  //           map['STAFF_LONGITUDE'] ?.toString() ?? '',
  //           routes,
  //           routeIds,
  //           map["ACTIVE_CUSTOMER"]?.toString() ?? '',
  //           map['VACATION_STATUS'] ?? '',
  //           addedDate, vacationFrom,
  //           vacationTo,
  //           isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",
  //           double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
  //
  //         );
  //         salesExecutiveListAcitve.add(staff);
  //       }
  //       filterSalesExecutiveListActive=salesExecutiveListAcitve;
  //       notifyListeners();
  //     } else {
  //       print("No staff found for the given region and job role.");
  //     }
  //   } catch (e) {
  //     print("Error fetching staff details: $e");
  //   } finally {
  //     _isLoadingEmployee = false;
  //     notifyListeners();
  //   }
  // }
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;
  bool get hasMore => _hasMore;
  Future<void> getAllStaffActive(
    String region,
    String jobRole, {
    bool loadMore = false,
  }) async {
    print(
        "Fetching staff for region: $region, jobRole: $jobRole, loadMore: $loadMore");
    if (_isLoadingEmployee) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllStaffActive',
    );
    try {
      _isLoadingEmployee = true;
      notifyListeners();

      Query query = FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
          .where("STAFF_REGION", isEqualTo: region)
          .orderBy("ADDED_TIME", descending: true)
          .limit(5);

      if (loadMore && _lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      } else {
        salesExecutiveListAcitve.clear();
        filterSalesExecutiveListActive.clear();
        _lastDocument = null;
        _hasMore = true;
      }
      print("Initial query constructed.");
      final datas = await query.get();

      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == $jobRole && STAFF_REGION == $region", datas.docs.length);

      if (datas.docs.isNotEmpty) {
        _lastDocument = datas.docs.last;
        print("Last document updated for pagination.");
        for (var element in datas.docs) {
          final map = element.data() as Map<String, dynamic>;

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
          final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

          final staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"]?.toString() ?? '',
            map["STAFF_ID"]?.toString() ?? '',
            map["STAFF_REGION"]?.toString() ?? '',
            map["STAFF_REGION_ID"]?.toString() ?? '',
            map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
            map["STAFF_EMIRATES_ID"]?.toString() ?? '',
            map["STAFF_NAME"]?.toString() ?? '',
            map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
            map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
            map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            (map["STAFF_ROUTE"] is List)
                ? List<String>.from(map["STAFF_ROUTE"])
                : (map["STAFF_ROUTE"] != null
                    ? [map["STAFF_ROUTE"].toString()]
                    : []),
            (map["STAFF_ROUTE_ID"] is List)
                ? List<String>.from(map["STAFF_ROUTE_ID"])
                : (map["STAFF_ROUTE_ID"] != null
                    ? [map["STAFF_ROUTE_ID"].toString()]
                    : []),
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            (map['ADDED_TIME'] is Timestamp)
                ? DateFormat('dd-MM-yyyy')
                    .format((map['ADDED_TIME'] as Timestamp).toDate())
                : (map['ADDED_TIME'] ?? ''),
            (map['VACATION_FROM'] is Timestamp)
                ? DateFormat('dd-MM-yyyy')
                    .format((map['VACATION_FROM'] as Timestamp).toDate())
                : '',
            (map['VACATION_TO'] is Timestamp)
                ? DateFormat('dd-MM-yyyy')
                    .format((map['VACATION_TO'] as Timestamp).toDate())
                : '',
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: spareStatus,
          );

          if (isDeact) continue;
          if (staff.vacationCustomer == 'On Vacation') continue;

          salesExecutiveListAcitve.add(staff);
        }

        filterSalesExecutiveListActive = salesExecutiveListAcitve;
      } else {
        _hasMore = false;
      }
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      session.end();
      _isLoadingEmployee = false;
      notifyListeners();
    }
  }

  Future<void> getAllStaffVacation(String region, String jobRole) async {
    print("vacation+ddddddddddd");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllStaffVacation',
    );
    try {
      _isLoadingEmployee = true;
      notifyListeners();

      salesExecutiveListVacation.clear();
      filterSalesExecutiveListVacation.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == $jobRole && STAFF_REGION == $region", datas.docs.length);

      if (datas.docs.isNotEmpty) {
        salesExecutiveListVacation.clear();
        filterSalesExecutiveListVacation.clear();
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
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null &&
              map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_TO'] as Timestamp).toDate());
          }
// In SalesManagerMainProvider
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
          final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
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
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: spareStatus,
          );

          if (isDeact) continue;
          if (staff.vacationCustomer != 'On Vacation') continue;
          salesExecutiveListVacation.add(staff);
        }
        filterSalesExecutiveListVacation = salesExecutiveListVacation;
        notifyListeners();
      } else {
        salesExecutiveListVacation.clear();
        filterSalesExecutiveListVacation.clear();
        print("No staff found for the given region and job role.");
      }
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      session.end();
      _isLoadingEmployee = false;
      notifyListeners();
    }
  }

  Future<void> getAllStaffInactive(String region, String jobRole) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllStaffInactive',
    );
    try {
      _isLoadingEmployee = true;
      notifyListeners();

      salesExecutiveListInactive.clear();
      filterSalesExecutiveListInactive.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == $jobRole && STAFF_REGION == $region", datas.docs.length);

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
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null &&
              map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_TO'] as Timestamp).toDate());
          }

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          if (!isDeact) continue;

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"]?.toString() ?? '',
            map["STAFF_ID"]?.toString() ?? '',
            map["STAFF_REGION"]?.toString() ?? '',
            map["STAFF_REGION_ID"]?.toString() ?? '',
            map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
            map["STAFF_EMIRATES_ID"]?.toString() ?? '',
            map["STAFF_NAME"]?.toString() ?? '',
            map["STAFF_IMAGE_BASE64"]?.toString() ?? map["STAFF_IMAGE"]?.toString() ?? '',
            map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
            map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: true,
            isSpareStaff: false,
            spareStaffStatus: "Not Spare Staff",
          );

          salesExecutiveListInactive.add(staff);
        }
        filterSalesExecutiveListInactive = salesExecutiveListInactive;
        inactiveCountSalesMen = salesExecutiveListInactive.length;
        notifyListeners();
      } else {
        salesExecutiveListInactive.clear();
        filterSalesExecutiveListInactive.clear();
        inactiveCountSalesMen = 0;
      }
    } catch (e) {
      print("Error fetching inactive staff details: $e");
    } finally {
      session.end();
      _isLoadingEmployee = false;
      notifyListeners();
    }
  }

  clearSalesmanList(String type) {
    final cleanType = type.trim().toLowerCase();
    if (cleanType == "active") {
      filterSalesExecutiveListActive = salesExecutiveListAcitve;
    } else if (cleanType == "vacation") {
      filterSalesExecutiveListVacation = salesExecutiveListVacation;
    } else if (cleanType == "inactive" || cleanType == "inactive staff") {
      filterSalesExecutiveListInactive = salesExecutiveListInactive;
    }
    notifyListeners();
  }
  // get SalesMenActive...........

  // get Count For Active and vacation....
  int activeCountSalesMen = 0;
  int vacationCountSalesMan = 0;
  Future<void> getActiveAndVacationCount(String region, String jobRole) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    activeCountSalesMen = 0;
    vacationCountSalesMan = 0;
    inactiveCountSalesMen = 0;

    try {
      int totalCount = 0;
      int vacCount = 0;

      try {
        final totalSnap = await db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
            .where("STAFF_REGION", isEqualTo: region)
            .count()
            .get();
        totalCount = totalSnap.count ?? 0;
      } catch (e) {
        print("Error fetching total staff aggregation count: $e");
      }

      try {
        final vacSnap = await db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE", isEqualTo: jobRole)
            .where("STAFF_REGION", isEqualTo: region)
            .where("VACATION_STATUS", isEqualTo: "On Vacation")
            .count()
            .get();
        vacCount = vacSnap.count ?? 0;
      } catch (e) {
        print("Error fetching vacation staff aggregation count: $e");
      }

      vacationCountSalesMan = vacCount;
      activeCountSalesMen = (totalCount - vacCount) < 0 ? 0 : (totalCount - vacCount);

      print('Total Count: $totalCount, Active Count: $activeCountSalesMen, Vacation Count: $vacationCountSalesMan');
    } catch (e) {
      print("Error in getActiveAndVacationCount aggregation: $e");
    }

    await getAllStaffActive(region, jobRole);
    await getAllStaffVacation(region, jobRole);
    await getAllStaffInactive(region, jobRole);

    inactiveCountSalesMen = salesExecutiveListInactive.length;
    final remainingActive = activeCountSalesMen - inactiveCountSalesMen;
    activeCountSalesMen = remainingActive > 0 ? remainingActive : salesExecutiveListAcitve.length;

    _isLoading = false;
    notifyListeners();
  }

  // get Driver Details........
  List<StaffDetailsClass> driverList = [];
  List<StaffDetailsClass> activedriverList = [];
  List<StaffDetailsClass> vacationdriverList = [];
  List<StaffDetailsClass> inactiveDriverList = [];
  String driverRegion = '';
  String driverSearchQuery = '';
  bool inactiveDriverLoading = false;
  bool hasFetchedInactiveDriver = false;

  void clearDriverSearch() {
    if (driverSearchQuery.isEmpty) return;
    driverSearchQuery = '';
    notifyListeners();
  }

  List<StaffDetailsClass> searchDrivers(String query, BuildContext context) {
    driverSearchQuery = query;
    notifyListeners();
    SalesExecutiveScreenProvider provider = Provider.of(context, listen: false);
    final selectedTab = provider.driverScreenSelectedTab.trim().toLowerCase();
    final listToSearch = selectedTab == 'active'
        ? activedriverList
        : (selectedTab == 'vacation' ? vacationdriverList : inactiveDriverList);

    return listToSearch.where((driver) {
      final q = query.toLowerCase();
      return driver.staffEmployeeId.toLowerCase().contains(q) ||
          driver.staffName.toLowerCase().contains(q) ||
          driver.spareStaffStatus.toLowerCase().contains(q) ||
          (driver.isSpareStaff && 'spare'.contains(q));
    }).toList();
  }

  bool driverDataloading = false;

  Future<void> getActiveDriver(
    String region,
  ) async {
    driverRegion = region;
    driverDataloading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
    final session = FirestoreLogger.I.startSession(
      functionName: 'getActiveDriver',
    );
    try {
      activedriverList.clear();
      vacationdriverList.clear();
      inactiveDriverList.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == Driver && STAFF_REGION == $region", datas.docs.length);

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
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null &&
              map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_TO'] as Timestamp).toDate());
          }
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
          final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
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
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: spareStatus,
          );

          if (isDeact) {
            inactiveDriverList.add(staff);
            continue;
          }
          if (staff.vacationCustomer == 'On Vacation') {
            vacationdriverList.add(staff);
            continue;
          }

          activedriverList.add(staff);
        }
      } else {
        print("No Driver records found in Firebase");
      }
    } catch (e) {
      print("Error fetching Driver details: $e");
    } finally {
      session.end();
      hasFetchedInactiveDriver = true;
      Future.microtask(() {
        driverDataloading = false;
        notifyListeners();
      });
    }
  }

  Future<void> getVacationDriver(
    String region,
  ) async {
    driverRegion = region;
    driverDataloading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
    final session = FirestoreLogger.I.startSession(
      functionName: 'getVacationDriver',
    );
    try {
      vacationdriverList.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == Driver && STAFF_REGION == $region", datas.docs.length);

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
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null &&
              map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_TO'] as Timestamp).toDate());
          }
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
          final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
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
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: spareStatus,
          );

          if (isDeact) continue;
          if (staff.vacationCustomer != 'On Vacation') continue;

          vacationdriverList.add(staff);
        }
      } else {
        print("No Driver records found in Firebase");
      }
    } catch (e) {
      print("Error fetching Driver details: $e");
    } finally {
      session.end();
      Future.microtask(() {
        driverDataloading = false;
        notifyListeners();
      });
    }
  }

  Future<void> getInactiveDriver(
    String region,
  ) async {
    if (inactiveDriverLoading) return;
    driverRegion = region;
    inactiveDriverLoading = true;
    if (inactiveDriverList.isEmpty) {
      driverDataloading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getInactiveDriver',
    );
    try {
      inactiveDriverList.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS", "STAFF_JOB_ROLE == Driver && STAFF_REGION == $region", datas.docs.length);

      if (datas.docs.isNotEmpty) {
        for (var element in datas.docs) {
          Map<String, dynamic> map = element.data();

          List<String> cleanRoutes(dynamic raw) {
            List<String> list = [];
            if (raw is List) {
              list = raw.map((e) => e?.toString() ?? '').toList();
            } else if (raw != null) {
              list = [raw.toString()];
            }
            return list
                .map((r) => r
                    .replaceAll('[', '')
                    .replaceAll(']', '')
                    .replaceAll('"', '')
                    .replaceAll("'", '')
                    .trim())
                .where((r) {
                  final lower = r.toLowerCase();
                  return lower.isNotEmpty && lower != 'null' && lower != 'none' && lower != 'n/a';
                })
                .toList();
          }

          List<String> routes = cleanRoutes(map["STAFF_ROUTE"]);
          List<String> routeIds = cleanRoutes(map["STAFF_ROUTE_ID"]);
          String addedDate = '';
          if (map['ADDED_TIME'] != null) {
            if (map['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null &&
              map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy')
                .format((map['VACATION_TO'] as Timestamp).toDate());
          }
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

          final String rawStatus = (map["STATUS"] ??
                  (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                      ? "INACTIVE"
                      : "ACTIVE"))
              .toString()
              .trim()
              .toUpperCase();

          final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              (map["IS_DEACTIVATED"] == true) ||
              (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

          if (!isDeact) continue;

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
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
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: true,
            isSpareStaff: isSpareBool,
            spareStaffStatus: isSpareBool ? "Spare" : "Not Spare Staff",
          );

          inactiveDriverList.add(staff);
        }
      } else {
        print("No Inactive Driver records found in Firebase");
      }
    } catch (e) {
      print("Error fetching Inactive Driver details: $e");
    } finally {
      session.end();
      hasFetchedInactiveDriver = true;
      Future.microtask(() {
        inactiveDriverLoading = false;
        driverDataloading = false;
        notifyListeners();
      });
    }
  }

  List<DriverAssignmentDetails> driverAssignments = [];

  Future<void> fetchDriverAssignments(
    String region,
    String driverId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDriverAssignments',
    );
    try {
      driverAssignments.clear();

      final querySnapshot = await FirebaseFirestore.instance
          .collection("DRIVER_SALES")
          .where("REGION", isEqualTo: region)
          .where("ADDED_BY_ID", isEqualTo: driverId)
          .get();
      session.trackRead("DRIVER_SALES", "REGION == $region && ADDED_BY_ID == $driverId", querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        driverAssignments.add(
          DriverAssignmentDetails(
            addedById: data['ADDED_BY_ID'] ?? '',
            addedByName: data['ADDED_BY_NAME'] ?? '',
            addedByPhone: data['ADDED_BY_PHONE'] ?? '',
            routeNumber: data['ROUTE_NUMBER'] ?? '',
            region: data['REGION'] ?? '',
            regionId: data['REGION_ID'] ?? '',
            buildingId: data['BUILDING_ID'] ?? '',
            buildingName: data['BUILDING_NAME'] ?? '',
            addedDate: data['ADDED_DATE'] ?? '',
            addedDateMilli: data['ADDED_DATE_MILLI'] ?? 0,
          ),
        );
      }

      print("Fetched ${driverAssignments.length} assignments");
    } catch (e) {
      print("Error fetching driver assignments: $e");
    } finally {
      session.end();
    }
  }
// get saleseExecutiveActive Enquiry.......

  List<EnquiryModel> salesExecutiveEnquiryList = [];
  List<EnquiryModel> filtersalesExecutiveEnquiryList = [];
  bool isDateFilterActive = false;
  bool isDateFilterActive2 = false;
  String searchQuerySalesExecutive = '';
  DateTime? get selectedDateIfAny => _selectedDates; // Getter for selected date
  void searchExecutiveEnquiry(
    String query,
  ) {
    searchesQuery = query.toLowerCase().trim();
    print('Search Query: "$searchesQuery"'); // Debug

    print(
        'Full List Length: ${filtersalesExecutiveEnquiryList.length}'); // Debug

    if (searchesQuery.isEmpty) {
      filtersalesExecutiveEnquiryList = List.from(salesExecutiveEnquiryList);
    } else {
      filtersalesExecutiveEnquiryList =
          salesExecutiveEnquiryList.where((customer) {
        final nameMatch =
            (customer.customerName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch =
            (customer.customerPhone ?? '').toLowerCase().contains(searchQuery);
        final buildingMatch =
            (customer.buildingName ?? '').toLowerCase().contains(searchQuery);
        final routeMatch =
            (customer.route ?? '').toLowerCase().contains(searchQuery);

        print(
            'Customer: ${customer.customerName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print(
        'Filtered List Length: ${filtersalesExecutiveEnquiryList.length}'); // Debug
    notifyListeners();
  }

  bool isExecutiveLoading = false;

  List<EnquiryModel> _filtersalesExecutiveenquiryList = [];

  List<EnquiryModel> get filtersalesexecutivelist =>
      _filtersalesExecutiveenquiryList;

  //
  // Future<void> getSalesExecutiveEnquiry(
  //     String staffId,
  //     String status,
  //     String region, {
  //       bool filterByDate = false,
  //       DateTime? filterDate,
  //     }) async {
  //   isExecutiveLoading = true;
  //   notifyListeners();
  //
  //   // Avoid duplicate fetching when the date filter is not active
  //   // if (!isDateFilterActive && !filterByDate) {
  //   //   print("enterd to dateselection : ");
  //   //   await getExecutiveCounts(staffId);
  //   // }
  //
  //   // Apply date filter flag if passed
  //   if (filterByDate && filterDate != null) {
  //     isDateFilterActive = true;
  //   }
  //
  //   salesExecutiveEnquiryList.clear();
  //
  //   // Firestore query
  //   Query query = db
  //       .collection("ENQUIRIES")
  //       .where("ADDED_BY_ID", isEqualTo: staffId)
  //       .where("ENQUIRY_STATUS", isEqualTo: status)
  //       .where("REGION", isEqualTo: region);
  //
  //   QuerySnapshot querySnapshot = await query.get();
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     // Define default time ranges
  //     DateTime now = DateTime.now();
  //     DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
  //     DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
  //     DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
  //     DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));
  //
  //     // Define selected filter date range
  //     DateTime? selectedDateStart;
  //     DateTime? selectedDateEnd;
  //
  //     if (filterByDate && filterDate != null) {
  //       selectedDateStart =
  //           DateTime(filterDate.year, filterDate.month, filterDate.day, 0, 0, 0);
  //       selectedDateEnd =
  //           DateTime(filterDate.year, filterDate.month, filterDate.day, 23, 59, 59);
  //     }
  //
  //     int filteredCount = 0;
  //
  //     for (var element in querySnapshot.docs) {
  //       Map<String, dynamic> map = element.data() as Map<String, dynamic>;
  //
  //       DateTime enquiryDate = DateTime.now();
  //       DateTime followUpDate = DateTime.now();
  //
  //       if (map['ENQUIRY_DATE'] != null) {
  //         enquiryDate = (map['ENQUIRY_DATE'] as Timestamp).toDate();
  //       }
  //
  //       if (map['FOLLOW_UP_DATE'] != null) {
  //         followUpDate = (map['FOLLOW_UP_DATE'] as Timestamp).toDate();
  //       }
  //
  //       bool includeRecord = true;
  //
  //       if (filterByDate && selectedDateStart != null && selectedDateEnd != null) {
  //         if (status == "FOLLOW_UP") {
  //           includeRecord = followUpDate.isAfter(selectedDateStart) &&
  //               followUpDate.isBefore(selectedDateEnd);
  //         } else {
  //           includeRecord = enquiryDate.isAfter(selectedDateStart) &&
  //               enquiryDate.isBefore(selectedDateEnd);
  //         }
  //       } else {
  //         if (status == "FOLLOW_UP") {
  //           bool isToday = followUpDate.isAfter(todayStart) &&
  //               followUpDate.isBefore(todayEnd);
  //           bool isTomorrow = followUpDate.isAfter(tomorrowStart) &&
  //               followUpDate.isBefore(tomorrowEnd);
  //           includeRecord = isToday || isTomorrow;
  //         } else {
  //           bool isToday = enquiryDate.isAfter(todayStart) &&
  //               enquiryDate.isBefore(todayEnd);
  //           bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
  //               enquiryDate.isBefore(tomorrowEnd);
  //           includeRecord = isToday || isTomorrow;
  //         }
  //       }
  //
  //       if (includeRecord) {
  //         filteredCount++;
  //         salesExecutiveEnquiryList.add(
  //           EnquiryModel(
  //             element.id,
  //             map["CUSTOMER_CATEGORY"] ?? "",
  //             map["BUILDING_NAME"] ?? "",
  //             map["BUILDING_ID"] ?? "",
  //             map["SORT_NUMBER"] ?? 0,
  //             map["CUSTOMER_NAME"]?.toString() ?? "",
  //             map["CUSTOMER_PHONE"] ?? "",
  //             map["CUSTOMER_ID"] ?? "",
  //             map["ROUTE_NUMBER"] ?? "",
  //             map["BUILDING_NUMBER"] ?? "",
  //             map["DND_STATUS"] ?? "",
  //             map["RECENTLY_ADDED"] ?? "",
  //             map["VACATION_STATUS"] ?? "",
  //             map["ENQUIRY_STATUS"] ?? '',
  //             map["FOLLOWUP_STATUS"] ?? '',
  //             map["ROOM_NUMBER"] ?? '',
  //             map["FLOOR"] ?? '',
  //             map["REQUIRED_BOTTLES"] ?? 0,
  //             map["DSR_BOTTLES"] ?? 0,
  //             map["CUSTOMER_PRICE"] ?? 0,
  //             enquiryDate,
  //             followUpDate,
  //             map["WHATSAPP_NUMBER"] ?? "",
  //             map["DELIVERY_DAY"] ?? "",
  //             map["EMAIL_ID"] ?? "",
  //             map["LOCATION"] ?? "",
  //             map["STREET_NAME"] ?? "",
  //             map["MAIN_ROAD"] ?? "",
  //             map["ADDED_BY_NAME"] ?? "",
  //             "",
  //             map["LATITUDE"] ?? "",
  //             map["LONGITUDE"] ?? "", map["ADDED_ADMIN_TYPE"] ??"",map["REGION"]??"",
  //             map["LAND_MARK"]??"", map["ADDED_BY_NAME"]??"",map["REMARKS"]??"",map["SECTION"]??"",
  //           ),
  //         );
  //       }
  //     }
  //
  //     // Update the appropriate count
  //     if (status == "SAVED"||status == "FOLLOW_UP") {
  //       // enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
  //       enquiriesCount =filteredCount;
  //
  //     } else if (status == "SALE") {
  //       // salesCount = isDateFilterActive ? filteredCount : salesCount;
  //       salesCount =filteredCount;
  //     } else if (status == "FOLLOW_UP") {
  //       // followUpCount = isDateFilterActive ? filteredCount : followUpCount;
  //       followUpCount = followUpCount;
  //     }
  //
  //     filtersalesExecutiveEnquiryList = salesExecutiveEnquiryList;
  //     isExecutiveLoading = false;
  //     notifyListeners();
  //   } else {
  //     if (status == "SAVED") {
  //       enquiriesCount = 0;
  //     } else if (status == "SALE") {
  //       salesCount = 0;
  //     } else if (status == "FOLLOW_UP") {
  //       followUpCount = 0;
  //     }
  //     isExecutiveLoading = false;
  //     notifyListeners();
  //   }
  //
  //
  // }

  Future<void> getSalesExecutiveEnquiry(
    String userId,
    String status,
    String regionId, {
    bool filterByDate = false,
    DateTime? filterDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExecutiveEnquiry',
    );
    try {
      isExecutiveLoading = true;
      notifyListeners();
      print("dfbuybrgrebyue : $regionId");
      salesExecutiveEnquiryList.clear();
      salesExecutiveEnquiryList.clear();
      enquiriesCount = 0;
      DateTime? day = filterDate ?? DateTime.now();
      DateTime startDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          startDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      QuerySnapshot querySnapshot;
      switch (status) {
        case "FOLLOW_UP":
          querySnapshot = await db
              .collection("ENQUIRIES")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
              .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
              .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("FOLLOW_UP_DATE", descending: true)
              .get();
          session.trackRead("ENQUIRIES", "ADDED_BY_ID == $userId && REGION_ID == $regionId && ENQUIRY_STATUS in [SAVED, FOLLOW_UP] && FOLLOW_UP_DATE >= $startDate && FOLLOW_UP_DATE <= $endDate", querySnapshot.docs.length);
          break;
        case "SAVED":
          querySnapshot = await db
              .collection("ENQUIRIES")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
              .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("ENQUIRY_DATE", descending: true)
              .get();
          session.trackRead("ENQUIRIES", "ADDED_BY_ID == $userId && REGION_ID == $regionId && ENQUIRY_STATUS in [SAVED, FOLLOW_UP] && ENQUIRY_DATE >= $startDate && ENQUIRY_DATE <= $endDate", querySnapshot.docs.length);
          break;
        default:
          querySnapshot = await db
              .collection("ENQUIRIES")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ENQUIRY_STATUS", isEqualTo: "SALE")
              .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("SALE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("SALE_DATE", descending: true)
              .get();
          session.trackRead("ENQUIRIES", "ADDED_BY_ID == $userId && REGION_ID == $regionId && ENQUIRY_STATUS == SALE && SALE_DATE >= $startDate && SALE_DATE <= $endDate", querySnapshot.docs.length);
          break;
      }

      if (querySnapshot.docs.isNotEmpty) {
        salesExecutiveEnquiryList.clear();
        salesExecutiveEnquiryList.clear();
        enquiriesCount = 0;
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          DateTime enquiryDate = DateTime.now();
          DateTime followUpDate = DateTime.now();
          DateTime followedUpDate = DateTime.now();
          if (map['ENQUIRY_DATE'] != null) {
            enquiryDate = (map['ENQUIRY_DATE'] as Timestamp).toDate();
          }

          if (map['FOLLOW_UP_DATE'] != null) {
            followUpDate = (map['FOLLOW_UP_DATE'] as Timestamp).toDate();
          }
          if (map['FOLLOWUP_STATUS_DATE'] != null) {
            Timestamp timestamp = map['FOLLOWUP_STATUS_DATE'];
            followedUpDate = timestamp.toDate();
          }
          salesExecutiveEnquiryList.add(
            EnquiryModel(
              element.id,
              (map["CUSTOMER_CATEGORY"] ?? "").toString(),
              (map["BUILDING_NAME"] ?? "").toString(),
              (map["BUILDING_ID"] ?? "").toString(),
              map["SORT_NUMBER"] ?? 0,
              (map["CUSTOMER_NAME"] ?? "").toString(),
              (map["CUSTOMER_PHONE"] ?? "").toString(),
              (map["CUSTOMER_ID"] ?? "").toString(),
              (map["ROUTE_NUMBER"] ?? "").toString(),
              (map["BUILDING_NUMBER"] ?? "").toString(),
              (map["BUILDING_LOCATION"] ?? "").toString(),
              (map["DND_STATUS"] ?? "").toString(),
              (map["RECENTLY_ADDED"] ?? "").toString(),
              (map["VACATION_STATUS"] ?? "").toString(),
              (map["ENQUIRY_STATUS"] ?? '').toString(),
              (map["FOLLOWUP_STATUS"] ?? '').toString(),
              (map["ROOM_NUMBER"] ?? '').toString(),
              (map["FLOOR"] ?? '').toString(),
              _parseToInt(map["REQUIRED_BOTTLES"]),
              _parseToInt(map["DSR_BOTTLES"]),
              (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
              enquiryDate,
              followUpDate,
              followedUpDate,
              (map["WHATSAPP_NUMBER"] ?? "").toString(),
              (map["DELIVERY_DAY"] ?? "").toList(),
              (map["EMAIL_ID"] ?? "").toString(),
              (map["LOCATION"] ?? "").toString(),
              (map["STREET_NAME"] ?? "").toString(),
              (map["MAIN_ROAD"] ?? "").toString(),
              (map["ADDED_BY_NAME"] ?? "").toString(),
              "",
              map["LATITUDE"] ?? 0,
              map["LONGITUDE"] ?? 0,
              (map["ADDED_ADMIN_TYPE"] ?? "").toString(),
              (map["REGION"] ?? "").toString(),
              (map["LAND_MARK"] ?? "").toString(),
              (map["ADDED_BY_NAME"] ?? "").toString(),
              (map["REMARKS"] ?? "").toString(),
              (map["CUSTOMER_COMMON_REMARK"] ?? "").toString(),
              (map["SECTION"] ?? "").toString(),
              (map["CREDIT_LIMIT"] ?? "").toString(),
              (map["PAYMENT_MODE"] ?? "").toString(),
              (map["PAYMENT_TERM"] ?? "").toString(),
              (map["CURRENT_SUPPLIER"] ?? "").toString(),
              (map["ORDER_STATUS"] ?? "").toString(),
              (map["PET_BOTTLE_CUSTOMER"] ?? "").toString(),
              (map["IS_NEW_CUSTOMER_ENQUIRY"] ?? "").toString(),
              customerCode: (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
            ),
          );
          // salesExecutiveEnquiryList.add(
          //   EnquiryModel(
          //     element.id,
          //     map["CUSTOMER_CATEGORY"] ?? "",
          //     map["BUILDING_NAME"] ?? "",
          //     map["BUILDING_ID"] ?? "",
          //     map["SORT_NUMBER"] ?? 0,
          //     map["CUSTOMER_NAME"]?.toString() ?? "",
          //     map["CUSTOMER_PHONE"] ?? "",
          //     map["CUSTOMER_ID"] ?? "",
          //     map["ROUTE_NUMBER"] ?? "",
          //     map["BUILDING_NUMBER"] ?? "",
          //     map["DND_STATUS"] ?? "",
          //     map["RECENTLY_ADDED"] ?? "",
          //     map["VACATION_STATUS"] ?? "",
          //     map["ENQUIRY_STATUS"] ?? '',
          //     map["FOLLOWUP_STATUS"] ?? '',
          //     map["ROOM_NUMBER"] ?? '',
          //     map["FLOOR"] ?? '',
          //     map["REQUIRED_BOTTLES"] ?? 0,
          //     map["DSR_BOTTLES"] ?? 0,
          //     (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
          //     enquiryDate,
          //     followUpDate,
          //     map["WHATSAPP_NUMBER"] ?? "",
          //     map["DELIVERY_DAY"] ?? "",
          //     map["EMAIL_ID"] ?? "",
          //     map["LOCATION"] ?? "",
          //     map["STREET_NAME"] ?? "",
          //     map["MAIN_ROAD"] ?? "",
          //     map["ADDED_BY_NAME"] ?? "",
          //     "",
          //     map["LATITUDE"] ?? 0,
          //     map["LONGITUDE"] ?? 0,
          //     map["ADDED_ADMIN_TYPE"] ??"",
          //     map["REGION"]??"",
          //     map["LAND_MARK"]??"",
          //     map["ADDED_BY_NAME"]??"",
          //     map["REMARKS"]??"",map["SECTION"]??"",
          //     map["CREDIT_LIMIT"]??"",
          //     map["PAYMENT_MODE"]??"",
          //     map["PAYMENT_TERM"]??"",
          //   ),
          // );
        }

        filtersalesExecutiveEnquiryList = salesExecutiveEnquiryList;
        enquiriesCount = filtersalesExecutiveEnquiryList.length;

        isExecutiveLoading = false;
        notifyListeners();
      } else {
        enquiriesCount = 0;
        isExecutiveLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching sales executive enquiries: $e");
      isExecutiveLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void filterSalesExecutiveByDate(DateTime date) {
    _selectedDates = date;
    isDateFilterActive = true;

    // Resetting filtered list each time to avoid cumulative filters
    _filtersalesExecutiveenquiryList.clear();

    DateTime selectedDateStart =
        DateTime(date.year, date.month, date.day, 0, 0, 0);
    DateTime selectedDateEnd =
        DateTime(date.year, date.month, date.day, 23, 59, 59);

    // Print only once for debugging
    print("Filtering for date range: $selectedDateStart to $selectedDateEnd");

    // Always filter from the full unfiltered list
    _filtersalesExecutiveenquiryList = salesExecutiveEnquiryList.where((item) {
      DateTime? filterDate = item.enquiryStatus == "FOLLOW_UP"
          ? item.followUpDate
          : item.enquiryDate;

      // Print debug info only once
      print("Status: ${item.enquiryStatus}");
      print("Enquiry Date: ${item.enquiryDate}");
      print("Follow Up Date: ${item.followUpDate}");

      bool isIncluded = filterDate != null &&
          filterDate.isAfter(selectedDateStart) &&
          filterDate.isBefore(selectedDateEnd);

      // Print debug info only once
      print("Filter Date: $filterDate, Included: $isIncluded");

      return isIncluded;
    }).toList();

    filtersalesExecutiveEnquiryList = _filtersalesExecutiveenquiryList;

    // Update counts after filtering
    enquiriesCount = filtersalesExecutiveEnquiryList
        .where((item) => item.enquiryStatus == "SAVED")
        .length;
    salesCount = filtersalesExecutiveEnquiryList
        .where((item) => item.enquiryStatus == "SALE")
        .length;
    followUpCount = filtersalesExecutiveEnquiryList
        .where((item) => item.enquiryStatus == "FOLLOW_UP")
        .length;

    // Print counts for debugging
    print("Filtered list length: ${_filtersalesExecutiveenquiryList.length}");
    print(
        "Enquiries Count: $enquiriesCount, Sales Count: $salesCount, Follow Up Count: $followUpCount");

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
      } else if (filtersalesExecutiveEnquiryList.first.enquiryStatus ==
          "FOLLOW_UP") {
        currentStatus = "FOLLOW_UP";
      }
    }
    getSalesExecutiveEnquiry("", currentStatus, '', filterByDate: true);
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
    final session = FirestoreLogger.I.startSession(
      functionName: '_getTabCount',
    );
    try {
    // Create query base
    Query query = db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: status);

    QuerySnapshot querySnapshot = await query.get();
    session.trackRead("ENQUIRIES", "ADDED_BY_ID == $staffId && ENQUIRY_STATUS == $status", querySnapshot.docs.length);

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
    } finally {
      session.end();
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

  Future<void> getExecutiveCounts(String staffId, String regionId,
      {bool filterByFollowUpDate = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutiveCounts',
    );
    try {
    salesCount = 0;
    followUpCount = 0;
    enquiriesCount = 0;
    String selectedDate = this.selectedDate;
    // Get SALE count
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    QuerySnapshot salesSnapshot = await db
        .collection("ENQUIRIES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .get();
    session.trackRead("ENQUIRIES", "ADDED_BY_ID == $staffId && REGION_ID == $regionId && ENQUIRY_STATUS == SALE && ADDED_BY_DATE >= $firstDate && ADDED_BY_DATE <= $endDate", salesSnapshot.docs.length);

    salesCount = salesSnapshot.docs.length;

    QuerySnapshot followUpSnapshot = await db
        .collection("ENQUIRIES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", whereIn: ["FOLLOW_UP", "SAVED"])
        .where('FOLLOW_UP_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('FOLLOW_UP_DATE', isLessThanOrEqualTo: endDate)
        // .where("ENQUIRY_STATUS", isEqualTo: "FOLLOW_UP")

        .get();
    session.trackRead("ENQUIRIES", "ADDED_BY_ID == $staffId && REGION_ID == $regionId && ENQUIRY_STATUS in [FOLLOW_UP, SAVED] && FOLLOW_UP_DATE >= $firstDate && FOLLOW_UP_DATE <= $endDate", followUpSnapshot.docs.length);

    followUpCount = followUpSnapshot.docs.length;

    QuerySnapshot enruiriesSnapShot = await db
        .collection("ENQUIRIES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("ENQUIRY_STATUS", isEqualTo: "SAVED")
        .get();
    session.trackRead("ENQUIRIES", "ADDED_BY_ID == $staffId && REGION_ID == $regionId && ENQUIRY_STATUS == SAVED && ADDED_BY_DATE >= $firstDate && ADDED_BY_DATE <= $endDate", enruiriesSnapShot.docs.length);

    enquiriesCount = enruiriesSnapShot.docs.length;
    notifyListeners();
    } finally {
      session.end();
    }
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

  // In-memory cache for Sales Executive routes
  final Map<String, List<String>> _salesExecutiveRoutesMap = {};

  Future<void> getSalesExecutiveNames({bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExecutiveNames',
    );
    try {
      if (!forceRefresh && salesExecutives.length > 1) {
        debugPrint("⚡ [CACHE HIT] Returning cached Sales Executives in salesManagerMainProvider");
        return;
      }
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          // .orderBy("ADDED_BY_DATE", descending: true)
          .get();
      session.trackRead("STAFF_DETAILS","STAFF_JOB_ROLE == Sales Executive", querySnapshot.size);

      salesExecutives = ["All"];
      salesExecutiveMap.clear();
      _salesExecutiveRoutesMap.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String name = data['STAFF_NAME'] as String;
        String id = doc.id;

        salesExecutives.add(name);
        salesExecutiveMap[name] = id;
        if (data['STAFF_ROUTE'] != null) {
          _salesExecutiveRoutesMap[name] = List<String>.from(data['STAFF_ROUTE']);
        }
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching Sales Executives: $e");
    } finally {
      session.end();
    }
  }

  //  Filter Routes Based on Sales Executive Selection .....

  Future<void> filterRoutesForSalesExecutive() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'filterRoutesForSalesExecutive',
    );
    try {
      if (_salesExecutive == "All") {
        await getRouteNumbers();
      } else if (_salesExecutiveRoutesMap.containsKey(_salesExecutive)) {
        List<String> assignedRoutes = _salesExecutiveRoutesMap[_salesExecutive] ?? [];
        routeNumbers = ["All"];
        routeNumbers.addAll(assignedRoutes);
      } else {
        QuerySnapshot querySnapshot = await db
            .collection('STAFF_DETAILS')
            .where('STAFF_NAME', isEqualTo: _salesExecutive)
            .get();
        session.trackRead("STAFF_DETAILS","STAFF_NAME == $_salesExecutive",querySnapshot.size);

        if (querySnapshot.docs.isNotEmpty) {
          var staffData =
              querySnapshot.docs.first.data() as Map<String, dynamic>;
          List<String> assignedRoutes =
              List<String>.from(staffData['STAFF_ROUTE'] ?? []);

          routeNumbers = ["All"];
          routeNumbers.addAll(assignedRoutes);
          _salesExecutiveRoutesMap[_salesExecutive!] = assignedRoutes;
        } else {
          routeNumbers = ["All"]; // If no routes assigned, show "All"
        }
      }

      // reset the current route selection to "All" when changing executives
      _routes = "All";

      notifyListeners();
    } catch (e) {
      print("Error filtering routes for Sales Executive: $e");
    } finally {
      session.end();
    }
  }

  // Routes DropDown......
  String? _routes;
  List<String> routeNumber = [];
  List<String> allRoutesSalesExecutive = [];

  String? get routes => _routes;

  void setRoutes(String newRoute) {
    _routes = newRoute;
    notifyListeners();
  }

  Future<void> getRouteNumbersForSalesExecutive({bool forceRefresh = false}) async {
    if (!forceRefresh && allRoutesSalesExecutive.isNotEmpty) {
      routeNumber = List.from(allRoutesSalesExecutive);
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbersForSalesExecutive',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      print("Fetching routes for regionId: $regionId");

      if (regionId == null) {
        print("RegionId not found in SharedPreferences");
        return;
      }

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead("ROUTES","REGION_ID == $regionId",querySnapshot.size);

      final fetchedRoutes = querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return data['ROUTE_NO'] as String;
      }).toList();

      allRoutesSalesExecutive = fetchedRoutes;
      routeNumber = List.from(allRoutesSalesExecutive);

      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    } finally {
      session.end();
    }
  }

  String? _salesExecutives;
  List<String> salesExecutiveList = [];
  Map<String, String> salesExecutivesMap = {};
  String? get salesExecutivees => _salesExecutives;

  final Map<String, List<String>> _salesExecutiveNameRoutesMap = {};

  Future<void> getSalesExecutiveName({bool forceRefresh = false}) async {
    final prefs = await SharedPreferences.getInstance();
    String? userName = prefs.getString('userName');
    String? regionId = prefs.getString('regionId');
    print("userName: $userName, regionId: $regionId");

    if (!forceRefresh && salesExecutiveList.isNotEmpty) {
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExecutiveName',
    );
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead("STAFF_DETAILS","STAFF_JOB_ROLE == Sales Executive && STAFF_REGION_ID == $regionId",querySnapshot.size);

      salesExecutiveList = [];
      salesExecutivesMap.clear();
      _salesExecutiveNameRoutesMap.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String name = data['STAFF_NAME'] as String;
        String id = doc.id;

        salesExecutiveList.add(name);
        salesExecutivesMap[name] = id;
        if (data['STAFF_ROUTE'] != null) {
          _salesExecutiveNameRoutesMap[name] = List<String>.from(data['STAFF_ROUTE']);
        }
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching Sales Executives: $e");
    } finally {
      session.end();
    }
  }

  Future<void> setSalesExecutives(String newValue) async {
    _salesExecutives = newValue;
    await setRoutesForSalesExecutive();
    notifyListeners();
  }

  // get routes......

  Future<void> getRouteNumbers() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbers',
    );
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();

      session.trackRead("ROUTES","query",querySnapshot.size);

      // Store all routes in allRoutes first
      allRoutes = ["All"];
      allRoutes.addAll(querySnapshot.docs
          .map((doc) =>
              (doc.data() as Map<String, dynamic>)['ROUTE_NO'] as String)
          .toList());

      // Update current routeNumbers
      routeNumber = List.from(allRoutes);

      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    } finally {
      session.end();
    }
  }

  // get Customer details .............. For newCustomer Botton.........

  List<CustomerDetailsModel> salesExecutiveCustomerDetailsList = [];

  Future<void> getSalesExecutiveCustomerDetails(
      {String? addedById, bool filterById = true}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesExecutiveCustomerDetails',
    );
    try {
      Query query = db
          .collection('CUSTOMERS')
          .where('ADDED_ADMIN_TYPE', isEqualTo: "SALES EXECUTIVE");

      if (filterById && addedById != null) {
        query = query.where('ADDED_BY_ID', isEqualTo: addedById);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead("CUSTOMERS","ADDED_ADMIN_TYPE == SALES EXECUTIVE && ADDED_BY_ID == $addedById",querySnapshot.size);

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
    } finally {
      session.end();
    }
  }

  Future<void> setRoutesForSalesExecutive() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'setRoutesForSalesExecutive',
    );
    try {
      if (_salesExecutives == "Select Sales Executive") {
        await getRouteNumbersForSalesExecutive();
      } else if (_salesExecutives != null && _salesExecutiveNameRoutesMap.containsKey(_salesExecutives)) {
        List<String> assignedRoutes = _salesExecutiveNameRoutesMap[_salesExecutives] ?? [];
        routeNumber = ["Select Route"];
        routeNumber.addAll(assignedRoutes);
      } else {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_NAME', isEqualTo: _salesExecutives)
            .get();
        session.trackRead("STAFF_DETAILS","STAFF_NAME == $_salesExecutives",querySnapshot.size);

        if (querySnapshot.docs.isNotEmpty) {
          var staffData =
              querySnapshot.docs.first.data() as Map<String, dynamic>;
          List<String> assignedRoutes =
              List<String>.from(staffData['STAFF_ROUTE'] ?? []);

          routeNumber = ["Select Route"];
          routeNumber.addAll(assignedRoutes);
        } else {
          routeNumber = ["Select Route"]; // If no routes assigned, show "All"
        }
      }

      // reset the current route selection to "Select Route" when changing executives
      _routes = "Select Route";

      notifyListeners();
    } catch (e) {
      print("Error filtering routes for Sales Executive: $e");
    } finally {
      session.end();
    }
  }

  List<CustomerDetailsModel> salesManagerCustomerDetailsList = [];

  Future<void> getSalesManagerCustomerDetails(
      {String? addedById, bool filterById = true}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesManagerCustomerDetails',
    );
    try {
      Query query = FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('ADDED_ADMIN_TYPE', isEqualTo: "SalesManager")
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE');

      if (filterById && addedById != null) {
        query = query.where('ADDED_BY_ID', isEqualTo: addedById);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead("CUSTOMERS","ADDED_ADMIN_TYPE == SalesManager && CUSTOMER_STATUS == INACTIVE && ADDED_BY_ID == $addedById",querySnapshot.size);

      salesManagerCustomerDetailsList = querySnapshot.docs.map((doc) {
        return CustomerDetailsModel.fromMap(
            doc.data() as Map<String, dynamic>, addedById ?? "");
      }).toList();

      // print("Fetched ${salesExecutiveCustomerDetailsList.length} customers");
      salesManagerCustomerDetailsList.forEach((customer) {
        print(
            'Customer: ${customer.customerName}, CreatedAt: ${customer.createdAt},route${customer.route}');

        // print("Customer: ${customer.name}");
      });

      notifyListeners();
    } catch (e) {
      print("Error fetching customers555555555555: $e");
    } finally {
      session.end();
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

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchShiftLocationRequests',
    );
    try {
      QuerySnapshot snapshot = await db
          .collection('SHIFT_LOCATION_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'PENDING')
          .get();
      session.trackRead("SHIFT_LOCATION_REQUEST", "REQUEST_STATUS == 'PENDING'", snapshot.size);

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
      session.end();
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
              request.buildingName
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              request.streetName.toLowerCase().contains(query.toLowerCase()) ||
              request.mainRoad.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<void> assignShiftLocationRequest(
      BuildContext context,
      String requestId,
      String addedById,
      String addedByName,
      String addedByPhone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'assignShiftLocationRequest',
    );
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
    } finally {
      session.end();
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

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAssignedShiftLocationRequests',
    );
    try {
      QuerySnapshot snapshot = await db
          .collection('SHIFT_LOCATION_REQUEST')
          .where('REQUEST_STATUS', isEqualTo: 'ASSIGNED')
          .get();
      session.trackRead("SHIFT_LOCATION_REQUEST", "REQUEST_STATUS == 'ASSIGNED'", snapshot.size);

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
      session.end();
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
                  request.location
                      .toLowerCase()
                      .contains(query.toLowerCase()) ||
                  request.buildingName
                      .toLowerCase()
                      .contains(query.toLowerCase()) ||
                  request.streetName
                      .toLowerCase()
                      .contains(query.toLowerCase()) ||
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesManagerDetails',
    );
    try {
    final QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
        .get();
    session.trackRead("STAFF_DETAILS","STAFF_JOB_ROLE == Sales Manager",snapshot.size);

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
    } finally {
      session.end();
    }
  }

  List<CustomerDetailsSalesManager> filteredCustomersList = [];
  String searchQuery = '';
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
        final nameMatch =
            (customer.customerName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch = (customer.customerMobileNumber ?? '')
            .toLowerCase()
            .contains(searchQuery);
        final buildingMatch = (customer.customerBuildingName ?? '')
            .toLowerCase()
            .contains(searchQuery);
        final routeMatch =
            (customer.customerRoute ?? '').toLowerCase().contains(searchQuery);

        print(
            'Customer: ${customer.customerName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print('Filtered List Length: ${filteredCustomersList.length}'); // Debug
    notifyListeners();
  }

  List<StaffDetailsClass> filteredSalesManList = [];
  String searchesQuery = '';

  void searchSalesForSalesManagerCustomers(String query, bool isActive) {
    searchesQuery = query.toLowerCase().trim();
    print('Search Query: "$searchesQuery"'); // Debug

    final fullList = isActive ? salesMenList : salesMenList;

    print('Full List Length: ${fullList.length}'); // Debug

    if (searchesQuery.isEmpty) {
      filteredSalesManList = List.from(fullList);
    } else {
      filteredSalesManList = fullList.where((customer) {
        final nameMatch =
            (customer.staffName ?? '').toLowerCase().contains(searchQuery);
        final mobileMatch = (customer.staffPhoneNumber ?? '')
            .toLowerCase()
            .contains(searchQuery);
        final buildingMatch =
            (customer.staffId ?? '').toLowerCase().contains(searchQuery);
        final routeMatch =
            (customer.staffRegion ?? '').toLowerCase().contains(searchQuery);

        print(
            'Customer: ${customer.staffName}, Name: $nameMatch, Mobile: $mobileMatch, Building: $buildingMatch, Route: $routeMatch'); // Debug

        return nameMatch || mobileMatch || buildingMatch || routeMatch;
      }).toList();
    }

    print('Filtered List Length: ${filteredSalesManList.length}'); // Debug
    notifyListeners();
  }

  // Full list for salesman search (no pagination limit)
  List<StaffDetailsClass> allSalesmenForSearch = [];
  bool _isLoadingForSalesmenSearch = false;
  bool get isLoadingForSalesmenSearch => _isLoadingForSalesmenSearch;

  Future<void> fetchAllSalesmenForSearch(String region) async {
    if (_isLoadingForSalesmenSearch) return;
    _isLoadingForSalesmenSearch = true;
    allSalesmenForSearch.clear();
    notifyListeners();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllSalesmenForSearch',
    );
    try {
      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
          .where("STAFF_REGION", isEqualTo: region)
          .get();
      session.trackRead("STAFF_DETAILS","STAFF_JOB_ROLE == Salesman && STAFF_REGION == $region",datas.size);

      for (var element in datas.docs) {
        final map = element.data();

        final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
        final bool isSpareBool = rawIsSpare == true ||
            rawIsSpare?.toString().toLowerCase() == "true" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare staff" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() == "spare";

        final String rawStatus = (map["STATUS"] ??
                (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO"
                    ? "INACTIVE"
                    : "ACTIVE"))
            .toString()
            .trim()
            .toUpperCase();

        final bool isDeact = (map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO") ||
            rawStatus == "INACTIVE" ||
            rawStatus == "DEACTIVATED" ||
            (map["IS_DEACTIVATED"] == true) ||
            (map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true");

        final bool isSpare = isSpareBool && rawStatus == "ACTIVE" && !isDeact;
        final String spareStatus = isSpare ? "Spare" : "Not Spare Staff";

        final staff = StaffDetailsClass(
          map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          map['SECTION'] ?? '',
          map['TRANSFER_TO_ROUTE_ID'] ?? '',
          map["STAFF_JOB_ROLE"]?.toString() ?? '',
          map["STAFF_ID"]?.toString() ?? '',
          map["STAFF_REGION"]?.toString() ?? '',
          map["STAFF_REGION_ID"]?.toString() ?? '',
          map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
          map["STAFF_EMIRATES_ID"]?.toString() ?? '',
          map["STAFF_NAME"]?.toString() ?? '',
          map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
          map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
          map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
          map['STAFF_LATITUDE']?.toString() ?? '',
          map['STAFF_LONGITUDE']?.toString() ?? '',
          (map["STAFF_ROUTE"] is List)
              ? List<String>.from(map["STAFF_ROUTE"])
              : (map["STAFF_ROUTE"] != null
                  ? [map["STAFF_ROUTE"].toString()]
                  : []),
          (map["STAFF_ROUTE_ID"] is List)
              ? List<String>.from(map["STAFF_ROUTE_ID"])
              : (map["STAFF_ROUTE_ID"] != null
                  ? [map["STAFF_ROUTE_ID"].toString()]
                  : []),
          map["ACTIVE_CUSTOMER"]?.toString() ?? '',
          map['VACATION_STATUS'] ?? '',
          (map['ADDED_TIME'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate())
              : (map['ADDED_TIME'] ?? ''),
          (map['VACATION_FROM'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['VACATION_FROM'] as Timestamp).toDate())
              : '',
          (map['VACATION_TO'] is Timestamp)
              ? DateFormat('dd-MM-yyyy')
                  .format((map['VACATION_TO'] as Timestamp).toDate())
              : '',
          double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
          isDeactivated: isDeact,
          isSpareStaff: isSpare,
          spareStaffStatus: spareStatus,
        );
        allSalesmenForSearch.add(staff);
      }
    } catch (e) {
      print("Error fetching all salesmen for search: $e");
    } finally {
      session.end();
      _isLoadingForSalesmenSearch = false;
      notifyListeners();
    }
  }

  // Filtered result list used by the salesman search UI
  List<StaffDetailsClass> filteredSalesmenForSearch = [];

  void searchSalesmanForSM(String query, String type) {
    final searchQuery = query.toLowerCase().trim();
    final cleanType = type.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      // When query is cleared, restore the paginated display lists
      if (cleanType == 'active') {
        filterSalesExecutiveListActive = List.from(salesExecutiveListAcitve);
      } else if (cleanType == 'vacation') {
        filterSalesExecutiveListVacation =
            List.from(salesExecutiveListVacation);
      } else if (cleanType == 'inactive' || cleanType == 'inactive staff') {
        filterSalesExecutiveListInactive =
            List.from(salesExecutiveListInactive);
      }
      notifyListeners();
      return;
    }

    // Filter from the full unpaginated list
    final results = allSalesmenForSearch.where((enquiry) {
      final isVacation =
          enquiry.vacationCustomer?.toLowerCase() == 'on vacation';
      if (cleanType == 'inactive' || cleanType == 'inactive staff') {
        if (!enquiry.isDeactivated) return false;
      } else if (cleanType == 'vacation') {
        if (enquiry.isDeactivated || !isVacation) return false;
      } else {
        if (enquiry.isDeactivated || isVacation) return false;
      }
      return enquiry.staffName.toLowerCase().contains(searchQuery) ||
          enquiry.staffPhoneNumber.toLowerCase().contains(searchQuery) ||
          enquiry.staffEmployeeId.toLowerCase().contains(searchQuery) ||
          (enquiry.isSpareStaff && 'spare'.contains(searchQuery));
    }).toList();

    if (cleanType == 'active') {
      filterSalesExecutiveListActive = results;
    } else if (cleanType == 'vacation') {
      filterSalesExecutiveListVacation = results;
    } else if (cleanType == 'inactive' || cleanType == 'inactive staff') {
      filterSalesExecutiveListInactive = results;
    }

    notifyListeners();
  }

  void searchSalesExecutiveForSM(String query, String type) {
    final searchQuery = query.toLowerCase().trim();
    final cleanType = type.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      if (cleanType == 'active') {
        filterSalesExecutiveListActive = List.from(salesExecutiveListAcitve);
      } else if (cleanType == 'vacation') {
        filterSalesExecutiveListVacation =
            List.from(salesExecutiveListVacation);
      } else if (cleanType == 'inactive' || cleanType == 'inactive staff') {
        filterSalesExecutiveListInactive =
            List.from(salesExecutiveListInactive);
      }
      notifyListeners();
      return;
    }

    final results = allSalesExecutivesForSearch.where((enquiry) {
      final isVacation =
          enquiry.vacationCustomer?.toLowerCase() == 'on vacation';
      if (cleanType == 'inactive' || cleanType == 'inactive staff') {
        if (!enquiry.isDeactivated) return false;
      } else if (cleanType == 'vacation') {
        if (enquiry.isDeactivated || !isVacation) return false;
      } else {
        if (enquiry.isDeactivated || isVacation) return false;
      }
      return enquiry.staffName.toLowerCase().contains(searchQuery) ||
          enquiry.staffPhoneNumber.toLowerCase().contains(searchQuery) ||
          enquiry.staffEmployeeId.toLowerCase().contains(searchQuery) ||
          (enquiry.isSpareStaff && 'spare'.contains(searchQuery));
    }).toList();

    if (cleanType == 'active') {
      filterSalesExecutiveListActive = results;
    } else if (cleanType == 'vacation') {
      filterSalesExecutiveListVacation = results;
    } else if (cleanType == 'inactive' || cleanType == 'inactive staff') {
      filterSalesExecutiveListInactive = results;
    }

    notifyListeners();
  }

  void clearSalesExecutiveSearch(String category) {
    final cleanType = category.trim().toLowerCase();
    if (cleanType == 'active') {
      filterSalesExecutiveListActive = List.from(salesExecutiveListAcitve);
    } else if (cleanType == 'vacation') {
      filterSalesExecutiveListVacation = List.from(salesExecutiveListVacation);
    } else if (cleanType == 'inactive' || cleanType == 'inactive staff') {
      filterSalesExecutiveListInactive = List.from(salesExecutiveListInactive);
    }
    notifyListeners();
  }

  DateTime? fromDateCustomer;
  DateTime? toDateCustomer;
  void pickDate(BuildContext context, bool isFromDate,
      Function(DateTime) onDateSelected) async {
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

  String phoneOrderSelectDatetimesm = "";
  DateTime? phoneOrderSelectDatetime;
  phoneDateSelected(String pickedDate) {
    phoneOrderSelectDatetimesm = pickedDate;
    notifyListeners();
  }

  TextEditingController searchControllerSalesMan = TextEditingController();
  Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetailsforSalesmgr(
      String route, String regionId, String query) async {
    print("jnfjffnfnjfnfjfnfjn : " + route);
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchPhoneOrCustomerIdForDetailsforSalesmgr',
    );
    try {
      final phoneSnapshot = await db
          .collection('CUSTOMERS')
          // .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE", isEqualTo: route)
          .where('CUSTOMER_PHONE', isEqualTo: query.trim())
          // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
          // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
          .get();
      session.trackRead("CUSTOMERS","ROUTE == $route && CUSTOMER_PHONE == $query",phoneSnapshot.size);
      if (phoneSnapshot.docs.first.exists) {
        debugPrint('Customer with phone  exist');
        try {
          return CustomerDetailsModel.fromMap(
              phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
        } catch (e) {}
      } else {
        debugPrint('Customer with phone does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
    return null;
  }

  int phoneOrderDsrSaleCountSM = 0;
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

  createPhoneOrderBySalesManager(
      CustomerDetailsModel customerData,
      String addedById,
      String addedByName,
      String addedByPhone,
      String fromWhere,
      String addedRegion) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'createPhoneOrderBySalesManager',
    );
    try {
    HashMap<String, Object> phoneMap = HashMap();
    String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";
    phoneMap["PHONE_ORDER_ID"] = key;
    phoneMap["ADDED_DATE"] = DateTime.now();
    phoneMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
    phoneMap["CUSTOMER_NAME"] = customerData.customerName;
    phoneMap["CUSTOMER_PHONE"] = customerData.customerPhone;
    phoneMap["CUSTOMER_ID"] = customerData.customerId;
    phoneMap["CUSTOMER_CODE"] = customerData.customerCode;
    phoneMap["CUSTOMER_PRICE"] = customerData.customerPrice;
    phoneMap["CUSTOMER_CATEGORY"] = customerData.classification;
    phoneMap["DSR_BOTTLE"] = customerData.requiredBottles;
    phoneMap["BUILDING_NAME"] = customerData.buildingName;
    phoneMap["BUILDING_NUMBER"] = customerData.buildingNumber;
    phoneMap["FLOOR"] = customerData.floor;
    phoneMap["ROOM_NUMBER"] = customerData.roomNumber;
    phoneMap["REGION"] = customerData.region;
    phoneMap["REGION_ID"] = customerData.regionId;
    phoneMap["ROUTE_NUMBER"] = addedRegion;
    phoneMap["DELIVERED_TIME_CREATED"] = "YES";

    phoneMap["ORDER_BY_DATE"] = phoneOrderSelectDatetime!;
    phoneMap["ORDER_BY_DATE_MILLI"] =
        phoneOrderSelectDatetime!.millisecondsSinceEpoch;
    phoneMap["ORDER_BY_NAME"] = addedByName;
    phoneMap["ORDER_BY_ID"] = addedById;
    phoneMap["ORDER_BY_PHONE"] = addedByPhone;
    phoneMap["ORDER_BY_DESIGNATION"] = fromWhere;
    phoneMap["FIVE_GALLON_BOTTLE"] = phoneOrderDsrSaleCountSM;
    phoneMap["CUSTOMER_LATITUDE"] = customerData.latitude;
    phoneMap["CUSTOMER_LONGITUDE"] = customerData.longitude;
    phoneMap["PHONE_ORDER_STATUS"] = "PENDING";
    phoneMap["DND_STATUS"] = customerData.dndStatus;
    phoneMap["CUSTOMER_STATUS"] = customerData.customerStatus;
    await db.collection("PHONE_ORDERS").doc(key).set({
      ...phoneMap,
      "VIEWED_BY": null,
    });
    notifyListeners();
    } finally {
      session.end();
    }
  }

  void fetchBasedOnCategory({
    required String category,
    required String from,
    required String whereFrom,
    required String route,
    required String userId,
  }) {
    print(category + "category ");
    print(from + " uuuuuuuuuuuuuu");
    final status = category.toUpperCase();
    print('$status ffff $route gfffffff $userId');

    if (from == 'Salesman') {
      fetchPhoneOrdersForSalesMan(route, status, userId);
    } else if (whereFrom == 'salesExecutive') {
      fetchPhoneOrdersForSalesExecutive(status.toUpperCase(), userId);
      // fetchPhoneOrdersForSalesManagerByRegion(route, status, userId);
    } else {
      fetchPhoneOrdersForSalesManagerByRoute(route, status, userId);
    }
  }

  bool isLoadingPhoneOrder = false;
  List<SalesManagerPhoneOrderModel> saleManagerPhoneOrdersList = [];
  List<SalesManagerPhoneOrderModel> filterSaleManagerPhoneOrdersList = [];
  Future<void> markOrdersAsViewedForSm(String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markOrdersAsViewedForSm',
    );
    try {
    print("trrrrrrrrrrrrrrrrrrr $userId");
    WriteBatch batch = FirebaseFirestore.instance.batch();
    for (var order in saleManagerPhoneOrdersList) {
      print("mkdmkvodvonvo ${order.phoneOrderId}");
      DocumentReference orderRef =
          db.collection("PHONE_ORDERS").doc(order.phoneOrderId);
      batch.update(orderRef, {
        "VIEWED_BY":
            FieldValue.arrayUnion([userId]) // Add user ID to viewed list
      });
    }
    await batch.commit();
    session.trackUpdate("PHONE_ORDERS", "VIEWED_BY == $userId", saleManagerPhoneOrdersList.length);
    } finally {
      session.end();
    }
  }

  int driverPhoneOrderCount = 0;
  int get phoneOrderCount => saleManagerPhoneOrdersList.length;

  int unseenNotificationsCount = 0;

  StreamSubscription? _userNotificationsSub;

  listenToUnseenNotificationCount(
      String routeNumber, String regionId, String userId) {
    _userNotificationsSub?.cancel();
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final userStream = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        // .where("VIEWED_BY", arrayContains: userId)
        .snapshots();
    _userNotificationsSub = userStream.listen((userSnapshot) {
      _updateUnseenCount(
        userId,
        userSnapshot.docs,
      );
      print(userSnapshot.docs.length);
      print("sderftgyhujik");
    });
  }

  void _updateUnseenCount(String userId, List<DocumentSnapshot>? userDocs) {
    if (userDocs != null) _latestUserDocs = userDocs;

    final combined = {
      ...?_latestUserDocs,
    };

    int count = 0;

    for (var doc in combined) {
      final data = doc.data() as Map<String, dynamic>?;

      if (data == null) continue;

      // Safely access "VIEWED_BY"
      final viewers =
          (data["VIEWED_BY"] is List) ? List.from(data["VIEWED_BY"]) : [];

      if (!viewers.contains(userId)) {
        count++;
      }
    }

    unseenNotificationsCount = count;
    print(unseenNotificationsCount);
    print("unseenNotificationsCount");
    notifyListeners();
  }

  List<DocumentSnapshot> _latestUserDocs = [];

  clearPhoneOrderCount() {
    unseenNotificationsCount = 0;
    notifyListeners();
  }

  fetchPhoneOrdersForSalesManagerByRoute(
      String routeNumber, String orderStatus, String id) async {
    print(
        "Fetching phone orders for route: $routeNumber, status: $orderStatus, id: $id");
    isLoadingPhoneOrder = true;
    saleManagerPhoneOrdersList.clear();
    filterSaleManagerPhoneOrdersList.clear();
    notifyListeners(); // Notify UI to show loader and clear list

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrdersForSalesManagerByRoute',
    );
    try {
      final querySnapshot;
      switch (orderStatus) {
        case "PENDING":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS","PHONE_ORDER_STATUS == $orderStatus && ROUTE_NUMBER == $routeNumber && ADDED_DATE >= $firstDate && ADDED_DATE <= $endDate",querySnapshot.size);
          break;
        case "COMPLETED":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS","ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && COMPLETED_BY_DATE >= $firstDate && COMPLETED_BY_DATE <= $endDate",querySnapshot.size);
          break;
        case "CANCELLED":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS","ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && CANCELLED_DATE >= $firstDate && CANCELLED_DATE <= $endDate",querySnapshot.size);
          break;
        default:
          print("Invalid order status: $orderStatus");
          isLoadingPhoneOrder = false;
          notifyListeners();
          return;
      }

      print("QuerySnapshot docs: ${querySnapshot.docs.length}");

      if (querySnapshot.docs.isNotEmpty) {
        saleManagerPhoneOrdersList.clear();
        filterSaleManagerPhoneOrdersList.clear();
        for (var element in querySnapshot.docs) {
          Map<dynamic, dynamic> map = element.data();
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
            case "CANCELLED":
              dateTimeString = "CANCELLED_DATE";
              break;
          }
          if (map.containsKey(dateTimeString) &&
              map[dateTimeString] is Timestamp) {
            dateTime = (map[dateTimeString] as Timestamp).toDate();
          }

          saleManagerPhoneOrdersList.add(SalesManagerPhoneOrderModel(
            map["PHONE_ORDER_ID"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["PHONE_ORDER_STATUS"] ?? "",
            map["REGION"] ?? "",
            map["REGION_ID"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["FLOOR"] ?? "",
            map["DELIVERY_TIME"] ?? "",
            map["CUSTOMER_STATUS"] ?? "",
            map["DND_STATUS"] ?? "",
            orderDate,
            map['FIVE_GALLON_BOTTLE'] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            map["REASON"] ?? '',
            map["CANCELLATION_TYPE"] ?? '',
            dateTime,
            map["WHATSAPP"] ?? '',
            map["LOCATION"] ?? '',
            map["BUILDING_STREET"] ?? '',
            map["EMAIL"] ?? '',
            map["MAIN_ROAD"] ?? '',
            map["ADDED_BY"] ?? '',
            map["LATITUDE"]?.toString() ?? '',
            map["LONGITUDE"]?.toString() ?? '',
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
          ));
        }
        filterSaleManagerPhoneOrdersList = saleManagerPhoneOrdersList;
        print("Updated list length: ${saleManagerPhoneOrdersList.length}");
      } else {
        print("No documents found for status: $orderStatus");
      }
    } catch (e) {
      print("Error fetching phone orders: $e");
    } finally {
      session.end();
    }

    isLoadingPhoneOrder = false;
    notifyListeners(); // Always notify listeners to stop loader
  }

  fetchPhoneOrdersForSalesMan(
      String routeNumber, String orderStatus, String id) async {
    print(
        "Fetching phone orders for route: $routeNumber, status: $orderStatus, id: $id");
    final prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route = prefs.getString('route');
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    isLoadingPhoneOrder = true;
    saleManagerPhoneOrdersList.clear();
    filterSaleManagerPhoneOrdersList.clear();
    notifyListeners(); // Notify UI to show loader and clear list

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrdersForSalesMan',
    );
    try {
      List<QueryDocumentSnapshot<Map<String, dynamic>>> queryDocs = [];
      switch (orderStatus) {
        case "PENDING":
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "PHONE_ORDER_STATUS == $orderStatus && ROUTE_NUMBER == $routeNumber && ADDED_DATE >= $firstDate && ADDED_DATE <= $endDate", snapshot.size);
          final rescheduleSnapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == Rescheduled && PHONE_ORDER_RESCHEDULED_DATE_TIME >= $firstDate && PHONE_ORDER_RESCHEDULED_DATE_TIME <= $endDate", rescheduleSnapshot.size);

          queryDocs = [...rescheduleSnapshot.docs, ...snapshot.docs];

          break;
        case "COMPLETED":
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && COMPLETED_BY_DATE >= $firstDate && COMPLETED_BY_DATE <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
          break;
        case "RESCHEDULED":
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == Rescheduled && PHONE_ORDER_RESCHEDULED_DATE_TIME >= $firstDate && PHONE_ORDER_RESCHEDULED_DATE_TIME <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
          break;
        default:
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && CANCELLED_DATE >= $firstDate && CANCELLED_DATE <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
      }

      if (queryDocs.isNotEmpty) {
        saleManagerPhoneOrdersList.clear();
        filterSaleManagerPhoneOrdersList.clear();
        for (var element in queryDocs) {
          Map<dynamic, dynamic> map = element.data();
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
            case "CANCELLED":
              dateTimeString = "CANCELLED_DATE";
              break;
          }
          if (map.containsKey(dateTimeString) &&
              map[dateTimeString] is Timestamp) {
            dateTime = (map[dateTimeString] as Timestamp).toDate();
          }

          saleManagerPhoneOrdersList.add(SalesManagerPhoneOrderModel(
            map["PHONE_ORDER_ID"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["PHONE_ORDER_STATUS"] ?? "",
            map["REGION"] ?? "",
            map["REGION_ID"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["FLOOR"] ?? "",
            map["DELIVERY_TIME"] ?? "",
            map["CUSTOMER_STATUS"] ?? "",
            map["DND_STATUS"] ?? "",
            orderDate,
            map['FIVE_GALLON_BOTTLE'] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            map["REASON"] ?? '',
            map["CANCELLATION_TYPE"] ?? '',
            dateTime,
            map["WHATSAPP"] ?? '',
            map["LOCATION"] ?? '',
            map["BUILDING_STREET"] ?? '',
            map["EMAIL"] ?? '',
            map["MAIN_ROAD"] ?? '',
            map["ADDED_BY"] ?? '',
            map["LATITUDE"]?.toString() ?? '',
            map["LONGITUDE"]?.toString() ?? '',
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
          ));
        }
        filterSaleManagerPhoneOrdersList = saleManagerPhoneOrdersList;
        print("Updated list length: ${saleManagerPhoneOrdersList.length}");
      } else {
        print("No documents found for status: $orderStatus");
      }
    } catch (e) {
      print("Error fetching phone orders: $e");
    } finally {
      session.end();
    }

    isLoadingPhoneOrder = false;
    notifyListeners(); // Always notify listeners to stop loader
  }

  fetchPhoneOrdersForSalesExecutive(String orderStatus, String userId) async {
    print("Fetching phone orders for route: status: $orderStatus, id: $userId");
    final prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    isLoadingPhoneOrder = true;
    saleManagerPhoneOrdersList.clear();
    filterSaleManagerPhoneOrdersList.clear();
    notifyListeners(); // Notify UI to show loader and clear list

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    List<QueryDocumentSnapshot<Map<String, dynamic>>> queryDocs = [];
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrdersForSalesExecutive',
    );
    try {
      switch (orderStatus) {
        case "PENDING":
          final pendingQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "PHONE_ORDER_STATUS == $orderStatus && ROUTE_NUMBER == $routeNumber && ADDED_DATE >= $firstDate && ADDED_DATE <= $endDate", pendingQuery.size);

          final rescheduledQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "Rescheduled")
              .where('PHONE_ORDER_DELIVERY_DATE',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_DELIVERY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_DELIVERY_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == Rescheduled && PHONE_ORDER_DELIVERY_DATE >= $firstDate && PHONE_ORDER_DELIVERY_DATE <= $endDate", rescheduledQuery.size);

          queryDocs = [
            ...pendingQuery.docs,
            ...rescheduledQuery.docs,
          ];
          break;
        case "COMPLETED":
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && COMPLETED_BY_DATE >= $firstDate && COMPLETED_BY_DATE <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
          break;
        case "RESCHEDULED":
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == Rescheduled && PHONE_ORDER_RESCHEDULED_DATE_TIME >= $firstDate && PHONE_ORDER_RESCHEDULED_DATE_TIME <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
          break;
        default:
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && CANCELLED_DATE >= $firstDate && CANCELLED_DATE <= $endDate", snapshot.size);
          queryDocs = snapshot.docs;
      }

      if (queryDocs.isNotEmpty) {
        saleManagerPhoneOrdersList.clear();
        filterSaleManagerPhoneOrdersList.clear();
        for (var element in queryDocs) {
          Map<dynamic, dynamic> map = element.data();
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
            case "CANCELLED":
              dateTimeString = "CANCELLED_DATE";
              break;
          }
          if (map.containsKey(dateTimeString) &&
              map[dateTimeString] is Timestamp) {
            dateTime = (map[dateTimeString] as Timestamp).toDate();
          }

          saleManagerPhoneOrdersList.add(SalesManagerPhoneOrderModel(
            map["PHONE_ORDER_ID"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["PHONE_ORDER_STATUS"] ?? "",
            map["REGION"] ?? "",
            map["REGION_ID"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["FLOOR"] ?? "",
            map["DELIVERY_TIME"] ?? "",
            map["CUSTOMER_STATUS"] ?? "",
            map["DND_STATUS"] ?? "",
            orderDate,
            map['FIVE_GALLON_BOTTLE'] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            map["REASON"] ?? '',
            map["CANCELLATION_TYPE"] ?? '',
            dateTime,
            map["WHATSAPP"] ?? '',
            map["LOCATION"] ?? '',
            map["BUILDING_STREET"] ?? '',
            map["EMAIL"] ?? '',
            map["MAIN_ROAD"] ?? '',
            map["ADDED_BY"] ?? '',
            map["LATITUDE"]?.toString() ?? '',
            map["LONGITUDE"]?.toString() ?? '',
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
          ));
        }
        filterSaleManagerPhoneOrdersList = saleManagerPhoneOrdersList;
        print("Updated list length: ${saleManagerPhoneOrdersList.length}");
      } else {
        print("No documents found for status: $orderStatus");
      }
    } catch (e) {
      print("Error fetching phone orders: $e");
    } finally {
      session.end();
    }

    isLoadingPhoneOrder = false;
    notifyListeners(); // Always notify listeners to stop loader
  }

  fetchPhoneOrdersForSalesManagerByRegion(
      String routeNumber, String orderStatus, String id) async {
    print(
        "Fetching phone orders for region: $routeNumber, status: $orderStatus, id: $id");
    isLoadingPhoneOrder = true;

    saleManagerPhoneOrdersList.clear();
    filterSaleManagerPhoneOrdersList.clear();
    notifyListeners();

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    print("Date Range: $firstDate to $endDate");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrdersForSalesManagerByRegion',
    );
    try {
      final querySnapshot;
      switch (orderStatus) {
        case "PENDING":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where("ORDER_BY_ID", isEqualTo: id)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
              .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && ADDED_DATE >= $firstDate && ADDED_DATE <= $endDate", querySnapshot.size);
          break;
        case "COMPLETED":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where("ORDER_BY_ID", isEqualTo: id)
              .where("COMPLETED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
              .where("COMPLETED_BY_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && COMPLETED_BY_DATE >= $firstDate && COMPLETED_BY_DATE <= $endDate", querySnapshot.size);
          break;
        case "CANCELLED":
          querySnapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where("ORDER_BY_ID", isEqualTo: id)
              .where("CANCELLED_DATE", isGreaterThanOrEqualTo: firstDate)
              .where("CANCELLED_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          session.trackRead("PHONE_ORDERS", "ROUTE_NUMBER == $routeNumber && PHONE_ORDER_STATUS == $orderStatus && CANCELLED_DATE >= $firstDate && CANCELLED_DATE <= $endDate", querySnapshot.size);
          break;
        default:
          print("Invalid order status: $orderStatus");
          isLoadingPhoneOrder = false;
          notifyListeners();
          return;
      }

      print("Query Snapshot Size: ${querySnapshot.docs.length}");

      if (querySnapshot.docs.isNotEmpty) {
        saleManagerPhoneOrdersList.clear();
        filterSaleManagerPhoneOrdersList.clear();
        for (var element in querySnapshot.docs) {
          Map<dynamic, dynamic> map = element.data();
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
            case "CANCELLED":
              dateTimeString = "CANCELLED_DATE";
              break;
          }

          if (map.containsKey(dateTimeString) &&
              map[dateTimeString] is Timestamp) {
            dateTime = (map[dateTimeString] as Timestamp).toDate();
          }

          saleManagerPhoneOrdersList.add(SalesManagerPhoneOrderModel(
            map["PHONE_ORDER_ID"] ?? "",
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["PHONE_ORDER_STATUS"] ?? "",
            map["REGION"] ?? "",
            map["REGION_ID"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["FLOOR"] ?? "",
            map["DELIVERY_TIME"] ?? "",
            map["CUSTOMER_STATUS"] ?? "",
            map["DND_STATUS"] ?? "",
            orderDate,
            map['FIVE_GALLON_BOTTLE'] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            map["REASON"] ?? '',
            map["CANCELLATION_TYPE"] ?? '',
            dateTime,
            map["WHATSAPP"] ?? '',
            map["LOCATION"] ?? '',
            map["BUILDING_STREET"] ?? '',
            map["EMAIL"] ?? '',
            map["MAIN_ROAD"] ?? '',
            map["ADDED_BY"] ?? '',
            map["LATITUDE"]?.toString() ?? '',
            map["LONGITUDE"]?.toString() ?? '',
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
          ));
        }

        filterSaleManagerPhoneOrdersList = saleManagerPhoneOrdersList;
        print("Updated list length: ${saleManagerPhoneOrdersList.length}");
      } else {
        print("No documents found for the given query.");
      }
    } catch (e) {
      print("Error fetching phone orders: $e");
    } finally {
      session.end();
    }

    isLoadingPhoneOrder = false;
    notifyListeners();
  }

  List<CancelledDsrModelForSalesManager> cancelledDsrList = [];
  List<CancelledDsrModelForSalesManager> filterCancelledDsrList = [];
  bool cancelledDsrLoader = false;
  fetchCancelledDsr(
      DateTime startDate, DateTime endDate, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledDsr',
    );
    try {
    cancelledDsrLoader = true;
    cancelledDsrList.clear();
    filterCancelledDsrList.clear();

    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final querySnapshot = await db
        .collection('BILLS')
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ORDER_TYPE", isEqualTo: "DSR")
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .get();
    session.trackRead("BILLS", "STATUS == CANCELLED && REGION_ID == $regionId && ORDER_TYPE == DSR && ADDED_BY_DATE >= $startOfDay && ADDED_BY_DATE <= $endOfDay", querySnapshot.size);
    if (querySnapshot.docs.isNotEmpty) {
      cancelledDsrList.clear();
      filterCancelledDsrList.clear();
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;
        DateTime addedDate = DateTime.now();

        // if (map['ADDED_BY_DATE'] != null) {
        //   Timestamp timestamp = map['ADDED_BY_DATE'];
        //   addedDate = timestamp.toDate();
        // }
        if (map['ADDED_BY_DATE'] != null) {
          final raw = map['ADDED_BY_DATE'];
          if (raw is Timestamp) {
            addedDate = raw.toDate();
          } else if (raw is String) {
            addedDate = DateTime.tryParse(raw) ?? DateTime.now();
          }
        }

        cancelledDsrList.add(CancelledDsrModelForSalesManager(
          element.id,
          map["CUSTOMER_CATEGORY"] ?? "",
          map["CANCELLATION_TYPE"] ?? "",
          map["REASON"] ?? "",
          map["BUILDING_NAME"] ?? "",
          map["BUILDING_ID"] ?? "",
          map["BUILDING_NUMBER"] ?? "",
          map["FLOOR"] ?? "",
          map["ROOM_NUMBER"] ?? "",
          map["REGION"] ?? "",
          map["REGION_ID"] ?? "",
          map["ROUTE_NUMBER"] ?? "",
          (map["DSR_BOTTLES"] is int)
              ? map["DSR_BOTTLES"]
              : (map["DSR_BOTTLES"] as num).toInt(),
          (map["CUSTOMER_PRICE"] is double)
              ? map["CUSTOMER_PRICE"]
              : (map["CUSTOMER_PRICE"] as num).toDouble(),
          map["CUSTOMER_ID"] ?? '',
          map["CUSTOMER_NAME"] ?? '',
          map["CUSTOMER_PHONE"] ?? '',
          addedDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] ?? [],
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          "", // salesexecutive is missing
          map["SALES_EXECUTIVE_REMARK"] ?? "",
          map["LATITUDE"] ?? "",
          map["LONGITUDE"] ?? "",
          map["ADDED_BY_ID"] ?? "",

          map["CUSTOMER_RESPONSE"] ?? "",
          map["CUSTOMER_RESPONSE_UPDATE_BY"] ?? "",
          map["CUSTOMER_RESPONSE_UPDATE_PHONE"] ?? "",
          map["CUSTOMER_RESPONSE_UPDATE_ID"] ?? "",
          map["CUSTOMER_RESPONSE_UPDATE_DATE"] ?? Timestamp.now(),
        ));
      }
    }

    filterCancelledDsrList = cancelledDsrList;
    print("Total cancelled DSRs: ${cancelledDsrList.length}");
    cancelledDsrLoader = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  cancelledDsrFilterRouteWise(String sortedValue, String sortedType) {
    if (sortedValue == "All") {
      filterCancelledDsrList = cancelledDsrList;
    } else {
      if (sortedType == 'route') {
        print('dfhbbbfhdfh');
        filterCancelledDsrList = cancelledDsrList
            .where((e) => e.routeNumber == sortedValue)
            .toSet()
            .toList();
      } else {
        print('fjhdsgfvdgf');
        filterCancelledDsrList = cancelledDsrList
            .where((e) => e.addedById == sortedValue)
            .toSet()
            .toList();
      }
    }
    notifyListeners();
  }

  List<MissingAndExcessModel> missingProductsList = [];
  int totalMissingRequestsCount = 0;
  int totalCompanyAdjustedCount = 0;
  int totalPendingCount = 0;
  int totalApprovedCount = 0;
  int totalRejectCount = 0;
  bool isLoadingMissing = false;
  Future<void> fetchMissingProducts(
      DateTime? startDate,
      DateTime? endDate,
      String regionId,
      String sortedValue,
      String sortedType,
      String status) async {
    isLoadingMissing = true;
    notifyListeners();
    totalMissingRequestsCount = 0;
    totalCompanyAdjustedCount = 0;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingProducts',
    );
    try {
      missingProductsList.clear();
      var querySnapshot;

      if (startDate != null && endDate != null) {
        Query countQuery = db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
            .where("TYPE", isEqualTo: "Shortage");

        if (sortedValue != "All" && sortedValue.isNotEmpty) {
          if (sortedType == 'route') {
            countQuery =
                countQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
          } else {
            countQuery = countQuery.where("ADDED_BY", isEqualTo: sortedValue);
          }
        }

        countQuery = countQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);

        final results = await Future.wait([
          countQuery.count().get(),
          db
              .collection('SHORTAGE_OR_EXCESS')
              .where("REGION_ID", isEqualTo: regionId)
              .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
              .where("APPROVAL_REQUEST_DATE", isGreaterThanOrEqualTo: startDate)
              .where("APPROVAL_REQUEST_DATE", isLessThanOrEqualTo: endDate)
              .count()
              .get(),
        ]);
        totalMissingRequestsCount = results[0].count ?? 0;
        totalCompanyAdjustedCount = results[1].count ?? 0;
        session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && APPROVAL_STATUS == $status && TYPE == Shortage", 1);
        session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && APPROVAL_STATUS == $status && TYPE == Shortage", 1);
      }
      notifyListeners();

      Query query = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
          .where("TYPE", isEqualTo: "Shortage");

      if (sortedValue != "All" && sortedValue.isNotEmpty) {
        if (sortedType == 'route') {
          query = query.where("ROUTE_NUMBER", arrayContains: sortedValue);
        } else {
          query = query.where("ADDED_BY", isEqualTo: sortedValue);
        }
      }

      if (startDate != null && endDate != null) {
        query = query
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      querySnapshot = await query.get();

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
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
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
                  (item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        var model = MissingAndExcessModel(
          data["ADDED_BY_NAME"] ?? "",
          doc.id,
          routeNumber,
          data["ORDER_STATUS"] ?? "",
          data["TYPE"] ?? "",
          data["APPROVAL_STATUS"] ?? "",
          productList,
          addedDate,
        );
        missingProductsList.add(model);
        setInitialQuantities(model);
      }
      isLoadingMissing = false;
      notifyListeners();
    } catch (e, stacktrace) {
      debugPrint('Error in fetchMissingAndExcess: $e');
    } finally {
      session.end();
    }
  }

  // Future<void> fetchMissingCounts(DateTime? startDate, DateTime? endDate,
  //     String regionId, String sortedValue, String sortedType) async {
  //   try {
  //     var pendingQuery = db
  //         .collection('SHORTAGE_OR_EXCESS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("APPROVAL_STATUS", isEqualTo: "PENDING")
  //         .where("TYPE", isEqualTo: "Shortage");

  //     var approvedQuery = db
  //         .collection('SHORTAGE_OR_EXCESS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
  //         .where("TYPE", isEqualTo: "Shortage");

  //     var rejectQuery = db
  //         .collection('SHORTAGE_OR_EXCESS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("APPROVAL_STATUS", isEqualTo: "REJECT")
  //         .where("TYPE", isEqualTo: "Shortage");

  //     if (sortedValue != "All" && sortedValue.isNotEmpty) {
  //       if (sortedType == "route") {
  //         pendingQuery =
  //             pendingQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
  //         approvedQuery =
  //             approvedQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
  //         rejectQuery =
  //             rejectQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
  //       } else {
  //         pendingQuery = pendingQuery.where("ADDED_BY", isEqualTo: sortedValue);
  //         approvedQuery =
  //             approvedQuery.where("ADDED_BY", isEqualTo: sortedValue);
  //         rejectQuery = rejectQuery.where("ADDED_BY", isEqualTo: sortedValue);
  //       }
  //     }

  //     if (startDate != null && endDate != null) {
  //       pendingQuery = pendingQuery
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //       approvedQuery = approvedQuery
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //       rejectQuery = rejectQuery
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
  //     }

  //     final results = await Future.wait([
  //       pendingQuery.count().get(),
  //       approvedQuery.count().get(),
  //       rejectQuery.count().get()
  //     ]);

  //     totalPendingCount = results[0].count ?? 0;
  //     totalApprovedCount = results[1].count ?? 0;
  //     totalRejectCount = results[2].count ?? 0;

  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error fetching counts: $e");
  //   }
  // }

  Future<void> fetchMissingCounts(DateTime? startDate, DateTime? endDate,
      String regionId, String sortedValue, String sortedType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingCounts',
    );
    try {
      // Log the initial state and parameters
      debugPrint("==================================================");
      debugPrint("[fetchMissingCounts] Process Started");
      debugPrint(
          "Parameters -> regionId: $regionId | sortedValue: $sortedValue | sortedType: $sortedType | startDate: $startDate | endDate: $endDate");
      debugPrint("==================================================");

      var pendingQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("TYPE", isEqualTo: "Shortage");

      var approvedQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
          .where("TYPE", isEqualTo: "Shortage");

      var rejectQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "REJECT")
          .where("TYPE", isEqualTo: "Shortage");

      if (sortedValue != "All" && sortedValue.isNotEmpty) {
        if (sortedType == "route") {
          pendingQuery =
              pendingQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
          approvedQuery =
              approvedQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
          rejectQuery =
              rejectQuery.where("ROUTE_NUMBER", arrayContains: sortedValue);
        } else {
          pendingQuery = pendingQuery.where("ADDED_BY", isEqualTo: sortedValue);
          approvedQuery =
              approvedQuery.where("ADDED_BY", isEqualTo: sortedValue);
          rejectQuery = rejectQuery.where("ADDED_BY", isEqualTo: sortedValue);
        }
      }

      if (startDate != null && endDate != null) {
        pendingQuery = pendingQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        approvedQuery = approvedQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        rejectQuery = rejectQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      debugPrint(
          "[fetchMissingCounts] Executing Firestore count queries parallelly...");

      final results = await Future.wait([
        pendingQuery.count().get(),
        approvedQuery.count().get(),
        rejectQuery.count().get()
      ]);

      session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && APPROVAL_STATUS == PENDING && TYPE == Shortage", 1);
      session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && APPROVAL_STATUS == APPROVED && TYPE == Shortage", 1);
      session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && APPROVAL_STATUS == REJECT && TYPE == Shortage", 1);

      totalPendingCount = results[0].count ?? 0;
      totalApprovedCount = results[1].count ?? 0;
      totalRejectCount = results[2].count ?? 0;

      debugPrint("==================================================");
      debugPrint("[fetchMissingCounts] SUCCESS");
      debugPrint(
          "Results -> Pending: $totalPendingCount | Approved: $totalApprovedCount | Rejected: $totalRejectCount");
      debugPrint("==================================================");

      notifyListeners();
    } catch (e, stackTrace) {
      // Captures the full error type, message, and the exact line number where it failed
      debugPrint("==================================================");
      debugPrint("[fetchMissingCounts] CRITICAL ERROR OCCURRED");
      debugPrint("Error Type: ${e.runtimeType}");
      debugPrint("Error Message: $e");
      debugPrint("Stack Trace:\n$stackTrace");
      debugPrint("==================================================");
    } finally {
      session.end();
    }
  }

  String missingToDate = "";
  setMissingTodDate(DateTime date) {
    missingToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  clearMissingControllers() {
    missingToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDateTime = null;
    selectedRoute = "All";
    selectedType = "route";
    selectedName = "All";
    notifyListeners();
  }

  String missingFromDate = "";
  DateTime? missingFromDateTime = DateTime.now();
  setMissingFromDate(DateTime date) {
    missingToDate = "";
    missingFromDateTime = date;
    missingFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  List<MissingAndExcessModel> excessProductsList = [];
  Future<void> fetchExcessProducts(DateTime startDate, DateTime endDate,
      String regionId, String sortedValue, String sortedType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExcessProducts',
    );
    try {
      isLoadingMissing = true;
      notifyListeners();
      excessProductsList.clear();
      var querySnapshot;
      if (sortedValue == "All") {
        querySnapshot = await db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("TYPE", isEqualTo: "Excess")
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && TYPE == Excess", querySnapshot.size);
      } else {
        if (sortedType == 'route') {
          querySnapshot = await db
              .collection('SHORTAGE_OR_EXCESS')
              .where("REGION_ID", isEqualTo: regionId)
              .where("TYPE", isEqualTo: 'Excess')
              .where("ROUTE_NUMBER", arrayContains: sortedValue)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
              .get();
          session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && TYPE == Excess && ROUTE_NUMBER == $sortedValue", querySnapshot.size);
        } else {
          querySnapshot = await db
              .collection('SHORTAGE_OR_EXCESS')
              .where("REGION_ID", isEqualTo: regionId)
              .where("TYPE", isEqualTo: 'Excess')
              .where("ADDED_BY", isEqualTo: sortedValue)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
              .get();
          session.trackRead("SHORTAGE_OR_EXCESS", "REGION_ID == $regionId && TYPE == Excess && ADDED_BY == $sortedValue", querySnapshot.size);
        }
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
        } else {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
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
            data["ADDED_BY_NAME"] ?? "",
            doc.id,
            routeNumber,
            data["ORDER_STATUS"] ?? "",
            data["TYPE"] ?? "",
            data["APPROVAL_STATUS"] ?? "",
            productList,
            addedDate,
          ),
        );
      }
      isLoadingMissing = false;
      notifyListeners();
    } catch (e) {
      debugPrint('failed to fetch excess products: $e');
    } finally {
      session.end();
    }
  }

  Future<void> approveMissingRequest(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'approveMissingRequest',
    );
    try {
      await FirebaseFirestore.instance
          .collection('SHORTAGE_OR_EXCESS')
          .doc(docId)
          .set({
        'APPROVAL_STATUS': 'APPROVED',
      }, SetOptions(merge: true));
    session.trackWrite("SHORTAGE_OR_EXCESS", docId, 1);
    } catch (e) {} finally {
      session.end();
    }
  }

  String excessToDate = "";
  setExcessTodDate(DateTime date) {
    excessToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  clearExcessControllers() {
    excessToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDateTime = null;
    selectedRoute = "All";
    selectedType = "route";
    selectedName = "All";
    notifyListeners();
  }

  String excessFromDate = "";
  DateTime? excessFromDateTime = DateTime.now();
  setExcessFromDate(DateTime date) {
    excessToDate = "";
    excessFromDateTime = date;
    excessFromDate = DateFormat('dd-MM-yyyy').format(date);
    print("ddddddddddddd  : $excessFromDate");
    notifyListeners();
  }

  ///  product wise sales report

  String salesReportFromDate = "";
  DateTime? salesReportFromDateTime = DateTime.now();
  DateTime? salesReportToDateTime = DateTime.now();
  String salesReportToDate = "";
  setSalesReportFromDate(DateTime date) {
    salesReportToDate = "";
    salesReportFromDateTime = date;
    salesReportFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String _focReportDate = "";
  String get focReportDate => _focReportDate;
  DateTime? _focReportFromDateTime;
  DateTime? get focReportFromDateTime => _focReportFromDateTime;

  void setFocReportDate(DateTime date) {
    _focReportFromDateTime = date;
    _focReportDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  resetFocDate() {
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    salesReportFromDate = DateFormat('dd-MM-yyyy').format(day);
    salesReportToDate = DateFormat('dd-MM-yyyy').format(day);
    salesReportFromDateTime = firstDate;
    salesReportToDateTime = endDate;
    _focReportDate = DateFormat('dd-MM-yyyy').format(day);
    _focReportFromDateTime = firstDate;
    notifyListeners();
  }

  setSalesReportToDate(DateTime date) {
    salesReportToDateTime = date;
    salesReportToDate = DateFormat('dd-MM-yyyy').format(date);

    notifyListeners();
  }

  num fiveGallonBottleCountForSm = 0;
  num focBottlesCountForSm = 0;
  num mFocBottlesCountForSm = 0;

  double totalPriceAmount = 0;
  List<ProductDetail> productReportPetBottlesForSm = [];
  List<ProductDetail> productReportAccessoriesForSm = [];
  List<ProductDetail> others = [];
  List<CouponDetailsModelNew> productReportCoupons = [];
  bool productReportIsLoadingForSm = false;

  int _safeIntConversion(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is num) return value.toInt();
    if (value is String) {
      return int.tryParse(value.trim()) ??
          (double.tryParse(value.trim())?.toInt() ?? 0);
    }
    return 0;
  }

  double fiveGallonPriceForSm = 0.0;

//   Future<void> fetchProductSalesReportForSm({
//     required String regionId,
//     required String regionName,
//     required DateTime startDate,
//     required DateTime endDate,
//     String routeNumber = '',
//   }) async {
//     try {
//       // Store region context for filter re-triggers
//       _productWiseSalesReportRegionId = regionId;
//       _productWiseSalesReportRegionName = regionName;
//
//       productReportIsLoadingForSm = true;
//       productReportPetBottlesForSm.clear();
//       productReportAccessoriesForSm.clear();
//       others.clear();
//       fiveGallonBottleCountForSm = 0;
//       focBottlesCountForSm = 0;
//       mFocBottlesCountForSm = 0;
//       totalPriceAmount = 0;
//       notifyListeners();
//
//       final startOfDay = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
//       final endOfDay = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
//
//       // print("Fetching Pet Bottles and Accessories from PRODUCTS...");
//       final productCategories = await db.collection("PRODUCTS").where(
//           "PRODUCT_CATEGORY_NAME",
//           whereIn: ['Pet Bottles', 'Accessories', 'Others']).get();
//
//       final petBottlesMap = <String, ProductDetail>{};
//       final accessoriesMap = <String, ProductDetail>{};
//       final othersMap = <String, ProductDetail>{};
//       final productPricesMap = <String, double>{};
//
//       // print("Found ${productCategories.docs.length} products");
//
//       for (var doc in productCategories.docs) {
//         final category = doc['PRODUCT_CATEGORY_NAME'];
//         final id = doc['PRODUCT_ID'];
//         final name = doc['PRODUCT_NAME'];
//         final image = doc['PRODUCT_IMAGE'] ?? '';
//
//         // Extract region price from PRODUCT_PRICE map
//         final productPriceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;
//         double regionPrice = 0.0;
//
//         if (productPriceMap != null &&
//             productPriceMap.containsKey(regionName)) {
//           final regionPriceData =
//               productPriceMap[regionName] as Map<String, dynamic>?;
//           if (regionPriceData != null) {
//             regionPrice = (regionPriceData['PRICE'] ?? 0.0).toDouble();
//           }
//         }
//
//         // Store the region price for this product
//         productPricesMap[id] = regionPrice;
//
//         print("Product: $name | Region Price: $regionPrice");
//
//         final detail = ProductDetail(
//           productId: id,
//           productName: name,
//           imageUrl: image,
//           count: 0,
//           productTotal: 0,
//         );
//
//         if (category == 'Pet Bottles') {
//           petBottlesMap[id] = detail;
//         } else if (category == 'Accessories') {
//           accessoriesMap[id] = detail;
//         } else if (category == 'Others') {
//           othersMap[id] = detail;
//         }
//       }
//
//       // print("Fetching Five Gallon Bottle region price...");
//       final fiveGallonBottleSnapshot = await db
//           .collection("PRODUCTS")
//           .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
//           .get();
//
//       double fiveGallonPrice = 0.0;
//       if (fiveGallonBottleSnapshot.docs.isNotEmpty) {
//         final fiveGallonDoc = fiveGallonBottleSnapshot.docs.first;
//         final fiveGallonPriceMap =
//             fiveGallonDoc['PRODUCT_PRICE'] as Map<String, dynamic>?;
//
//         if (fiveGallonPriceMap != null &&
//             fiveGallonPriceMap.containsKey(regionName)) {
//           final regionPriceData =
//               fiveGallonPriceMap[regionName] as Map<String, dynamic>?;
//           if (regionPriceData != null) {
//             fiveGallonPrice = (regionPriceData['PRICE'] ?? 0.0).toDouble();
//           }
//         }
//       }
//       fiveGallonPriceForSm = fiveGallonPrice;
//       // print("Five Gallon Bottle Region Price: $fiveGallonPrice");
//       //fetch coupon data
//       final couponData = await db
//           .collection("COUPONS")
//           .where("REGION_ID", isEqualTo: regionId)
//           .get();
//
//       final couponDataMap = <String, CouponDetailsModelNew>{};
//
//       for (var doc in couponData.docs) {
//         productReportCoupons.clear();
//         final data = doc.data() as Map<String, dynamic>;
//         final id = data['COUPON_ID']?.toString() ?? '';
//         final name = data['NAME']?.toString() ?? '';
//         final image = data['COUPON_IMAGE']?.toString() ?? '';
//         final region = data['REGION']?.toString() ?? '';
//         final regionId = data['REGION_ID']?.toString() ?? '';
//         final description = data['DESCRIPTION']?.toString() ?? '';
//
//         final bottleCount = data['BOTTLE_COUNT'] ?? 0;
//         final leafCount = data['LEAF_COUNT'] ?? 0;
//
//         double couponPrice = 0.0;
//         final cp = data['COUPON_PRICE'];
//         if (cp is num) couponPrice = cp.toDouble();
//         if (cp is String) couponPrice = double.tryParse(cp) ?? 0;
//
//         final detail = CouponDetailsModelNew(
//           productId: id,
//           productName: name,
//           imageUrl: image,
//           count: 0,
//           productTotal: 0,
//         );
//
//         couponDataMap[id] = detail;
//       }
//
//       // Step 3: Fetch bills data
//       // print("Fetching bills data...");
//       Query<Map<String, dynamic>> billQuery = db.collection("BILLS");
//
//       billQuery = billQuery.where("REGION_ID", isEqualTo: regionId);
//       // billQuery =
//       //     billQuery.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay);
//       // billQuery =
//       //     billQuery.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//       // // Only include bills created by SALESMAN or DRIVER
//       // billQuery = billQuery
//       //     .where("ADDED_BY_DESIGNATION", whereIn: ["SALESMAN", "DRIVER"]);
//
//       // Apply route or executive filter
//
//       // if (selectedNewEnquiryRouteForProductWiseSalesReport.isNotEmpty) {
//       //   billQuery = billQuery
//       //       .where("ROUTE_NUMBER",
//       //           isEqualTo: selectedNewEnquiryRouteForProductWiseSalesReport)
//       //       .where("ADDED_BY_DESIGNATION", whereIn: ["SALESMAN", "DRIVER"]);
//       // } else if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport
//       //     .isNotEmpty) {
//       //   billQuery = billQuery.where("ADDED_BY_ID",
//       //       isEqualTo: selectedNewEnquiryExecutiveIdForProductWiseSalesReport);
//       // }
//       if (routeNumber.isNotEmpty) {
//         billQuery = billQuery
//             .where("ROUTE_NUMBER", isEqualTo: routeNumber)
//             .where("ADDED_BY_DESIGNATION", whereIn: ["SALESMAN", "DRIVER"]);
//       } else if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport
//           .isNotEmpty) {
//         billQuery = billQuery.where("ADDED_BY_ID",
//             isEqualTo: selectedNewEnquiryExecutiveIdForProductWiseSalesReport);
//       }
//       final rawBillSnapshot = await billQuery.get();
//
//       final filteredBills = rawBillSnapshot.docs.where((bill) {
//         final billData = bill.data();
//
//         DateTime? addedDate;
//
//         final dateField = billData["ADDED_BY_DATE"];
//
//         if (dateField is Timestamp) {
//           addedDate = dateField.toDate();
//         } else if (dateField is String &&
//             dateField.trim().isNotEmpty) {
//           try {
//             addedDate = DateFormat('yyyy-MM-dd HH:mm:ss')
//                 .parse(dateField);
//           } catch (e) {
//             print("Date parse error in ${bill.id}: $e");
//           }
//         }
//
//         if (addedDate == null) return false;
//
//         return !addedDate.isBefore(startDate) &&
//             !addedDate.isAfter(endDate);
//       }).toList();
//
//       filteredBills.sort((a, b) {
//         final aData = a.data();
//         final bData = b.data();
//
//         DateTime aDate = DateTime(2000);
//         DateTime bDate = DateTime(2000);
//
//         final aField = aData["ADDED_BY_DATE"];
//         final bField = bData["ADDED_BY_DATE"];
//
//         if (aField is Timestamp) {
//           aDate = aField.toDate();
//         } else if (aField is String) {
//           try {
//             aDate =
//                 DateFormat('yyyy-MM-dd HH:mm:ss').parse(aField);
//           } catch (_) {}
//         }
//
//         if (bField is Timestamp) {
//           bDate = bField.toDate();
//         } else if (bField is String) {
//           try {
//             bDate =
//                 DateFormat('yyyy-MM-dd HH:mm:ss').parse(bField);
//           } catch (_) {}
//         }
//
//         return bDate.compareTo(aDate);
//       });
//       final billSnapshot = filteredBills;
//       // final billSnapshot =
//       //     await billQuery.orderBy("ADDED_BY_DATE", descending: true).get();
//
//       // print("Found ${billSnapshot.docs.length} bills");
//
//       if (billSnapshot.isNotEmpty) {
//         for (var bill in billSnapshot) {
//           print("Processing bill ID: ${bill.id}");
//           final billData = bill.data();
//           final billId = bill.id;
// // FOC bottles
//           final focBottleCount = _safeIntConversion(billData["FOC_BOTTLES"]);
//
// // Manual FOC bottles
//           final mFocBottleCount = _safeIntConversion(billData["M_FOC_BOTTLES"]);
//
// // Store separately
//           focBottlesCountForSm += focBottleCount;
//           mFocBottlesCountForSm += mFocBottleCount;
//
// // Combined FOC for five gallon calculation
//           final totalFocBottleCount = focBottleCount + mFocBottleCount;
//
//           print(
//               "Bill $billId | FOC: $focBottleCount | M_FOC: $mFocBottleCount");
//
// // Step 4: Process Five Gallon Bottles
//           final bottleData = billData["FILLED_FIVE_GALLON_BOTTLE"];
//           final bottleCount = _safeIntConversion(bottleData);
//
// // Five gallon includes sold + all FOC
//           fiveGallonBottleCountForSm += (bottleCount + totalFocBottleCount);
//
//           final customerPrice =
//               double.tryParse(billData["CUSTOMER_PRICE"]?.toString() ?? '0') ??
//                   0;
//           final fiveGallonVatTotal = double.tryParse(
//                   billData["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"]?.toString() ??
//                       '0') ??
//               0;
//           // totalPriceAmount += customerPrice * bottleCount;
//           // totalPriceAmount +=fiveGallonVatTotal;
//           final couponLeafSoldTotal = double.tryParse(
//                   billData["COUPON_LEAF_ALL_SOLD_TOTAL"]?.toString() ?? '0') ??
//               0;
//
//           totalPriceAmount += fiveGallonVatTotal + couponLeafSoldTotal;
//
//           print(
//               'Customer Price: $customerPrice | Bottle Count: $bottleCount | Subtotal: ${customerPrice * bottleCount} | Bill: $billId');
//           // Step 5: Process Pet Bottles and Accessories
//           final productData = billData["PRODUCTS"];
//
//           if (productData is Map<String, dynamic>) {
//             for (var productName in productData.keys) {
//               final productInfo = productData[productName];
//               if (productInfo is Map<String, dynamic>) {
//                 final agreementType =
//                     productInfo['AGREEMENT_TYPE']?.toString() ?? '';
//                 if (agreementType == 'LOST') {
//                   print("Skipping LOST item: $productName");
//                   continue;
//                 }
//                 final quantity = _safeIntConversion(productInfo['QUANTITY']);
//
//                 // ── NEW: read FOC_QUANTITY from each product ──
//                 final focQuantity =
//                     _safeIntConversion(productInfo['FOC_QUANTITY']);
//                 final totalQuantity = quantity + focQuantity;
//
//                 print(
//                     "Product: $productName | QUANTITY: $quantity | FOC_QUANTITY: $focQuantity | Total: $totalQuantity");
//
//                 final plan = productInfo['PLAN'] ?? '';
//                 final category = productInfo['CATEGORY'] ?? '';
//                 final productId = productInfo['PRODUCT_ID'] ?? '';
//
//                 // ── CHANGED: allow entry if totalQuantity > 0 (covers FOC-only items) ──
//                 if (totalQuantity > 0) {
//                   double productAmount = 0.0;
//
//                   if (productInfo['PRODUCT_VAT_AMOUNT_TOTAL'] != null) {
//                     productAmount = double.tryParse(
//                             productInfo['PRODUCT_VAT_AMOUNT_TOTAL']
//                                 .toString()) ??
//                         0.0;
//
//                     final planType = productInfo['PLAN']?.toString() ?? '';
//                     if (category == 'Accessories' && planType == "Facility") {
//                       productAmount = 0;
//                     }
//                   } else {
//                     final price = double.tryParse(
//                             productInfo['PRICE']?.toString() ?? '0') ??
//                         0.0;
//                     productAmount = price * quantity;
//                   }
//
//                   print(
//                       "Processing: $productName | Qty: $quantity | FOC Qty: $focQuantity | Total Qty: $totalQuantity | Amount: $productAmount");
//
//                   if (category == 'Pet Bottles' &&
//                       petBottlesMap.containsKey(productId)) {
//                     final existing = petBottlesMap[productId]!;
//                     petBottlesMap[productId] = existing.copyWith(
//                       // ── CHANGED: count now includes FOC ──
//                       count: existing.count + totalQuantity,
//                       productTotal: existing.productTotal + productAmount,
//                     );
//                   } else if (category == 'Accessories' &&
//                       accessoriesMap.containsKey(productId)) {
//                     // ── CHANGED: start finalQuantity from totalQuantity (sold + FOC) ──
//                     int finalQuantity = totalQuantity;
//
//                     const String targetProductId = "1747819277742";
//                     if (productId == targetProductId) {
//                       final couponDataFromBill = billData["COUPON_DATA"];
//                       if (couponDataFromBill is Map<String, dynamic>) {
//                         couponDataFromBill.forEach((key, couponInfo) {
//                           if (couponInfo is Map<String, dynamic>) {
//                             final String couponName =
//                                 couponInfo['NAME']?.toString() ?? '';
//                             if (couponName.contains('J Coupon- 28+Cooler') ||
//                                 couponName.contains('U Coupon Cooler - 11')) {
//                               final int couponQuantity =
//                                   _safeIntConversion(couponInfo['QUANTITY']);
//                               finalQuantity += couponQuantity;
//                               print(
//                                   "Coupon applied: +$couponQuantity for cooler (Product ID: $productId)");
//                             }
//                           }
//                         });
//                       }
//                     }
//
//                     final existing = accessoriesMap[productId]!;
//                     accessoriesMap[productId] = existing.copyWith(
//                       count: existing.count + finalQuantity,
//                       productTotal: existing.productTotal + productAmount,
//                     );
//                   } else if (category == 'Others' &&
//                       othersMap.containsKey(productId)) {
//                     final existing = othersMap[productId]!;
//                     othersMap[productId] = existing.copyWith(
//                       // ── CHANGED: count now includes FOC ──
//                       count: existing.count + totalQuantity,
//                       productTotal: existing.productTotal + productAmount,
//                     );
//                   }
//                 }
//               }
//             }
//           }
//           final couponData = billData["COUPON_DATA"];
//           if (couponData is Map<String, dynamic>) {
//             // print("Processing products in bill...");
//
//             for (var couponName in couponData.keys) {
//               final couponInfo = couponData[couponName];
//
//               if (couponInfo is Map<String, dynamic>) {
//                 final quantity = _safeIntConversion(couponInfo['QUANTITY']);
//                 final couponId = couponInfo['COUPON_ID']?.toString() ?? '';
//                 final name = couponInfo['NAME']?.toString() ?? '';
//                 final image = couponInfo['IMAGE_URL']?.toString() ?? '';
//
//                 final couponVatAmountTotal =
//                     _safeDouble(couponInfo['COUPON_VAT_AMOUNT_TOTAL']);
//
//                 if (quantity > 0) {
//                   if (couponDataMap.containsKey(couponId)) {
//                     final existing = couponDataMap[couponId]!;
//                     final newCount = existing.count + quantity;
//
//                     couponDataMap[couponId] = existing.copyWith(
//                       count: newCount,
//                       productTotal:
//                           existing.productTotal + couponVatAmountTotal,
//                     );
//                   } else {
//                     couponDataMap[couponId] = CouponDetailsModelNew(
//                       count: quantity,
//                       productTotal: couponVatAmountTotal,
//                       productName: name,
//                       productId: couponId,
//                       imageUrl: image,
//                     );
//                   }
//                 }
//               }
//             }
//           }
//         }
//       }
//
//       // productReportPetBottlesForSm.addAll(petBottlesMap.values.where((item) => item.count > 0));
//       // productReportAccessoriesForSm.addAll(accessoriesMap.values.where((item) => item.count > 0));
//       productReportPetBottlesForSm.addAll(petBottlesMap.values);
//       productReportAccessoriesForSm.addAll(accessoriesMap.values);
//       others.addAll(othersMap.values);
//       productReportCoupons.addAll(couponDataMap.values);
//       productReportIsLoadingForSm = false;
//       notifyListeners();
//     } catch (e) {
//       print("Error in fetchProductSalesReportForSm: $e");
//       print("Stack trace: ${StackTrace.current}");
//
//       productReportIsLoadingForSm = false;
//       notifyListeners();
//       debugPrint("Error in fetchProductSalesReportForSm: $e");
//     }
//   }

  Future<void> fetchProductSalesReportForSm({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
    String routeNumber = '',
  }) async {
    _productWiseSalesReportRegionId = regionId;
    _productWiseSalesReportRegionName = regionName;

    productReportIsLoadingForSm = true;
    productReportPetBottlesForSm.clear();
    productReportAccessoriesForSm.clear();
    productReportCoupons.clear();
    others.clear();
    fiveGallonBottleCountForSm = 0;
    focBottlesCountForSm = 0;
    mFocBottlesCountForSm = 0;
    totalPriceAmount = 0;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductSalesReportForSm',
    );
    try {
      // ── Date range values for both Timestamp and String formats ──────────────
      final startTimestamp = Timestamp.fromDate(
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0),
      );
      final endTimestamp = Timestamp.fromDate(
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59),
      );
      final startString =
          '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00';
      final endString =
          '${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59';

      // ── Base bill query ───────────────────────────────────────────────────────
      Query<Map<String, dynamic>> baseQuery =
          db.collection('BILLS').where('REGION_ID', isEqualTo: regionId);

      if (routeNumber.isNotEmpty) {
        baseQuery = baseQuery
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
      } else if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport
          .isNotEmpty) {
        baseQuery = baseQuery.where('ADDED_BY_ID',
            isEqualTo: selectedNewEnquiryExecutiveIdForProductWiseSalesReport);
      }

      // ── Fire all Firestore queries in PARALLEL ────────────────────────────────
      final results = await Future.wait([
        // 0: Pet Bottles, Accessories, Others
        db.collection('PRODUCTS').where('PRODUCT_CATEGORY_NAME',
            whereIn: ['Pet Bottles', 'Accessories', 'Others']).get(),

        // 1: Five Gallon Bottle price
        db
            .collection('PRODUCTS')
            .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Bottle')
            .get(),

        // 2: Coupons for region
        db.collection('COUPONS').where('REGION_ID', isEqualTo: regionId).get(),

        // 3: Bills filtered by Timestamp date range
        baseQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
            .orderBy('ADDED_BY_DATE', descending: true)
            .get(),

        // 4: Bills filtered by String date range (mixed format fallback)
        baseQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startString)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endString)
            .orderBy('ADDED_BY_DATE', descending: true)
            .get(),
      ]);

      final productSnapshot = results[0] as QuerySnapshot<Map<String, dynamic>>;
      final fiveGallonSnapshot =
          results[1] as QuerySnapshot<Map<String, dynamic>>;
      final couponSnapshot = results[2] as QuerySnapshot<Map<String, dynamic>>;
      final timestampBills = results[3] as QuerySnapshot<Map<String, dynamic>>;
      final stringBills = results[4] as QuerySnapshot<Map<String, dynamic>>;

      session.trackRead('PRODUCTS',"", productSnapshot.docs.length);
      session.trackRead('PRODUCTS',"", fiveGallonSnapshot.docs.length);
      session.trackRead('COUPONS',"", couponSnapshot.docs.length);
      session.trackRead('BILLS',"", timestampBills.docs.length);
      session.trackRead('BILLS',"", stringBills.docs.length);

      // ── Merge & deduplicate bills from both queries ───────────────────────────
      final seen = <String>{};
      final mergedBills = <QueryDocumentSnapshot<Map<String, dynamic>>>[];

      for (final doc in [...timestampBills.docs, ...stringBills.docs]) {
        if (seen.add(doc.id)) mergedBills.add(doc);
      }

      mergedBills.sort((a, b) {
        DateTime toDate(dynamic f) {
          if (f is Timestamp) return f.toDate();
          if (f is String && f.trim().isNotEmpty) {
            try {
              return DateFormat('yyyy-MM-dd HH:mm:ss').parse(f);
            } catch (_) {}
          }
          return DateTime(2000);
        }

        return toDate(b.data()['ADDED_BY_DATE'])
            .compareTo(toDate(a.data()['ADDED_BY_DATE']));
      });

      // ── Build product maps ────────────────────────────────────────────────────
      final petBottlesMap = <String, ProductDetail>{};
      final accessoriesMap = <String, ProductDetail>{};
      final othersMap = <String, ProductDetail>{};

      for (final doc in productSnapshot.docs) {
        final data = doc.data();
        final category = data['PRODUCT_CATEGORY_NAME'] as String? ?? '';
        final id = data['PRODUCT_ID'] as String? ?? '';
        final name = data['PRODUCT_NAME'] as String? ?? '';
        final image = data['PRODUCT_IMAGE'] as String? ?? '';

        final detail = ProductDetail(
          productId: id,
          productName: name,
          imageUrl: image,
          count: 0,
          productTotal: 0,
        );

        switch (category) {
          case 'Pet Bottles':
            petBottlesMap[id] = detail;
            break;
          case 'Accessories':
            accessoriesMap[id] = detail;
            break;
          case 'Others':
            othersMap[id] = detail;
            break;
        }
      }

      // ── Five gallon price ─────────────────────────────────────────────────────
      if (fiveGallonSnapshot.docs.isNotEmpty) {
        final priceMap = fiveGallonSnapshot.docs.first.data()['PRODUCT_PRICE']
            as Map<String, dynamic>?;
        final regionData = priceMap?[regionName] as Map<String, dynamic>?;
        fiveGallonPriceForSm = (regionData?['PRICE'] ?? 0.0).toDouble();
      }

      // ── Build coupon map ──────────────────────────────────────────────────────
      final couponDataMap = <String, CouponDetailsModelNew>{};

      for (final doc in couponSnapshot.docs) {
        final data = doc.data();
        final id = data['COUPON_ID']?.toString() ?? '';
        if (id.isEmpty) continue;
        couponDataMap[id] = CouponDetailsModelNew(
          productId: id,
          productName: data['NAME']?.toString() ?? '',
          imageUrl: data['COUPON_IMAGE']?.toString() ?? '',
          count: 0,
          productTotal: 0,
        );
      }

      // ── Aggregate bill data ───────────────────────────────────────────────────
      int tempFiveGallon = 0;
      int tempFoc = 0;
      int tempMFoc = 0;
      double tempTotal = 0.0;

      for (final bill in mergedBills) {
        final data = bill.data();

        final focCount = _safeIntConversion(data['FOC_BOTTLES']);
        final mFocCount = _safeIntConversion(data['M_FOC_BOTTLES']);
        final bottleCount =
            _safeIntConversion(data['FILLED_FIVE_GALLON_BOTTLE']);

        tempFoc += focCount;
        tempMFoc += mFocCount;
        tempFiveGallon += bottleCount + focCount + mFocCount;
        tempTotal += _safeDouble(data['FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL']) +
            _safeDouble(data['COUPON_LEAF_ALL_SOLD_TOTAL']);

        // ── Products ────────────────────────────────────────────────────────────
        final productData = data['PRODUCTS'];
        if (productData is Map<String, dynamic>) {
          for (final entry in productData.entries) {
            final info = entry.value;
            if (info is! Map<String, dynamic>) continue;
            if (info['AGREEMENT_TYPE']?.toString() == 'LOST') continue;

            final quantity = _safeIntConversion(info['QUANTITY']);
            final focQuantity = _safeIntConversion(info['FOC_QUANTITY']);
            final totalQty = quantity + focQuantity;
            if (totalQty <= 0) continue;

            final category = info['CATEGORY']?.toString() ?? '';
            final productId = info['PRODUCT_ID']?.toString() ?? '';
            final plan = info['PLAN']?.toString() ?? '';

            double amount = 0.0;
            if (info['PRODUCT_VAT_AMOUNT_TOTAL'] != null) {
              amount = _safeDouble(info['PRODUCT_VAT_AMOUNT_TOTAL']);
              if (category == 'Accessories' && plan == 'Facility') amount = 0;
            } else {
              amount = _safeDouble(info['PRICE']) * quantity;
            }

            if (category == 'Pet Bottles' &&
                petBottlesMap.containsKey(productId)) {
              final e = petBottlesMap[productId]!;
              petBottlesMap[productId] = e.copyWith(
                count: e.count + totalQty,
                productTotal: e.productTotal + amount,
              );
            } else if (category == 'Accessories' &&
                accessoriesMap.containsKey(productId)) {
              int finalQty = totalQty;

              // Special cooler product: add coupon quantities
              const coolerProductId = '1747819277742';
              if (productId == coolerProductId) {
                final couponDataFromBill = data['COUPON_DATA'];
                if (couponDataFromBill is Map<String, dynamic>) {
                  for (final coupon in couponDataFromBill.values) {
                    if (coupon is! Map<String, dynamic>) continue;
                    final couponName = coupon['NAME']?.toString() ?? '';
                    final couponId = coupon['COUPON_ID']?.toString() ?? '';
                    if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                        couponName.toLowerCase().contains('cooler')) {
                      finalQty += _safeIntConversion(coupon['QUANTITY']);
                    }
                  }
                }
              }

              final e = accessoriesMap[productId]!;
              accessoriesMap[productId] = e.copyWith(
                count: e.count + finalQty,
                productTotal: e.productTotal + amount,
              );
            } else if (category == 'Others' &&
                othersMap.containsKey(productId)) {
              final e = othersMap[productId]!;
              othersMap[productId] = e.copyWith(
                count: e.count + totalQty,
                productTotal: e.productTotal + amount,
              );
            }
          }
        }

        // ── Coupons ─────────────────────────────────────────────────────────────
        final couponData = data['COUPON_DATA'];
        if (couponData is Map<String, dynamic>) {
          for (final entry in couponData.entries) {
            final info = entry.value;
            if (info is! Map<String, dynamic>) continue;

            final quantity = _safeIntConversion(info['QUANTITY']);
            if (quantity <= 0) continue;

            final couponId = info['COUPON_ID']?.toString() ?? '';
            final vatTotal = _safeDouble(info['COUPON_VAT_AMOUNT_TOTAL']);

            if (couponDataMap.containsKey(couponId)) {
              final e = couponDataMap[couponId]!;
              couponDataMap[couponId] = e.copyWith(
                count: e.count + quantity,
                productTotal: e.productTotal + vatTotal,
              );
            } else {
              couponDataMap[couponId] = CouponDetailsModelNew(
                productId: couponId,
                productName: info['NAME']?.toString() ?? '',
                imageUrl: info['IMAGE_URL']?.toString() ?? '',
                count: quantity,
                productTotal: vatTotal,
              );
            }
          }
        }
      }

      // ── Commit all accumulated values atomically ──────────────────────────────
      focBottlesCountForSm = tempFoc;
      mFocBottlesCountForSm = tempMFoc;
      fiveGallonBottleCountForSm = tempFiveGallon;
      totalPriceAmount = tempTotal;

      productReportPetBottlesForSm
        ..clear()
        ..addAll(petBottlesMap.values);
      productReportAccessoriesForSm
        ..clear()
        ..addAll(accessoriesMap.values);
      others
        ..clear()
        ..addAll(othersMap.values);
      productReportCoupons
        ..clear()
        ..addAll(couponDataMap.values);

      productReportIsLoadingForSm = false;
      notifyListeners();
    } catch (e, stack) {
      debugPrint('fetchProductSalesReportForSm error: $e\n$stack');
      productReportIsLoadingForSm = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// BigQuery-backed variant of [fetchProductSalesReportForSm] for SalesOverview.
  Future<void> fetchProductSalesReportForSmBigQuery({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
    String routeNumber = '',
  }) async {
    _productWiseSalesReportRegionId = regionId;
    _productWiseSalesReportRegionName = regionName;

    productReportIsLoadingForSm = true;
    productReportPetBottlesForSm.clear();
    productReportAccessoriesForSm.clear();
    productReportCoupons.clear();
    others.clear();
    fiveGallonBottleCountForSm = 0;
    focBottlesCountForSm = 0;
    mFocBottlesCountForSm = 0;
    totalPriceAmount = 0;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductSalesReportForSmBigQuery',
    );
    try {
      final startDay =
          DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
      final endDay =
          DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);
      final startDateStr =
          '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';
      final endDateStr =
          '${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}';
      final startString = '$startDateStr 00:00:00';
      final endString = '$endDateStr 23:59:59';

      final url = Uri.parse(
        "$backendUrl/api/sales-manager/product-sales-report-bigquery"
        "?regionId=${Uri.encodeComponent(regionId)}"
        "&regionName=${Uri.encodeComponent(regionName)}"
        "&startDate=${Uri.encodeComponent(startDate.toIso8601String())}"
        "&endDate=${Uri.encodeComponent(endDate.toIso8601String())}"
        "&startMillis=${startDay.millisecondsSinceEpoch}"
        "&endMillis=${endDay.millisecondsSinceEpoch}"
        "&startDateStr=${Uri.encodeComponent(startDateStr)}"
        "&endDateStr=${Uri.encodeComponent(endDateStr)}"
        "&startString=${Uri.encodeComponent(startString)}"
        "&endString=${Uri.encodeComponent(endString)}"
        "&routeNumber=${Uri.encodeComponent(routeNumber)}"
        "&executiveId=${Uri.encodeComponent(selectedNewEnquiryExecutiveIdForProductWiseSalesReport)}",
      );

      final response = await http.get(url);
      if (response.statusCode != 200) {
        throw Exception(
            'Failed to load product sales report: ${response.statusCode}');
      }
      final body = jsonDecode(response.body);
      if (body['success'] != true || body['data'] == null) {
        throw Exception(
            body['message'] ?? 'Failed to load product sales report');
      }

      final data = body['data'] as Map<String, dynamic>;

      fiveGallonPriceForSm = _safeDouble(data['fiveGallonPriceForSm']);
      focBottlesCountForSm = _safeIntConversion(data['focBottlesCountForSm']);
      mFocBottlesCountForSm = _safeIntConversion(data['mFocBottlesCountForSm']);
      fiveGallonBottleCountForSm =
          _safeIntConversion(data['fiveGallonBottleCountForSm']);
      totalPriceAmount = _safeDouble(data['totalPriceAmount']);

      List<ProductDetail> parseProductDetails(dynamic list) {
        if (list is! List) return [];
        return list.whereType<Map<String, dynamic>>().map((item) {
          return ProductDetail(
            productId: (item['productId'] ?? '').toString(),
            productName: (item['productName'] ?? '').toString(),
            imageUrl: (item['imageUrl'] ?? '').toString(),
            count: _safeIntConversion(item['count']),
            productTotal: _safeDouble(item['productTotal']),
          );
        }).toList();
      }

      List<CouponDetailsModelNew> parseCouponDetails(dynamic list) {
        if (list is! List) return [];
        return list.whereType<Map<String, dynamic>>().map((item) {
          return CouponDetailsModelNew(
            productId: (item['productId'] ?? '').toString(),
            productName: (item['productName'] ?? '').toString(),
            imageUrl: (item['imageUrl'] ?? '').toString(),
            count: _safeIntConversion(item['count']),
            productTotal: _safeDouble(item['productTotal']),
          );
        }).toList();
      }

      productReportPetBottlesForSm
        ..clear()
        ..addAll(parseProductDetails(data['productReportPetBottlesForSm']));
      productReportAccessoriesForSm
        ..clear()
        ..addAll(parseProductDetails(data['productReportAccessoriesForSm']));
      others
        ..clear()
        ..addAll(parseProductDetails(data['others']));
      productReportCoupons
        ..clear()
        ..addAll(parseCouponDetails(data['productReportCoupons']));

      productReportIsLoadingForSm = false;
      notifyListeners();
    } catch (e, stack) {
      debugPrint('fetchProductSalesReportForSmBigQuery error: $e\n$stack');
      productReportIsLoadingForSm = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchProductSalesReportForSmAllData({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
    String routeNumber = '',
  }) async {
    _productWiseSalesReportRegionId = regionId;
    _productWiseSalesReportRegionName = regionName;

    productReportIsLoadingForSm = true;
    productReportPetBottlesForSm.clear();
    productReportAccessoriesForSm.clear();
    productReportCoupons.clear();
    others.clear();
    fiveGallonBottleCountForSm = 0;
    focBottlesCountForSm = 0;
    mFocBottlesCountForSm = 0;
    totalPriceAmount = 0;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductSalesReportForSmAllData',
    );
    try {
      final startTimestamp = Timestamp.fromDate(
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0),
      );
      final endTimestamp = Timestamp.fromDate(
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999),
      );
      final startString =
          '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00';
      final endString =
          '${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59';

      String effectiveRoute = routeNumber.isNotEmpty
          ? routeNumber
          : selectedNewEnquiryRouteForProductWiseSalesReport;

      // 1. Fetch catalogs safely
      QuerySnapshot<Map<String, dynamic>>? productSnapshot;
      QuerySnapshot<Map<String, dynamic>>? fiveGallonSnapshot;
      QuerySnapshot<Map<String, dynamic>>? couponSnapshot;

      try {
        productSnapshot = await db
            .collection('PRODUCTS')
            .where('PRODUCT_CATEGORY_NAME',
                whereIn: ['Pet Bottles', 'Accessories', 'Others']).get();
      } catch (e) {
        debugPrint('fetchProductSalesReportForSmAllData product catalog error: $e');
      }

      try {
        fiveGallonSnapshot = await db
            .collection('PRODUCTS')
            .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Bottle')
            .get();
      } catch (e) {
        debugPrint('fetchProductSalesReportForSmAllData five gallon price error: $e');
      }

      try {
        couponSnapshot = await db
            .collection('COUPONS')
            .where('REGION_ID', isEqualTo: regionId)
            .get();
      } catch (e) {
        debugPrint('fetchProductSalesReportForSmAllData coupon catalog error: $e');
      }

      // 2. Query bills safely without Firestore orderBy requirement
      Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> queryBills({
        required String regionField,
        required String regionVal,
        required bool filterRouteAndExecInFirestore,
      }) async {
        Query<Map<String, dynamic>> q =
            db.collection('BILLS').where(regionField, isEqualTo: regionVal);

        if (filterRouteAndExecInFirestore) {
          if (effectiveRoute.isNotEmpty && effectiveRoute != "All") {
            q = q.where('ROUTE_NUMBER', isEqualTo: effectiveRoute);
          } else if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport
              .isNotEmpty) {
            q = q.where('ADDED_BY_ID',
                isEqualTo:
                    selectedNewEnquiryExecutiveIdForProductWiseSalesReport);
          }
        }

        final List<QueryDocumentSnapshot<Map<String, dynamic>>> list = [];
        final Set<String> seenDocIds = {};

        // Query string date format
        try {
          final snap = await q
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startString)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endString)
              .get();
          for (final doc in snap.docs) {
            if (seenDocIds.add(doc.id)) list.add(doc);
          }
        } catch (e) {
          debugPrint('String query on $regionField=$regionVal failed: $e');
        }

        // Query timestamp date format
        try {
          final snap = await q
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
              .get();
          for (final doc in snap.docs) {
            if (seenDocIds.add(doc.id)) list.add(doc);
          }
        } catch (e) {
          debugPrint('Timestamp query on $regionField=$regionVal failed: $e');
        }

        return list;
      }

      final Set<String> seen = {};
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> mergedBills = [];

      var billDocs = await queryBills(
        regionField: 'REGION_ID',
        regionVal: regionId,
        filterRouteAndExecInFirestore: true,
      );

      if (billDocs.isEmpty &&
          ((effectiveRoute.isNotEmpty && effectiveRoute != "All") ||
              selectedNewEnquiryExecutiveIdForProductWiseSalesReport.isNotEmpty)) {
        debugPrint('Product sales report: retrying query without route/exec in Firestore');
        final rawDocs = await queryBills(
          regionField: 'REGION_ID',
          regionVal: regionId,
          filterRouteAndExecInFirestore: false,
        );
        billDocs = rawDocs.where((doc) {
          final data = doc.data();
          if (effectiveRoute.isNotEmpty && effectiveRoute != "All") {
            return data['ROUTE_NUMBER']?.toString() == effectiveRoute;
          }
          if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport.isNotEmpty) {
            return data['ADDED_BY_ID']?.toString() ==
                selectedNewEnquiryExecutiveIdForProductWiseSalesReport;
          }
          return true;
        }).toList();
      }

      for (final doc in billDocs) {
        if (seen.add(doc.id)) mergedBills.add(doc);
      }

      if (mergedBills.isEmpty && regionName.isNotEmpty && regionName != regionId) {
        debugPrint('Product sales report: falling back to REGION name: $regionName');
        final nameDocs = await queryBills(
          regionField: 'REGION',
          regionVal: regionName,
          filterRouteAndExecInFirestore: false,
        );
        final filteredByName = nameDocs.where((doc) {
          final data = doc.data();
          if (effectiveRoute.isNotEmpty && effectiveRoute != "All") {
            return data['ROUTE_NUMBER']?.toString() == effectiveRoute;
          }
          if (selectedNewEnquiryExecutiveIdForProductWiseSalesReport.isNotEmpty) {
            return data['ADDED_BY_ID']?.toString() ==
                selectedNewEnquiryExecutiveIdForProductWiseSalesReport;
          }
          return true;
        }).toList();

        for (final doc in filteredByName) {
          if (seen.add(doc.id)) mergedBills.add(doc);
        }
      }

      debugPrint('Product sales report: total bills fetched = ${mergedBills.length}');

      mergedBills.sort((a, b) {
        DateTime toDate(dynamic f) {
          if (f is Timestamp) return f.toDate();
          if (f is String && f.trim().isNotEmpty) {
            try {
              return DateFormat('yyyy-MM-dd HH:mm:ss').parse(f);
            } catch (_) {}
          }
          return DateTime(2000);
        }

        return toDate(b.data()['ADDED_BY_DATE'])
            .compareTo(toDate(a.data()['ADDED_BY_DATE']));
      });

      final petBottlesMap = <String, ProductDetail>{};
      final accessoriesMap = <String, ProductDetail>{};
      final othersMap = <String, ProductDetail>{};

      if (productSnapshot != null) {
        for (final doc in productSnapshot.docs) {
          final data = doc.data();
          final category = data['PRODUCT_CATEGORY_NAME'] as String? ?? '';
          final id = data['PRODUCT_ID'] as String? ?? '';
          final name = data['PRODUCT_NAME'] as String? ?? '';
          final image = data['PRODUCT_IMAGE'] as String? ?? '';

          final detail = ProductDetail(
            productId: id,
            productName: name,
            imageUrl: image,
            count: 0,
            productTotal: 0,
          );

          switch (category) {
            case 'Pet Bottles':
              petBottlesMap[id] = detail;
              break;
            case 'Accessories':
              accessoriesMap[id] = detail;
              break;
            case 'Others':
              othersMap[id] = detail;
              break;
          }
        }
      }

      if (fiveGallonSnapshot != null && fiveGallonSnapshot.docs.isNotEmpty) {
        final priceMap = fiveGallonSnapshot.docs.first.data()['PRODUCT_PRICE']
            as Map<String, dynamic>?;
        final regionData = priceMap?[regionName] as Map<String, dynamic>?;
        fiveGallonPriceForSm = (regionData?['PRICE'] ?? 0.0).toDouble();
      }

      final couponDataMap = <String, CouponDetailsModelNew>{};

      if (couponSnapshot != null) {
        for (final doc in couponSnapshot.docs) {
          final data = doc.data();
          final id = data['COUPON_ID']?.toString() ?? '';
          if (id.isEmpty) continue;
          couponDataMap[id] = CouponDetailsModelNew(
            productId: id,
            productName: data['NAME']?.toString() ?? '',
            imageUrl: data['COUPON_IMAGE']?.toString() ?? '',
            count: 0,
            productTotal: 0,
          );
        }
      }

      int tempFiveGallon = 0;
      int tempFoc = 0;
      int tempMFoc = 0;
      double tempTotal = 0.0;

      for (final bill in mergedBills) {
        final data = bill.data();

        final focCount = _safeIntConversion(data['FOC_BOTTLES']);
        final mFocCount = _safeIntConversion(data['M_FOC_BOTTLES']);
        final bottleCount =
            _safeIntConversion(data['FILLED_FIVE_GALLON_BOTTLE']);

        tempFoc += focCount;
        tempMFoc += mFocCount;
        tempFiveGallon += bottleCount + focCount + mFocCount;
        tempTotal += _safeDouble(data['FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL']) +
            _safeDouble(data['COUPON_LEAF_ALL_SOLD_TOTAL']);

        final productData = data['PRODUCTS'];
        if (productData is Map<String, dynamic>) {
          for (final entry in productData.entries) {
            final info = entry.value;
            if (info is! Map<String, dynamic>) continue;
            if (info['AGREEMENT_TYPE']?.toString() == 'LOST') continue;

            final quantity = _safeIntConversion(info['QUANTITY']);
            final focQuantity = _safeIntConversion(info['FOC_QUANTITY']);
            final totalQty = quantity + focQuantity;
            if (totalQty <= 0) continue;

            final category = info['CATEGORY']?.toString() ?? '';
            final productId = info['PRODUCT_ID']?.toString() ?? '';
            final plan = info['PLAN']?.toString() ?? '';
            final pName = info['PRODUCT_NAME']?.toString() ?? entry.key.toString();
            final pImage = info['PRODUCT_IMAGE']?.toString() ?? '';

            double amount = 0.0;
            if (info['PRODUCT_VAT_AMOUNT_TOTAL'] != null) {
              amount = _safeDouble(info['PRODUCT_VAT_AMOUNT_TOTAL']);
              if (category == 'Accessories' && plan == 'Facility') amount = 0;
            } else {
              amount = _safeDouble(info['PRICE']) * quantity;
            }

            if (category == 'Pet Bottles') {
              if (petBottlesMap.containsKey(productId)) {
                final e = petBottlesMap[productId]!;
                petBottlesMap[productId] = e.copyWith(
                  count: e.count + totalQty,
                  productTotal: e.productTotal + amount,
                );
              } else {
                petBottlesMap[productId] = ProductDetail(
                  productId: productId,
                  productName: pName,
                  imageUrl: pImage,
                  count: totalQty,
                  productTotal: amount,
                );
              }
            } else if (category == 'Accessories') {
              int finalQty = totalQty;

              const coolerProductId = '1747819277742';
              if (productId == coolerProductId) {
                final couponDataFromBill = data['COUPON_DATA'];
                if (couponDataFromBill is Map<String, dynamic>) {
                  for (final coupon in couponDataFromBill.values) {
                    if (coupon is! Map<String, dynamic>) continue;
                    final couponName = coupon['NAME']?.toString() ?? '';
                    final couponId = coupon['COUPON_ID']?.toString() ?? '';
                    if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                        couponName.toLowerCase().contains('cooler')) {
                      finalQty += _safeIntConversion(coupon['QUANTITY']);
                    }
                  }
                }
              }

              if (accessoriesMap.containsKey(productId)) {
                final e = accessoriesMap[productId]!;
                accessoriesMap[productId] = e.copyWith(
                  count: e.count + finalQty,
                  productTotal: e.productTotal + amount,
                );
              } else {
                accessoriesMap[productId] = ProductDetail(
                  productId: productId,
                  productName: pName,
                  imageUrl: pImage,
                  count: finalQty,
                  productTotal: amount,
                );
              }
            } else if (category == 'Others') {
              if (othersMap.containsKey(productId)) {
                final e = othersMap[productId]!;
                othersMap[productId] = e.copyWith(
                  count: e.count + totalQty,
                  productTotal: e.productTotal + amount,
                );
              } else {
                othersMap[productId] = ProductDetail(
                  productId: productId,
                  productName: pName,
                  imageUrl: pImage,
                  count: totalQty,
                  productTotal: amount,
                );
              }
            }
          }
        }

        final couponData = data['COUPON_DATA'];
        if (couponData is Map<String, dynamic>) {
          for (final entry in couponData.entries) {
            final info = entry.value;
            if (info is! Map<String, dynamic>) continue;

            final quantity = _safeIntConversion(info['QUANTITY']);
            if (quantity <= 0) continue;

            final couponId = info['COUPON_ID']?.toString() ?? '';
            final vatTotal = _safeDouble(info['COUPON_VAT_AMOUNT_TOTAL']);

            if (couponDataMap.containsKey(couponId)) {
              final e = couponDataMap[couponId]!;
              couponDataMap[couponId] = e.copyWith(
                count: e.count + quantity,
                productTotal: e.productTotal + vatTotal,
              );
            } else {
              couponDataMap[couponId] = CouponDetailsModelNew(
                productId: couponId,
                productName: info['NAME']?.toString() ?? '',
                imageUrl: info['IMAGE_URL']?.toString() ?? '',
                count: quantity,
                productTotal: vatTotal,
              );
            }
          }
        }
      }

      focBottlesCountForSm = tempFoc;
      mFocBottlesCountForSm = tempMFoc;
      fiveGallonBottleCountForSm = tempFiveGallon;
      totalPriceAmount = tempTotal;

      productReportPetBottlesForSm
        ..clear()
        ..addAll(petBottlesMap.values);
      productReportAccessoriesForSm
        ..clear()
        ..addAll(accessoriesMap.values);
      others
        ..clear()
        ..addAll(othersMap.values);
      productReportCoupons
        ..clear()
        ..addAll(couponDataMap.values);

      productReportIsLoadingForSm = false;
      notifyListeners();
    } catch (e, stack) {
      debugPrint('fetchProductSalesReportForSmAllData error: $e\n$stack');
      productReportIsLoadingForSm = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// for gm regionfiltter...........
  List<Map<String, String>> regions = [];
  String selectedRegion = "All";
  String selectedRegionId = "";
  bool isLoadingRegions = false;
  Future<void> fetchRegionsForGM() async {
    if (isLoadingRegions) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRegionsForGM',
    );
    try {
      isLoadingRegions = true;
      notifyListeners();

      final querySnapshot = await FirebaseFirestore.instance
          .collection("REGIONS")
          .orderBy("REGION_NAME")
          .get();

      final List<Map<String, String>> newRegions = [
        {"name": "All", "id": "all"}
      ];
      final Set<String> seenIds = {"all"};
      final Set<String> seenNames = {"all"};

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final String id = (data["REGION_ID"] ?? doc.id).toString().trim();
        final String name = (data["REGION_NAME"] ?? "").toString().trim();
        if (id.isNotEmpty && name.isNotEmpty) {
          final String lowerId = id.toLowerCase();
          final String lowerName = name.toLowerCase();
          if (!seenIds.contains(lowerId) && !seenNames.contains(lowerName)) {
            seenIds.add(lowerId);
            seenNames.add(lowerName);
            newRegions.add({
              "name": name,
              "id": id,
            });
          }
        }
      }

      regions = newRegions;
      print("Regions Fetched: ${regions.length}");
    } catch (e) {
      print("Error fetching regions: $e");
    } finally {
      session.end();
      isLoadingRegions = false;
      notifyListeners();
    }
  }

  String selectedRegionNameForGMProduct = "All";
  String selectedRegionIdForGMProduct = "all";

  void selectRegionForGMProduct(String regionName, String regionId) {
    selectedRegionNameForGMProduct = regionName;
    selectedRegionIdForGMProduct = regionId;
    notifyListeners();

    if (salesReportFromDateTime != null && salesReportToDateTime != null) {
      DateTime startDate = DateTime(
          salesReportFromDateTime!.year,
          salesReportFromDateTime!.month,
          salesReportFromDateTime!.day,
          0,
          0,
          0,
          0);

      DateTime endDate = DateTime(
          salesReportToDateTime!.year,
          salesReportToDateTime!.month,
          salesReportToDateTime!.day,
          23,
          59,
          59,
          999);
      fetchProductSalesReportForGMhome(
        startDate: startDate,
        endDate: endDate,
      );
    } else {
      print("No dates selected, using today");
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      setSalesReportFromDate(firstDate);
      setSalesReportToDate(endDate);

      fetchProductSalesReportForGMhome(
        startDate: firstDate,
        endDate: endDate,
      );
    }
  }

  Future<void> fetchProductSalesReportForGMhome({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductSalesReportForGMhome',
    );
    try {
      productReportIsLoadingForSm = true;
      productReportPetBottlesForSm.clear();
      productReportAccessoriesForSm.clear();
      others.clear();
      productReportCoupons.clear();
      fiveGallonBottleCountForSm = 0;
      focBottlesCountForSm = 0;
      totalPriceAmount = 0;
      notifyListeners();

      final productCategories = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ['Pet Bottles', 'Accessories', 'Others']).get();

      final petBottlesMap = <String, ProductDetail>{};
      final accessoriesMap = <String, ProductDetail>{};
      final othersMap = <String, ProductDetail>{};
      final productPricesMap = <String, double>{};

      for (var doc in productCategories.docs) {
        final category = doc['PRODUCT_CATEGORY_NAME'];
        final id = doc['PRODUCT_ID'];
        final name = doc['PRODUCT_NAME'];
        final image = doc['PRODUCT_IMAGE'] ?? '';
        double regionPrice = 0.0;

        productPricesMap[id] = regionPrice;

        print("Product: $name | Region Price: $regionPrice");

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
        } else if (category == 'Others') {
          othersMap[id] = detail;
        }
      }

      final fiveGallonBottleSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();

      double fiveGallonPrice = 0.0;
      if (fiveGallonBottleSnapshot.docs.isNotEmpty) {
        final fiveGallonDoc = fiveGallonBottleSnapshot.docs.first;
      }
      fiveGallonPriceForSm = fiveGallonPrice;
      Query couponQuery = db.collection("COUPONS");

      if (selectedRegionIdForGMProduct.isNotEmpty &&
          selectedRegionIdForGMProduct != "all") {
        couponQuery = couponQuery.where('REGION_ID',
            isEqualTo: selectedRegionIdForGMProduct);
      }

      final couponData = await couponQuery.get();

      final couponDataMap = <String, CouponDetailsModelNew>{};

      for (var doc in couponData.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final id = data['COUPON_ID']?.toString() ?? '';
        final name = data['NAME']?.toString() ?? '';
        final image = data['COUPON_IMAGE']?.toString() ?? '';
        final region = data['REGION']?.toString() ?? '';
        final regionId = data['REGION_ID']?.toString() ?? '';
        final description = data['DESCRIPTION']?.toString() ?? '';

        final bottleCount = data['BOTTLE_COUNT'] ?? 0;
        final leafCount = data['LEAF_COUNT'] ?? 0;

        double couponPrice = 0.0;
        final cp = data['COUPON_PRICE'];
        if (cp is num) couponPrice = cp.toDouble();
        if (cp is String) couponPrice = double.tryParse(cp) ?? 0;

        final detail = CouponDetailsModelNew(
          productId: id,
          productName: name,
          imageUrl: image,
          count: 0,
          productTotal: 0,
        );

        couponDataMap[id] = detail;
      }

      var billQuery = db
          .collection("BILLS")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true);

      if (selectedRegionIdForGMProduct.isNotEmpty &&
          selectedRegionIdForGMProduct.toLowerCase() != "all") {
        billQuery = billQuery.where('REGION_ID',
            isEqualTo: selectedRegionIdForGMProduct);
      }

      final billSnapshot = await billQuery.get();

      if (billSnapshot.docs.isNotEmpty) {
        for (var bill in billSnapshot.docs) {
          final billData = bill.data();
          final billId = bill.id;

          final focBottleData = billData["FOC_BOTTLES"];
          final focBottleCount = _safeIntConversion(focBottleData);
          focBottlesCountForSm += focBottleCount;
          print("FOC Bottles in Bill $billId: $focBottleCount");

          final bottleData = billData["FILLED_FIVE_GALLON_BOTTLE"];
          final bottleCount = _safeIntConversion(bottleData);
          fiveGallonBottleCountForSm += (bottleCount + focBottleCount);

          final customerPrice =
              double.tryParse(billData["CUSTOMER_PRICE"]?.toString() ?? '0') ??
                  0;
          final fiveGallonVatTotal = double.tryParse(
                  billData["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"]?.toString() ??
                      '0') ??
              0;
          totalPriceAmount += fiveGallonVatTotal;

          print(
              'Customer Price: $customerPrice | Bottle Count: $bottleCount | Subtotal: ${customerPrice * bottleCount} | Bill: $billId');

          final productData = billData["PRODUCTS"];

          if (productData is Map<String, dynamic>) {
            for (var productName in productData.keys) {
              final productInfo = productData[productName];
              if (productInfo is Map<String, dynamic>) {
                final agreementType =
                    productInfo['AGREEMENT_TYPE']?.toString() ?? '';
                if (agreementType == 'LOST') {
                  print("Skipping LOST item: $productName");
                  continue;
                }
                final quantity = _safeIntConversion(productInfo['QUANTITY']);
                final plan = productInfo['PLAN'] ?? '';
                final category = productInfo['CATEGORY'] ?? '';
                final productId = productInfo['PRODUCT_ID'] ?? '';

                if (quantity > 0) {
                  double productAmount = 0.0;

                  if (productInfo['PRODUCT_VAT_AMOUNT_TOTAL'] != null) {
                    productAmount = double.tryParse(
                            productInfo['PRODUCT_VAT_AMOUNT_TOTAL']
                                .toString()) ??
                        0.0;

                    final planType = productInfo['PLAN']?.toString() ?? '';
                    if (category == 'Accessories' && planType == "Facility") {
                      productAmount = 0;
                    }
                  } else {
                    final price = double.tryParse(
                            productInfo['PRICE']?.toString() ?? '0') ??
                        0.0;
                    productAmount = price * quantity;
                  }

                  print(
                      "Processing: $productName | Qty: $quantity | Amount: $productAmount");

                  if (category == 'Pet Bottles' &&
                      petBottlesMap.containsKey(productId)) {
                    final existing = petBottlesMap[productId]!;
                    petBottlesMap[productId] = existing.copyWith(
                      count: existing.count + quantity,
                      productTotal: existing.productTotal + productAmount,
                    );
                  } else if (category == 'Accessories' &&
                      accessoriesMap.containsKey(productId)) {
                    int finalQuantity = quantity;



                    final existing = accessoriesMap[productId]!;
                    accessoriesMap[productId] = existing.copyWith(
                      count: existing.count + finalQuantity,
                      productTotal: existing.productTotal + productAmount,
                    );
                  } else if (category == 'Others' &&
                      othersMap.containsKey(productId)) {
                    final existing = othersMap[productId]!;
                    othersMap[productId] = existing.copyWith(
                      count: existing.count + quantity,
                      productTotal: existing.productTotal + productAmount,
                    );
                  }
                }
              }
            }
          }

          final couponData = billData["COUPON_DATA"];
          if (couponData is Map<String, dynamic>) {
            for (var couponName in couponData.keys) {
              final couponInfo = couponData[couponName];

              if (couponInfo is Map<String, dynamic>) {
                final quantity = _safeIntConversion(couponInfo['QUANTITY']);
                final couponId = couponInfo['COUPON_ID']?.toString() ?? '';
                final name = couponInfo['NAME']?.toString() ?? '';
                final image = couponInfo['IMAGE_URL']?.toString() ?? '';

                final couponVatAmountTotal =
                    _safeDouble(couponInfo['COUPON_VAT_AMOUNT_TOTAL']);

                if (quantity > 0) {
                  if (couponDataMap.containsKey(couponId)) {
                    final existing = couponDataMap[couponId]!;
                    final newCount = existing.count + quantity;

                    couponDataMap[couponId] = existing.copyWith(
                      count: newCount,
                      productTotal:
                          existing.productTotal + couponVatAmountTotal,
                    );
                  } else {
                    couponDataMap[couponId] = CouponDetailsModelNew(
                      count: quantity,
                      productTotal: couponVatAmountTotal,
                      productName: name,
                      productId: couponId,
                      imageUrl: image,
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
      others.addAll(othersMap.values);
      productReportCoupons.addAll(couponDataMap.values);

      productReportIsLoadingForSm = false;
      notifyListeners();
    } catch (e) {
      print("Error in fetchProductSalesReportForGMhome: $e");
      print("Stack trace: ${StackTrace.current}");

      productReportIsLoadingForSm = false;
      notifyListeners();
      debugPrint("Error in fetchProductSalesReportForGMhome: $e");
    } finally {
      session.end();
    }
  }

  double _safeDouble(dynamic value) {
    if (value == null) return 0.0;

    if (value is double) return value;
    if (value is int) return value.toDouble();

    return double.tryParse(value.toString()) ?? 0.0;
  }

  Future<void> fetchProductSalesReportForBMRoute({
    required String regionId,
    required String regionName,
    required String routeNumber,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return fetchProductSalesReportForSm(
      regionId: regionId,
      regionName: regionName,
      startDate: startDate,
      endDate: endDate,
      routeNumber: routeNumber,
    );
  }

  /// for bm selected route based fetch

  // Future<double> fetchTotalProductSalesAmount({
  //   required String regionId,
  //   required String regionName,
  //   required DateTime startDate,
  //   required DateTime endDate,
  // })
  // async {
  //   double totalSalesAmount = 0.0;
  //
  //   try {
  //     // Fetch aggregated total sales amount directly from BILLS collection
  //     final results = await Future.wait([
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //           .aggregate(sum('TOTAL_SALES_AMOUNT'))
  //           .get(),
  //     ]);
  //
  //     totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
  //   } catch (e) {
  //     print("Error in fetchTotalProductSalesAmount: $e");
  //   }
  //
  //   return totalSalesAmount;
  // }
  // Future<double> fetchTotalProductSalesAmount({
  //   required String regionId,
  //   required String regionName,
  //   required DateTime startDate,
  //   required DateTime endDate,
  // }) async {
  //   try {
  //     final snapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .get();
  //
  //     double totalSalesAmount = 0.0;
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //
  //       DateTime? addedDate;
  //
  //       final dateField = data["ADDED_BY_DATE"];
  //
  //       // Handle Timestamp
  //       if (dateField is Timestamp) {
  //         addedDate = dateField.toDate();
  //       }
  //
  //       // Handle String date
  //       else if (dateField is String &&
  //           dateField.trim().isNotEmpty) {
  //         try {
  //           addedDate = DateFormat('yyyy-MM-dd HH:mm:ss')
  //               .parse(dateField);
  //         } catch (e) {
  //           debugPrint(
  //               "Date parse error in ${doc.id}: $e");
  //         }
  //       }
  //
  //       if (addedDate == null) continue;
  //
  //       final isWithinRange =
  //           !addedDate.isBefore(startDate) &&
  //               !addedDate.isAfter(endDate);
  //
  //       if (isWithinRange) {
  //         final salesAmount =
  //         (data['SALES_AMOUNT_TOTAL_ONLY'] ?? 0);
  //
  //         if (salesAmount is num) {
  //           totalSalesAmount += salesAmount.toDouble();
  //         } else if (salesAmount is String) {
  //           totalSalesAmount +=
  //               double.tryParse(salesAmount) ?? 0.0;
  //         }
  //       }
  //     }
  //
  //     debugPrint(
  //         "SALES_AMOUNT_TOTAL_ONLY : $totalSalesAmount");
  //
  //     return totalSalesAmount;
  //   } catch (e) {
  //     debugPrint("Error: $e");
  //     return 0.0;
  //   }
  // }

  Future<double> fetchTotalProductSalesAmount({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalProductSalesAmount',
    );
    try {
      final startTimestamp =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endTimestamp =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final futures = await Future.wait([
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startTimestamp)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endTimestamp)
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(),
      ]);
      session.trackRead('BILLS', "Aggregate SALES_AMOUNT_TOTAL_ONLY", 1);

      double totalSalesAmount =
          futures[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0.0;
      // double totalLostAmount = futures[1].getSum('LOST_AMOUNT') ?? 0.0;
      // double totalDepositAmount = futures[2].getSum('DEPOSIT_TOTAL') ?? 0.0;
      // double totalCouponCount = futures[3].getSum('COUPON_COUNT') ?? 0.0;
      // double totalCouponPrice = futures[4].getSum('COUPON_LEAF_PRICE') ?? 0.0;
      // double couponSaleAmount = totalCouponCount * totalCouponPrice;
      // double totalSalesWithCoupon = totalSalesAmount + couponSaleAmount;
      debugPrint("SALES_AMOUNT_TOTAL_ONLY : $totalSalesAmount");
      double finalTotal = totalSalesAmount;
      //
      // debugPrint(" FINAL = $totalSalesAmount - $totalLostAmount - $totalDepositAmount = $finalTotal");
      // debugPrint("fetchTotalProductSalesAmount END");

      return finalTotal;
    } catch (e) {
      debugPrint("Error.....................: $e");
      return 0.0;
    } finally {
      session.end();
    }
  }

  double totalProductSales = 0;
  finalTotalProductSales(
    String regionId,
    String regionName,
    DateTime startDate,
    DateTime endDate,
  ) async {
    totalProductSales = 0;
    totalProductSales = await fetchTotalProductSalesAmount(
      regionId: regionId,
      regionName: regionName,
      startDate: startDate,
      endDate: endDate,
    );
    notifyListeners();
  }

  /// BigQuery-backed variant of [fetchTotalProductSalesAmount] for SalesOverview.
  Future<double> fetchTotalProductSalesAmountBigQuery({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalProductSalesAmountBigQuery',
    );
    try {
      final startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
      final startString = "$startDateStr 00:00:00";
      final endString = "$endDateStr 23:59:59";

      final url = Uri.parse(
        "$backendUrl/api/sales-manager/total-product-sales-amount-bigquery"
        "?regionId=${Uri.encodeComponent(regionId)}"
        "&startDate=${Uri.encodeComponent(startDate.toIso8601String())}"
        "&endDate=${Uri.encodeComponent(endDate.toIso8601String())}"
        "&startDateStr=${Uri.encodeComponent(startDateStr)}"
        "&endDateStr=${Uri.encodeComponent(endDateStr)}"
        "&startString=${Uri.encodeComponent(startString)}"
        "&endString=${Uri.encodeComponent(endString)}",
      );

      final response = await http.get(url);
      if (response.statusCode != 200) {
        throw Exception(
            'Failed to load total product sales: ${response.statusCode}');
      }
      final body = jsonDecode(response.body);
      if (body['success'] != true || body['data'] == null) {
        throw Exception(
            body['message'] ?? 'Failed to load total product sales');
      }

      final data = body['data'] as Map<String, dynamic>;
      return _safeDouble(data['totalSalesAmount']);
    } catch (e) {
      debugPrint('fetchTotalProductSalesAmountBigQuery error: $e');
      return 0.0;
    } finally {
      session.end();
    }
  }

  /// BigQuery-backed variant of [finalTotalProductSales] for SalesOverview.
  Future<void> finalTotalProductSalesBigQuery(
    String regionId,
    String regionName,
    DateTime startDate,
    DateTime endDate,
  ) async {
    totalProductSales = 0;
    totalProductSales = await fetchTotalProductSalesAmountBigQuery(
      regionId: regionId,
      regionName: regionName,
      startDate: startDate,
      endDate: endDate,
    );
    notifyListeners();
  }

  //  productWiseSalesTotalAmount(String regionId, DateTime startDate, DateTime endDate) async {
  //    totalProductSaleAmount = 0.0;
  //
  //   final billSnapshot = await db
  //       .collection("BILLS")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .get();
  //
  //   if (billSnapshot.docs.isEmpty) return totalProductSaleAmount;
  //   totalProductSaleAmount = billSnapshot.docs.fold(0.0, (total, bill) {
  //     final billData = bill.data();
  //     double billTotal = 0.0;
  //     final bottleData = billData["FIVE_GALLON_BOTTLE"];
  //     if (bottleData is Map<String, dynamic>) {
  //       int bottleCount = (bottleData["TOTAL_COUNT"] ?? 0) is int
  //           ? bottleData["TOTAL_COUNT"]
  //           : (bottleData["TOTAL_COUNT"] ?? 0).toInt();
  //       billTotal += bottleCount * 6.5;
  //     }
  //     final productData = billData["PRODUCTS"];
  //     if (productData is Map<String, dynamic>) {
  //       productData.forEach((productName, info) {
  //         final int quantity = (info['QUANTITY'] ?? 0).toInt();
  //         final String plan = info['PLAN'] ?? '';
  //         final double price = (info['PRICE'] ?? 0).toDouble();
  //         bool isPetBottle = productName.contains('Pet Bottles') || productName.contains('Pet Bottles');
  //         if (quantity > 0 && (plan == 'Sale' || (isPetBottle && plan == 'Facility'))) {
  //           billTotal += quantity * price;
  //         }
  //       });
  //     }
  //     return total + billTotal;
  //   });
  //   print("dkmsjnjcni $totalProductSaleAmount");
  //   notifyListeners();
  // }
  // Future<double> productWiseSalesTotalAmount(
  //     String regionId,
  //     DateTime startDate,
  //     DateTime endDate,
  //     ) async {
  //   final agg = await db
  //       .collection('BILLS')
  //       .where('REGION_ID', isEqualTo: regionId)
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .aggregate(sum('GRAND_TOTAL'))   // <- aggregation happens here
  //       .get();
  //
  //   totalProductSaleAmount = agg.getSum('GRAND_TOTAL') ?? 0.0;
  //   notifyListeners();
  //   return totalProductSaleAmount;
  // }

  Future<Map<String, String?>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route = prefs.getString('route');
    String? region = prefs.getString('region');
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

  Future<void> getSalesManagerRoutesAndExecutives(String regionId) async {
    await getSalesManagerRoutes(regionId);
    await fetchSalesExecutiveByRegion(regionId);
  }

  Future<void> getSalesManagerRoutesAndExecutivesGM({String? regionId}) async {
    if (regionId == null || regionId.isEmpty || regionId.toLowerCase() == 'all') {
      await fetchSalesManagerRoutesGM();
      buildCombinedList();
    } else {
      await getSalesManagerRoutes(regionId);
      await fetchSalesExecutiveByRegion(regionId);
    }
  }

  List<RouteOrExecutiveModel> combinedRouteAndStaffList = [];
  List<RouteOrExecutiveModel> filteredCombinedRouteAndStaffList = [];

  Future<void> fetchSalesExecutiveByRegion(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutiveByRegion',
    );
    try {
      Query query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where("STAFF_REGION_ID", isEqualTo: regionId);

      final querySnapshot = await query.get();
      final List<RouteOrExecutiveModel> executiveItems = [];

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final staff = StaffModel.fromMap(data);

        if (staff.id.isNotEmpty && staff.name.isNotEmpty) {
          executiveItems.add(RouteOrExecutiveModel(
            id: staff.id,
            displayName: staff.name,
            type: 'executive',
            regionId: staff.region,
            staffId: staff.id,
          ));
        }
      }

      debugPrint(
          "Fetched ${executiveItems.length} Sales Executives for region: $regionId");
      buildCombinedList(executiveItems: executiveItems);
    } catch (e) {
      debugPrint("Error fetching staff by region: $e");
      buildCombinedList();
    } finally {
      session.end();
    }
    notifyListeners();
  }

  void buildCombinedList({List<RouteOrExecutiveModel>? executiveItems}) {
    combinedRouteAndStaffList.clear();

    combinedRouteAndStaffList.add(RouteOrExecutiveModel(
      id: '',
      displayName: 'All',
      type: 'route',
      regionId: '',
    ));
    for (final route in salesManagerRoutes.skip(1)) {
      combinedRouteAndStaffList.add(RouteOrExecutiveModel(
        id: route.routeId,
        displayName: route.routeName,
        type: 'route',
        regionId: route.regionId,
        routeId: route.routeId,
      ));
    }

    if (executiveItems != null) {
      combinedRouteAndStaffList.addAll(executiveItems);
    }

    filteredCombinedRouteAndStaffList = List.from(combinedRouteAndStaffList);
  }

  List<RoutesForSalesManagerModel> salesManagerRoutes = [];
  String selectedRoute = "";
  String selectedName = "";
  String selectedType = "route";
  void selectRouteNumber(String value, {String? type, String? displayName}) {
    Future.microtask(() {
      selectedRoute = value;
      selectedName = displayName!;
      selectedType = type!;
      String today = DateFormat('dd-MM-yyyy').format(DateTime.now());
      missingFromDate = today;
      missingToDate = today;
      excessFromDate = today;
      excessToDate = today;
      notifyListeners();
    });
  }

  Future<void> fetchSalesManagerRoutes(
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesManagerRoutes',
    );
    try {
      salesManagerRoutes.clear();
      // Adding the "All" route first
      salesManagerRoutes.add(RoutesForSalesManagerModel(
        "",
        "All",
        "",
        '',
      ));

      // Query Firestore for routes by REGION_ID
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead('ROUTES', "REGION_ID", querySnapshot.docs.length);

      print("🔥 Docs found: ${querySnapshot.docs.length}");

      // Add each route to the list
      for (final doc in querySnapshot.docs) {
        final data = doc.data();

        // Ensure data fields are present, log any missing fields
        final routeId = data["ROUTE_ID"] ?? "";
        final routeName = data["ROUTE_NO"] ?? "";
        final regionName = data["REGION_NAME"] ?? "";

        // Add the route to the list
        salesManagerRoutes.add(RoutesForSalesManagerModel(
          routeId,
          routeName,
          regionName,
          regionId,
        ));
      }

      // Check the length of the final list
      print("dnhnsubhudsbbv: ${salesManagerRoutes.length}");

      // Notify listeners to update UI
      notifyListeners();
    } catch (e) {
      // Log the error message
      debugPrint("❌ Error fetching sales manager routes: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchSalesManagerRoutesGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesManagerRoutesGM',
    );
    try {
      salesManagerRoutes.clear();
      // Adding the "All" route first
      salesManagerRoutes.add(RoutesForSalesManagerModel(
        "",
        "All",
        "",
        '',
      ));

      final querySnapshot = await db.collection("ROUTES").get();
      session.trackRead('ROUTES', "All", querySnapshot.docs.length);
      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        final routeId = data["ROUTE_ID"] ?? "";
        final routeName = data["ROUTE_NO"] ?? "";
        final regionName = data["REGION_NAME"] ?? "";
        final regionId = data["REGION_ID"] ?? "";

        salesManagerRoutes.add(RoutesForSalesManagerModel(
          routeId,
          routeName,
          regionName,
          regionId,
        ));
      }

      print("dnhnsubhudsbbv: ${salesManagerRoutes.length}");

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching sales manager routes: $e");
    } finally {
      session.end();
    }
  }

// inside SalesManagerMainProvider
  Future<void> reloadFOCData(String region, String sortedValue,
      String sortedType, String status, BuildContext context) async {
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    final start = salesReportFromDateTime ?? firstDate;
    final end = salesReportToDateTime ?? endDate;
    // if (sortedValue == 'All') {
    //   // combinedList=originalList;
    //   await fetchFOCStatusWiseData(region, status, start, end, context);
    // } else {
    await fetchFOCStatusRouteWiseData(
        region, status, start, end, sortedValue, sortedType, context);
    // }
  }

  Map<String, int> initialQuantities = {};
  void setInitialQuantities(MissingAndExcessModel model) {
    for (var product in model.productsList) {
      initialQuantities[product.productId] = product.quantity;
      debugPrint(
          'Set initial quantity for ${product.productId}: ${product.quantity}');
    }
    notifyListeners();
  }

  void incrementMissing(
      ProductsForSalesManagerModel product, BuildContext context) {
    final initialQuantity = initialQuantities[product.productId]; // No fallback
    if (initialQuantity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Initial quantity not found for ${product.productName}",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    if (product.quantity < initialQuantity) {
      product.quantity++;
      notifyListeners();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Cannot increment above $initialQuantity",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void decrementMissing(
      ProductsForSalesManagerModel product, BuildContext context) {
    if (product.quantity > 0) {
      product.quantity--;
      notifyListeners();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Cannot decrement below 0",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // void incrementMissing(ProductsForSalesManagerModel product) {
  //   product.quantity++;
  //   notifyListeners();
  // }
  // void decrementMissing(ProductsForSalesManagerModel product) {
  //   if (product.quantity>0) {
  //     product.quantity--;
  //   }
  //   notifyListeners();
  // }

  String? approvingDocId;
  String? rejectingDocId;
  Future<void> sendMissingApprovalRequest(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'sendMissingApprovalRequest',
    );
    try {
      approvingDocId = docId;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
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
        "APPROVAL_STATUS": "APPROVED",
        "OTHER_PRODUCTS": missingProductsList[index]
            .productsList
            .map((product) => {
                  "productId": product.productId,
                  "productCategory": product.category,
                  "productName": product.productName,
                  "quantity": product.quantity,
                  "PRICE": product.price,
                })
            .toList(),
      };
      await db.collection("SHORTAGE_OR_EXCESS").doc(docId).update(map);
      fetchMissingCounts(
        firstDate,
        endDate,
        regionId,
        "All",
        'route',
      );
      approvingDocId = null;
      notifyListeners();
    } catch (e) {
      print("Error sending approval request: $e");
    } finally {
      session.end();
    }
  }

  Future<void> sendMissingRejectRequest(String docId) async {
    rejectingDocId = docId;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionId = prefs.getString('regionId') ?? '';
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    final session = FirestoreLogger.I.startSession(
      functionName: 'sendMissingRejectRequest',
    );
    try {
      int index = missingProductsList.indexWhere((e) => e.docId == docId);
      if (index == -1) return;

      missingProductsList[index].orderStatus = "REJECT";
      DateTime now = DateTime.now();
      final userData = await getUserData();
      final map = <String, dynamic>{
        "REJECTED_DATE": now,
        "REJECTED_DATE_MILLI": now.millisecondsSinceEpoch,
        "REJECTED_BY_PHONE": userData["phoneNumber"] ?? "",
        "REJECTED_BY_NAME": userData["userName"] ?? "",
        "REJECTED_ADDED_BY_ID": userData["userId"] ?? "",
        "ORDER_STATUS": "REJECT",
        "APPROVAL_STATUS": "REJECT",
        "OTHER_PRODUCTS": missingProductsList[index]
            .productsList
            .map((product) => {
                  "productId": product.productId,
                  "productCategory": product.category,
                  "productName": product.productName,
                  "quantity": product.quantity,
                  "PRICE": product.price,
                })
            .toList(),
      };
      await db.collection("SHORTAGE_OR_EXCESS").doc(docId).update(map);
      fetchMissingCounts(
        firstDate,
        endDate,
        regionId,
        "All",
        'route',
      );
      rejectingDocId = null;
      notifyListeners();
    } catch (e) {
      print("Error sending reject request: $e");
    } finally {
      session.end();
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

    final session = FirestoreLogger.I.startSession(
      functionName: 'checkSalesManager',
    );
    try {
      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: phoneNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
          .get();
      session.trackRead('STAFF_DETAILS', "STAFF_PHONE_NUMBER", staffSnapshot.docs.length);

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
          addedDate = DateFormat('dd-MM-yyyy')
              .format((staffData['ADDED_TIME'] as Timestamp).toDate());
        } else if (staffData['ADDED_TIME'] is String) {
          addedDate = staffData['ADDED_TIME'];
        }
      }
      String vacationFrom = '';
      String vacationTo = '';

      if (staffData['VACATION_FROM'] != null &&
          staffData['VACATION_FROM'] is Timestamp) {
        vacationFrom = DateFormat('dd-MM-yyyy')
            .format((staffData['VACATION_FROM'] as Timestamp).toDate());
      }

      if (staffData['VACATION_TO'] != null &&
          staffData['VACATION_TO'] is Timestamp) {
        vacationTo = DateFormat('dd-MM-yyyy')
            .format((staffData['VACATION_TO'] as Timestamp).toDate());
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
        staffData['ACTIVE_CUSTOMER'] ?? '',
        staffData['VACATION_STATUS'] ?? '',
        addedDate, vacationFrom,
        vacationTo,
        isDeactivated: false, staffData['CREDIT_LIMIT'] ?? 0,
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
    } finally {
      session.end();
    }
  }

  // fetch routes ....

  List<Map<String, dynamic>> routesForListing = [];
  Map<String, Map<String, int>> routeCustomerCounts = {};

  Future<void> getSalesManagerRoutes(String regionId) async {
    routesForListing.clear();
    salesManagerRoutes.clear();
    filteredRoutesForListing.clear();
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesManagerRoutes',
    );
    try {
      // 1. fetch routes
      salesManagerRoutes.add(RoutesForSalesManagerModel(
        "",
        "All",
        "",
        '',
      ));
      final routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      if (routesSnapshot.docs.isNotEmpty) {
        for (final doc in routesSnapshot.docs) {
          final data = doc.data();

          // Ensure data fields are present, log any missing fields
          final routeId = data["ROUTE_ID"] ?? "";
          final routeName = data["ROUTE_NO"] ?? "";
          final regionName = data["REGION_NAME"] ?? "";

          // Add the route to the list
          salesManagerRoutes.add(RoutesForSalesManagerModel(
            routeId,
            routeName,
            regionName,
            regionId,
          ));
        }
        routesForListing = routesSnapshot.docs.map((d) => d.data()).toList();
        filteredRoutesForListing = List.from(routesForListing);
        // await populateCustomerCounts(regionId);

        notifyListeners();
      }
    } catch (e) {
      error = 'Routes not get.............: $e';
      notifyListeners();
    } finally {
      session.end();
    }
  }

//  customer details fetch ......
  String convertDayToShortFormat(String fullDay) {
    switch (fullDay) {
      case 'Sunday':
        return 'Sun';
      case 'Monday':
        return 'Mon';
      case 'Tuesday':
        return 'Tue';
      case 'Wednesday':
        return 'Wed';
      case 'Thursday':
        return 'Thu';
      case 'Saturday':
        return 'Sat';
      default:
        return '';
    }
  }

  Future<void> populateCustomerCounts(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'populateCustomerCounts',
    );
    try {
      String today = DateFormat('EEEE').format(DateTime.now());
      routeCustomerCounts = {};

      for (final r in routesForListing) {
        final routeNo = (r['ROUTE_NUMBER'] ?? '').trim();

        if (routeNo.isNotEmpty) {
          routeCustomerCounts[routeNo] = {
            'Sun': 0,
            'Mon': 0,
            'Tue': 0,
            'Wed': 0,
            'Thu': 0,
            'Sat': 0,
          };
        }
      }

      final custSnap = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('DELIVERY_DAY', arrayContains: today)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead('CUSTOMERS', "REGION_ID", custSnap.docs.length);
      if (custSnap.docs.isNotEmpty) {
        for (final doc in custSnap.docs) {
          final data = doc.data();
          final routeNumber = (data['ROUTE_NUMBER'] ?? '').trim();

          List<dynamic> deliveryDays = [];
          if (data['DELIVERY_DAY'] is List) {
            deliveryDays = data['DELIVERY_DAY'];
          } else if (data['DELIVERY_DAY'] is String) {
            deliveryDays = data['DELIVERY_DAY']
                .toString()
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList();
          }

          for (final day in deliveryDays) {
            final shortDay = convertDayToShortFormat(day.toString().trim());
            final routeMap = routeCustomerCounts[routeNumber];
            if (routeMap != null && routeMap.containsKey(shortDay)) {
              routeMap[shortDay] = routeMap[shortDay]! + 1;
            }
          }
        }
        notifyListeners();
      }
    } catch (e) {
      error = 'Error fetching customer counts: $e';
    } finally {
      session.end();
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
            route['ROUTE_NO_NUMBER'] ??
            "";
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
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionId = prefs.getString('regionId') ?? '';
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutivesForRoute',
    );
    try {
      executivesForRoute.clear();
      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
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
        }
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }

        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID']?.toString() ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE_BASE64'] ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          routes,
          routeIds,
          data['ACTIVE_CUSTOMER'] ?? '',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] == true,
          double.tryParse(data['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
        );
      }).toList();

      print("Mapped Executives: ${executivesForRoute.length}");
      filteredExecutivesForRoute = executivesForRoute;
      notifyListeners();
    } catch (e) {
      error = 'Failed to fetch executives for route $routeNumber: $e';
      notifyListeners();
    } finally {
      session.end();
    }
  }

  List<StaffDetailsClass> salesMenForRoute = [];

  Future<void> salesMenForRouteSelect(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'salesMenForRouteSelect',
    );
    try {
      salesMenForRoute.clear();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';
      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .get();
      session.trackRead('STAFF_DETAILS', "STAFF_JOB_ROLE", executivesSnapshot.docs.length);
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
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          (data['TRANSFER_TO_ROUTE_NUMBER'] ?? '').toString(),
          data['SECTION'] ?? '',
          (data['TRANSFER_TO_ROUTE_ID'] ?? '').toString(),
          (data['STAFF_JOB_ROLE'] ?? '').toString(),
          (data['STAFF_ID'] ?? '').toString(),
          (data['STAFF_REGION'] ?? '').toString(),
          (data['STAFF_REGION_ID'] ?? '').toString(),
          (data['STAFF_EMPLOYEE_ID'] ?? '').toString(),
          (data['STAFF_EMIRATES_ID'] ?? '').toString(),
          (data['STAFF_NAME'] ?? '').toString(),
          (data['STAFF_IMAGE_BASE64'] ?? '').toString(),
          (data['STAFF_PHONE_NUMBER'] ?? '').toString(),
          (data['STAFF_WHATSAPP_NUMBER'] ?? '').toString(),
          (data['STAFF_LATITUDE'] ?? '').toString(),
          (data['STAFF_LONGITUDE'] ?? '').toString(),
          routes,
          routeIds,
          (data['ACTIVE_CUSTOMER'] ?? '').toString(),
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] == true,
          double.tryParse(data['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
        );
      }).toList();

      debugPrint(
          "Found ${salesMenForRoute.length} salesman for route $routeNumber");

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching salesmen: $e");
      error = 'Failed to fetch executives for route $routeNumber: $e';
      notifyListeners();
    } finally {
      session.end();
    }
  }

  // Driver......

  List<StaffDetailsClass> driverForRoute = [];

  Future<void> driverForRouteSelect(String routeNumber) async {
    print("Selected route: $routeNumber");
    final session = FirestoreLogger.I.startSession(
      functionName: 'driverForRouteSelect',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';
      driverForRoute.clear();
      QuerySnapshot executivesSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .get();
      session.trackRead('STAFF_DETAILS', "STAFF_JOB_ROLE", executivesSnapshot.docs.length);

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
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE_BASE64'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          routes,
          routeIds,
          data['ACTIVE_CUSTOMER'] ?? '',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] == true,
          double.tryParse(data['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
        );
      }).toList();

      notifyListeners();
    } catch (e) {
      error = 'Failed to fetch executives for route $routeNumber: $e';
      print(error);
      notifyListeners();
    } finally {
      session.end();
    }
  }

  bool isPhoneOrderDoc(Map<String, dynamic>? data) {
    if (data == null) return false;
    final fromWhere = (data['FROM_WHERE'] ?? data['fromWhere'] ?? '')
        .toString()
        .toUpperCase();
    final phoneOrderId = (data['PHONE_ORDER_ID'] ??
            data['phoneOrderId'] ??
            data['PHONEORDER_ID'] ??
            '')
        .toString();
    final orderType =
        (data['ORDER_TYPE'] ?? data['orderType'] ?? data['TYPE'] ?? '')
            .toString()
            .toUpperCase();
    final isPhoneOrder = data['IS_PHONE_ORDER'] ??
        data['isPhoneOrder'] ??
        data['is_phone_order'];

    return fromWhere.contains("PHONE") ||
        fromWhere.contains("CARE") ||
        phoneOrderId.isNotEmpty ||
        orderType.contains("PHONE") ||
        isPhoneOrder == true;
  }

  /// Progress bar functions..........

  List<int> totalProgressItems = [];
  List<int> deliveredProgressItems = [];
  List<int> pendingProgressItems = [];
  List<int> cancelledProgressItems = [];
  int totalCancelledBottles = 0;
  int totalBuildings = 0;
  int totalCancelledBuildings = 0;
  int totalDeliveredBuilding = 0;
  int totalPendingBuilding = 0;
  int totalCustomersCount = 0;
  int completedCustomersCount = 0;
  int cancelledCustomersCount = 0;
  double totalBottlesCount = 0;
  double totalCompletedBottlesCount = 0;
  double totalCancelledBottlesCount = 0;
  double totalPendingBottlesCount = 0;
  int totalPhoneOrders = 0;
  int completedPhoneOrders = 0;
  int pendingPhoneOrders = 0;
  int cancelledPhoneOrders = 0;
  int saleCustomers = 0;
  int totalSaleBottlesCount = 0;
  int totalExpectedBottles = 0;

  double smCurrentPercent = 0;
  void updatePercentage() {
    smCurrentPercent = 0;
    if (completedCustomersCount > 0) {
      smCurrentPercent = ((completedCustomersCount + cancelledCustomersCount) /
              totalCustomersCount) *
          100;
    } else {
      smCurrentPercent = 0;
    }
    notifyListeners();
  }

  List<ChartData> buildingOverViewFromRoute = [];
  fetchTodayOverView(
      String regionId, String route, DateTime startDate, DateTime endDate,
      {String? form, String? userId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverView',
    );
    try {
    buildingOverViewFromRoute = [];
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    saleCustomers = 0;
    totalSaleBottlesCount = 0;
    totalExpectedBottles = 0;
    int cancelledCustomersCount = 0;
    int cancelledPhoneOrders = 0;
    int totalCancelledBottlesCount = 0;

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    print("Today is: $today");
    Query customersOverviewQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersOverviewQuery =
          customersOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedOverviewQuery = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    if (form == "salesMen" && userId != null) {
      billsCompletedOverviewQuery =
          billsCompletedOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledOverviewQuery = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    if (form == "salesMen" && userId != null) {
      billsCancelledOverviewQuery =
          billsCancelledOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersCompletedQuery = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    if (form == "salesMen" && userId != null) {
      phoneOrdersCompletedQuery =
          phoneOrdersCompletedQuery.where("ORDER_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersPendingQuery = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    if (form == "salesMen" && userId != null) {
      phoneOrdersPendingQuery =
          phoneOrdersPendingQuery.where("ORDER_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersCancelledQuery = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    if (form == "salesMen" && userId != null) {
      phoneOrdersCancelledQuery =
          phoneOrdersCancelledQuery.where("ORDER_BY_ID", isEqualTo: userId);
    }

    final results = await Future.wait([
      customersOverviewQuery.get(),
      billsCompletedOverviewQuery.get(),
      billsCancelledOverviewQuery.get(),
      phoneOrdersCompletedQuery.get(),
      phoneOrdersPendingQuery.get(),
      phoneOrdersCancelledQuery.get(),
    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];
    final phoneOrdersCompleted = results[3];
    final phoneOrdersPending = results[4];
    final phoneOrdersCancelled = results[5];

    session.trackRead('CUSTOMERS', "REGION_ID", customersQuery.docs.length);
    session.trackRead('BILLS', "REGION_ID", completedBillsQuery.docs.length);
    session.trackRead('BILLS', "REGION_ID", cancelledBillsQuery.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneOrdersCompleted.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneOrdersPending.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneOrdersCancelled.docs.length);

    bool _isSEPhoneOrder(Map<String, dynamic> data) {
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      if (fromWhere == 'SALES_EXECUTIVE' || fromWhere == 'SALES EXECUTIVE') {
        return true;
      }
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      return addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE';
    }

    completedPhoneOrders = phoneOrdersCompleted.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      return !_isSEPhoneOrder(data);
    }).length;
    pendingPhoneOrders = phoneOrdersPending.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      return !_isSEPhoneOrder(data);
    }).length;
    cancelledPhoneOrders = phoneOrdersCancelled.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      return !_isSEPhoneOrder(data);
    }).length;

    // Build a unified map of customer data
    final Map<String, Map<String, dynamic>> allCustData = {};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      allCustData[doc.id] = data;
    }

    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    Map<String, List<Map<String, dynamic>>> buildingCustomers = {};
    for (final data in allCustData.values) {
      final bid = data['BUILDING_ID'] as String?;
      final customerId = data['CUSTOMER_ID'] as String?;

      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        buildingCustomers[bid]!.add({
          'CUSTOMER_ID': customerId,
          'data': data,
        });
      }
    }

    totalBuildings = buildingCustomers.length;

    Set<String> completedCustomerIds = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId != null && customerId.isNotEmpty) {
        completedCustomerIds.add(customerId);
      }
    }
    completedCustomersCount = completedCustomerIds.length;

    Set<String> cancelledCustomerIds = {};
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId != null &&
          customerId.isNotEmpty &&
          !completedCustomerIds.contains(customerId)) {
        cancelledCustomerIds.add(customerId);
      }
    }

    cancelledCustomersCount = cancelledCustomerIds.length;

    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final customerId = data['CUSTOMER_ID'] as String?;
        if (customerId != null && completedCustomerIds.contains(customerId)) {
          continue;
        }
        final value =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int cancelledBottles = 0;
        if (value is num)
          cancelledBottles = value.toInt();
        else if (value is String) cancelledBottles = int.tryParse(value) ?? 0;
        totalCancelledBottlesCount += cancelledBottles;
      }
    }

    totalDeliveredBuilding = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      bool allCustomersProcessed = buildingCustomerIds.every((customerId) =>
          completedCustomerIds.contains(customerId) ||
          cancelledCustomerIds.contains(customerId));

      bool atLeastOneCompleted = buildingCustomerIds
          .any((customerId) => completedCustomerIds.contains(customerId));

      if (allCustomersProcessed && atLeastOneCompleted) {
        totalDeliveredBuilding++;
      }
    }

    totalCancelledBuildings = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      bool allCustomersCancelled = buildingCustomerIds
          .every((customerId) => cancelledCustomerIds.contains(customerId));

      if (allCustomersCancelled) {
        totalCancelledBuildings++;
      }
    }

    totalPendingBuilding =
        totalBuildings - totalDeliveredBuilding - totalCancelledBuildings;

    final Set<String> uniqueCustomers = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final customerId = data['CUSTOMER_ID'] as String?;
        if (customerId != null && customerId.isNotEmpty) {
          if (!uniqueCustomers.contains(customerId)) {
            uniqueCustomers.add(customerId);
            saleCustomers++;
          }
        }
      }
    }

    final completedBillsSnapshot = results[1];
    for (final doc in completedBillsSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;

      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final mainVal =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        final focVal = data['FOC_BOTTLES'] ?? 0;
        final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
        double amt = 0.0;
        if (mainVal is num)
          amt += mainVal.toDouble();
        else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
        if (focVal is num)
          amt += focVal.toDouble();
        else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
        if (mfocVal is num)
          amt += mfocVal.toDouble();
        else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
        totalSaleBottlesCount += amt.toInt();
      }
    }

    for (final data in allCustData.values) {
      final dsrBottles = data['DSR_BOTTLES'] as int? ?? 0;
      print("dsr count " + dsrBottles.toString());
      print("totalExpectedBottles count " + totalExpectedBottles.toString());
      totalExpectedBottles += dsrBottles;
    }

    buildingOverViewFromRoute = [
      ChartData(
        delivered: totalDeliveredBuilding,
        pending: totalPendingBuilding,
        cancelled: totalCancelledBuildings,
        saleCustomers: saleCustomers,
        deliveredBottles: totalSaleBottlesCount,
        totalExpectedBottles: totalExpectedBottles,
        deliveredPhoneOrders: completedPhoneOrders,
      ),
    ];

    print(totalCustomersCount);
    print(totalBottlesCount.toInt());
    print(totalPhoneOrders);
    print(totalPetBottles);
    print("totalPetBottles");

    totalProgressItems = [
      totalCustomersCount,
      totalBottlesCount.toInt(),
      totalPhoneOrders,
      totalPetBottles
    ];

    cancelledProgressItems = [
      cancelledCustomersCount,
      totalCancelledBottlesCount.toInt(),
      cancelledPhoneOrders,
      0
    ];

    deliveredProgressItems = [
      completedCustomersCount,
      totalCompletedBottlesCount.toInt(),
      completedPhoneOrders,
      0
    ];

    final pendingCustomers = totalCustomersCount -
        (completedCustomersCount + cancelledCustomersCount);

    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      final value =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      customerDeliveredBottles[customerId] =
          (customerDeliveredBottles[customerId] ?? 0.0) + amt;
    }

    int pendingBottles = 0;
    for (final e in allCustData.values) {
      final custId = (e['CUSTOMER_ID'] ?? e['id'] ?? '').toString();
      if (custId.isEmpty) continue;

      int dsrBottles = 0;
      final value = e['DSR_BOTTLES'];
      if (value is int)
        dsrBottles = value;
      else if (value is double)
        dsrBottles = value.toInt();
      else if (value is String) dsrBottles = int.tryParse(value) ?? 0;

      if (completedCustomerIds.contains(custId)) {
        final delivered = (customerDeliveredBottles[custId] ?? 0.0).toInt();
        if (dsrBottles > delivered) {
          pendingBottles += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottles += dsrBottles;
      }
    }
    totalPendingBottlesCount = pendingBottles.toDouble();
    totalBottlesCount = totalCompletedBottlesCount +
        totalPendingBottlesCount +
        totalCancelledBottlesCount;
    totalProgressItems[1] = totalBottlesCount.toInt();

    pendingProgressItems = [
      pendingCustomers < 0 ? 0 : pendingCustomers,
      pendingBottles < 0 ? 0 : pendingBottles,
      pendingPhoneOrders,
      0
    ];

    // totalProgressItems=[
    //   totalCustomersCount,
    //   totalBottlesCount.toInt(),
    //   completedPhoneOrders + pendingPhoneOrders,
    //   totalPetBottles
    // ];
    //
    // cancelledProgressItems=[
    //   cancelledCustomersCount,
    //   totalCancelledBottlesCount.toInt(),
    //   cancelledPhoneOrders,
    //   0
    // ];
    //
    // deliveredProgressItems=[
    //   completedCustomersCount,
    //   totalCompletedBottlesCount.toInt(),
    //   completedPhoneOrders,
    //   0
    // ];
    //
    // pendingProgressItems=[
    //   totalCustomersCount-(completedCustomersCount+cancelledCustomersCount),
    //   (totalBottlesCount-(totalCompletedBottlesCount+totalCancelledBottlesCount)).toInt(),
    //   pendingPhoneOrders,
    //   0
    // ];

    print(" UPDATED PROGRESS ITEMS:");
    print("Cancelled: $cancelledProgressItems");
    print("Delivered: $deliveredProgressItems");
    print("Pending: $pendingProgressItems");
    print(pendingProgressItems.length);
    print(cancelledProgressItems.length);
    print(deliveredProgressItems.length);
    print("qwertyui");
    notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchTodayOverViewBM(String routeId, DateTime startDate, DateTime endDate,
      {String? form, String? userId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverViewBM',
    );
    try {
    buildingOverViewFromRoute = [];
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    saleCustomers = 0;
    totalSaleBottlesCount = 0;
    totalExpectedBottles = 0;
    int cancelledCustomersCount = 0;
    int cancelledPhoneOrders = 0;
    int totalCancelledBottlesCount = 0;

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    print("Today is: $today");
    Query customersOverviewQuery = db
        .collection('CUSTOMERS')
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersOverviewQuery =
          customersOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedOverviewQuery = db
        .collection("BILLS")
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    if (form == "salesMen" && userId != null) {
      billsCompletedOverviewQuery =
          billsCompletedOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledOverviewQuery = db
        .collection("BILLS")
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    if (form == "salesMen" && userId != null) {
      billsCancelledOverviewQuery =
          billsCancelledOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersCompletedQuery = db
        .collection("PHONE_ORDERS")
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    if (form == "salesMen" && userId != null) {
      phoneOrdersCompletedQuery =
          phoneOrdersCompletedQuery.where("ORDER_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersPendingQuery = db
        .collection("PHONE_ORDERS")
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    if (form == "salesMen" && userId != null) {
      phoneOrdersPendingQuery =
          phoneOrdersPendingQuery.where("ORDER_BY_ID", isEqualTo: userId);
    }

    final results = await Future.wait([
      customersOverviewQuery.get(),
      billsCompletedOverviewQuery.get(),
      billsCancelledOverviewQuery.get(),
      phoneOrdersCompletedQuery.get(),
      phoneOrdersPendingQuery.get(),
    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];
    final phoneOrdersCompleted = results[3];
    final phoneOrdersPending = results[4];

    session.trackRead('CUSTOMERS', "REGION_ID", customersQuery.docs.length);
    session.trackRead('BILLS', "REGION_ID", completedBillsQuery.docs.length);
    session.trackRead('BILLS', "REGION_ID", cancelledBillsQuery.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneOrdersPending.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneOrdersCompleted.docs.length);

    bool _isSEPhoneOrderBM(Map<String, dynamic> data) {
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      if (fromWhere == 'SALES_EXECUTIVE' || fromWhere == 'SALES EXECUTIVE') {
        return true;
      }
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      return addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE';
    }

    completedPhoneOrders = phoneOrdersCompleted.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      return !_isSEPhoneOrderBM(data);
    }).length;
    pendingPhoneOrders = phoneOrdersPending.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      return !_isSEPhoneOrderBM(data);
    }).length;

    // Get all customers grouped by building (CORRECTED BUILDING LOGIC)
    // Build a unified map of customer data
    final Map<String, Map<String, dynamic>> allCustData = {};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      allCustData[doc.id] = data;
    }

    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    Map<String, List<Map<String, dynamic>>> buildingCustomers = {};
    for (final data in allCustData.values) {
      final bid = data['BUILDING_ID'] as String?;
      final customerId = data['CUSTOMER_ID'] as String?;

      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        buildingCustomers[bid]!.add({
          'CUSTOMER_ID': customerId,
          'data': data,
        });
      }
    }

    // Count total buildings
    totalBuildings = buildingCustomers.length;

    // Get completed customer IDs
    Set<String> completedCustomerIds = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId != null && customerId.isNotEmpty) {
        completedCustomerIds.add(customerId);
      }
    }
    completedCustomersCount = completedCustomerIds.length;

    // Get cancelled customer IDs
    Set<String> cancelledCustomerIds = {};
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId != null &&
          customerId.isNotEmpty &&
          !completedCustomerIds.contains(customerId)) {
        cancelledCustomerIds.add(customerId);
      }
    }

    cancelledCustomersCount = cancelledCustomerIds.length;

    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final customerId = data['CUSTOMER_ID'] as String?;
        if (customerId != null && completedCustomerIds.contains(customerId)) {
          continue;
        }
        final value =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int cancelledBottles = 0;
        if (value is num)
          cancelledBottles = value.toInt();
        else if (value is String) cancelledBottles = int.tryParse(value) ?? 0;
        totalCancelledBottlesCount += cancelledBottles;
      }
    }

    totalDeliveredBuilding = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      // Check if ALL customers in this building are completed or cancelled (at least one completed)
      bool allCustomersProcessed = buildingCustomerIds.every((customerId) =>
          completedCustomerIds.contains(customerId) ||
          cancelledCustomerIds.contains(customerId));

      bool atLeastOneCompleted = buildingCustomerIds
          .any((customerId) => completedCustomerIds.contains(customerId));

      if (allCustomersProcessed && atLeastOneCompleted) {
        totalDeliveredBuilding++;
      }
    }

    // Count cancelled buildings (only when ALL customers in building are cancelled)
    totalCancelledBuildings = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      // Check if ALL customers in this building are cancelled
      bool allCustomersCancelled = buildingCustomerIds
          .every((customerId) => cancelledCustomerIds.contains(customerId));

      if (allCustomersCancelled) {
        totalCancelledBuildings++;
      }
    }

    // Calculate pending buildings
    totalPendingBuilding =
        totalBuildings - totalDeliveredBuilding - totalCancelledBuildings;

    final Set<String> uniqueCustomers = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final customerId = data['CUSTOMER_ID'] as String?;
        if (customerId != null && customerId.isNotEmpty) {
          if (!uniqueCustomers.contains(customerId)) {
            uniqueCustomers.add(customerId);
            saleCustomers++;
          }
        }
      }
    }

    final completedBillsSnapshot = results[1];
    for (final doc in completedBillsSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;

      if (data != null) {
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .toUpperCase();
        if (addedAdminType == 'SALES EXECUTIVE' ||
            addedByType == 'SALES EXECUTIVE' ||
            addedByRole == 'SALES EXECUTIVE' ||
            addedAdminType == 'SALESEXECUTIVE' ||
            addedByType == 'SALESEXECUTIVE' ||
            addedAdminType == 'SE' ||
            addedByType == 'SE') {
          continue;
        }
        final mainVal =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        final focVal = data['FOC_BOTTLES'] ?? 0;
        final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
        double amt = 0.0;
        if (mainVal is num)
          amt += mainVal.toDouble();
        else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
        if (focVal is num)
          amt += focVal.toDouble();
        else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
        if (mfocVal is num)
          amt += mfocVal.toDouble();
        else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
        totalSaleBottlesCount += amt.toInt();
      }
    }

    for (final data in allCustData.values) {
      final dsrBottles = data['DSR_BOTTLES'] as int? ?? 0;
      print("dsr count " + dsrBottles.toString());
      print("totalExpectedBottles count " + totalExpectedBottles.toString());
      totalExpectedBottles += dsrBottles;
    }

    buildingOverViewFromRoute = [
      ChartData(
        delivered: totalDeliveredBuilding,
        pending: totalPendingBuilding,
        cancelled: totalCancelledBuildings,
        saleCustomers: saleCustomers,
        deliveredBottles: totalSaleBottlesCount,
        totalExpectedBottles: totalExpectedBottles,
        deliveredPhoneOrders: completedPhoneOrders,
      ),
    ];

    print(totalCustomersCount);
    print(totalBottlesCount.toInt());
    print(totalPhoneOrders);
    print(totalPetBottles);
    print("totalPetBottles");

    totalProgressItems = [
      totalCustomersCount,
      totalBottlesCount.toInt(),
      completedPhoneOrders + pendingPhoneOrders,
      totalPetBottles
    ];

    cancelledProgressItems = [
      cancelledCustomersCount,
      totalCancelledBottlesCount.toInt(),
      cancelledPhoneOrders,
      0
    ];

    deliveredProgressItems = [
      completedCustomersCount,
      totalCompletedBottlesCount.toInt(),
      completedPhoneOrders,
      0
    ];

    final pendingCustomers = totalCustomersCount -
        (completedCustomersCount + cancelledCustomersCount);

    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      final value =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      customerDeliveredBottles[customerId] =
          (customerDeliveredBottles[customerId] ?? 0.0) + amt;
    }

    int pendingBottles = 0;
    for (final e in allCustData.values) {
      final custId = (e['CUSTOMER_ID'] ?? e['id'] ?? '').toString();
      if (custId.isEmpty) continue;

      int dsrBottles = 0;
      final value = e['DSR_BOTTLES'];
      if (value is int)
        dsrBottles = value;
      else if (value is double)
        dsrBottles = value.toInt();
      else if (value is String) dsrBottles = int.tryParse(value) ?? 0;

      if (completedCustomerIds.contains(custId)) {
        final delivered = (customerDeliveredBottles[custId] ?? 0.0).toInt();
        if (dsrBottles > delivered) {
          pendingBottles += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottles += dsrBottles;
      }
    }
    totalPendingBottlesCountSalesMen = pendingBottles.toDouble();
    totalPendingBottlesCount = pendingBottles.toDouble();
    totalBottlesCount = totalCompletedBottlesCount +
        totalPendingBottlesCount +
        totalCancelledBottlesCount;
    totalProgressItems[1] = totalBottlesCount.toInt();

    pendingProgressItems = [
      pendingCustomers < 0 ? 0 : pendingCustomers,
      pendingBottles < 0 ? 0 : pendingBottles,
      pendingPhoneOrders,
      0
    ];

    print("✅ UPDATED PROGRESS ITEMS:");
    print("Cancelled: $cancelledProgressItems");
    print("Delivered: $deliveredProgressItems");
    print("Pending: $pendingProgressItems");
    print(pendingProgressItems.length);
    print(cancelledProgressItems.length);
    print(deliveredProgressItems.length);
    print("qwertyui");
    notifyListeners();
    } finally {
      session.end();
    }
  }

  int totalPetBottles = 0;
  // fetchPetBottlesOverview(String regionId,String route) async {
  //   totalPetBottles = 0;
  //   final String today = DateFormat('EEEE').format(DateTime.now());
  //   final querySnap = await db
  //       .collection('CUSTOMERS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where('ROUTE_NUMBER', isEqualTo: route)
  //       .where('DELIVERY_DAY', arrayContains: today)
  //       .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
  //       .get();
  //   if (querySnap.docs.isEmpty) return 0;
  //   for (final doc in querySnap.docs) {
  //     final productsRaw = doc.data()['PRODUCTS'];
  //     if (productsRaw is! Map) continue;
  //     final products = Map<String, dynamic>.from(productsRaw);
  //     totalPetBottles += products.values
  //         .where((p) =>
  //     (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
  //         (p['PLAN'] as String).trim() == 'Weekly')
  //         .map((p) => p['QUANTITY'] as num? ?? 0)
  //         .fold<int>(0, (total, q) => total + q.toInt());
  //   }
  //
  //   notifyListeners();
  // }
  fetchPetBottlesOverview(String regionId, String route,
      {String? form, String? userId, DateTime? selectedDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverview',
    );
    try {
    totalPetBottles = 0;
    final String today =
        DateFormat('EEEE').format(selectedDate ?? DateTime.now());

    Query petBottlesQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: route)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE');

    if (form == "salesMen" && userId != null) {
      petBottlesQuery = petBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    final querySnap = await petBottlesQuery.get();

    if (querySnap.docs.isEmpty) return 0;

    for (final doc in querySnap.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final productsRaw = data?['PRODUCTS'];
      if (productsRaw is! Map) continue;
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottles += products.values
          .where((p) =>
              (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
              (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchPetBottlesOverviewBM(String routeId,
      {String? form, String? userId, DateTime? selectedDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverviewBM',
    );
    try {
    totalPetBottles = 0;
    final String today =
        DateFormat('EEEE').format(selectedDate ?? DateTime.now());

    Query petBottlesQuery = db
        .collection('CUSTOMERS')
        .where("ROUTE_ID", isEqualTo: routeId)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE');

    if (form == "salesMen" && userId != null) {
      petBottlesQuery = petBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    final querySnap = await petBottlesQuery.get();

    if (querySnap.docs.isEmpty) return 0;

    for (final doc in querySnap.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final productsRaw = data?['PRODUCTS'];
      if (productsRaw is! Map) continue;
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottles += products.values
          .where((p) =>
              (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
              (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
    } finally {
      session.end();
    }
  }

  bool isDeliveryLoading = false;

  Future<void> fetchTodayDeliveriesCount(
      String regionId, String rote, DateTime startDate, DateTime endDate,
      {String? form, String? userId, bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCount',
    );
    try {
    isDeliveryLoading = true;
    notifyListeners();

    print("🔥 [DELIVERY PROGRESS FIRESTORE READ] Fetching delivery progress for Route=$rote, Region=$regionId");
    print("DEBUG: Route=$rote, StartDate=$startDate, EndDate=$endDate");
    print("DEBUG: regionId  =$regionId");
    print("DEBUG: form=$form, userId=$userId");

    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;
    notifyListeners();

    String today = DateFormat('EEEE').format(startDate);
    final startDT =
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    final endDT =
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    Query customersQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersQuery = customersQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query customersQueryForBottles = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersQueryForBottles =
          customersQueryForBottles.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query customersQueryForGet = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
        .where("DELIVERY_DAY", arrayContains: today);

    if (form == "salesMen" && userId != null) {
      customersQueryForGet =
          customersQueryForGet.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("ROUTE_NUMBER", isEqualTo: rote);

    if (form == "salesMen" && userId != null) {
      billsCompletedQuery =
          billsCompletedQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote);

    if (form == "salesMen" && userId != null) {
      billsCompletedBottlesQuery =
          billsCompletedBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote);

    if (form == "salesMen" && userId != null) {
      billsCancelledQuery =
          billsCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("REGION_ID", isEqualTo: regionId);

    if (form == "salesMen" && userId != null) {
      billsCancelledBottlesQuery =
          billsCancelledBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersTotalTSQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDT)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDT)
        .where("ROUTE_NUMBER", isEqualTo: rote);
    if (regionId.isNotEmpty) {
      phoneOrdersTotalTSQuery =
          phoneOrdersTotalTSQuery.where("REGION_ID", isEqualTo: regionId);
    }

    Query phoneOrdersTotalStrQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
        .where("ROUTE_NUMBER", isEqualTo: rote);
    if (regionId.isNotEmpty) {
      phoneOrdersTotalStrQuery =
          phoneOrdersTotalStrQuery.where("REGION_ID", isEqualTo: regionId);
    }

    if (form == "salesMen" && userId != null) {
      phoneOrdersTotalTSQuery =
          phoneOrdersTotalTSQuery.where("ADDED_BY_ID", isEqualTo: userId);
      phoneOrdersTotalStrQuery =
          phoneOrdersTotalStrQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    final results = await Future.wait([
      customersQuery.count().get(),
      customersQueryForBottles.aggregate(sum('DSR_BOTTLES')).get(),
      customersQueryForGet.get(),
      billsCompletedQuery.get(),
      billsCompletedBottlesQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      billsCancelledQuery.get(),
      billsCancelledBottlesQuery.aggregate(sum('DSR_BOTTLES')).get(),
      phoneOrdersTotalTSQuery.get(),
      phoneOrdersTotalStrQuery.get(),
    ]);

    final customersCount = results[0] as AggregateQuerySnapshot;
    final totalBottleQuery = results[1] as AggregateQuerySnapshot;
    final querySnapshot = results[2] as QuerySnapshot;
    final billQuerySnapshot = results[3] as QuerySnapshot;
    final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
    final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
    final cancelBillCancelledBottleQuery = results[6] as AggregateQuerySnapshot;
    final phoneSnapTS = results[7] as QuerySnapshot;
    final phoneSnapStr = results[8] as QuerySnapshot;


    session.trackRead('CUSTOMERS', "REGION_ID", 1);
    session.trackRead('CUSTOMERS', "REGION_ID", 1);
    session.trackRead('CUSTOMERS', "REGION_ID", querySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", billQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('BILLS', "REGION_ID", cancelBillQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneSnapTS.docs.length);
    session.trackRead('PHONE_ORDERS', "REGION_ID", phoneSnapStr.docs.length);

    final Map<String, QueryDocumentSnapshot> phoneDocsMap = {};
    for (final doc in phoneSnapTS.docs) {
      phoneDocsMap[doc.id] = doc;
    }
    for (final doc in phoneSnapStr.docs) {
      phoneDocsMap[doc.id] = doc;
    }

    // Remove phone orders placed by Sales Executive (FROM_WHERE == 'SALES_EXECUTIVE')
    phoneDocsMap.removeWhere((_, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return false;
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      if (fromWhere == 'SALES_EXECUTIVE' || fromWhere == 'SALES EXECUTIVE') return true;
      final addedAdminType = (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType = (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      return addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE';
    });

    totalPhoneOrders = phoneDocsMap.length;
    completedPhoneOrders = phoneDocsMap.values.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
          .toString()
          .toUpperCase();
      return status == 'COMPLETED';
    }).length;
    cancelledPhoneOrders = phoneDocsMap.values.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
          .toString()
          .toUpperCase();
      return status == 'CANCELLED';
    }).length;
    pendingPhoneOrders = phoneDocsMap.values.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
          .toString()
          .toUpperCase();
      return status == 'PENDING' || status == 'RESCHEDULED';
    }).length;
    totalCustomersCount = customersCount.count ?? 0;
    totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = [];
    for (final doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      data['id'] = doc.id;
      rawData.add(data);
    }

    // Helper map of rawData by customer ID
    final Map<String, Map<String, dynamic>> rawDataMap = {
      for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
    };

    // Add any completed billed customer to rawData if missing
    for (final doc in billQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    // Add any cancelled billed customer to rawData if missing
    for (final doc in cancelBillQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    totalCustomersCount = rawData.length;
    totalBottlesCount = rawData.fold<num>(0, (p, e) {
      final value = e['DSR_BOTTLES'];
      if (value is int) return p + value;
      if (value is double) return p + value;
      if (value is num) return p + value;
      return p;
    }).toDouble();

    List<String> billCustomerIds = billQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE') {
            return false;
          }
          final fromWhere = (data["FROM_WHERE"] ?? "").toString().toUpperCase();
          final phoneOrderId = (data["PHONE_ORDER_ID"] ?? "").toString();
          return fromWhere != "PHONE_ORDER" &&
              fromWhere != "PHONE ORDER" &&
              fromWhere != "PHONEORDER" &&
              phoneOrderId.isEmpty;
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty)
        .toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    /// cancelled
    List<Map<String, dynamic>> cancelRawData = List.from(rawData);

    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE') {
            return false;
          }
          final fromWhere = (data["FROM_WHERE"] ?? "").toString().toUpperCase();
          final phoneOrderId = (data["PHONE_ORDER_ID"] ?? "").toString();
          return fromWhere != "PHONE_ORDER" &&
              fromWhere != "PHONE ORDER" &&
              fromWhere != "PHONEORDER" &&
              phoneOrderId.isEmpty;
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty && !billCustomerIds.contains(id))
        .toList();

    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    completedCustomersCount = filteredCustomers.length;
    totalCompletedBottlesCount =
        billQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return p;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        return p;
      }
      // Skip bills created from phone orders (including SE phone orders)
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == 'PHONE_ORDER' ||
          fromWhere == 'PHONE ORDER' ||
          fromWhere == 'PHONEORDER' ||
          phoneOrderId.isNotEmpty) {
        return p;
      }
      final mainVal =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      final focVal = data['FOC_BOTTLES'] ?? 0;
      final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (mainVal is num)
        amt += mainVal.toDouble();
      else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
      if (focVal is num)
        amt += focVal.toDouble();
      else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
      if (mfocVal is num)
        amt += mfocVal.toDouble();
      else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
      return p + amt;
    });
    cancelledCustomersCount = cancelFilteredCustomers.length;

    totalCancelledBottlesCount =
        cancelBillQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return p;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        return p;
      }
      final customerId = data['CUSTOMER_ID'] as String? ?? '';
      if (customerId.isNotEmpty && billCustomerIds.contains(customerId)) {
        return p;
      }
      final value =
          data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      return p + amt;
    });

    updatePercentage();
    await fetchTodayOverView(regionId, rote, startDate, endDate,
        form: form, userId: userId);
    await fetchPetBottlesOverview(regionId, rote,
        form: form, userId: userId, selectedDate: startDate);
    isDeliveryLoading = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  /// for bm...

  Future<void> fetchTodayDeliveriesCountBM(
      String routeId, DateTime startDate, DateTime endDate,
      {String? form, String? userId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountBM',
    );
    try {
    isDeliveryLoading = true;
    notifyListeners();
    print("DEBUG: form=$form, userId=$userId");
    print("DEBUG: routeId=$routeId, userId=$userId");

    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;
    notifyListeners();

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    Query customersQuery = db
        .collection('CUSTOMERS')
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersQuery = customersQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query customersQueryForBottles = db
        .collection('CUSTOMERS')
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("DELIVERY_DAY", arrayContains: today)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    if (form == "salesMen" && userId != null) {
      customersQueryForBottles =
          customersQueryForBottles.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query customersQueryForGet = db
        .collection('CUSTOMERS')
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
        .where("DELIVERY_DAY", arrayContains: today);

    if (form == "salesMen" && userId != null) {
      customersQueryForGet =
          customersQueryForGet.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("STATUS", isEqualTo: "COMPLETED");

    if (form == "salesMen" && userId != null) {
      billsCompletedQuery =
          billsCompletedQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCompletedBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("ROUTE_ID", isEqualTo: routeId);

    if (form == "salesMen" && userId != null) {
      billsCompletedBottlesQuery =
          billsCompletedBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("ROUTE_ID", isEqualTo: routeId);

    if (form == "salesMen" && userId != null) {
      billsCancelledQuery =
          billsCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query billsCancelledBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("ROUTE_ID", isEqualTo: routeId);

    if (form == "salesMen" && userId != null) {
      billsCancelledBottlesQuery =
          billsCancelledBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersTotalQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("FROM_WHERE",
            whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive', 'sales_executive']);

    if (form == "salesMen" && userId != null) {
      phoneOrdersTotalQuery =
          phoneOrdersTotalQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersCompletedQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
        .where("FROM_WHERE",
            whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive', 'sales_executive']);

    if (form == "salesMen" && userId != null) {
      phoneOrdersCompletedQuery =
          phoneOrdersCompletedQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    Query phoneOrdersCancelledQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_ID", isEqualTo: routeId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
        .where("FROM_WHERE",
            whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive', 'sales_executive']);

    if (form == "salesMen" && userId != null) {
      phoneOrdersCancelledQuery =
          phoneOrdersCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
    }

    final results = await Future.wait([
      customersQuery.count().get(),
      customersQueryForBottles.aggregate(sum('DSR_BOTTLES')).get(),
      customersQueryForGet.get(),
      billsCompletedQuery.get(),
      billsCompletedBottlesQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      billsCancelledQuery.get(),
      billsCancelledBottlesQuery.aggregate(sum('DSR_BOTTLES')).get(),
      phoneOrdersTotalQuery.count().get(),
      phoneOrdersCompletedQuery.count().get(),
      phoneOrdersCancelledQuery.count().get(),
    ]);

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

    session.trackRead('CUSTOMERS', "REGION_ID", 1);
    session.trackRead('CUSTOMERS', "REGION_ID", 1);
    session.trackRead('CUSTOMERS', "REGION_ID", querySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", billQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('BILLS', "REGION_ID", cancelBillQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('PHONE_ORDERS', "REGION_ID", 1);
    session.trackRead('PHONE_ORDERS', "REGION_ID", 1);
    session.trackRead('PHONE_ORDERS', "REGION_ID", 1);

    totalPhoneOrders = totalPhoneOrderCount.count ?? 0;
    completedPhoneOrders = completedPhoneOrderCount.count ?? 0;
    cancelledPhoneOrders = cancelledPhoneOrderCount.count ?? 0;
    pendingPhoneOrders = totalPhoneOrders - completedPhoneOrders - cancelledPhoneOrders;
    if (pendingPhoneOrders < 0) pendingPhoneOrders = 0;
    totalCustomersCount = customersCount.count ?? 0;
    totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = [];
    for (final doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      data['id'] = doc.id;
      rawData.add(data);
    }

    // Helper map of rawData by customer ID
    final Map<String, Map<String, dynamic>> rawDataMap = {
      for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
    };

    // Add any completed billed customer to rawData if missing
    for (final doc in billQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      if (isPhoneOrderDoc(data)) continue;
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    // Add any cancelled billed customer to rawData if missing
    for (final doc in cancelBillQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        continue;
      }
      if (isPhoneOrderDoc(data)) continue;
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    totalCustomersCount = rawData.length;
    totalBottlesCount = rawData.fold<num>(0, (p, e) {
      final value = e['DSR_BOTTLES'];
      if (value is int) return p + value;
      if (value is double) return p + value;
      if (value is num) return p + value;
      return p;
    }).toDouble();

    List<String> billCustomerIds = billQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE') {
            return false;
          }
          return !isPhoneOrderDoc(data);
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty)
        .toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    /// cancelled
    List<Map<String, dynamic>> cancelRawData = List.from(rawData);

    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE') {
            return false;
          }
          return !isPhoneOrderDoc(data);
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty && !billCustomerIds.contains(id))
        .toList();

    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    completedCustomersCount = filteredCustomers.length;
    totalCompletedBottlesCount =
        billQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return p;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        return p;
      }
      final mainVal =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      final focVal = data['FOC_BOTTLES'] ?? 0;
      final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (mainVal is num)
        amt += mainVal.toDouble();
      else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
      if (focVal is num)
        amt += focVal.toDouble();
      else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
      if (mfocVal is num)
        amt += mfocVal.toDouble();
      else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
      return p + amt;
    });
    cancelledCustomersCount = cancelFilteredCustomers.length;

    totalCancelledBottlesCount =
        cancelBillQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return p;
      final addedAdminType =
          (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
      final addedByType =
          (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
      final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
          .toString()
          .toUpperCase();
      if (addedAdminType == 'SALES EXECUTIVE' ||
          addedByType == 'SALES EXECUTIVE' ||
          addedByRole == 'SALES EXECUTIVE' ||
          addedAdminType == 'SALESEXECUTIVE' ||
          addedByType == 'SALESEXECUTIVE' ||
          addedAdminType == 'SE' ||
          addedByType == 'SE') {
        return p;
      }
      final customerId = data['CUSTOMER_ID'] as String? ?? '';
      if (customerId.isNotEmpty && billCustomerIds.contains(customerId)) {
        return p;
      }
      final value =
          data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      return p + amt;
    });

    updatePercentage();
    await fetchTodayOverViewBM(routeId, startDate, endDate,
        form: form, userId: userId);
    await fetchPetBottlesOverviewBM(routeId,
        form: form, userId: userId, selectedDate: startDate);
    isDeliveryLoading = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  /// for salesMen.........

  int totalCustomersCountSalesMen = 0;
  int completedCustomersCountSalesMen = 0;
  int cancelledCustomersCountSalesMen = 0;
  double totalBottlesCountSalesMen = 0;
  double totalCompletedBottlesCountSalesMen = 0;
  double totalCancelledBottlesCountSalesMen = 0;
  double totalPendingBottlesCountSalesMen = 0;
  int totalPhoneOrdersSalesMen = 0;
  int completedPhoneOrdersSalesMen = 0;
  int pendingPhoneOrdersSalesMen = 0;
  int cancelledPhoneOrdersSalesMen = 0;
  Future<void> fetchTodayDeliveriesCountSalesMen(
      String regionId, String rote, DateTime startDate, DateTime endDate,
      {String? form, String? userId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountSalesMen',
    );
    try {
    isDeliveryLoading = true;
    notifyListeners();

    print("DEBUG_START: fetchTodayDeliveriesCountSalesMen");
    print(
        "DEBUG_PARAMS: Route=$rote, StartDate=$startDate, EndDate=$endDate, regionId=$regionId, form=$form, userId=$userId");

    totalCustomersCountSalesMen = 0;
    completedCustomersCountSalesMen = 0;
    cancelledCustomersCountSalesMen = 0;
    totalBottlesCountSalesMen = 0;
    totalCompletedBottlesCountSalesMen = 0;
    totalCancelledBottlesCountSalesMen = 0;
    totalPhoneOrdersSalesMen = 0;
    completedPhoneOrdersSalesMen = 0;
    cancelledPhoneOrdersSalesMen = 0;
    notifyListeners();

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    print("DEBUG: Today = $today");

    Query customersQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("DELIVERY_DAY", arrayContains: today)
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");
    print("DEBUG: customersQuery prepared");

    Query customersQueryForBottles = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("DELIVERY_DAY", arrayContains: today)
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");
    print("DEBUG: customersQueryForBottles prepared");

    Query customersQueryForGet = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("DELIVERY_DAY", arrayContains: today);
    print("DEBUG: customersQueryForGet prepared");

    Query billsCompletedQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "COMPLETED")
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ROUTE_NUMBER", isEqualTo: rote);
    print("DEBUG: billsCompletedQuery prepared");

    Query billsCompletedBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("REGION_ID", isEqualTo: regionId)
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ROUTE_NUMBER", isEqualTo: rote);
    print("DEBUG: billsCompletedBottlesQuery prepared");

    Query billsCancelledQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: rote);
    print("DEBUG: billsCancelledQuery prepared");

    Query billsCancelledBottlesQuery = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("REGION_ID", isEqualTo: regionId);
    print("DEBUG: billsCancelledBottlesQuery prepared");

    Query phoneOrdersTotalQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("REGION_ID", isEqualTo: regionId);
    print("DEBUG: phoneOrdersTotalQuery prepared");

    Query phoneOrdersCompletedQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("REGION_ID", isEqualTo: regionId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED");
    print("DEBUG: phoneOrdersCompletedQuery prepared");

    Query phoneOrdersCancelledQuery = db
        .collection("PHONE_ORDERS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ROUTE_NUMBER", isEqualTo: rote)
        .where("REGION_ID", isEqualTo: regionId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED");
    // if (form == "salesMen") {
    //   phoneOrdersCancelledQuery = phoneOrdersCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
    // }
    print("DEBUG: phoneOrdersCancelledQuery prepared");

    final results = await Future.wait([
      customersQuery.count().get(),
      customersQueryForBottles.aggregate(sum('DSR_BOTTLES')).get(),
      customersQueryForGet.get(),
      billsCompletedQuery.get(),
      billsCompletedBottlesQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      billsCancelledQuery.get(),
      billsCancelledBottlesQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      phoneOrdersTotalQuery.count().get(),
      phoneOrdersCompletedQuery.count().get(),
      phoneOrdersCancelledQuery.count().get(),
    ]);
    print("DEBUG: Future.wait completed, results length=${results.length}");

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

    session.trackRead('CUSTOMERS', "REGION_ID", customersCount.count ?? 0);
    session.trackRead('CUSTOMERS', "REGION_ID", 1);
    session.trackRead('CUSTOMERS', "REGION_ID", querySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", billQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('BILLS', "REGION_ID", cancelBillQuerySnapshot.docs.length);
    session.trackRead('BILLS', "REGION_ID", 1);
    session.trackRead('PHONE_ORDERS', "REGION_ID", totalPhoneOrderCount.count ?? 0);
    session.trackRead ('PHONE_ORDERS', "REGION_ID", completedPhoneOrderCount.count ?? 0);
    session.trackRead('PHONE_ORDERS', "REGION_ID", cancelledPhoneOrderCount.count ?? 0);

    // print("DEBUG: Aggregate counts fetched: totalCustomers=${customersCount.count}, totalBottles=${totalBottleQuery.getSum('DSR_BOTTLES')}");

    totalPhoneOrdersSalesMen = totalPhoneOrderCount.count ?? 0;
    completedPhoneOrdersSalesMen = completedPhoneOrderCount.count ?? 0;
    cancelledPhoneOrdersSalesMen = cancelledPhoneOrderCount.count ?? 0;
    totalCustomersCountSalesMen = customersCount.count ?? 0;
    totalBottlesCountSalesMen = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();

    // Helper map of rawData by customer ID
    final Map<String, Map<String, dynamic>> rawDataMap = {
      for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
    };

    // Add any completed billed customer to rawData if missing
    for (final doc in billQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    // Add any cancelled billed customer to rawData if missing
    for (final doc in cancelBillQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    totalCustomersCountSalesMen = rawData.length;
    totalBottlesCountSalesMen = rawData.fold<num>(0, (p, e) {
      final value = e['DSR_BOTTLES'];
      if (value is int) return p + value;
      if (value is double) return p + value;
      if (value is num) return p + value;
      return p;
    }).toDouble();

    List<String> billCustomerIds = billQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final fromWhere = (data["FROM_WHERE"] ?? "").toString().toUpperCase();
          final phoneOrderId = (data["PHONE_ORDER_ID"] ?? "").toString();
          return fromWhere != "PHONE_ORDER" &&
              fromWhere != "PHONE ORDER" &&
              fromWhere != "PHONEORDER" &&
              phoneOrderId.isEmpty;
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty)
        .toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    /// cancelled
    List<Map<String, dynamic>> cancelRawData = List.from(rawData);

    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final fromWhere = (data["FROM_WHERE"] ?? "").toString().toUpperCase();
          final phoneOrderId = (data["PHONE_ORDER_ID"] ?? "").toString();
          return fromWhere != "PHONE_ORDER" &&
              fromWhere != "PHONE ORDER" &&
              fromWhere != "PHONEORDER" &&
              phoneOrderId.isEmpty;
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty && !billCustomerIds.contains(id))
        .toList();

    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    completedCustomersCountSalesMen = filteredCustomers.length;
    totalCompletedBottlesCountSalesMen =
        billQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) return p;
      final mainVal =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      final focVal = data['FOC_BOTTLES'] ?? 0;
      final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (mainVal is num)
        amt += mainVal.toDouble();
      else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
      if (focVal is num)
        amt += focVal.toDouble();
      else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
      if (mfocVal is num)
        amt += mfocVal.toDouble();
      else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
      return p + amt;
    });
    cancelledCustomersCountSalesMen = cancelFilteredCustomers.length;

    totalCancelledBottlesCountSalesMen =
        cancelBillQuerySnapshot.docs.fold<double>(0.0, (p, doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final customerId = data?['CUSTOMER_ID'] as String? ?? '';
      if (customerId.isNotEmpty && billCustomerIds.contains(customerId)) {
        return p;
      }
      final value =
          data?['FILLED_FIVE_GALLON_BOTTLE'] ?? data?['DSR_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      return p + amt;
    });

    updatePercentageSalesMen();
    await fetchTodayOverViewSalesMen(regionId, rote, startDate, endDate,
        form: form, userId: userId);
    await fetchPetBottlesOverviewSalesMen(regionId, rote,
        form: form, userId: userId, selectedDate: startDate);

    // print("DEBUG_FINAL: totalCustomersCountSalesMen: $totalCustomersCountSalesMen");
    // print("DEBUG_FINAL: completedCustomersCountSalesMen: $completedCustomersCountSalesMen");
    // print("DEBUG_FINAL: cancelledCustomersCountSalesMen: $cancelledCustomersCountSalesMen");
    //
    // print("DEBUG_FINAL: totalBottlesCountSalesMen: $totalBottlesCountSalesMen");
    // print("DEBUG_FINAL: totalCompletedBottlesCountSalesMen: $totalCompletedBottlesCountSalesMen");
    // print("DEBUG_FINAL: totalCancelledBottlesCountSalesMen: $totalCancelledBottlesCountSalesMen");
    //
    // print("DEBUG_FINAL: totalPhoneOrdersSalesMen: $totalPhoneOrdersSalesMen");
    // print("DEBUG_FINAL: completedPhoneOrdersSalesMen: $completedPhoneOrdersSalesMen");
    // print("DEBUG_FINAL: cancelledPhoneOrdersSalesMen: $cancelledPhoneOrdersSalesMen");

    isDeliveryLoading = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  // Future<void> fetchTodayDeliveriesCountSalesMen(
  //     String regionId,
  //     String rote,
  //     DateTime startDate,
  //     DateTime endDate,
  //     {String? form, String? userId})
  // async {
  //
  //   isDeliveryLoading = true;
  //   notifyListeners();
  //
  //   print("DEBUG: Route=$rote, StartDate=$startDate, EndDate=$endDate");
  //   print("DEBUG: regionId  =$regionId");
  //   print("DEBUG: form=$form, userId=$userId");
  //
  //   totalCustomersCountSalesMen = 0;
  //   completedCustomersCountSalesMen = 0;
  //   cancelledCustomersCountSalesMen = 0;
  //   totalBottlesCountSalesMen = 0;
  //   totalCompletedBottlesCountSalesMen = 0;
  //   totalCancelledBottlesCountSalesMen = 0;
  //   totalPhoneOrdersSalesMen = 0;
  //   completedPhoneOrdersSalesMen = 0;
  //   cancelledPhoneOrdersSalesMen = 0;
  //   notifyListeners();
  //
  //   String today = DateFormat('EEEE').format(DateTime.now());
  //
  //   Query customersQuery = db.collection('CUSTOMERS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("DELIVERY_DAY", arrayContains: today)
  //       .where("ADDED_BY_ID", isEqualTo: userId)
  //       .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");
  //
  //   // if (form == "salesMen") {
  //   //   customersQuery = customersQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query customersQueryForBottles = db.collection('CUSTOMERS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("DELIVERY_DAY", arrayContains: today)
  //       .where("ADDED_BY_ID", isEqualTo: userId)
  //       .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");
  //
  //   // if (form == "salesMen") {
  //   //   customersQueryForBottles = customersQueryForBottles.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query customersQueryForGet = db.collection('CUSTOMERS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ROUTE_NUMBER", isEqualTo:  rote)
  //       .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
  //       .where("ADDED_BY_ID", isEqualTo: userId)
  //       .where("DELIVERY_DAY", arrayContains: today);
  //
  //   // if (form == "salesMen") {
  //   //   customersQueryForGet = customersQueryForGet.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query billsCompletedQuery = db.collection("BILLS")
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("ADDED_BY_ID", isEqualTo: userId)
  //       .where("ROUTE_NUMBER", isEqualTo: rote);
  //
  //   // if (form == "salesMen") {
  //   //   billsCompletedQuery = billsCompletedQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query billsCompletedBottlesQuery = db.collection("BILLS")
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_ID", isEqualTo: userId)
  //       .where("ROUTE_NUMBER", isEqualTo: rote);
  //
  //   // if (form == "salesMen") {
  //   //   billsCompletedBottlesQuery = billsCompletedBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query billsCancelledQuery = db.collection("BILLS")
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .where("STATUS", isEqualTo: "CANCELLED")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ROUTE_NUMBER", isEqualTo: rote);
  //
  //   // if (form == "salesMen") {
  //   //   billsCancelledQuery = billsCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query billsCancelledBottlesQuery = db.collection("BILLS")
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .where("STATUS", isEqualTo: "CANCELLED")
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("REGION_ID", isEqualTo: regionId);
  //
  //   // if (form == "salesMen") {
  //   //   billsCancelledBottlesQuery = billsCancelledBottlesQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query phoneOrdersTotalQuery = db.collection("PHONE_ORDERS")
  //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("REGION_ID", isEqualTo: regionId);
  //
  //   // if (form == "salesMen") {
  //   //   phoneOrdersTotalQuery = phoneOrdersTotalQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query phoneOrdersCompletedQuery = db.collection("PHONE_ORDERS")
  //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED");
  //
  //   // if (form == "salesMen") {
  //   //   phoneOrdersCompletedQuery = phoneOrdersCompletedQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   // }
  //
  //   Query phoneOrdersCancelledQuery = db.collection("PHONE_ORDERS")
  //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //       .where("ROUTE_NUMBER", isEqualTo: rote)
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED");
  //
  //   if (form == "salesMen") {
  //     phoneOrdersCancelledQuery = phoneOrdersCancelledQuery.where("ADDED_BY_ID", isEqualTo: userId);
  //   }
  //
  //   final results = await Future.wait([
  //     customersQuery.count().get(),
  //     customersQueryForBottles.aggregate(sum('DSR_BOTTLES')).get(),
  //     customersQueryForGet.get(),
  //     billsCompletedQuery.get(),
  //     billsCompletedBottlesQuery.aggregate(sum('DSR_BOTTLES')).get(),
  //     billsCancelledQuery.get(),
  //     billsCancelledBottlesQuery.aggregate(sum('DSR_BOTTLES')).get(),
  //     phoneOrdersTotalQuery.count().get(),
  //     phoneOrdersCompletedQuery.count().get(),
  //     phoneOrdersCancelledQuery.count().get(),
  //   ]);
  //
  //   final customersCount = results[0] as AggregateQuerySnapshot;
  //   final totalBottleQuery = results[1] as AggregateQuerySnapshot;
  //   final querySnapshot = results[2] as QuerySnapshot;
  //   final billQuerySnapshot = results[3] as QuerySnapshot;
  //   final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
  //   final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
  //   final cancelBillCancelledBottleQuery = results[6] as AggregateQuerySnapshot;
  //   final totalPhoneOrderCount = results[7] as AggregateQuerySnapshot;
  //   final completedPhoneOrderCount = results[8] as AggregateQuerySnapshot;
  //   final cancelledPhoneOrderCount = results[9] as AggregateQuerySnapshot;
  //
  //   totalPhoneOrdersSalesMen = totalPhoneOrderCount.count ?? 0;
  //   completedPhoneOrdersSalesMen = completedPhoneOrderCount.count ?? 0;
  //   cancelledPhoneOrdersSalesMen = cancelledPhoneOrderCount.count ?? 0;
  //   totalCustomersCountSalesMen = customersCount.count ?? 0;
  //   totalBottlesCountSalesMen = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;
  //
  //   List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //     data['id'] = doc.id;
  //     return data;
  //   }).toList();
  //   print("DEBUG: rawData length: ${rawData.length}");
  //
  //   List<String> billCustomerIds = billQuerySnapshot.docs.map((doc) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //     return (data["CUSTOMER_ID"] ?? "").toString();
  //   }).where((id) => id.isNotEmpty).toList();
  //   print("DEBUG: billCustomerIds length: ${billCustomerIds.length}");
  //   List<Map<String, dynamic>> filteredCustomers = rawData
  //       .where((customerData) => billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
  //       .toList();
  //   print("DEBUG: filteredCustomers length (completed): ${filteredCustomers.length}");
  //   /// cancelled
  //   List<Map<String, dynamic>> cancelRawData = querySnapshot.docs.map((doc) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //     data['id'] = doc.id;
  //     return data;
  //   }).toList();
  //
  //   List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs.map((doc) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //     return (data["CUSTOMER_ID"] ?? "").toString();
  //   }).where((id) => id.isNotEmpty).toList();
  //
  //   List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
  //       .where((customerData) => cancelBillCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
  //       .toList();
  //
  //   completedCustomersCountSalesMen = filteredCustomers.length;
  //   totalCompletedBottlesCountSalesMen = billCompletedBottleQuery.getSum('DSR_BOTTLES') ?? 0;
  //   cancelledCustomersCountSalesMen = cancelFilteredCustomers.length;
  //   totalCancelledBottlesCountSalesMen = cancelBillCancelledBottleQuery.getSum('DSR_BOTTLES') ?? 0;
  //
  //   updatePercentageSalesMen();
  //   await fetchTodayOverViewSalesMen(regionId, rote, startDate, endDate, form: form, userId: userId);
  //   await fetchPetBottlesOverviewSalesMen(regionId, rote, form: form, userId: userId);
  //   print("totalCustomersCountSalesMen: $totalCustomersCountSalesMen");
  //   print("completedCustomersCountSalesMen: $completedCustomersCountSalesMen");
  //   print("cancelledCustomersCountSalesMen: $cancelledCustomersCountSalesMen");
  //
  //   print("totalBottlesCountSalesMen: $totalBottlesCountSalesMen");
  //   print("totalCompletedBottlesCountSalesMen: $totalCompletedBottlesCountSalesMen");
  //   print("totalCancelledBottlesCountSalesMen: $totalCancelledBottlesCountSalesMen");
  //
  //   print("totalPhoneOrdersSalesMen: $totalPhoneOrdersSalesMen");
  //   print("completedPhoneOrdersSalesMen: $completedPhoneOrdersSalesMen");
  //   print("cancelledPhoneOrdersSalesMen: $cancelledPhoneOrdersSalesMen");
  //
  //   isDeliveryLoading = false;
  //   notifyListeners();
  // }
  List<ChartData> buildingOverViewFromRouteSalesMen = [];
  double totalCancelledBottlesSalesMen = 0;
  int totalBuildingsSalesMen = 0;
  int totalCancelledBuildingsSalesMen = 0;
  int totalPendingBuildingSalesMen = 0;
  int totalDeliveredBuildingSalesMen = 0;
  int saleCustomersSalesMen = 0;
  int totalSaleBottlesCountSalesMen = 0;
  int totalExpectedBottlesSalesMen = 0;
  int totalPetBottlesSalesMen = 0;
  List<int> totalProgressItemsSalesMen = [];
  List<int> deliveredProgressItemsSalesMen = [];
  List<int> pendingProgressItemsSalesMen = [];
  List<int> cancelledProgressItemsSalesMen = [];

  Future<void> fetchTodayOverViewSalesMen(
      String regionId, String route, DateTime startDate, DateTime endDate,
      {String? form, String? userId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverViewSalesMen',
    );
    try {
    buildingOverViewFromRouteSalesMen = [];
    totalCancelledBottlesSalesMen = 0;
    totalBuildingsSalesMen = 0;
    totalCancelledBuildingsSalesMen = 0;
    totalPendingBuildingSalesMen = 0;
    totalDeliveredBuildingSalesMen = 0;
    saleCustomersSalesMen = 0;
    totalSaleBottlesCountSalesMen = 0;
    totalExpectedBottlesSalesMen = 0;
    int cancelledCustomersCountSalesMen = 0;
    int cancelledPhoneOrdersSalesMen = 0;

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    print("Today is: $today");

    Query customersOverviewQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("DELIVERY_DAY", arrayContains: today)
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE");

    // if (form == "salesMen") {
    //   customersOverviewQuery = customersOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    // }

    Query billsCompletedOverviewQuery = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("STATUS", isEqualTo: "COMPLETED")
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    // if (form == "salesMen") {
    //   billsCompletedOverviewQuery = billsCompletedOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    // }

    Query billsCancelledOverviewQuery = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("STATUS", isEqualTo: "CANCELLED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr);

    // if (form == "salesMen") {
    //   billsCancelledOverviewQuery = billsCancelledOverviewQuery.where("ADDED_BY_ID", isEqualTo: userId);
    // }

    Query phoneOrdersCompletedQuery = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
    //
    // if (form == "salesMen") {
    //   phoneOrdersCompletedQuery = phoneOrdersCompletedQuery.where("ORDER_BY_ID", isEqualTo: userId);
    // }

    Query phoneOrdersPendingQuery = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: route)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

    // if (form == "salesMen") {
    //   phoneOrdersPendingQuery = phoneOrdersPendingQuery.where("ORDER_BY_ID", isEqualTo: userId);
    // }

    final results = await Future.wait([
      customersOverviewQuery.get(),
      billsCompletedOverviewQuery.get(),
      billsCancelledOverviewQuery.get(),
      phoneOrdersCompletedQuery.get(),
      phoneOrdersPendingQuery.get(),
    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];
    final phoneOrdersCompleted = results[3];
    final phoneOrdersPending = results[4];
    completedPhoneOrdersSalesMen = phoneOrdersCompleted.docs.length;
    pendingPhoneOrdersSalesMen = phoneOrdersPending.docs.length;

    // Get all customers grouped by building
    // Build a unified map of customer data
    final Map<String, Map<String, dynamic>> allCustData = {};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      allCustData[doc.id] = data;
    }

    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    Map<String, List<Map<String, dynamic>>> buildingCustomers = {};
    for (final data in allCustData.values) {
      final bid = data['BUILDING_ID'] as String?;
      final customerId = data['CUSTOMER_ID'] as String?;

      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        buildingCustomers[bid]!.add({
          'CUSTOMER_ID': customerId,
          'data': data,
        });
      }
    }

    // Count total buildings
    totalBuildingsSalesMen = buildingCustomers.length;

    // Get completed customer IDs
    Set<String> completedCustomerIds = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data?['CUSTOMER_ID'] as String?;
      if (customerId != null && customerId.isNotEmpty) {
        completedCustomerIds.add(customerId);
      }
    }

    // Get cancelled customer IDs
    Set<String> cancelledCustomerIds = {};
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data?['CUSTOMER_ID'] as String?;
      if (customerId != null &&
          customerId.isNotEmpty &&
          !completedCustomerIds.contains(customerId)) {
        cancelledCustomerIds.add(customerId);
      }
    }

    // Count delivered buildings (only when ALL customers in building are completed or cancelled with at least one completed)
    totalDeliveredBuildingSalesMen = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      bool allCustomersProcessed = buildingCustomerIds.every((customerId) =>
          completedCustomerIds.contains(customerId) ||
          cancelledCustomerIds.contains(customerId));

      bool atLeastOneCompleted = buildingCustomerIds
          .any((customerId) => completedCustomerIds.contains(customerId));

      if (allCustomersProcessed && atLeastOneCompleted) {
        totalDeliveredBuildingSalesMen++;
      }
    }

    // Count cancelled buildings (only when ALL customers in building are cancelled)
    totalCancelledBuildingsSalesMen = 0;
    for (String buildingId in buildingCustomers.keys) {
      List<String> buildingCustomerIds = buildingCustomers[buildingId]!
          .map((customer) => customer['CUSTOMER_ID'] as String)
          .toList();

      // Check if ALL customers in this building are cancelled
      bool allCustomersCancelled = buildingCustomerIds
          .every((customerId) => cancelledCustomerIds.contains(customerId));

      if (allCustomersCancelled) {
        totalCancelledBuildingsSalesMen++;
      }
    }

    // Calculate pending buildings
    totalPendingBuildingSalesMen = totalBuildingsSalesMen -
        totalDeliveredBuildingSalesMen -
        totalCancelledBuildingsSalesMen;
    // CHANGED BUILDING LOGIC - END

    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final customerId = data['CUSTOMER_ID'] as String?;
        if (customerId != null && completedCustomerIds.contains(customerId)) {
          continue;
        }
        final value =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        int cancelledBottles = 0;
        if (value is num)
          cancelledBottles = value.toInt();
        else if (value is String) cancelledBottles = int.tryParse(value) ?? 0;
        totalCancelledBottlesCountSalesMen += cancelledBottles;
      }
    }

    final Set<String> uniqueCustomers = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final customerId = data?['CUSTOMER_ID'] as String?;
      if (customerId != null && customerId.isNotEmpty) {
        if (!uniqueCustomers.contains(customerId)) {
          uniqueCustomers.add(customerId);
          saleCustomersSalesMen++;
        }
      }
    }

    final completedBillsSnapshot = results[1];
    for (final doc in completedBillsSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null) {
        final mainVal =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        final focVal = data['FOC_BOTTLES'] ?? 0;
        final mfocVal = data['M_FOC_BOTTLES'] ?? 0;
        double amt = 0.0;
        if (mainVal is num)
          amt += mainVal.toDouble();
        else if (mainVal is String) amt += double.tryParse(mainVal) ?? 0.0;
        if (focVal is num)
          amt += focVal.toDouble();
        else if (focVal is String) amt += double.tryParse(focVal) ?? 0.0;
        if (mfocVal is num)
          amt += mfocVal.toDouble();
        else if (mfocVal is String) amt += double.tryParse(mfocVal) ?? 0.0;
        totalSaleBottlesCountSalesMen += amt.toInt();
      }
    }

    for (final data in allCustData.values) {
      final dsrBottles = data['DSR_BOTTLES'] as int? ?? 0;
      totalExpectedBottlesSalesMen += dsrBottles;
    }

    buildingOverViewFromRouteSalesMen = [
      ChartData(
        delivered: totalDeliveredBuildingSalesMen,
        pending: totalPendingBuildingSalesMen,
        cancelled: totalCancelledBuildingsSalesMen,
        saleCustomers: saleCustomersSalesMen,
        deliveredBottles: totalSaleBottlesCountSalesMen,
        totalExpectedBottles: totalExpectedBottlesSalesMen,
        deliveredPhoneOrders: completedPhoneOrdersSalesMen,
      ),
    ];

    print(totalCustomersCountSalesMen);
    print(totalBottlesCountSalesMen.toInt());
    print(totalPhoneOrdersSalesMen);
    print(totalPetBottlesSalesMen);
    print("totalPetBottlesSalesMen");

    totalProgressItemsSalesMen = [
      totalCustomersCountSalesMen,
      totalBottlesCountSalesMen.toInt(),
      completedPhoneOrdersSalesMen + pendingPhoneOrdersSalesMen,
      totalPetBottlesSalesMen
    ];

    cancelledProgressItemsSalesMen = [
      cancelledCustomersCountSalesMen,
      totalCancelledBottlesCountSalesMen.toInt(),
      cancelledPhoneOrdersSalesMen,
      0
    ];

    deliveredProgressItemsSalesMen = [
      completedCustomersCountSalesMen,
      totalCompletedBottlesCountSalesMen.toInt(),
      completedPhoneOrdersSalesMen,
      0
    ];

    final pendingCustomers = totalCustomersCountSalesMen -
        (completedCustomersCountSalesMen + cancelledCustomersCountSalesMen);

    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      final value =
          data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      customerDeliveredBottles[customerId] =
          (customerDeliveredBottles[customerId] ?? 0.0) + amt;
    }

    int pendingBottles = 0;
    for (final e in allCustData.values) {
      final custId = (e['CUSTOMER_ID'] ?? e['id'] ?? '').toString();
      if (custId.isEmpty) continue;

      int dsrBottles = 0;
      final value = e['DSR_BOTTLES'];
      if (value is int)
        dsrBottles = value;
      else if (value is double)
        dsrBottles = value.toInt();
      else if (value is String) dsrBottles = int.tryParse(value) ?? 0;

      if (completedCustomerIds.contains(custId)) {
        final delivered = (customerDeliveredBottles[custId] ?? 0.0).toInt();
        if (dsrBottles > delivered) {
          pendingBottles += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottles += dsrBottles;
      }
    }
    totalPendingBottlesCountSalesMen = pendingBottles.toDouble();
    totalPendingBottlesCount = pendingBottles.toDouble();
    totalBottlesCountSalesMen = totalCompletedBottlesCountSalesMen +
        totalPendingBottlesCountSalesMen +
        totalCancelledBottlesCountSalesMen;
    totalProgressItemsSalesMen[1] = totalBottlesCountSalesMen.toInt();

    pendingProgressItemsSalesMen = [
      pendingCustomers < 0 ? 0 : pendingCustomers,
      pendingBottles < 0 ? 0 : pendingBottles,
      pendingPhoneOrdersSalesMen,
      0
    ];
    notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchPetBottlesOverviewSalesMen(String regionId, String route,
      {String? form, String? userId, DateTime? selectedDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverviewSalesMen',
    );
    try {
    totalPetBottlesSalesMen = 0;
    final String today =
        DateFormat('EEEE').format(selectedDate ?? DateTime.now());

    Query petBottlesSalesMenQuery = db
        .collection('CUSTOMERS')
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: route)
        .where('DELIVERY_DAY', arrayContains: today)
        // .where("ADDED_BY_ID", isEqualTo: userId)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE');

    // if (form == "salesMen") {
    //   petBottlesSalesMenQuery = petBottlesSalesMenQuery.where("ADDED_BY_ID", isEqualTo: userId);
    // }

    final querySnap = await petBottlesSalesMenQuery.get();

    if (querySnap.docs.isEmpty) return 0;

    for (final doc in querySnap.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final productsRaw = data?['PRODUCTS'];
      if (productsRaw is! Map) continue;
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottlesSalesMen += products.values
          .where((p) =>
              (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
              (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
    } finally {
      session.end();
    }
  }

  double smCurrentPercentSalesMen = 0;
  Future<void> updatePercentageSalesMen() async {
    print("heree count SalesMen");
    print("completedCustomersCountSalesMen: " +
        completedCustomersCountSalesMen.toString());
    print("cancelledCustomersCountSalesMen: " +
        cancelledCustomersCountSalesMen.toString());
    print("totalCustomersCountSalesMen: " +
        totalCustomersCountSalesMen.toString());

    smCurrentPercentSalesMen = 0;
    if (completedCustomersCountSalesMen > 0) {
      smCurrentPercentSalesMen =
          ((completedCustomersCountSalesMen + cancelledCustomersCountSalesMen) /
                  totalCustomersCountSalesMen) *
              100;
    } else {
      smCurrentPercentSalesMen = 0;
    }
    notifyListeners();
  }

///////////////

  /// Building Settings......

  String? selectedWeekDay;

  final List<String> weekdays = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  void setWeekDay(String routeNo, String? value) {
    selectedWeekDay = value;
    getBuildingSettings(routeNo, value!);
    notifyListeners();
  }

  List<CustomerModel> buildingSettingsList = [];
  bool isLoadingForBuildingSettings = false;
  setLoadingForBuildingSettings(bool value) {
    isLoadingForBuildingSettings = value;
    notifyListeners();
  }

//   Future<void> getBuildingSettings(String routeNumber, String deliveryDay) async {
//     setLoadingForBuildingSettings(true);
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final regionId = prefs.getString('regionId') ?? '';
//
//       if (regionId.isEmpty) {
//         throw StateError('Region ID is empty'); // handled by catch/finally
//       }
//
//       final buildingsSnapshot = await db
//           .collection('CUSTOMERS')
//           .where('REGION_ID', isEqualTo: regionId)
//           .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//           .where('DELIVERY_DAY', arrayContains: deliveryDay)
//           .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
//           .get();
//
//       // Group by buildingId
//       final Map<String, List<CustomerModel>> buildingGroupMap = {};
//       if(buildingsSnapshot.docs.isEmpty){
//   buildingSettingsList=[];
//   return;
// }
//       for (final doc in buildingsSnapshot.docs) {
//         try {
//           final data = doc.data();
//           final customer = CustomerModel.fromJson(data);
//           final buildingId = (customer.buildingId ?? '').trim();
//           if (buildingId.isEmpty) continue;
//
//           (buildingGroupMap[buildingId] ??= []).add(customer);
//         } catch (e) {
//           // log but don't break the whole fetch
//           debugPrint('Skipping malformed customer doc ${doc.id}: $e');
//         }
//       }
//
//       // One row per building with summed dsrBottles
//       buildingSettingsList = buildingGroupMap.entries.map((entry) {
//         final customers = entry.value;
//         final first = customers.first;
//
//         final totalBuildingBottles = customers.fold<int>(
//           0, (total, c) => total + (c.dsrBottles ?? 0),);
//
//         // Otherwise, rebuild an instance (as you did earlier):
//         return CustomerModel(
//           addedAdminType: first.addedAdminType,
//           customerPhoneNumbers: first.customerPhoneNumbers,
//           addedByDate: first.addedByDate,
//           addedByDateMillis: first.addedByDateMillis,
//           addedById: first.addedById,
//           addedByName: first.addedByName,
//           addedByPhone: first.addedByPhone,
//           addedDate: first.addedDate,
//           bachelor: first.bachelor,
//           buildingId: first.buildingId,
//           buildingLocation: first.buildingLocation,
//           buildingName: first.buildingName,
//           buildingNameSearch: first.buildingNameSearch,
//           buildingNumber: first.buildingNumber,
//           coupons: first.coupons,
//           couponAmount: first.couponAmount,
//           couponCount: first.couponCount,
//           couponPurchased: first.couponPurchased,
//           currentPrize: first.currentPrize,
//           currentSupplier: first.currentSupplier,
//           currentWeeklyConsumption: first.currentWeeklyConsumption,
//           customerCategory: first.customerCategory,
//           customerId: first.customerId,
//           customerName: first.customerName,
//           customerPhone: first.customerPhone,
//           customerPrice: first.customerPrice,
//           customerStatus: first.customerStatus,
//           deliveryDay: first.deliveryDay,
//           dndStatus: first.dndStatus,
//           dsrBottles: totalBuildingBottles, // <-- summed total per building
//           emailId: first.emailId,
//           enquiryDate: first.enquiryDate,
//           enquiryId: first.enquiryId,
//           enquiryStatus: first.enquiryStatus,
//           existingCustomer: first.existingCustomer,
//           fiveGallonBottle: first.fiveGallonBottle,
//           floor: first.floor,
//           followUpDate: first.followUpDate,
//           followUpDateMillis: first.followUpDateMillis,
//           landMark: first.landMark,
//           latitude: first.latitude,
//           location: first.location,
//           longitude: first.longitude,
//           mainRoad: first.mainRoad,
//           nameSearch: first.nameSearch,
//           numberOfDispenser: first.numberOfDispenser,
//           paymentType: first.paymentType,
//           products: first.products,
//           recentlyAdded: first.recentlyAdded,
//           region: first.region,
//           regionId: first.regionId,
//           remarks: first.remarks,
//           requiredBottles: first.requiredBottles,
//           roomNumber: first.roomNumber,
//           routeNumber: first.routeNumber,
//           saleDate: first.saleDate,
//           saleDateMilli: first.saleDateMilli,
//           sameAsMobile: first.sameAsMobile,
//           streetName: first.streetName,
//           totalAmount: first.totalAmount,
//           whatsappNumber: first.whatsappNumber,
//           section: first.section,
//         );
//       }).toList();
//
//     } on FirebaseException catch (e) {
//       // Helpful diagnostics (e.g., missing composite index)
//       debugPrint('Firebase error (${e.code}): ${e.message}');
//     } catch (e, st) {
//       debugPrint('getBuildingSettings error: $e\n$st');
//     } finally {
//       // ALWAYS reset loading & notify, even on early returns/errors
//       setLoadingForBuildingSettings(false);
//       notifyListeners();
//     }
//   }

  Map<String, int> buildingOrderMap = {};

  Future<void> getBuildingSettings(
      String routeNumber, String deliveryDay) async {
    setLoadingForBuildingSettings(true);

    final session = FirestoreLogger.I.startSession(
      functionName: 'getBuildingSettings',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final regionId = prefs.getString('regionId') ?? '';

      if (regionId.isEmpty) {
        throw StateError('Region ID is empty');
      }

      // -------------------- FETCH CUSTOMERS --------------------
      final buildingsSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('DELIVERY_DAY', arrayContains: deliveryDay)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead('CUSTOMERS','REGION_ID=$regionId, ROUTE_NUMBER=$routeNumber, DELIVERY_DAY=$deliveryDay, CUSTOMER_STATUS=ACTIVE', buildingsSnapshot.docs.length,);

      if (buildingsSnapshot.docs.isEmpty) {
        buildingSettingsList = [];
        return;
      }

      // -------------------- GROUP BY BUILDING --------------------
      final Map<String, List<CustomerModel>> buildingGroupMap = {};

      for (final doc in buildingsSnapshot.docs) {
        try {
          final customer = CustomerModel.fromJson(doc.data());
          final buildingId = (customer.buildingId ?? '').trim();
          if (buildingId.isEmpty) continue;

          (buildingGroupMap[buildingId] ??= []).add(customer);
        } catch (e) {
          debugPrint('Skipping malformed customer doc ${doc.id}: $e');
        }
      }

      // -------------------- BUILD ONE ROW PER BUILDING --------------------
      buildingSettingsList = buildingGroupMap.entries.map((entry) {
        final customers = entry.value;
        final first = customers.first;

        final totalBuildingBottles = customers.fold<int>(
          0,
          (total, c) => total + (c.dsrBottles ?? 0),
        );

        return CustomerModel(
          sameCustomerStatus: first.sameCustomerStatus,
          addedAdminType: first.addedAdminType,
          customerPhoneNumbers: first.customerPhoneNumbers,
          addedByDate: first.addedByDate,
          addedByDateMillis: first.addedByDateMillis,
          addedById: first.addedById,
          addedByName: first.addedByName,
          addedByPhone: first.addedByPhone,
          addedDate: first.addedDate,
          bachelor: first.bachelor,
          buildingId: first.buildingId,
          buildingLocation: first.buildingLocation,
          buildingName: first.buildingName,
          buildingNameSearch: first.buildingNameSearch,
          buildingNumber: first.buildingNumber,
          coupons: first.coupons,
          couponAmount: first.couponAmount,
          couponCount: first.couponCount,
          couponPurchased: first.couponPurchased,
          currentPrize: first.currentPrize,
          currentSupplier: first.currentSupplier,
          currentWeeklyConsumption: first.currentWeeklyConsumption,
          customerCategory: first.customerCategory,
          customerId: first.customerId,
          customerName: first.customerName,
          customerPhone: first.customerPhone,
          customerPrice: first.customerPrice,
          customerStatus: first.customerStatus,
          deliveryDay: first.deliveryDay,
          dndStatus: first.dndStatus,
          dsrBottles: totalBuildingBottles,
          emailId: first.emailId,
          enquiryDate: first.enquiryDate,
          enquiryId: first.enquiryId,
          enquiryStatus: first.enquiryStatus,
          existingCustomer: first.existingCustomer,
          fiveGallonBottle: first.fiveGallonBottle,
          floor: first.floor,
          followUpDate: first.followUpDate,
          followUpDateMillis: first.followUpDateMillis,
          landMark: first.landMark,
          latitude: first.latitude,
          location: first.location,
          longitude: first.longitude,
          mainRoad: first.mainRoad,
          nameSearch: first.nameSearch,
          numberOfDispenser: first.numberOfDispenser,
          paymentType: first.paymentType,
          products: first.products,
          recentlyAdded: first.recentlyAdded,
          region: first.region,
          regionId: first.regionId,
          remarks: first.remarks,
          commonCustomerRemark: first.commonCustomerRemark,
          requiredBottles: first.requiredBottles,
          roomNumber: first.roomNumber,
          routeNumber: first.routeNumber,
          saleDate: first.saleDate,
          saleDateMilli: first.saleDateMilli,
          sameAsMobile: first.sameAsMobile,
          streetName: first.streetName,
          totalAmount: first.totalAmount,
          whatsappNumber: first.whatsappNumber,
          section: first.section,
        );
      }).toList();

      final orderField = getOrderFieldFromDay(deliveryDay);

      final buildingsSnap = await db
          .collection("BUILDINGS")
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get();

      buildingOrderMap.clear();

      for (final doc in buildingsSnap.docs) {
        final data = doc.data();

        final String buildingId = (data["BUILDING_ID"] ?? "").toString().trim();

        final dynamic rawValue = data[orderField];

        int orderNo = 0;

        if (rawValue != null) {
          if (rawValue is int) {
            orderNo = rawValue;
          } else if (rawValue is String) {
            orderNo = int.tryParse(rawValue) ?? 0;
          }
        }

        if (buildingId.isNotEmpty) {
          buildingOrderMap[buildingId] = orderNo;
        }
      }

      buildingSettingsList.sort((a, b) {
        final int orderA = buildingOrderMap[a.buildingId] ?? 0;
        final int orderB = buildingOrderMap[b.buildingId] ?? 0;

        if (orderA == 0 && orderB == 0) return 0;

        if (orderA == 0) return 1;

        if (orderB == 0) return -1;
        return orderA.compareTo(orderB);
      });
    } on FirebaseException catch (e) {
      debugPrint('Firebase error (${e.code}): ${e.message}');
    } catch (e, st) {
      debugPrint('getBuildingSettings error: $e\n$st');
    } finally {
      session.end();
      setLoadingForBuildingSettings(false);
      notifyListeners();
    }
  }

  String getOrderFieldFromDay(String day) {
    print(day);
    switch (day.toLowerCase()) {
      case "monday":
        return "MONDAY_ORDER_NUMBER";
      case "tuesday":
        return "TUESDAY_ORDER_NUMBER";
      case "wednesday":
        return "WEDNESDAY_ORDER_NUMBER";
      case "thursday":
        return "THURSDAY_ORDER_NUMBER";
      case "friday":
        return "FRIDAY_ORDER_NUMBER";
      case "saturday":
        return "SATURDAY_ORDER_NUMBER";
      case "sunday":
        return "SUNDAY_ORDER_NUMBER";
      default:
        return "MONDAY_ORDER_NUMBER";
    }
  }

  TextEditingController orderController = TextEditingController();

  Future<void> updateBuildingOrderNumber(
    String buildingId,
    int newOrder,
    String routeNumber,
  ) async {
    if (selectedWeekDay == null || selectedWeekDay!.isEmpty) return;

    final orderField = getOrderFieldFromDay(selectedWeekDay!);

    final session = FirestoreLogger.I.startSession(
      functionName: 'updateBuildingOrderNumber',
    );
    try {
      print(buildingId);
      print(routeNumber);
      print(newOrder);
      print(orderField);
      print("dfhbhjvbdjvhb");
      await db.collection("BUILDINGS").doc(buildingId).set({
        orderField: newOrder,
      }, SetOptions(merge: true));

      session.trackWrite('BUILDINGS', buildingId, 1);

      getBuildingSettings(routeNumber, selectedWeekDay!);
    } catch (e) {
      debugPrint("updateBuildingOrderNumber error: $e");
    } finally {
      session.end();
    }
  }

  // Future<void> getBuildingSettings(String routeNumber) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String region = prefs.getString('region') ?? '';
  //     String regionId = prefs.getString('regionId') ?? '';
  //
  //     if (regionId.isEmpty) {
  //       print('Region ID is empty');
  //       notifyListeners();
  //       return;
  //     }
  //
  //     QuerySnapshot buildingsSnapshot = await db
  //         .collection('CUSTOMERS')
  //         .where('ROUTE_NUMBER', isEqualTo: routeNumber)
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
  //         .get();
  //
  //
  //     buildingSettingsList = buildingsSnapshot.docs
  //         .map((doc) => CustomerModel.fromJson(doc.data() as Map<String, dynamic>))
  //         .toList();
  //
  //  notifyListeners();
  //   } catch (e) {
  //     print('Error fetching buildings: $e');
  //   }
  // }

  // update building section...

  Future<void> updateBuildingSection(
      String buildingId, String buildingRoute, String newSection) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateBuildingSection',
    );
    try {
      for (var building in buildingSettingsList) {
        if (building.buildingId == buildingId) {
          building.section = 'Section $newSection';
        }
      }
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      final regionId = prefs.getString('regionId') ?? '';
      final userId = prefs.getString('userId') ?? '';
      final userName = prefs.getString('userName') ?? '';
      final jobRole = prefs.getString('job_role') ?? '';
      final userPhone = prefs.getString('phoneNumber') ?? '';

      // 🔹 Try to update BUILDINGS
      final buildingData = await db
          .collection('BUILDINGS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .where('ROUTE', isEqualTo: buildingRoute)
          .limit(1) // only one building needed
          .get();

      if (buildingData.docs.isNotEmpty) {
        await db.collection('BUILDINGS').doc(buildingData.docs.first.id).set({
          'SECTION': 'Section $newSection',
          'SECTION_UPDATED_BY_ID': userId,
          'SECTION_UPDATED_BY': userName,
          'SECTION_UPDATED_BY_PHONE': userPhone,
          'UPDATED_BY_TYPE': jobRole,
          'UPDATED_TIME': DateTime.now(),
        }, SetOptions(merge: true));

        print('✅ Building section updated to Section $newSection');
      } else {
        print(
            '⚠️ No matching building found with ID: $buildingId and Route: $buildingRoute');
        // 👉 Don’t return, continue to update CUSTOMERS
      }

      // 🔹 Update CUSTOMERS
      final customerData = await db
          .collection('CUSTOMERS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead('CUSTOMERS','BUILDING_ID=$buildingId, REGION_ID=$regionId', customerData.docs.length,);

      if (customerData.docs.isEmpty) {
        print('⚠️ No matching customers found for Building ID: $buildingId');
        return;
      }

      // ⚡ Use WriteBatch for faster updates
      WriteBatch batch = db.batch();
      int count = 0;

      for (var customer in customerData.docs) {
        batch.set(
            customer.reference,
            {
              'SECTION': 'Section $newSection',
            },
            SetOptions(merge: true));

        count++;

        // Firestore batch limit = 500
        if (count == 500) {
          await batch.commit();
          batch = db.batch();
          count = 0;
        }
      }

      // Commit any remaining docs
      if (count > 0) {
        await batch.commit();
      }

      print("✅ All customers updated to Section $newSection");
    } catch (e) {
      print('❌ Error updating building section: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  // fetch salesMen...
  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';

  Future<void> getSalesmen(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesmen',
    );
    try {
      sectionASalesmanName = '';
      sectionBSalesmanName = '';

      // If salesMenForRoute is already fetched for this route, extract sections directly in-memory (0 Firestore reads)
      if (salesMenForRoute.isNotEmpty) {
        for (var staff in salesMenForRoute) {
          if (staff.section == 'Section A' && sectionASalesmanName.isEmpty) {
            sectionASalesmanName = staff.staffName;
          } else if (staff.section == 'Section B' && sectionBSalesmanName.isEmpty) {
            sectionBSalesmanName = staff.staffName;
          }
        }
        if (sectionASalesmanName.isNotEmpty || sectionBSalesmanName.isNotEmpty) {
          notifyListeners();
          return;
        }
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = '';
      var regionData = prefs.get('regionId');
      if (regionData != null) {
        if (regionData is List) {
          List<String> regionList = List<String>.from(regionData);
          regionId = regionList.isNotEmpty ? regionList.first : '';
        } else if (regionData is String) {
          regionId = regionData;
        }
      }

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .where('SECTION', whereIn: ['Section A', 'Section B']).get();
      session.trackRead('STAFF_DETAILS', 'STAFF_JOB_ROLE=Salesman, STAFF_REGION_ID=$regionId, STAFF_ROUTE=$routeNumber, SECTION=Section A or Section B', querySnapshot.docs.length,);

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String section = '';
        if (data['SECTION'] != null) {
          section = data['SECTION'].toString();
        }
        String name = '';
        if (data['STAFF_NAME'] != null) {
          name = data['STAFF_NAME'].toString();
        }
        if (section == 'Section A' && sectionASalesmanName.isEmpty) {
          sectionASalesmanName = name;
          print("Set Section A: $name");
        } else if (section == 'Section B' && sectionBSalesmanName.isEmpty) {
          sectionBSalesmanName = name;
          print("Set Section B: $name");
        }

        if (sectionASalesmanName.isNotEmpty &&
            sectionBSalesmanName.isNotEmpty) {
          break;
        }
      }

      print("FINAL Section A: '$sectionASalesmanName'");
      print("FINAL Section B: '$sectionBSalesmanName'");
      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
      print('Stack trace: ${StackTrace.current}');
      print('Error type: ${e.runtimeType}');
      if (e is TypeError) {
        print('TypeError details: $e');
      }
    } finally {
      session.end();
    }
  }

  /// fetch buildings and floors .......

  Map<String, bool> _expandedBuildings = {};
  Map<String, Map<String, bool>> _expandedFloors = {};

  bool isBuildingExpanded(String buildingName) {
    return _expandedBuildings[buildingName] ?? false;
  }

  void toggleBuilding(String buildingName) {
    _expandedBuildings[buildingName] =
        !(_expandedBuildings[buildingName] ?? false);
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
    _expandedFloors[buildingName]![floorName] =
        !(_expandedFloors[buildingName]![floorName] ?? false);
    notifyListeners();
  }

  List<CustomerModel> buildingNames = [];
  Map<String, List<CustomerModel>> floorsByBuilding = {};

  Future<void> getBuildingsAndFloorsByRoute(
      String routeNumber, String deliveryDay) async {
    print("cliked ");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getBuildingsAndFloorsByRoute',
    );
    try {
      buildingNames.clear();
      floorsByBuilding.clear();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';

      if (regionId.isEmpty) {
        print('Region ID is empty');
        notifyListeners();
        return;
      }

      QuerySnapshot customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('DELIVERY_DAY', arrayContains: deliveryDay)
          .get();
      session.trackRead('CUSTOMERS', 'REGION_ID=$regionId, ROUTE_NUMBER=$routeNumber, DELIVERY_DAY=$deliveryDay, CUSTOMER_STATUS=ACTIVE', customersSnapshot.docs.length,);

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
        } catch (e) {}
      }
      buildingNames = uniqueBuildingsMap.values.toList();
      print("Total Buildings Found: ${buildingNames.length}");
      // for (var building in buildingNames) {
      //   print(
      //       "Building ID: ${building.buildingId}, Building Name: ${building.buildingName}");
      // }

      // for prograss bar count
      // buildingsCount = buildingNames.length;

      notifyListeners();
    } catch (e) {
      print('errorr Building .......... : $e');
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> getBuildingsAndFloorsByRouteGM(
      String routeNumber, String deliveryDay, String regionId) async {
    print("cliked ");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getBuildingsAndFloorsByRouteGM',
    );
    try {
      buildingNames.clear();
      floorsByBuilding.clear();

      if (regionId.isEmpty) {
        print('Region ID is empty');
        notifyListeners();
        return;
      }

      QuerySnapshot customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('DELIVERY_DAY', arrayContains: deliveryDay)
          .get();
      session.trackRead('CUSTOMERS', 'REGION_ID=$regionId, ROUTE_NUMBER=$routeNumber, DELIVERY_DAY=$deliveryDay, CUSTOMER_STATUS=ACTIVE', customersSnapshot.docs.length,);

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
        } catch (e) {}
      }
      buildingNames = uniqueBuildingsMap.values.toList();
      print("Total Buildings Found: ${buildingNames.length}");
      for (var building in buildingNames) {
        print(
            "Building ID: ${building.buildingId}, Building Name: ${building.buildingName}");
      }

      // for prograss bar count
      // buildingsCount = buildingNames.length;

      notifyListeners();
    } catch (e) {
      print('errorr Building .......... : $e');
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> getBuildingsAndFloorsByRouteForAdmin(
      String routeNumber, String deliveryDay, String regionId) async {
    print("cliked ");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getBuildingsAndFloorsByRouteForAdmin',
    );
    try {
      buildingNames.clear();
      floorsByBuilding.clear();
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String regionId = prefs.getString('regionId') ?? '';

      if (regionId.isEmpty) {
        print('Region ID is empty');
        notifyListeners();
        return;
      }

      QuerySnapshot customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('DELIVERY_DAY', arrayContains: deliveryDay)
          .get();

      session.trackRead('CUSTOMERS', 'REGION_ID=$regionId, ROUTE_NUMBER=$routeNumber, DELIVERY_DAY=$deliveryDay, CUSTOMER_STATUS=ACTIVE', customersSnapshot.docs.length,);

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
        } catch (e) {}
      }
      buildingNames = uniqueBuildingsMap.values.toList();
      print("Total Buildings Found: ${buildingNames.length}");
      for (var building in buildingNames) {
        print(
            "Building ID: ${building.buildingId}, Building Name: ${building.buildingName}");
      }

      // for prograss bar count
      // buildingsCount = buildingNames.length;

      notifyListeners();
    } catch (e) {
      print('errorr Building .......... : $e');
      notifyListeners();
    } finally {
      session.end();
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
        dsrBottles = floorCustomers.fold(
            0, (sum, customer) => sum + (customer.dsrBottles ?? 0));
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'getPhoneOrdersCount',
    );
    try {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('PHONE_ORDERS')
        .where('ORDER_BY_ID', isEqualTo: addedId)
        .get();
    session.trackRead('PHONE_ORDERS', 'ORDER_BY_ID=$addedId', querySnapshot.docs.length,);

    return querySnapshot.docs.length;
    } finally {
      session.end();
    }
  }

  List<String> allRoutesSalesExecutiveChange = ["Select Route"];
  List<String> routeNumberChange = [];

  final Map<String, dynamic> _buildingSections = {};

  // Get section for a building, default is empty (center/black)
  String getSection(String buildingNumber) {
    return _buildingSections[buildingNumber] ?? "";
  }

  // Set section for a building
  void setSection(String buildingNumber, String section) {
    _buildingSections[buildingNumber] = section;
    notifyListeners();
  }

  String _changeroutes = "";
  String get changeroutes => _changeroutes;

  // void setChangeRoutes(String newRoute) {
  //   _changeroutes = newRoute;
  //   notifyListeners();
  // }
  void clearStaffAndRouteCache() {
    _salesExecutiveRoutesMap.clear();
    _salesExecutiveNameRoutesMap.clear();
    salesExecutives.clear();
    salesExecutiveList.clear();
    allRoutesSalesExecutive.clear();
  }

  Future<void> updateStaffDetailsWithRoute(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateStaffDetailsWithRoute',
    );
    try {
      final selectedRoute = _changeroutes;

      if (selectedRoute == "Select Route") {
        print("Please select a valid route");
        return;
      }

      await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .doc(staffId)
          .update({'STAFF_ROUTE': selectedRoute});

      session.trackUpdate('STAFF_DETAILS', staffId, 1);
      clearStaffAndRouteCache();

      print("Route updated successfully for staff $staffId");
    } catch (e) {
      print("Error updating route in staffdetails: $e");
    } finally {
      session.end();
    }
  }

  Map<String, String> routeIdMap = {};
  Future<void> getRouteNumbersForChange(String addedRegionId) async {
    print("$addedRegionId  :wwwwwwwwwwwwwwwwwww");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbersForChange',
    );
    try {
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where('REGION_ID', isEqualTo: addedRegionId)
          .get();

      final fetchedRoutes = <String>[];
      routeIdMap.clear(); // Clear previous map

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final routeNo = data['ROUTE_NO']?.toString() ?? '';
          if (routeNo.isNotEmpty) {
            fetchedRoutes.add(routeNo);
            routeIdMap[routeNo] = doc.id;
          }
        }
      }

      allRoutesSalesExecutiveChange = [...fetchedRoutes];
      session.trackRead('ROUTES', 'REGION_ID=$addedRegionId', fetchedRoutes.length);
      print(fetchedRoutes.length.toString() + "fdddddddddddd");
      routeNumberChange = List.from(allRoutesSalesExecutiveChange);
      print(" fetching route numbers: $routeNumberChange");
      notifyListeners();
    } catch (e) {
      print("Error fetching route numbers: $e");
    } finally {
      session.end();
    }
  }

  Future<void> activateOnVacationStaff(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'activateOnVacationStaff',
    );
    try {
    DateTime today = DateTime.now();
    DateTime startOfDay = DateTime(today.year, today.month, today.day, 0, 0, 0);
    DateTime endOfDay =
        DateTime(today.year, today.month, today.day, 23, 59, 59);

    QuerySnapshot querySnapshot = await db
        .collection("STAFF_DETAILS")
        .where("VACATION_TO",
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where("VACATION_TO", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .get();

    session.trackRead('STAFF_DETAILS', 'VACATION_TO>=startOfDay, VACATION_TO<=endOfDay', querySnapshot.docs.length,);

    if (querySnapshot.docs.isNotEmpty) {
      for (var staff in querySnapshot.docs) {
        print("vacation staff : ${staff.id} ");
        await db.collection("STAFF_DETAILS").doc(staff.id).set({
          "VACATION_STATUS": "ACTIVE",
          "ACTIVE_DATE": FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
    }
    } finally {
      session.end();
    }
  }

  Future<Map<String, List<StockTransferClass>>>
      getStoreOperatorAddedStockTransferDriver(addedRegion, Staffid) async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    // String currentRoute = currentStaffDetails?.staffRoute.toString() ?? "";

    try {
      String routesString = addedRegion;

      // routesString = routesString.replaceAll('[', '').replaceAll(']', '');
      String routes = routesString;

      routes = routes;

      print(routes + "ffffffdddff");
      print(Staffid + "ffffffff");

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot stockTransferSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routes)
          .where('APPROVED_BY', isEqualTo: Staffid)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("DAILY_CLOSING_STATUS", isEqualTo: "Pending")
          .get();

      if (stockTransferSnapshot.docs.isEmpty) {
        print("No documents found for route $routes and staff $Staffid");
      }

      print(
          "Found ${stockTransferSnapshot.docs.length} documentdsddds for route $routes");

      if (stockTransferSnapshot.docs.isEmpty) {
        return {
          'loadedOnly': loadedOnlyList,
          'unloadedOnly': unloadedOnlyList,
          'loadedAndUnloaded': loadedAndUnloadedList,
        };
      }

      // Create maps to group loaded and unloaded transfers by their transferId
      Map<String, StockTransferClass> loadedTransfers = {};
      Map<String, StockTransferClass> unloadedTransfers = {};

      for (var doc in stockTransferSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Handle OTHER_PRODUCTS correctly
        dynamic otherProductsRaw = data["OTHER_PRODUCTS"];

        try {
          Map<String, List<Map<String, dynamic>>> processedOtherProducts = {
            "PET_BOTTLES": [],
            "ACCESSORIES": [],
          };

          if (otherProductsRaw is List) {
            for (var product in otherProductsRaw) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";

                if (category.contains("Pet Bottles") ||
                    category.contains("Bottle")) {
                  processedOtherProducts["PET_BOTTLES"]!
                      .add(Map<String, dynamic>.from(product));
                } else {
                  processedOtherProducts["ACCESSORIES"]!
                      .add(Map<String, dynamic>.from(product));
                }
              }
            }
          }

          StockTransferClass transfer = StockTransferClass(
            executiveName: data["SALES_EXECUTIVE_NAME"],
            dailyClosingStatus: data["DAILY_CLOSING_STATUS"],
            routeNumber: data["ROUTE_NUMBER"],
            regionName: data["REGION_NAME"],
            regionId: data["REGION_ID"],
            transferType: data["TRANSFER_TYPE"],
            transferId: data["TRANSFER_ID"],
            id: data["ID"],
            fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"],
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"],
            otherProducts: processedOtherProducts,
            addedBy: data["ADDED_BY"],
            addedByType: data["ADDED_BY_TYPE"],
            addedDate: data["ADDED_DATE"]?.toDate()?.toString(),
            transferTo: data["TRANSFER_TO"],
            transferStatus: data["TRANSFER_STATUS"],
            approvedDate: data["APPROVED_DATE"] != null
                ? (data["APPROVED_DATE"] is Timestamp
                    ? data["APPROVED_DATE"].toDate().toString()
                    : data["APPROVED_DATE"].toString())
                : null,
            approvedBy: data["APPROVED_BY"],
            approvedUserType: data["APPROVED_USER_TYPE"],
          );
          dailyClosingStatus = data["DAILY_CLOSING_STATUS"] ?? "Pending";

          if (data["TRANSFER_TYPE"] == "LOADED") {
            loadedTransfers[data["TRANSFER_ID"]] = transfer;
          } else if (data["TRANSFER_TYPE"] == "UNLOADED") {
            unloadedTransfers[data["TRANSFER_ID"]] = transfer;
          }
          // notifyListeners();
        } catch (e) {
          print("Error processing document: $e");
          print("Document data: $data");
        }
      }

      Set<String> processedIds = {};

      for (var transferId in loadedTransfers.keys) {
        if (unloadedTransfers.containsKey(transferId)) {
          StockTransferClass loadedTransfer = loadedTransfers[transferId]!;
          StockTransferClass unloadedTransfer = unloadedTransfers[transferId]!;

          StockTransferClass combinedTransfer = StockTransferClass(
            executiveName: loadedTransfer.executiveName,
            routeNumber: loadedTransfer.routeNumber,
            regionName: loadedTransfer.regionName,
            regionId: loadedTransfer.regionId,
            transferType: "LOADED_AND_UNLOADED",
            transferId: transferId,
            id: loadedTransfer.id,
            fiveGallonBottle: loadedTransfer.fiveGallonBottle,
            emptyFiveGallonBottle: loadedTransfer.emptyFiveGallonBottle,
            unloadedFiveGallonBottle: unloadedTransfer.fiveGallonBottle,
            unloadedEmptyFiveGallonBottle:
                unloadedTransfer.emptyFiveGallonBottle,
            otherProducts: loadedTransfer.otherProducts,
            addedBy: loadedTransfer.addedBy,
            addedByType: loadedTransfer.addedByType,
            addedDate: loadedTransfer.addedDate,
            transferTo: loadedTransfer.transferTo,
            transferStatus: loadedTransfer.transferStatus,
            approvedDate: loadedTransfer.approvedDate,
            approvedBy: loadedTransfer.approvedBy,
            approvedUserType: loadedTransfer.approvedUserType,
          );

          loadedAndUnloadedList.add(combinedTransfer);
          processedIds.add(transferId);
        }
      }

      // Process remaining loaded transfers
      for (var transferId in loadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          loadedOnlyList.add(loadedTransfers[transferId]!);
        }
      }

      // Process remaining unloaded transfers
      for (var transferId in unloadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          unloadedOnlyList.add(unloadedTransfers[transferId]!);
        }
      }

      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } catch (e) {
      print("Error fetching stock transfers: $e");
      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    }
  }

  // Future<void> updateStaffRoute({required String staffId}) async {
  //   final FirebaseFirestore firestore = FirebaseFirestore.instance;
  //
  //   final selectedRoute = changeroutes;
  //   final selectedRouteId = routeIdMap[selectedRoute] ?? '';
  //   final selectedSection = changeSection;
  //
  //   await firestore.collection('STAFF_DETAILS').doc(staffId).update({
  //     'STAFF_ROUTE': [selectedRoute],
  //     'STAFF_ROUTE_ID': [selectedRouteId],
  //     'SECTION': selectedSection,
  //   });
  // }
  Future<void> updateStaffRoute({required String staffId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateStaffRoute',
    );
    try {
    Map<String, dynamic> updateData = {};
    Map<String, dynamic> stockUpdateData = {};
    if (_changeroutes.isNotEmpty) {
      String routeId = routeIdMap[_changeroutes] ?? _changeroutes;
      updateData['STAFF_ROUTE'] = [_changeroutes];
      updateData['STAFF_ROUTE_ID'] = [routeId];
      updateData['STAFF_ROUTE_LOWERCASE'] = [_changeroutes.toLowerCase()];

      stockUpdateData['ROUTE'] = [_changeroutes];
      stockUpdateData['ROUTE_ID'] = [routeId];
    }

    if (_changeSection.isNotEmpty) {
      updateData['SECTION'] = _changeSection;
    }

    print("Update Data: $updateData");

    if (updateData.isNotEmpty) {
      await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .doc(staffId)
          .update(updateData);
    }

    if (stockUpdateData.isNotEmpty) {
      stockUpdateData['LAST_UPDATED'] = FieldValue.serverTimestamp();
      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(staffId)
          .update(stockUpdateData);
    }
    clearStaffAndRouteCache();
    } finally {
      session.end();
    }
  }

  List<StaffDetailsClass> filteredExecutivesForRoute = [];
  DateTime? selectedDates;

  void setSelectedDate(DateTime date) {
    selectedDates = DateTime(date.year, date.month, date.day);
    // filterExecutivesByDate();
    notifyListeners();
  }

  final DateFormat dateFormatter = DateFormat('yyyy-MM-dd'); //
  void filterExecutivesByDate() {
    print(
        'Total executives in executivesForRoute: ${executivesForRoute.length}');
    executivesForRoute.forEach((exec) {
      print('Executive: ${exec.staffName}, addedDate: ${exec.addedDate}');
    });

    if (selectedDates == null) {
      filteredExecutivesForRoute = executivesForRoute;
    } else {
      filteredExecutivesForRoute = executivesForRoute.where((executive) {
        try {
          if (executive.addedDate == null || executive.addedDate.isEmpty) {
            print(
                'Empty or null addedDate for executive ${executive.staffName}');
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
            selectedDates!
                .year, // Use ! since we know selectedDates is non-null here
            selectedDates!.month,
            selectedDates!.day,
          );
          bool isMatch = normalizedExecutiveDate == normalizedSelectedDate;
          if (isMatch) {
            print(
                'Match found for ${executive.staffName} on ${dateFormatter.format(normalizedExecutiveDate)}');
          }
          return isMatch;
        } catch (e) {
          print(
              'Error parsing date for executive ${executive.staffName}: $e, addedDate: ${executive.addedDate}');
          return false;
        }
      }).toList();
      print(
          'Filtered executives count: ${filteredExecutivesForRoute.length} for date ${dateFormatter.format(selectedDates!)}');
    }
    notifyListeners();
  }

  List<FOCCombinedModel> combinedList = [];
  String countFOC = "";

  int getFOCCount() {
    return originalList.length; // This directly returns the count of enquiries
  }

  String errorMessage = '';
  List<dynamic> focData = []; // Adjust type based on your data structure

  void clearFocData() {
    focData.clear();
    notifyListeners();
  }

  void setErrorMessage(String message) {
    errorMessage = message;
    notifyListeners();
  }

  Future<void> fetchFOCData(String addedRegion) async {
    print("Fetching FOC data for region: $addedRegion");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFOCData',
    );
    try {
      combinedList.clear();
      originalList.clear(); // Make sure both lists are reset

      final Set<String> seenDocIds = {};

      QuerySnapshot focSnapshot = await db
          .collection('FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .get();
      session.trackRead('FOC_REQUESTS', 'REGION=$addedRegion', focSnapshot.docs.length);

      print("FOC snapshot count: ${focSnapshot.docs.length}");

      if (focSnapshot.docs.isNotEmpty) {
        for (var focDoc in focSnapshot.docs) {
          if (seenDocIds.contains(focDoc.id)) {
            print("Skipping duplicate FOC ID: ${focDoc.id}");
            continue;
          }

          seenDocIds.add(focDoc.id);

          final focData = focDoc.data() as Map<String, dynamic>;
          final customerId = focData['CUSTOMER_ID'] as String?;

          Map<String, dynamic>? enquiryData;

          if (customerId != null) {
            final enquirySnapshot = await db
                .collection('ENQUIRIES')
                .where('CUSTOMER_ID', isEqualTo: customerId)
                .where('REGION', isEqualTo: addedRegion)
                .get();
            session.trackRead('ENQUIRIES', 'CUSTOMER_ID=$customerId, REGION=$addedRegion', enquirySnapshot.docs.length);

            if (enquirySnapshot.docs.isNotEmpty) {
              enquiryData =
                  enquirySnapshot.docs.first.data() as Map<String, dynamic>;
            }
          }

          final combined = FOCCombinedModel.fromData(
            focData: focData,
            id: focDoc.id,
          );

          // Avoid adding duplicates even if Firestore returns duplicate docs
          if (!combinedList.any((e) => e.id == focDoc.id)) {
            combinedList.add(combined);
          } else {}
        }
      } else {
        print("No FOC requests found for region: $addedRegion");
      }

      originalList = List.from(combinedList); // Deep copy for filtering
      print("Combined List Count: ${combinedList.length}");
      print("Original List Count: ${originalList.length}");

      countFOC = getFOCCount().toString();
      print("Total FOC: $countFOC");

      notifyListeners();
    } catch (e) {
      print("Error fetching FOC data: $e");
    } finally {
      session.end();
    }
  }

  // MARKETING FOC SECTION
  List<FOCCombinedModel> marketingCombinedList = [];
  List<FOCCombinedModel> _marketingFilteredList = [];

  List<FOCCombinedModel> get marketingOriginalList {
    if (_selectedRoute == null && fromDate == null && toDate == null) {
      return marketingCombinedList;
    }
    return _marketingFilteredList;
  }

  set marketingOriginalList(List<FOCCombinedModel> value) {
    marketingCombinedList = value;
    _marketingFilteredList = value;
    notifyListeners();
  }

  Future<void> fetchMarketingFOCStatusWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      BuildContext context) async {
    print(addedRegion);
    print(status);
    _isLoadingForFoc = true;
    notifyListeners();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMarketingFOCStatusWiseData',
    );
    try {
      marketingCombinedList.clear();
      marketingOriginalList.clear();
      String dateField = status == 'PENDING'
          ? 'ADDED_DATE'
          : (status == 'APPROVED' ? 'APPROVED_TIME' : 'REJECTED_TIME');
      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      final QuerySnapshot focSnapshot = await db
          .collection('MARKETING_FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp)
          .orderBy(dateField, descending: true)
          .get();
      if (focSnapshot.docs.isNotEmpty) {
        marketingCombinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            final focData = focDoc.data() as Map<String, dynamic>;
            return FOCCombinedModel.fromData(
              focData: focData,
              id: focDoc.id,
            );
          }),
        );

        marketingOriginalList = List.from(marketingCombinedList);
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(marketingCombinedList);
          routeProvider.initializePetBottleCounts(marketingCombinedList);
        }
      }
    } catch (e, stack) {
      print("Error fetching Marketing FOC data: $e\n$stack");
    } finally {
      session.end();
      _isLoadingForFoc = false;
      notifyListeners();
    }
  }

  Future<void> fetchMarketingFOCStatusRouteWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      String sortedValue,
      String sortedType,
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMarketingFOCStatusRouteWiseData',
    );
    try {
      marketingCombinedList.clear();
      String dateField;
      if (status == 'PENDING') {
        dateField = 'ADDED_DATE';
      } else if (status == 'APPROVED') {
        dateField = 'APPROVED_TIME';
      } else if (status == 'REJECTED') {
        dateField = 'REJECTED_TIME';
      } else {
        dateField = 'ADDED_DATE';
      }
      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      Query query = db
          .collection('MARKETING_FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp);

      if (sortedValue != 'All') {
        if (sortedType == 'route') {
          query = query.where('ROUTE_NUMBER', isEqualTo: sortedValue);
        } else {
          query = query.where('ADDED_BY', isEqualTo: sortedValue);
        }
      }

      final QuerySnapshot focSnapshot =
          await query.orderBy(dateField, descending: true).get();
      session.trackRead('FOC_REQUESTS', 'REGION=$addedRegion', focSnapshot.docs.length);

      if (focSnapshot.docs.isNotEmpty) {
        marketingCombinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            final focData = focDoc.data() as Map<String, dynamic>;
            return FOCCombinedModel.fromData(
              focData: focData,
              id: focDoc.id,
            );
          }),
        );
      } else {
        print("No Marketing FOC requests found for region: $addedRegion");
      }

      marketingOriginalList = List.from(marketingCombinedList);
      if (context.mounted) {
        final routeProvider =
            Provider.of<RouteProvider>(context, listen: false);
        routeProvider.initializeMissingCountFromFOC(marketingCombinedList);
        routeProvider.initializePetBottleCounts(marketingCombinedList);
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching FOC data: $e");
    } finally {
      session.end();
    }
  }

  String _selectedFocType = "FOC";
  String get selectedFocType => _selectedFocType;

  void setSelectedFocType(String type) {
    _selectedFocType = type;
    notifyListeners();
  }

  Future<void> removeMarketingApprovedItem(
      String id, int index, BuildContext context) async {
    marketingCombinedList.removeWhere((element) => element.id == id);
    marketingOriginalList = List.from(marketingCombinedList);
    notifyListeners();
  }

  Future<void> reloadMarketingFOCData(String addedRegion, String sortedValue,
      String sortedType, String status, BuildContext context) async {
    try {
      // DateTime startDate;
      // DateTime endDate;
      //
      // if (salesReportFromDateTime != null) {
      //   startDate = salesReportFromDateTime!;
      //   // If SalesReportToDateTime is set, use it, otherwise set end of same day?
      //   // Logic in pending screen uses salesReportToDate or similar.
      //   // Let's assume startDate and endDate are updated in provider state by the date picker.
      //   // We will default to a range if not set.
      //   if (salesReportToDate.isEmpty) {
      //        endDate = DateTime(startDate.year, startDate.month, startDate.day, 23, 59, 59);
      //   } else {
      //        // Assuming salesReportToDate is a string, we might rely on salesReportToDateTime if it exists (it wasn't in the snippet I saw).
      //        // Let's use a safe fallback.
      //        endDate = DateTime.now(); // Placeholder if logic is complex
      //   }
      // } else {
      //   DateTime day = DateTime.now();
      //   startDate = DateTime(2015);
      //   endDate = DateTime.now();
      // }
      //
      // // Check current date filters in the provider to match what the screen expects
      // // In PendingFOCRequestsScreen:
      // // salesManagerPro.fetchFOCStatusWiseData(addedRegion, fromWhere.toUpperCase(), salesManagerPro.salesReportFromDateTime!, endDate, context);
      //
      // // We will look at how fetch is called in the new screen and mirror it here.
      // // But simpler: just accept dates as arguments? The reload function in FOC didn't take dates.
      // // It implies it uses the provider's current date state.
      //
      // // Actually, looking at PendingFOCRequestsScreen again, reloadFOCData is called WITHOUT dates.
      // // salesManagerPro.reloadFOCData(addedRegion,suggestion.routeName,fromWhere.toUpperCase(),context);
      //
      // // So I will implement it to use the provider's date state if set, or default.
      //  startDate = salesReportFromDateTime ?? DateTime(2015);
      //  // salesReportToDateTime might not exist in the provider snippet I saw (I saw salesReportToDate string).
      //  // Let's assume we can parse salesReportToDate or use current time.
      //  endDate = DateTime.now();

      // if (sortedValue == "All") {
      //   await fetchMarketingFOCStatusWiseData(addedRegion, status, startDate, endDate, context);
      // } else {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      final start = salesReportFromDateTime ?? firstDate;
      final end = salesReportToDateTime ?? endDate;

      await fetchMarketingFOCStatusRouteWiseData(
          addedRegion, status, start, end, sortedValue, sortedType, context);
      if (context.mounted) {
        Provider.of<RouteProvider>(context, listen: false)
            .initializeMissingCountFromFOC(marketingCombinedList);
        Provider.of<RouteProvider>(context, listen: false)
            .initializePetBottleCounts(marketingCombinedList);
      }
    } catch (e) {
      print("Error reloading Marketing FOC data: $e");
    }
  }

  List<FOCCombinedModel> focRequestOverViewList = [];

  bool _focRequestOverViewVisible = false;
  bool get focRequestOverViewVisible => _focRequestOverViewVisible;

  void toggleFocRequestOverViewVisible() {
    _focRequestOverViewVisible = !_focRequestOverViewVisible;
    notifyListeners();
  }

  // fetch foc request overview
  // Scenarios:
  //   1. No fromDate / toDate → default to today only
  //   2. fromDate only        → fetch all docs >= fromDate (no upper bound)
  //   3. fromDate + toDate    → fetch docs in [fromDate, toDate]
  Future<void> fetchFOCRequestOverView(
    String addedRegion, {
    DateTime? fromDate,
    DateTime? toDate,
    String? routeNumber, // pass when a route is selected
    String? addedBy, // pass when a staff/executive is selected
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFOCRequestOverView',
    );
    try {
      log('fetching foc overview 0 – fromDate=$fromDate, toDate=$toDate');
      focRequestOverViewList.clear();

      // Determine collection based on selected FOC type
      final String collection = _selectedFocType == 'MARKETING_FOC'
          ? 'MARKETING_FOC_REQUESTS'
          : _selectedFocType == 'PETBOTTLE_FOC'
              ? 'PETBOTTLE_FOC_REQUESTS'
              : 'FOC_REQUESTS';

      Query query =
          db.collection(collection).where('REGION', isEqualTo: addedRegion);
      // route/staff filter
      if (routeNumber != null &&
          routeNumber.isNotEmpty &&
          routeNumber.toLowerCase() != 'all') {
        log('fetching foc overview 1 – routeNumber $routeNumber');
        query = query.where('ROUTE_NUMBER', isEqualTo: routeNumber);
      } else if (addedBy != null && addedBy.isNotEmpty) {
        log('fetching foc overview  2 – addedBy $addedBy');
        query = query.where('ADDED_BY', isEqualTo: addedBy);
      }

      // date
      if (fromDate == null && toDate == null) {
        log('fetching foc overview 3 – today only');
        // Scenario 1: default – today only
        final DateTime now = DateTime.now();
        final DateTime startOfDay = DateTime(now.year, now.month, now.day);
        final DateTime endOfDay =
            DateTime(now.year, now.month, now.day, 23, 59, 59);
        final Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
        final Timestamp endTimestamp = Timestamp.fromDate(endOfDay);
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
      } else if (fromDate != null && toDate == null) {
        log('fetching foc overview 4 – fromDate only $fromDate');
        // Scenario 2: only fromDate selected – fetch from that date onwards
        final DateTime startOfFromDay =
            DateTime(fromDate.year, fromDate.month, fromDate.day);
        final Timestamp startTimestamp = Timestamp.fromDate(startOfFromDay);
        query =
            query.where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp);
      } else if (fromDate != null && toDate != null) {
        log('fetching foc overview 5 from and to ${fromDate} - ${toDate}');
        // Scenario 3: both dates selected – use the range
        final DateTime startOfFromDay =
            DateTime(fromDate.year, fromDate.month, fromDate.day);
        final DateTime endOfToDay =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
        final Timestamp startTimestamp = Timestamp.fromDate(startOfFromDay);
        final Timestamp endTimestamp = Timestamp.fromDate(endOfToDay);
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
      }

      final QuerySnapshot focSnapshot = await query.get();
      session.trackRead(collection, 'REGION=$addedRegion', focSnapshot.docs.length);

      log('[$collection] FOC Overview count for $addedRegion: ${focSnapshot.docs.length}');

      if (focSnapshot.docs.isNotEmpty) {
        focRequestOverViewList.addAll(
          focSnapshot.docs.map((focDoc) {
            final focData = focDoc.data() as Map<String, dynamic>;
            return FOCCombinedModel.fromData(
              focData: focData,
              id: focDoc.id,
            );
          }),
        );
        notifyListeners();
      } else {
        log("No FOC requests found in '$collection' for region: $addedRegion");
        notifyListeners();
      }
    } catch (e) {
      log("Error fetching FOC overview data: $e");
    } finally {
      session.end();
    }
  }

  bool _isLoadingForFoc = false;

  bool get isLoadingForFoc => _isLoadingForFoc;

  void setLoading(bool value) {
    _isLoadingForFoc = value;
    notifyListeners();
  }

  Future<void> fetchFOCStatusWiseData(String addedRegion, String status,
      DateTime startDate, DateTime endDate, BuildContext context) async {
    print(addedRegion);
    print(status);
    _isLoadingForFoc = true;
    notifyListeners();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFOCStatusWiseData',
    );
    try {
      log("fetch    fetchFOCStatusWiseData");
      combinedList.clear();
      originalList.clear();
      String dateField = status == 'PENDING'
          ? 'ADDED_DATE'
          : (status == 'APPROVED' ? 'APPROVED_TIME' : 'REJECTED_TIME');
      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      final QuerySnapshot focSnapshot = await db
          .collection('FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp)
          .orderBy(dateField, descending: true)
          .get();
      session.trackRead('FOC_REQUESTS', 'REGION=$addedRegion, STATUS=$status', focSnapshot.docs.length);
      if (focSnapshot.docs.isNotEmpty) {
        combinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            final focData = focDoc.data() as Map<String, dynamic>;
            log("Doc Id ${focDoc.id}");
            return FOCCombinedModel.fromData(
              focData: focData,
              id: focDoc.id,
            );
          }),
        );

        originalList = List.from(combinedList);
        countFOC = getFOCCount().toString();
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(combinedList);
          routeProvider.initializePetBottleCounts(combinedList);
        }
      }
    } catch (e, stack) {
      print("Error fetching Pet Bottle FOC data: $e\n$stack");
    } finally {
      session.end();
      _isLoadingForFoc = false;
      notifyListeners();
    }
  }

  Future<void> fetchPetBottleFOCStatusWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      BuildContext context) async {
    _isLoadingForFoc = true;
    notifyListeners();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottleFOCStatusWiseData',
    );
    try {
      combinedList.clear();
      originalList.clear();
      String dateField = 'ADDED_DATE';
      // String dateField = status == 'PENDING'
      //     ? 'ADDED_DATE'
      //     : (status == 'APPROVED' ? 'APPROVED_TIME' : 'REJECTED_TIME');
      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      log("Printing all PETBOTTLE_FOC_REQUESTS fetch $addedRegion status $status and datefield $dateField from date $startTimestamp and to date $endTimestamp");

      final QuerySnapshot focSnapshot = await db
          .collection('PETBOTTLE_FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp)
          .orderBy(dateField, descending: true)
          .get();
      session.trackRead('PETBOTTLE_FOC_REQUESTS', 'REGION=$addedRegion, STATUS=$status', focSnapshot.docs.length);
      log("Total snapshots ${focSnapshot.docs.length}");

      if (focSnapshot.docs.isNotEmpty) {
        combinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            final focData = focDoc.data() as Map<String, dynamic>;
            return FOCCombinedModel.fromData(
              focData: focData,
              id: focDoc.id,
              filterByApprovalStatus: status,
            );
          }),
        );

        originalList = List.from(combinedList);
        countFOC = getFOCCount().toString();
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(combinedList);
          routeProvider.initializePetBottleCounts(combinedList);
        }
      }
    } catch (e, stack) {
      print("Error fetching Pet Bottle FOC data: $e\n$stack");
    } finally {
      session.end();
      _isLoadingForFoc = false;
      notifyListeners();
    }
  }

  // Future<void> fetchFOCStatusRouteWiseData(String addedRegion, String status,
  //     DateTime startDate, DateTime endDate, String sortedValue, String sortedType) async {
  //   try {
  //     combinedList.clear();
  //     String dateField;
  //     if (status == 'PENDING') {
  //       dateField = 'ADDED_DATE';
  //     } else if (status == 'APPROVED') {
  //       dateField = 'APPROVED_TIME';
  //     } else if (status == 'REJECTED') {
  //       dateField = 'REJECTED_TIME';
  //     } else {
  //       dateField = 'ADDED_DATE';
  //     }
  //     Timestamp startTimestamp = Timestamp.fromDate(startDate);
  //     Timestamp endTimestamp = Timestamp.fromDate(endDate);
  //
  //     Query query = db
  //         .collection('FOC_REQUESTS')
  //         .where('REGION', isEqualTo: addedRegion)
  //         .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
  //         .where(dateField, isLessThanOrEqualTo: endTimestamp)
  //         .where('STATUS', isEqualTo: status);
  //
  //     if (sortedValue.toLowerCase() != 'all') {
  //       if (sortedType == 'route') {
  //         query = query.where('ROUTE_NUMBER', isEqualTo: sortedValue);
  //       } else {
  //         query = query.where('ADDED_BY', isEqualTo: sortedValue);
  //       }
  //     }
  //
  //     QuerySnapshot focSnapshot = await query.get();
  //
  //     if (focSnapshot.docs.isNotEmpty) {
  //       for (var focDoc in focSnapshot.docs) {
  //         final focData = focDoc.data() as Map<String, dynamic>;
  //         final combined = FOCCombinedModel.fromData(
  //           focData: focData,
  //           id: focDoc.id,
  //         );
  //
  //         combinedList.add(combined);
  //       }
  //     } else {
  //
  //     }
  //
  //     originalList = List.from(combinedList);
  //     countFOC = getFOCCount().toString();
  //     notifyListeners();
  //   } catch (e, stack) {
  //     print("Error fetching FOC data: $e");
  //     print("Stack trace: $stack");
  //     combinedList.clear();
  //     notifyListeners();
  //   } finally {
  //     _isLoadingForFoc = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchFOCStatusRouteWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      String sortedValue,
      String sortedType,
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFOCStatusRouteWiseData',
    );
    try {
      log("fetch   fetchFOCStatusRouteWiseData");
      _isLoadingForFoc = true;
      notifyListeners();

      combinedList.clear();

      String dateField;

      if (status == 'PENDING') {
        dateField = 'ADDED_DATE';
      } else if (status == 'APPROVED') {
        dateField = 'APPROVED_TIME';
      } else if (status == 'REJECTED') {
        dateField = 'REJECTED_TIME';
      } else {
        dateField = 'ADDED_DATE';
      }

      Timestamp startTimestamp = Timestamp.fromDate(startDate);

      DateTime endOfDay =
          DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);

      Timestamp endTimestamp = Timestamp.fromDate(endOfDay);

      Query query = db
          .collection('FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp);

      if (sortedValue.toLowerCase() != 'all') {
        if (sortedType == 'route') {
          query = query.where('ROUTE_NUMBER', isEqualTo: sortedValue);
        } else {
          query = query.where('ADDED_BY', isEqualTo: sortedValue);
        }
      }

      QuerySnapshot focSnapshot = await query.get();
      session.trackRead('FOC_REQUESTS', 'REGION=$addedRegion, STATUS=$status', focSnapshot.docs.length);

      for (var focDoc in focSnapshot.docs) {
        final focData = focDoc.data() as Map<String, dynamic>;

        combinedList.add(
          FOCCombinedModel.fromData(
            focData: focData,
            id: focDoc.id,
          ),
        );
      }

      originalList = List.from(combinedList);
      countFOC = getFOCCount().toString();
      if (context.mounted) {
        final routeProvider =
            Provider.of<RouteProvider>(context, listen: false);
        routeProvider.initializeMissingCountFromFOC(combinedList);
        routeProvider.initializePetBottleCounts(combinedList);
      }
    } catch (e, stack) {
      print("Error fetching FOC data: $e");
      print("Stack trace: $stack");
      combinedList.clear();
    } finally {
      session.end();
    }

    _isLoadingForFoc = false;
    notifyListeners();
  }

  Future<void> removeApprovedItem(
      String itemId, int index, BuildContext context) async {
    final provider = Provider.of<RouteProvider>(context, listen: false);
    combinedList.removeWhere((item) => item.id == itemId);
    originalList.removeWhere((item) => item.id == itemId);
    if (index >= 0 && index < provider.valuesMissingCountFoc.length) {
      provider.valuesMissingCountFoc.removeAt(index);
    }

    countFOC = getFOCCount().toString();
    notifyListeners();
  }

  Future<void> changeStatusOfFocPending(
    String enquiryId,
    String id,
    String addedbyId,
    String addedByName,
    String addedByPhone,
    BuildContext context,
    String addedregion,
    int finalBottleCount,
    String customerId,
    String requestFrom, {
    Map<String, dynamic>? updatedPetBottleProducts,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'changeStatusOfFocPending',
    );
    try {
    String collectionPath = selectedFocType == "PETBOTTLE_FOC"
        ? "PETBOTTLE_FOC_REQUESTS"
        : "FOC_REQUESTS";

    Map<String, dynamic> updateRequestData = {
      'STATUS': 'APPROVED',
      'APPROVED_BY_ID': addedbyId,
      'APPROVED_BY_NAME': addedByName,
      'APPROVED_BY_PHONE': addedByPhone,
      'APPROVED_TIME': DateTime.now(),
      'REQUIRED_BOTTLES': finalBottleCount,
      'APPROVED_FOC_BOTTLES': finalBottleCount,
    };

    if (updatedPetBottleProducts != null) {
      updateRequestData['PET_BOTTLE_PRODUCTS'] = updatedPetBottleProducts;
    }

    // Update collection status
    await db
        .collection(collectionPath)
        .doc(id)
        .set(updateRequestData, SetOptions(merge: true));
    session.trackWrite(collectionPath, 'ID=$id', 1);

    // Check if customer exists
    var customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();

    // Base update map
    Map<String, dynamic> customerUpdateData = {};
    Map<String, dynamic> customerUpdateDataPetBottle = {};
    if (requestFrom == "EXTRA_FOC" || requestFrom == "ENQUIRY") {
      customerUpdateData = {
        'EXTRA_APPROVED_FOC_COUNT': finalBottleCount,
        'FOC_STATUS': 'APPROVED',
      };
    } else {
      customerUpdateData = {
        'APPROVED_FOC_BOTTLES': finalBottleCount,
        'FOC_STATUS': 'APPROVED',
      };
    }

    if (updatedPetBottleProducts != null) {
      customerUpdateData['PET_BOTTLE_PRODUCTS'] = updatedPetBottleProducts;
      updatedPetBottleProducts.forEach((productName, productData) {
        final data = productData as Map<String, dynamic>;
        customerUpdateDataPetBottle[
            'PRODUCTS.$productName.FOC_APPROVAL_STATUS'] = 'APPROVED';
        customerUpdateDataPetBottle['PRODUCTS.$productName.FOC_QUANTITY'] =
            data['FOC_QUANTITY'];
      });
    }

    // 🔥 Add EXTRA_FOC fields when requestFrom == "EXTRA_FOC"
    if (requestFrom == "EXTRA_FOC") {
      customerUpdateData.addAll({
        'EXTRA_FOC_REQUEST_STATUS': 'YES',
        'EXTRA_FOC_REQUESTED': finalBottleCount,
      });
    }

    if (customerDoc.exists) {
      await db.collection("CUSTOMERS").doc(customerId).set(
            customerUpdateData,
            SetOptions(merge: true),
          );

      if (customerUpdateDataPetBottle.isNotEmpty) {
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .update(customerUpdateDataPetBottle);
      }
    } else {
      await db.collection("ENQUIRIES").doc(enquiryId).set(
            customerUpdateData,
            SetOptions(merge: true),
          );
      if (customerUpdateDataPetBottle.isNotEmpty) {
        await db.collection("ENQUIRIES").doc(enquiryId).set(
              customerUpdateDataPetBottle,
              SetOptions(merge: true),
            );
      }
    }

    notifyListeners();
    } finally {
      session.end();
    }
  }

  void removeFocFromList(String id) {
    combinedList.removeWhere((item) => item.id == id);
    _filteredList.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<void> changeStatusOfFocReject(
    String enquiryId,
    String id,
    String addedbyId,
    String addedByName,
    String addedByPhone,
    Map<String, dynamic>? updatedPetBottleProducts,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'changeStatusOfFocReject',
    );
    try {
    String collectionPath = selectedFocType == "PETBOTTLE_FOC"
        ? "PETBOTTLE_FOC_REQUESTS"
        : "FOC_REQUESTS";

    if (selectedFocType == "PETBOTTLE_FOC") {
      await db.collection(collectionPath).doc(id).set({
        'STATUS': 'REJECTED',
        'REJECTED_BY_ID': addedbyId,
        'REJECTED_BY_NAME': addedByName,
        'REJECTED_BY_PHONE': addedByPhone,
        'REJECTED_TIME': DateTime.now(),
        'PET_BOTTLE_PRODUCTS': updatedPetBottleProducts,
      }, SetOptions(merge: true));

      if (enquiryId != '') {
        Map<String, dynamic> customerUpdateData = {};
        updatedPetBottleProducts?.forEach((productName, productData) {
          final data = productData as Map<String, dynamic>;
          customerUpdateData['PRODUCTS.$productName.FOC_APPROVAL_STATUS'] =
              'REJECTED';
          customerUpdateData['PRODUCTS.$productName.FOC_QUANTITY'] =
              data['FOC_QUANTITY'];
        });

        db.collection("ENQUIRIES").doc(enquiryId).set({
          'FOC_STATUS': 'REJECTED',
          'PET_BOTTLE_PRODUCTS': updatedPetBottleProducts,
        }, SetOptions(merge: true));
        if (customerUpdateData.isNotEmpty) {
          await db
              .collection("ENQUIRIES")
              .doc(enquiryId)
              .update(customerUpdateData);
        }
      }
    } else {
      await db.collection(collectionPath).doc(id).set({
        'STATUS': 'REJECTED',
        'REJECTED_BY_ID': addedbyId,
        'REJECTED_BY_NAME': addedByName,
        'REJECTED_BY_PHONE': addedByPhone,
        'REJECTED_TIME': DateTime.now(),
      }, SetOptions(merge: true));

      if (enquiryId != '') {
        db.collection("ENQUIRIES").doc(enquiryId).set({
          'FOC_STATUS': 'REJECTED',
        }, SetOptions(merge: true));
      }
    }

    removeFocFromList(id);
    } finally {
      session.end();
    }
  }

  Future<void> changeStatusOfMarketingFocPending(
    String enquiryId,
    String id,
    String addedbyId,
    String addedByName,
    String addedByPhone,
    BuildContext context,
    String addedregion,
    int finalBottleCount,
    String customerId,
    String requestFrom,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'changeStatusOfMarketingFocPending',
    );
    try {
    print('Marketing FOC ID $id $customerId');

    var focDoc = await db.collection("MARKETING_FOC_REQUESTS").doc(id).get();

    if (focDoc.exists && focDoc.data()?['STATUS'] == 'APPROVED') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This request has already been approved.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Update request document
    await db.collection("MARKETING_FOC_REQUESTS").doc(id).set({
      'STATUS': 'APPROVED',
      'APPROVED_BY_ID': addedbyId,
      'APPROVED_BY_NAME': addedByName,
      'APPROVED_BY_PHONE': addedByPhone,
      'APPROVED_TIME': DateTime.now(),
      'REQUIRED_BOTTLES': finalBottleCount,
      'APPROVED_FOC_BOTTLES': finalBottleCount,
    }, SetOptions(merge: true));

    var customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();

    int existingBottleCount = 0;

    if (customerDoc.exists && customerDoc.data() != null) {
      existingBottleCount =
          (customerDoc.data()!['APPROVED_MARKETING_FOC_BOTTLES'] ?? 0) as int;
    }

    int totalBottleCount = existingBottleCount + finalBottleCount;

    Map<String, dynamic> updateData = {};

    if (requestFrom == "EXTRA_MFOC" || requestFrom == "ENQUIRY") {
      updateData = {
        'EXTRA_MFOC_REQUEST_STATUS': 'YES',
        'EXTRA_MFOC_REQUESTED': finalBottleCount,
        'MARKETING_FOC_STATUS': 'APPROVED',
      };
    } else {
      updateData = {
        'APPROVED_MARKETING_FOC_BOTTLES': totalBottleCount,
        'MARKETING_FOC_STATUS': 'APPROVED',
      };
    }

    if (customerDoc.exists) {
      await db.collection("CUSTOMERS").doc(customerId).set(
            updateData,
            SetOptions(merge: true),
          );
    } else {
      await db.collection("ENQUIRIES").doc(enquiryId).set(
            updateData,
            SetOptions(merge: true),
          );
    }

    removeMarketingFocFromList(id);

    notifyListeners();
    } finally {
      session.end();
    }
  }

  void removeMarketingFocFromList(String id) {
    marketingCombinedList.removeWhere((item) => item.id == id);
    _marketingFilteredList.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<void> changeStatusOfMarketingFocReject(
    String enquiryId,
    String id,
    String addedbyId,
    String addedByName,
    String addedByPhone,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'changeStatusOfMarketingFocReject',
    );
    try {
    db.collection("MARKETING_FOC_REQUESTS").doc(id).set({
      'STATUS': 'REJECTED',
      'REJECTED_BY_ID': addedbyId,
      'REJECTED_BY_NAME': addedByName,
      'REJECTED_BY_PHONE': addedByPhone,
      'REJECTED_TIME': DateTime.now(),
    }, SetOptions(merge: true));

    db.collection("ENQUIRIES").doc(enquiryId).set({
      'MARKETING_FOC_STATUS': 'REJECTED',
    }, SetOptions(merge: true));
    removeMarketingFocFromList(id);
    notifyListeners();
    } finally {
      session.end();
    }
  }

  String? _selectedRoute;

  List<FOCCombinedModel> _filteredList = [];

  List<FOCCombinedModel> get originalList {
    if (_selectedRoute == null && fromDate == null && toDate == null) {
      return combinedList;
    }
    return _filteredList;
  }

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
      _filteredList =
          combinedList.where((item) => item.routeNumber == routeName).toList();
    }
    notifyListeners();
  }

  List<FOCCombinedModel> filteredData = [];
  DateTime? fromDate;
  DateTime? toDate;
  void filterData() {
    print("🚨 filterData() called");

    List<FOCCombinedModel> tempFilteredData = combinedList.where((item) {
      if (item.addedDate == null) return false;

      DateTime? itemRequestDate;
      try {
        itemRequestDate = DateFormat('dd/MM/yyyy').parse(item.addedDate!);
      } catch (e) {
        return false;
      }

      DateTime itemDate = DateTime(
          itemRequestDate.year, itemRequestDate.month, itemRequestDate.day);

      if (fromDate != null) {
        DateTime from =
            DateTime(fromDate!.year, fromDate!.month, fromDate!.day);
        if (itemDate.isBefore(from)) return false;
      }

      if (toDate != null) {
        DateTime to = DateTime(toDate!.year, toDate!.month, toDate!.day);
        if (itemDate.isAfter(to)) return false;
      }

      return true;
    }).toList();

    _filteredList = tempFilteredData;
    notifyListeners();
  }

  // void filterData() {
  //   print("🚨 filterData() called");
  //
  //   // Ensure proper handling of null fromDate/toDate
  //   List<FOCCombinedModel> tempFilteredData = combinedList.where((item) {
  //     if (item.addedDate == null) {
  //       print("❌ Request date is null for item: $item");
  //       return false;
  //     }
  //
  //     // Log the requestDate before parsing
  //     print("Item requestDate: ${item.addedDate}");
  //
  //     DateTime? itemRequestDate;
  //     try {
  //       // Try parsing the request date to DateTime
  //       itemRequestDate = DateFormat('dd/MM/yyyy').parse(item.addedDate!);
  //       print("Successfully parsed item requestDate: $itemRequestDate");
  //     } catch (e) {
  //       print("❌ Failed to parse date: ${item.addedDate}");
  //       return false;
  //     }
  //
  //     // Create a DateTime object that only considers year, month, and day (ignores time part)
  //     DateTime itemDate = DateTime(itemRequestDate.year, itemRequestDate.month, itemRequestDate.day);
  //
  //     // Print out item date
  //     print('Item Date: $itemDate');
  //
  //     // Print out fromDate and toDate before comparison
  //     print('From Date: $fromDate');
  //     print('To Date: $toDate');
  //
  //     // Compare with fromDate if it's not null
  //     if (fromDate != null) {
  //       DateTime from = DateTime(fromDate!.year, fromDate!.month, fromDate!.day); // Ignore time
  //       if (itemDate.isBefore(from)) {
  //         print("❌ Item date $itemDate is before fromDate $from");
  //         return false; // Only allow items that are on or after the fromDate
  //       }
  //     }
  //
  //     // Compare with toDate if it's not null
  //     if (toDate != null) {
  //       DateTime to = DateTime(toDate!.year, toDate!.month, toDate!.day); // Ignore time
  //       if (itemDate.isAfter(to)) {
  //         print("❌ Item date $itemDate is after toDate $to");
  //         return false; // Only allow items that are on or before the toDate
  //       }
  //       // If item date is exactly the toDate, include it
  //       if (itemDate.isAtSameMomentAs(to)) {
  //         print("✅ Item date $itemDate is equal to toDate $to");
  //         return true; // Item date matches the toDate
  //       }
  //     }
  //
  //     return true;
  //   }).toList();
  //
  //   filteredData = tempFilteredData;
  //
  //   // // Update originalList to reflect filtered data
  //   _filteredList = filteredData; // Update originalList to trigger UI update
  //
  //   // Notify listeners that data has been filtered
  //   notifyListeners();
  //
  //   // Print out the filtered list length
  //   print("✅ Filtered items count: ${filteredData.length}");
  // }

  List<EnquiryModel> filteredEnquirySM = [];
  List<EnquiryModel> enquirySM = [];
  String countString = "";

  String _selectedEnquiriesType = "Enq";
  String get selectedEnquiriesType => _selectedEnquiriesType;

  String enquiryFromDate = "";
  DateTime? enquiryFromDateTime;
  DateTime? enquiryToDateTime;
  String enquiryToDate = "";

  DocumentSnapshot? lastEnquiryDoc;
  bool hasMoreEnquiries = true;
  bool isEnquiryLoadingMore = false;
  int enquiryLimit = 50;

  int enquiryCurrentPage = 1;
  int enquiryTotalPages = 1;
  int enquiryTotalDocs = 0;
  List<DocumentSnapshot> enquiryPageLastDocs = [];

  DateTime? enquirySelectedFromDate;
  DateTime? enquirySelectedToDate;

  String get formattedEnquirySelectedFromDate => enquirySelectedFromDate != null
      ? "${enquirySelectedFromDate!.day}/${enquirySelectedFromDate!.month}/${enquirySelectedFromDate!.year}"
      : "From Date";

  String get formattedEnquirySelectedToDate => enquirySelectedToDate != null
      ? "${enquirySelectedToDate!.day}/${enquirySelectedToDate!.month}/${enquirySelectedToDate!.year}"
      : "To Date";

  setEnquiryFromDate(DateTime date) {
    enquiryToDate = "";
    enquiryFromDateTime = date;
    enquiryFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setEnquiryToDate(DateTime date) {
    enquiryToDateTime = date;
    enquiryToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  void clearFilter() {
    enquiryFromDate = "";
    enquiryToDate = "";
    enquiryFromDateTime = null;
    enquiryToDateTime = null;
    selectedNewEnquiryRoute = '';
    selectedNewEnquiryExecutiveId = '';
    selectedNewEnquiryFilterName = '';
    notifyListeners();
  }

  void selectedEnquiries(String type, String regionId) {
    _selectedEnquiriesType = type;
    // enquiryFromDate = "";
    // enquiryToDate = "";
    // enquiryFromDateTime = null;
    // enquiryToDateTime = null;
    // selectedNewEnquiryRoute = '';
    // selectedNewEnquiryExecutiveId = '';
    // selectedNewEnquiryFilterName = '';
    DateTime startDate = DateTime(
        homeSelectedDate.year, homeSelectedDate.month, homeSelectedDate.day);
    DateTime endDate = startDate.add(
        const Duration(hours: 23, minutes: 59, seconds: 59, milliseconds: 999));
    fetchEnquiries(regionId, enquiryFromDateTime ?? startDate,
        enquiryToDateTime ?? endDate);
    notifyListeners();
  }

  void _applyLocalEnquiryFilter() {
    // Data is now pre-filtered inside fetchEnquiries for performance
    filteredEnquirySM = List.from(enquirySM);
  }

  bool isEnquiryLoading = false;
  bool isBackendServerNotFound = false;
  String? backendServerErrorMessage;
  String selectedEnquiryRegionId = '';
  String selectedEnquiryRegionName = '';

  /// Holds the selected Route or Staff for the Enquiries Tab filtering
  String selectedNewEnquiryRoute = '';
  String selectedNewEnquiryExecutiveId = '';
  String selectedNewEnquiryFilterName = '';

  void filterEnquiriesByRoute(RouteOrExecutiveModel? suggestion) {
    if (suggestion == null) {
      selectedNewEnquiryRoute = '';
    } else {
      selectedNewEnquiryRoute = suggestion.displayName;
    }
    notifyListeners();
    _triggerFetchEnquiries();
  }

  void filterEnquiriesByExecutive(RouteOrExecutiveModel? suggestion) {
    if (suggestion == null) {
      selectedNewEnquiryExecutiveId = '';
      selectedNewEnquiryFilterName = '';
    } else {
      selectedNewEnquiryExecutiveId = suggestion.id;
      selectedNewEnquiryFilterName = suggestion.displayName;
    }
    notifyListeners();
    _triggerFetchEnquiries();
  }

  ///product wise sales report
  String selectedNewEnquiryRouteForProductWiseSalesReport = '';
  String selectedNewEnquiryExecutiveIdForProductWiseSalesReport = '';
  String selectedNewEnquiryFilterNameForProductWiseSalesReport = '';

  // Store current fetch params so the trigger can re-fire the fetch
  String _productWiseSalesReportRegionId = '';
  String _productWiseSalesReportRegionName = '';

  void clearProductWiseSalesReportFilters() {
    selectedNewEnquiryRouteForProductWiseSalesReport = '';
    selectedNewEnquiryExecutiveIdForProductWiseSalesReport = '';
    selectedNewEnquiryFilterNameForProductWiseSalesReport = '';
    notifyListeners();
  }

  void filterEnquiriesByRouteForProductWiseSalesReport(
      RouteOrExecutiveModel? suggestion) {
    if (suggestion == null) {
      // Pressing X — only clear route variables
      selectedNewEnquiryRouteForProductWiseSalesReport = '';
    } else {
      // New selection — set route and clear executive
      selectedNewEnquiryRouteForProductWiseSalesReport = suggestion.displayName;
      selectedNewEnquiryExecutiveIdForProductWiseSalesReport = '';
      selectedNewEnquiryFilterNameForProductWiseSalesReport = '';
    }
    notifyListeners();
    _triggerFetchEnquiriesForProductWiseSalesReport();
  }

  void filterEnquiriesByExecutiveForProductWiseSalesReport(
      RouteOrExecutiveModel? suggestion) {
    if (suggestion == null) {
      // Pressing X — only clear executive variables
      selectedNewEnquiryExecutiveIdForProductWiseSalesReport = '';
      selectedNewEnquiryFilterNameForProductWiseSalesReport = '';
    } else {
      // New selection — set executive and clear route
      selectedNewEnquiryExecutiveIdForProductWiseSalesReport = suggestion.id;
      selectedNewEnquiryFilterNameForProductWiseSalesReport =
          suggestion.displayName;
      selectedNewEnquiryRouteForProductWiseSalesReport = '';
    }
    notifyListeners();
    _triggerFetchEnquiriesForProductWiseSalesReport();
  }

  void _triggerFetchEnquiriesForProductWiseSalesReport() {
    if (salesReportFromDateTime == null) return;
    DateTime startDate = DateTime(salesReportFromDateTime!.year,
        salesReportFromDateTime!.month, salesReportFromDateTime!.day);
    DateTime endDate = salesReportToDateTime != null
        ? DateTime(salesReportToDateTime!.year, salesReportToDateTime!.month,
            salesReportToDateTime!.day, 23, 59, 59, 999)
        : startDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    fetchProductSalesReportForSmAllData(
      regionId: _productWiseSalesReportRegionId,
      regionName: _productWiseSalesReportRegionName,
      startDate: startDate,
      endDate: endDate,
    );
  }

  void _triggerFetchEnquiries() {
    // Re-trigger fetch to apply the new filters using the currently selected date range
    if (enquiryFromDateTime == null) {
      DateTime startDate = DateTime(
          homeSelectedDate.year, homeSelectedDate.month, homeSelectedDate.day);
      DateTime endDate = startDate.add(const Duration(
          hours: 23, minutes: 59, seconds: 59, milliseconds: 999));
      fetchEnquiries(selectedEnquiryRegionId, startDate,
          endDate); // Pass the current regionID, which will need to be saved
    } else {
      DateTime startDate = DateTime(enquiryFromDateTime!.year,
          enquiryFromDateTime!.month, enquiryFromDateTime!.day);
      DateTime endDate = enquiryToDateTime != null
          ? DateTime(enquiryToDateTime!.year, enquiryToDateTime!.month,
              enquiryToDateTime!.day, 23, 59, 59, 999)
          : startDate.add(const Duration(
              hours: 23, minutes: 59, seconds: 59, milliseconds: 999));
      fetchEnquiries(selectedEnquiryRegionId, startDate, endDate);
    }
  }

//   Future<void> fetchEnquiries(
//     String regionId,
//     DateTime startDate,
//     DateTime endDate,
//   ) async {
//     isEnquiryLoading = true;
//     selectedEnquiryRegionId = regionId;
//     notifyListeners();
//
//     /// 🔹 Clear lists first (fix for doubling)
//     filteredEnquirySM.clear();
//     enquirySM.clear();
//
//     try {
//       QuerySnapshot querySnapshot = await db
//           .collection("ENQUIRIES")
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
//           .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
//           .orderBy("ADDED_DATE", descending: true)
//           .get();
//
//       List<EnquiryModel> tempEnquiryList = [];
//       DateTime now = DateTime.now();
//
//       for (var doc in querySnapshot.docs) {
//         developer.log("Document Id ${doc.id}");
//         var map = doc.data() as Map<String, dynamic>;
//
//         /// Early Optimization: Filter before parsing EnquiryModel
//         String status = map["ENQUIRY_STATUS"] ?? "";
//
// // ENQUIRY TAB
//         if (_selectedEnquiriesType == 'Enq') {
//           if (!(status == 'SAVED' || status == 'FOLLOW_UP')) {
//             continue;
//           }
//         }
//
// // SALE TAB
//         if (_selectedEnquiriesType == 'Sale') {
//           if (status != 'SALE') {
//             continue;
//           }
//         }
//
// // FOLLOW UP TAB
//         if (_selectedEnquiriesType == 'followUp') {
//
//           if (!(status == 'SAVED' || status == 'FOLLOW_UP')) {
//             continue;
//           }
//
//           DateTime followUp =
//               (map["FOLLOW_UP_DATE"] as Timestamp?)?.toDate() ?? now;
//
//           if (followUp.year != now.year ||
//               followUp.month != now.month ||
//               followUp.day != now.day) {
//             continue;
//           }
//         }
//
//         // Apply Route and Executive Filters
//         if (selectedNewEnquiryRoute.isNotEmpty &&
//             map["ROUTE_NUMBER"] != selectedNewEnquiryRoute) continue;
//         if (selectedNewEnquiryExecutiveId.isNotEmpty &&
//             map["ADDED_BY_ID"] != selectedNewEnquiryExecutiveId) continue;
//
//         /// Handle phone
//         String customerPhone = "";
//         if (map["CUSTOMER_PHONE"] is String) {
//           customerPhone = map["CUSTOMER_PHONE"] ?? "";
//         } else if (map["CUSTOMER_PHONE"] is List) {
//           customerPhone = (map["CUSTOMER_PHONE"] as List).isNotEmpty
//               ? (map["CUSTOMER_PHONE"] as List).first.toString()
//               : "";
//         }
//         tempEnquiryList.add(EnquiryModel(
//           doc.id,
//           map["CUSTOMER_CATEGORY"] ?? "",
//           map["BUILDING_NAME"] ?? "",
//           map["BUILDING_ID"] ?? "",
//           map["SORT_NUMBER"] ?? 0,
//           map["CUSTOMER_NAME"] ?? "",
//           customerPhone,
//           map["CUSTOMER_ID"] ?? "",
//           map["ROUTE_NUMBER"] ?? "",
//           map["BUILDING_NUMBER"] ?? "",
//           map["BUILDING_LOCATION"] ?? "",
//           map["DND_STATUS"] ?? "",
//           map["RECENTLY_ADDED"] ?? "",
//           map["VACATION_STATUS"] ?? "",
//           map["ENQUIRY_STATUS"] ?? "",
//           map["FOLLOWUP_STATUS"] ?? "",
//           map["ROOM_NUMBER"] ?? "",
//           map["FLOOR"] ?? "",
//           _parseToInt(map["REQUIRED_BOTTLES"]),
//           _parseToInt(map["DSR_BOTTLES"]),
//           _parseToDouble(map["CUSTOMER_PRICE"]),
//           (map["ENQUIRY_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
//           (map["FOLLOW_UP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
//           (map["FOLLOWUP_STATUS_DATE"] as Timestamp?)?.toDate() ??
//               DateTime.now(),
//           map["WHATSAPP_NUMBER"] ?? "",
//           map["DELIVERY_DAY"] != null
//               ? List<String>.from(map["DELIVERY_DAY"])
//               : [],
//           map["EMAIL_ID"] ?? "",
//           map["LOCATION"] ?? "",
//           map["STREET_NAME"] ?? "",
//           map["MAIN_ROAD"] ?? "",
//           map["ADDED_BY_NAME"] ?? "",
//           "", // Reserved field
//           _parseToDouble(map["LATITUDE"]),
//           _parseToDouble(map["LONGITUDE"]),
//           map["ADDED_ADMIN_TYPE"] ?? "",
//           map["REGION"] ?? "",
//           map["LAND_MARK"] ?? "", map["ADDED_BY_NAME"] ?? "",
//           map["REMARKS"] ?? "", map["SECTION"] ?? "",
//           map["CREDIT_LIMIT"] ?? "",
//           map["PAYMENT_MODE"] ?? "",
//           map["PAYMENT_TERM"] ?? "",
//           map["CURRENT_SUPPLIER"] ?? "",
//           map["ORDER_STATUS"] ?? "",
//         ));
//       }
//
//       // enquirySM.clear();
//       enquirySM.addAll(tempEnquiryList);
//
//       _applyLocalEnquiryFilter();
//     } catch (e) {
//       log('failed to fetch new enquiries : $e');
//     }
//
//     isEnquiryLoading = false;
//     notifyListeners();
//   }
  Future<void> fetchEnquiries(
    String regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    print("dwkjhfbvjwhfbv " + regionId);

    isEnquiryLoading = true;
    selectedEnquiryRegionId = regionId;
    notifyListeners();

    filteredEnquirySM.clear();
    enquirySM.clear();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchEnquiries',
    );
    try {
      List<QueryDocumentSnapshot<Map<String, dynamic>>> docs = [];

      // BASE QUERY
      Query<Map<String, dynamic>> baseQuery =
          db.collection("ENQUIRIES").where("REGION_ID", isEqualTo: regionId);

      if (selectedNewEnquiryRoute.isNotEmpty) {
        baseQuery = baseQuery.where(
          "ROUTE_NUMBER",
          isEqualTo: selectedNewEnquiryRoute,
        );
      }

      if (selectedNewEnquiryExecutiveId.isNotEmpty) {
        baseQuery = baseQuery.where(
          "ADDED_BY_ID",
          isEqualTo: selectedNewEnquiryExecutiveId,
        );
      }

      // =========================================================
      // ENQUIRY TAB
      // =========================================================

      if (_selectedEnquiriesType == 'Enq') {
        Query<Map<String, dynamic>> enquiryQuery = baseQuery
            .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("ENQUIRY_DATE", descending: true);

        final querySnapshot = await enquiryQuery.get();

        session.trackRead('ENQUIRIES', 'REGION=$regionId, STATUS=SAVED,FOLLOW_UP', querySnapshot.docs.length);

        docs = querySnapshot.docs;
      }

      // =========================================================
      // SALE TAB
      // =========================================================

      else if (_selectedEnquiriesType == 'Sale') {
        Query<Map<String, dynamic>> saleBaseQuery =
            baseQuery.where("ENQUIRY_STATUS", isEqualTo: 'SALE');

        final enquiryDateSnapshot = await saleBaseQuery
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("ENQUIRY_DATE", descending: true)
            .get();
        session.trackRead('ENQUIRIES', 'REGION=$regionId, STATUS=SALE, ENQUIRY_DATE', enquiryDateSnapshot.docs.length);

        QuerySnapshot<Map<String, dynamic>>? saleDateSnapshot;

        try {
          saleDateSnapshot = await saleBaseQuery
              .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("SALE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("SALE_DATE", descending: true)
              .get();
          session.trackRead('ENQUIRIES', 'REGION=$regionId, STATUS=SALE, SALE_DATE', saleDateSnapshot.docs.length);
        } catch (e) {
          print("SALE_DATE query failed: $e");
          saleDateSnapshot = null;
        }

        final allDocs = [
          ...enquiryDateSnapshot.docs,
          ...(saleDateSnapshot?.docs ?? []),
        ];

        docs = allDocs
            .fold<Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>>({},
                (map, doc) {
              map[doc.id] = doc;
              return map;
            })
            .values
            .toList();
      }

      // =========================================================
      // FOLLOW UP TAB
      // =========================================================

      else if (_selectedEnquiriesType == 'followUp') {
        Query<Map<String, dynamic>> followUpBaseQuery =
            baseQuery.where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP']);

        final followUpSnapshot = await followUpBaseQuery
            .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
            .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("FOLLOW_UP_DATE", descending: true)
            .get();
        session.trackRead('ENQUIRIES', 'REGION=$regionId, STATUS=FOLLOW_UP, FOLLOW_UP_DATE', followUpSnapshot.docs.length);
        QuerySnapshot<Map<String, dynamic>>? followupStatusSnapshot;

        try {
          followupStatusSnapshot = await followUpBaseQuery
              .where(
                "FOLLOWUP_STATUS_DATE",
                isGreaterThanOrEqualTo: startDate,
              )
              .where(
                "FOLLOWUP_STATUS_DATE",
                isLessThanOrEqualTo: endDate,
              )
              .orderBy("FOLLOWUP_STATUS_DATE", descending: true)
              .get();
        } catch (e) {
          print("FOLLOWUP_STATUS_DATE query failed: $e");
          followupStatusSnapshot = null;
        }

        final allDocs = [
          ...followUpSnapshot.docs,
          ...(followupStatusSnapshot?.docs ?? []),
        ];

        docs = allDocs
            .fold<Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>>({},
                (map, doc) {
              map[doc.id] = doc;
              return map;
            })
            .values
            .toList();
      }

      // =========================================================
      // MODEL CONVERSION
      // =========================================================

      List<EnquiryModel> tempEnquiryList = [];

      for (var doc in docs) {
        var map = doc.data();

        String customerPhone = "";

        if (map["CUSTOMER_PHONE"] is String) {
          customerPhone = map["CUSTOMER_PHONE"] ?? "";
        } else if (map["CUSTOMER_PHONE"] is List) {
          customerPhone = (map["CUSTOMER_PHONE"] as List).isNotEmpty
              ? (map["CUSTOMER_PHONE"] as List).first.toString()
              : "";
        }

        tempEnquiryList.add(
          EnquiryModel(
            doc.id,
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            _parseToInt(map["SORT_NUMBER"]),
            map["CUSTOMER_NAME"] ?? "",
            customerPhone,
            map["CUSTOMER_ID"] ?? "",
            map["ROUTE_NUMBER"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_LOCATION"] ?? "",
            map["DND_STATUS"] ?? "",
            map["RECENTLY_ADDED"] ?? "",
            map["VACATION_STATUS"] ?? "",
            map["ENQUIRY_STATUS"] ?? "",
            map["FOLLOWUP_STATUS"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["FLOOR"] ?? "",
            _parseToInt(map["REQUIRED_BOTTLES"]),
            _parseToInt(map["DSR_BOTTLES"]),
            _parseToDouble(map["CUSTOMER_PRICE"]),
            (map["ENQUIRY_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
            (map["FOLLOW_UP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
            (map["FOLLOWUP_STATUS_DATE"] as Timestamp?)?.toDate() ??
                DateTime.now(),
            map["WHATSAPP_NUMBER"] ?? "",
            map["DELIVERY_DAY"] != null
                ? List<String>.from(map["DELIVERY_DAY"])
                : [],
            map["EMAIL_ID"] ?? "",
            map["LOCATION"] ?? "",
            map["STREET_NAME"] ?? "",
            map["MAIN_ROAD"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            "",
            _parseToDouble(map["LATITUDE"]),
            _parseToDouble(map["LONGITUDE"]),
            map["ADDED_ADMIN_TYPE"] ?? "",
            map["REGION"] ?? "",
            map["LAND_MARK"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            map["REMARKS"] ?? "",
            map["CUSTOMER_COMMON_REMARK"] ?? "",
            map["SECTION"] ?? "",
            map["CREDIT_LIMIT"] ?? "",
            map["PAYMENT_MODE"] ?? "",
            map["PAYMENT_TERM"] ?? "",
            map["CURRENT_SUPPLIER"] ?? "",
            map["ORDER_STATUS"] ?? "",
            map["PET_BOTTLE_CUSTOMER"] ?? "",
            map["IS_NEW_CUSTOMER_ENQUIRY"] ?? "",
            customerCode: (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
          ),
        );
      }

      enquirySM.clear();
      enquirySM.addAll(tempEnquiryList);

      _applyLocalEnquiryFilter();
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      session.end();
    }

    isEnquiryLoading = false;
    notifyListeners();
  }

  DateTime _parseAnyDate(dynamic val) {
    if (val == null) return DateTime.now();
    if (val is Timestamp) return val.toDate();
    if (val is DateTime) return val;
    if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
    if (val is Map && val['_seconds'] != null) {
      return DateTime.fromMillisecondsSinceEpoch(
          (val['_seconds'] as num).toInt() * 1000);
    }
    if (val is String) {
      final parsed = DateTime.tryParse(val);
      if (parsed != null) return parsed;
      final ms = int.tryParse(val);
      if (ms != null) return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    return DateTime.now();
  }

  EnquiryModel _mapToEnquiryModel(Map<String, dynamic> map) {
    String docId = (map["id"] ?? map["document_id"] ?? map["ENQUIRY_ID"] ?? "").toString();

    String customerPhone = "";
    if (map["CUSTOMER_PHONE"] is String) {
      customerPhone = map["CUSTOMER_PHONE"] ?? "";
    } else if (map["CUSTOMER_PHONE"] is List) {
      customerPhone = (map["CUSTOMER_PHONE"] as List).isNotEmpty
          ? (map["CUSTOMER_PHONE"] as List).first.toString()
          : "";
    } else if (map["CUSTOMER_PHONE"] != null) {
      customerPhone = map["CUSTOMER_PHONE"].toString();
    }

    List<String> deliveryDays = [];
    if (map["DELIVERY_DAY"] != null) {
      if (map["DELIVERY_DAY"] is List) {
        deliveryDays = (map["DELIVERY_DAY"] as List)
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map["DELIVERY_DAY"] is String) {
        deliveryDays = (map["DELIVERY_DAY"] as String)
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    }

    return EnquiryModel(
      docId,
      (map["CUSTOMER_CATEGORY"] ?? map["customerType"] ?? "").toString(),
      (map["BUILDING_NAME"] ?? "").toString(),
      (map["BUILDING_ID"] ?? "").toString(),
      _parseToInt(map["SORT_NUMBER"]),
      (map["CUSTOMER_NAME"] ?? "").toString(),
      customerPhone,
      (map["CUSTOMER_ID"] ?? "").toString(),
      (map["ROUTE_NUMBER"] ?? map["ROUTE"] ?? map["route"] ?? "").toString(),
      (map["BUILDING_NUMBER"] ?? "").toString(),
      (map["BUILDING_LOCATION"] ?? "").toString(),
      (map["DND_STATUS"] ?? "").toString(),
      (map["RECENTLY_ADDED"] ?? "").toString(),
      (map["VACATION_STATUS"] ?? "").toString(),
      (map["ENQUIRY_STATUS"] ?? "").toString(),
      (map["FOLLOWUP_STATUS"] ?? map["FOLLOW_UP_STATUS"] ?? "").toString(),
      (map["ROOM_NUMBER"] ?? "").toString(),
      (map["FLOOR"] ?? "").toString(),
      _parseToInt(map["REQUIRED_BOTTLES"]),
      _parseToInt(map["DSR_BOTTLES"]),
      _parseToDouble(map["CUSTOMER_PRICE"]),
      _parseAnyDate(map["ENQUIRY_DATE"]),
      _parseAnyDate(map["FOLLOW_UP_DATE"]),
      _parseAnyDate(map["FOLLOWUP_STATUS_DATE"] ?? map["FOLLOWED_UP_DATE"]),
      (map["WHATSAPP_NUMBER"] ?? "").toString(),
      deliveryDays,
      (map["EMAIL_ID"] ?? map["EMAIL"] ?? "").toString(),
      (map["LOCATION"] ?? "").toString(),
      (map["STREET_NAME"] ?? map["STREET"] ?? "").toString(),
      (map["MAIN_ROAD"] ?? map["ROAD"] ?? "").toString(),
      (map["ADDED_BY_NAME"] ?? map["ADDED_BY"] ?? map["salesExecutive"] ?? "").toString(),
      "",
      _parseToDouble(map["LATITUDE"] ?? map["CUSTOMER_LAT"]),
      _parseToDouble(map["LONGITUDE"] ?? map["CUSTOMER_LONG"]),
      (map["ADDED_ADMIN_TYPE"] ?? map["ADDED_TYPE"] ?? map["staff"] ?? "").toString(),
      (map["REGION"] ?? map["region"] ?? "").toString(),
      (map["LAND_MARK"] ?? map["LANDMARK"] ?? "").toString(),
      (map["ADDED_BY_NAME"] ?? map["ADDED_BY"] ?? "").toString(),
      (map["REMARKS"] ?? map["REMARK"] ?? "").toString(),
      (map["CUSTOMER_COMMON_REMARK"] ?? "").toString(),
      (map["SECTION"] ?? "").toString(),
      (map["CREDIT_LIMIT"] ?? "").toString(),
      (map["PAYMENT_MODE"] ?? "").toString(),
      (map["PAYMENT_TERM"] ?? "").toString(),
      (map["CURRENT_SUPPLIER"] ?? "").toString(),
      (map["ORDER_STATUS"] ?? "").toString(),
      (map["PET_BOTTLE_CUSTOMER"] ?? "").toString(),
      (map["IS_NEW_CUSTOMER_ENQUIRY"] ?? "").toString(),
      customerCode: (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
    );
  }

  Future<void> fetchEnquiriesPaginated(
    String regionId, {
    String? regionName,
    bool isRefresh = true,
    BuildContext? context,
  }) async {
    selectedEnquiryRegionId = regionId;
    if (regionName != null && regionName.isNotEmpty) {
      selectedEnquiryRegionName = regionName;
    }
    if (isRefresh) {
      enquiryCurrentPage = 1;
      enquiryPageLastDocs.clear();
    }
    await fetchEnquiryPage(
      enquiryCurrentPage,
      regionId,
      regionName: regionName,
      context: context,
    );
  }

  Future<void> refreshBmViewCustomers([
    String? type,
    BuildContext? context,
  ]) async {
    await fetchEnquiriesPaginated(
      selectedEnquiryRegionId,
      regionName: selectedEnquiryRegionName,
      isRefresh: true,
      context: context,
    );
  }

  Future<void> calculateTotalEnquiryPages(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateTotalEnquiryPages',
    );
    try {
      DateTime startDate;
      DateTime endDate;

      if (enquirySelectedFromDate != null && enquirySelectedToDate != null) {
        startDate = DateTime(
          enquirySelectedFromDate!.year,
          enquirySelectedFromDate!.month,
          enquirySelectedFromDate!.day,
        );
        endDate = DateTime(
          enquirySelectedToDate!.year,
          enquirySelectedToDate!.month,
          enquirySelectedToDate!.day,
          23,
          59,
          59,
          999,
        );
      } else {
        DateTime startDateLocal = DateTime(homeSelectedDate.year,
            homeSelectedDate.month, homeSelectedDate.day);
        DateTime endDateLocal = startDateLocal.add(const Duration(
            hours: 23, minutes: 59, seconds: 59, milliseconds: 999));
        startDate = startDateLocal;
        endDate = endDateLocal;
      }

      Query<Map<String, dynamic>> countQuery =
          db.collection("ENQUIRIES").where("REGION_ID", isEqualTo: regionId);

      if (selectedNewEnquiryRoute.isNotEmpty &&
          selectedNewEnquiryRoute != "All") {
        countQuery = countQuery.where("ROUTE_NUMBER",
            isEqualTo: selectedNewEnquiryRoute);
      }

      if (selectedNewEnquiryExecutiveId.isNotEmpty) {
        countQuery = countQuery.where("ADDED_BY_ID",
            isEqualTo: selectedNewEnquiryExecutiveId);
      }

      if (_selectedEnquiriesType == 'Enq') {
        countQuery = countQuery
            .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate);
      } else if (_selectedEnquiriesType == 'Sale') {
        countQuery = countQuery
            .where("ENQUIRY_STATUS", isEqualTo: 'SALE')
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate);
      } else if (_selectedEnquiriesType == 'followUp') {
        countQuery = countQuery
            .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
            .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
            .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate);
      }

      final countSnapshot = await countQuery.count().get();
      int totalDocs = countSnapshot.count ?? 0;
      enquiryTotalDocs = totalDocs;
      enquiryTotalPages = (totalDocs / enquiryLimit).ceil();
      if (enquiryTotalPages == 0) {
        enquiryTotalPages = 1;
      }
      notifyListeners();
    } catch (e) {
      debugPrint("Error calculating total enquiry pages: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchEnquiryPage(int page, String regionId, {String? regionName, BuildContext? context}) async {
    isEnquiryLoading = true;
    isBackendServerNotFound = false;
    backendServerErrorMessage = null;
    notifyListeners();

    if (regionId.isNotEmpty) {
      selectedEnquiryRegionId = regionId;
    }
    if (regionName != null && regionName.isNotEmpty) {
      selectedEnquiryRegionName = regionName;
    }

    try {
      enquiryCurrentPage = page;

      final queryParams = <String, String>{
        'page': page.toString(),
        'currentPage': page.toString(),
        'limit': enquiryLimit.toString(),
        'pageSize': enquiryLimit.toString(),
      };

      if (regionId.isNotEmpty && regionId != 'all' && regionId != 'All') {
        queryParams['regionId'] = regionId;
      }

      String effRegionName = selectedEnquiryRegionName.trim();
      if (effRegionName.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        effRegionName = prefs.getString('region') ?? '';
      }
      if (effRegionName.isNotEmpty && effRegionName != 'All' && effRegionName != 'Region' && effRegionName != 'All Regions') {
        queryParams['region'] = effRegionName;
        queryParams['regionQuery'] = effRegionName;
        queryParams['regionName'] = effRegionName;
      }

      final effRoute = selectedNewEnquiryRoute.trim();
      if (effRoute.isNotEmpty && effRoute != 'All' && effRoute != 'Route') {
        queryParams['route'] = effRoute;
        queryParams['routeQuery'] = effRoute;
        queryParams['routeNumber'] = effRoute;
      }

      if (selectedNewEnquiryExecutiveId.isNotEmpty && selectedNewEnquiryExecutiveId != 'All') {
        queryParams['executiveId'] = selectedNewEnquiryExecutiveId;
        queryParams['staffId'] = selectedNewEnquiryExecutiveId;
      }

      if (_selectedEnquiriesType.isNotEmpty && _selectedEnquiriesType != 'All') {
        queryParams['enquiryType'] = _selectedEnquiriesType;
        queryParams['status'] = _selectedEnquiriesType;
      }

      if (enquirySelectedFromDate != null && enquirySelectedToDate != null) {
        queryParams['startDate'] =
            "${enquirySelectedFromDate!.year}-${enquirySelectedFromDate!.month.toString().padLeft(2, '0')}-${enquirySelectedFromDate!.day.toString().padLeft(2, '0')}";
        queryParams['endDate'] =
            "${enquirySelectedToDate!.year}-${enquirySelectedToDate!.month.toString().padLeft(2, '0')}-${enquirySelectedToDate!.day.toString().padLeft(2, '0')}";
        queryParams['fromDate'] = enquirySelectedFromDate!.toIso8601String();
        queryParams['toDate'] = enquirySelectedToDate!.toIso8601String();
      } else if (enquirySelectedFromDate != null) {
        queryParams['startDate'] =
            "${enquirySelectedFromDate!.year}-${enquirySelectedFromDate!.month.toString().padLeft(2, '0')}-${enquirySelectedFromDate!.day.toString().padLeft(2, '0')}";
        queryParams['endDate'] = queryParams['startDate']!;
      }

      final primaryUri = Uri.parse('$backendUrl/api/branch-manager/new-enquiries-bigquery')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/admin/new-enquiries-bigquery')
          .replace(queryParameters: queryParams);

      http.Response? response;
      try {
        response = await http.get(primaryUri).timeout(const Duration(seconds: 25));
        if (response.statusCode != 200) {
          debugPrint("⚠️ Primary enquiries BQ endpoint returned ${response.statusCode}, trying admin endpoint");
          response = await http.get(fallbackUri).timeout(const Duration(seconds: 25));
        }
      } catch (netErr) {
        debugPrint("⚠️ Primary enquiries BQ endpoint error: $netErr, trying fallback endpoint");
        try {
          response = await http.get(fallbackUri).timeout(const Duration(seconds: 25));
        } catch (netErrFallback) {
          debugPrint("⚠️ Admin enquiries BQ endpoint error: $netErrFallback");
        }
      }

      if (response != null && response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          final int totalCount = jsonResponse['totalCount'] ?? jsonResponse['total'] ?? listData.length;
          final int totalPgs = jsonResponse['totalPages'] ??
              ((totalCount / enquiryLimit).ceil().clamp(1, 1 << 31));

          enquiryTotalDocs = totalCount;
          enquiryTotalPages = totalPgs;
          enquiryCurrentPage = page;

          List<EnquiryModel> tempEnquiryList = [];
          for (var item in listData) {
            if (item is Map) {
              final map = Map<String, dynamic>.from(item);
              tempEnquiryList.add(_mapToEnquiryModel(map));
            }
          }

          enquirySM.clear();
          enquirySM.addAll(tempEnquiryList);
          filteredEnquirySM = List.from(enquirySM);
          isBackendServerNotFound = false;
          backendServerErrorMessage = null;
          return;
        }
      }

      isBackendServerNotFound = true;
      backendServerErrorMessage = (response != null && response.statusCode != 200)
          ? (response.statusCode == 404
              ? "Backend server not found"
              : "Backend server error (Status: ${response.statusCode})")
          : "Backend server not found";

      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Backend server not found"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
      }
      enquirySM.clear();
      filteredEnquirySM.clear();
      enquiryTotalDocs = 0;
    } catch (e, st) {
      debugPrint("Error fetching enquiry page: $e\n$st");
      isBackendServerNotFound = true;
      backendServerErrorMessage = "Backend server not found";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Backend server not found"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
      }
      enquirySM.clear();
      filteredEnquirySM.clear();
      enquiryTotalDocs = 0;
    } finally {
      isEnquiryLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchEnquiryPageFirestoreFallback(int page, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchEnquiryPageFirestoreFallback',
    );
    try {
      enquiryCurrentPage = page;

      DateTime startDate;
      DateTime endDate;

      if (enquirySelectedFromDate != null && enquirySelectedToDate != null) {
        startDate = DateTime(
          enquirySelectedFromDate!.year,
          enquirySelectedFromDate!.month,
          enquirySelectedFromDate!.day,
        );
        endDate = DateTime(
          enquirySelectedToDate!.year,
          enquirySelectedToDate!.month,
          enquirySelectedToDate!.day,
          23,
          59,
          59,
          999,
        );
      } else {
        DateTime startDateLocal = DateTime(homeSelectedDate.year,
            homeSelectedDate.month, homeSelectedDate.day);
        DateTime endDateLocal = startDateLocal.add(const Duration(
            hours: 23, minutes: 59, seconds: 59, milliseconds: 999));
        startDate = startDateLocal;
        endDate = endDateLocal;
      }

      Query<Map<String, dynamic>> query =
          db.collection("ENQUIRIES").where("REGION_ID", isEqualTo: regionId);

      if (selectedNewEnquiryRoute.isNotEmpty &&
          selectedNewEnquiryRoute != "All") {
        query = query.where("ROUTE_NUMBER", isEqualTo: selectedNewEnquiryRoute);
      }

      if (selectedNewEnquiryExecutiveId.isNotEmpty) {
        query = query.where("ADDED_BY_ID",
            isEqualTo: selectedNewEnquiryExecutiveId);
      }

      if (_selectedEnquiriesType == 'Enq') {
        query = query
            .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("ENQUIRY_DATE", descending: true);
      } else if (_selectedEnquiriesType == 'Sale') {
        query = query
            .where("ENQUIRY_STATUS", isEqualTo: 'SALE')
            .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("ENQUIRY_DATE", descending: true);
      } else if (_selectedEnquiriesType == 'followUp') {
        query = query
            .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
            .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
            .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("FOLLOW_UP_DATE", descending: true);
      }

      query = query.limit(enquiryLimit);

      if (page > 1) {
        while (enquiryPageLastDocs.length < page - 1) {
          int nextNeededPage = enquiryPageLastDocs.length + 1;

          Query<Map<String, dynamic>> tempQuery = db
              .collection("ENQUIRIES")
              .where("REGION_ID", isEqualTo: regionId);

          if (selectedNewEnquiryRoute.isNotEmpty &&
              selectedNewEnquiryRoute != "All") {
            tempQuery = tempQuery.where("ROUTE_NUMBER",
                isEqualTo: selectedNewEnquiryRoute);
          }

          if (selectedNewEnquiryExecutiveId.isNotEmpty) {
            tempQuery = tempQuery.where("ADDED_BY_ID",
                isEqualTo: selectedNewEnquiryExecutiveId);
          }

          if (_selectedEnquiriesType == 'Enq') {
            tempQuery = tempQuery
                .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
                .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
                .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
                .orderBy("ENQUIRY_DATE", descending: true);
          } else if (_selectedEnquiriesType == 'Sale') {
            tempQuery = tempQuery
                .where("ENQUIRY_STATUS", isEqualTo: 'SALE')
                .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
                .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
                .orderBy("ENQUIRY_DATE", descending: true);
          } else if (_selectedEnquiriesType == 'followUp') {
            tempQuery = tempQuery
                .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
                .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
                .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate)
                .orderBy("FOLLOW_UP_DATE", descending: true);
          }

          tempQuery = tempQuery.limit(enquiryLimit);

          if (nextNeededPage > 1) {
            tempQuery = tempQuery
                .startAfterDocument(enquiryPageLastDocs[nextNeededPage - 2]);
          }

          final tempSnapshot = await tempQuery.get();
          if (tempSnapshot.docs.isNotEmpty) {
            enquiryPageLastDocs.add(tempSnapshot.docs.last);
          } else {
            break;
          }
        }

        if (enquiryPageLastDocs.length >= page - 1) {
          query = query.startAfterDocument(enquiryPageLastDocs[page - 2]);
        } else {
          if (enquiryPageLastDocs.isNotEmpty) {
            query = query.startAfterDocument(enquiryPageLastDocs.last);
            enquiryCurrentPage = enquiryPageLastDocs.length + 1;
          }
        }
      }

      final querySnapshot = await query.get();
      session.trackRead('ENQUIRIES', 'REGION=$regionId, PAGE=$page', querySnapshot.docs.length);
      List<EnquiryModel> tempEnquiryList = [];

      for (var doc in querySnapshot.docs) {
        var map = doc.data();
        map["id"] = doc.id;
        tempEnquiryList.add(_mapToEnquiryModel(map));
      }

      enquirySM.clear();
      enquirySM.addAll(tempEnquiryList);
      filteredEnquirySM = List.from(enquirySM);

      if (querySnapshot.docs.isNotEmpty) {
        final lastDoc = querySnapshot.docs.last;
        if (enquiryPageLastDocs.length < page) {
          enquiryPageLastDocs.add(lastDoc);
        } else {
          enquiryPageLastDocs[page - 1] = lastDoc;
        }
      }
    } catch (e) {
      debugPrint("Error fetching enquiry page from Firestore: $e");
    } finally {
      session.end();
    }
  }

  void filterEnquiriesByRoutePaginated(
      RouteOrExecutiveModel? suggestion, String regionId, {String? regionName}) {
    if (suggestion == null) {
      selectedNewEnquiryRoute = '';
      selectedNewEnquiryExecutiveId = '';
    } else {
      if (suggestion.type == "route") {
        selectedNewEnquiryRoute = suggestion.displayName;
        selectedNewEnquiryExecutiveId = '';
      } else {
        selectedNewEnquiryExecutiveId = suggestion.id;
        selectedNewEnquiryRoute = '';
      }
    }
    notifyListeners();
    fetchEnquiriesPaginated(regionId, regionName: regionName, isRefresh: true);
  }

  void setEnquiryFilterDateRange(
      DateTime? start, DateTime? end, String regionId, {String? regionName}) {
    enquirySelectedFromDate = start;
    enquirySelectedToDate = end;
    notifyListeners();
    fetchEnquiriesPaginated(regionId, regionName: regionName, isRefresh: true);
  }

  void clearEnquiryFilters(String regionId, {String? regionName}) {
    enquirySelectedFromDate = null;
    enquirySelectedToDate = null;
    selectedNewEnquiryRoute = '';
    selectedNewEnquiryExecutiveId = '';
    selectedNewEnquiryFilterName = '';
    notifyListeners();
    fetchEnquiriesPaginated(regionId, regionName: regionName, isRefresh: true);
  }

  bool isExportingEnquiriesExcel = false;
  double _enquiriesExcelProgress = 0.0;
  double get enquiriesExcelProgress => _enquiriesExcelProgress;

  Future<void> exportEnquiriesToExcel(
    String regionId, {
    BuildContext? context,
    String? regionName,
    String? routeText,
  }) async {
    if (isExportingEnquiriesExcel) return;

    try {
      isExportingEnquiriesExcel = true;
      _enquiriesExcelProgress = 0.0;
      notifyListeners();

      String effRegionId = regionId.trim();
      String effRegionName = (regionName ?? '').trim();

      if ((effRegionId.isEmpty || effRegionId == 'all') &&
          (effRegionName.isEmpty || effRegionName == 'All' || effRegionName == 'Region')) {
        final prefs = await SharedPreferences.getInstance();
        final storedId = prefs.getString('regionId');
        final storedName = prefs.getString('region');
        if (storedId != null && storedId.isNotEmpty && storedId != 'all') {
          effRegionId = storedId.trim();
        }
        if (storedName != null && storedName.isNotEmpty && storedName != 'All' && storedName != 'Region') {
          effRegionName = storedName.trim();
        }
      }

      final Map<String, String> queryParams = {};
      if (effRegionId.isNotEmpty && effRegionId.toLowerCase() != 'all') {
        queryParams['regionId'] = effRegionId;
      }
      if (effRegionName.isNotEmpty && effRegionName != 'All' && effRegionName != 'Region' && effRegionName != 'All Regions') {
        queryParams['region'] = effRegionName;
        queryParams['regionName'] = effRegionName;
      }

      final effRoute = (routeText ?? selectedNewEnquiryRoute).trim();
      if (effRoute.isNotEmpty && effRoute != 'All' && effRoute != 'Route') {
        queryParams['route'] = effRoute;
        queryParams['routeNumber'] = effRoute;
      }

      if (selectedNewEnquiryExecutiveId.isNotEmpty && selectedNewEnquiryExecutiveId != 'All') {
        queryParams['executiveId'] = selectedNewEnquiryExecutiveId.trim();
        queryParams['staffId'] = selectedNewEnquiryExecutiveId.trim();
      }

      if (_selectedEnquiriesType.isNotEmpty) {
        queryParams['enquiryType'] = _selectedEnquiriesType;
        queryParams['type'] = _selectedEnquiriesType;
      }

      DateTime? startDate;
      DateTime? endDate;
      if (enquirySelectedFromDate != null && enquirySelectedToDate != null) {
        startDate = DateTime(
          enquirySelectedFromDate!.year,
          enquirySelectedFromDate!.month,
          enquirySelectedFromDate!.day,
        );
        endDate = DateTime(
          enquirySelectedToDate!.year,
          enquirySelectedToDate!.month,
          enquirySelectedToDate!.day,
          23,
          59,
          59,
          999,
        );
      } else if (enquirySelectedFromDate != null) {
        startDate = DateTime(
          enquirySelectedFromDate!.year,
          enquirySelectedFromDate!.month,
          enquirySelectedFromDate!.day,
        );
        endDate = DateTime(
          enquirySelectedFromDate!.year,
          enquirySelectedFromDate!.month,
          enquirySelectedFromDate!.day,
          23,
          59,
          59,
          999,
        );
      }

      if (startDate != null) {
        queryParams['fromDate'] = startDate.toIso8601String();
        queryParams['startDate'] =
            "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      }
      if (endDate != null) {
        queryParams['toDate'] = endDate.toIso8601String();
        queryParams['endDate'] =
            "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
      }

      final primaryUri = Uri.parse('$backendUrl/api/branch-manager/new-enquiries-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/branch-manager/enquiries/excel-direct')
          .replace(queryParameters: queryParams);

      final client = http.Client();
      http.Request request = http.Request('GET', primaryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint("⚠️ Primary enquiries excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'BM New Enquiries report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Backend server is not reachable. Please check"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _enquiriesExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _enquiriesExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (bytes.isEmpty) {
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("No enquiries found for selected filters."),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      final dateStr = DateFormat('dd-MM-yyyy').format(DateTime.now());
      String fileName = "new_enquiries_report_$dateStr.xlsx";

      final contentDisposition = streamedResponse.headers['content-disposition'];
      if (contentDisposition != null) {
        final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
        if (match != null && match.group(1) != null) {
          fileName = match.group(1)!;
        }
      }

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel report downloaded successfully"),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        final XFile xFile = XFile.fromData(
          bytes,
          name: fileName,
          mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        await Share.shareXFiles([xFile]);
      }
    } catch (e) {
      debugPrint('exportEnquiriesToExcel error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isExportingEnquiriesExcel = false;
      notifyListeners();
    }
  }

  // Add this helper method to your class
  double _parseToDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  List<SalesManPhoneOrderModel> saleExecutiveDriverPhoneOrdersList = [];
  List<SalesManPhoneOrderModel> filterSaleExecutiveDriverPhoneOrdersList = [];
  fetchPhoneOrdersForSaleExecutiveforDriver(
      String routeNumber, String orderStatus) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrdersForSaleExecutiveforDriver',
    );
    try {
    saleExecutiveDriverPhoneOrdersList.clear();
    filterSaleExecutiveDriverPhoneOrdersList.clear();
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final QuerySnapshot<Map<String, dynamic>> querySnapshot;
    switch (orderStatus) {
      case "PENDING":
        querySnapshot = await db
            .collection("PHONE_ORDERS")
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy("ADDED_DATE", descending: true)
            .get();
        session.trackRead('PHONE_ORDERS', 'ROUTE=$routeNumber, STATUS=PENDING, ADDED_DATE', querySnapshot.docs.length);
        break;
      case "COMPLETED":
        querySnapshot = await db
            .collection("PHONE_ORDERS")
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
            .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
            .orderBy("COMPLETED_BY_DATE", descending: true)
            .get();
        session.trackRead('PHONE_ORDERS', 'ROUTE=$routeNumber, STATUS=COMPLETED, COMPLETED_BY_DATE', querySnapshot.docs.length);
        break;
      default:
        querySnapshot = await db
            .collection("PHONE_ORDERS")
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
            .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy("CANCELLED_DATE", descending: true)
            .get();
        session.trackRead('PHONE_ORDERS', 'ROUTE=$routeNumber, STATUS=CANCELLED, CANCELLED_DATE', querySnapshot.docs.length);
        break;
    }

    if (querySnapshot.docs.isNotEmpty) {
      saleExecutiveDriverPhoneOrdersList.clear();
      filterSaleExecutiveDriverPhoneOrdersList.clear();
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data();
        saleExecutiveDriverPhoneOrdersList
            .add(SalesManPhoneOrderModel.fromMap(map, orderStatus));
      }
      filterSaleExecutiveDriverPhoneOrdersList =
          saleExecutiveDriverPhoneOrdersList;
      notifyListeners();
    }
    } finally {
      session.end();
    }
  }

  List<EnquiryModel> driverEnquiryList = [];
  List<EnquiryModel> filterdriverEnquiryList = [];
  Future<void> getDriverCounts(String staffId,
      {bool filterByFollowUpDate = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverCounts',
    );
    try {
    String selectedDate = this.selectedDate;
    // Get SALE count
    QuerySnapshot salesSnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .get();
    session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, STATUS=SALE', salesSnapshot.docs.length);

    salesCount = salesSnapshot.docs.length;

    QuerySnapshot followUpSnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP']).get();
    session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, STATUS=SAVED/FOLLOW_UP', followUpSnapshot.docs.length);

    followUpCount = followUpSnapshot.docs.length;

    QuerySnapshot enruiriesSnapShot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SAVED")
        .get();
    session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, STATUS=SAVED', enruiriesSnapShot.docs.length);

    enquiriesCount = enruiriesSnapShot.docs.length;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  bool isStatusLoading = false;
  List<EnquiryModel> _filterdriverEnquiryList = [];
  List<EnquiryModel> _originalEnquiryList = []; // Store original list
  DateTime? _selectedDates;
  bool _isStatusLoading = false;

  List<EnquiryModel> get filterdriverEnquiryLists => _filterdriverEnquiryList;
  DateTime? get selectedDatess => _selectedDates;
  bool get isStatusLoadings => _isStatusLoading;

  bool needsDataRefresh = true; // Add this flag
  // ... other fields

  void setNeedsDataRefresh(bool value) {
    needsDataRefresh = value;
    notifyListeners();
  }

  Future<void> getDriverEnquiry(
    String staffId,
    String status,
    String regionId, {
    bool filterByDate = false,
    DateTime? filterDate,
  }) async {
    print("Staff ID: $staffId, Status: $status, printRegion: $regionId");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverEnquiry',
    );
    try {
      isStatusLoading = true;
      notifyListeners();

      if (!isDateFilterActive && !filterByDate) {
        await getDriverCounts(staffId);
      }
      if (filterByDate) {
        isDateFilterActive = true;
      }

      driverEnquiryList.clear();
      filterdriverEnquiryList.clear();

      // Build the Firestore query
      Query query = FirebaseFirestore.instance
          .collection("ENQUIRIES")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("REGION_ID", isEqualTo: regionId);

      // Adjust query based on status
      if (status == "FOLLOW_UP") {
        query = query.where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP']);
      } else {
        query = query.where("ENQUIRY_STATUS", isEqualTo: status);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, REGION_ID=$regionId', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        driverEnquiryList.clear();
        filterdriverEnquiryList.clear();

        DateTime selectedDateTime =
            filterDate ?? _selectedDates ?? DateTime.now();
        DateTime selectedDateStart = DateTime(selectedDateTime.year,
            selectedDateTime.month, selectedDateTime.day, 0, 0, 0);
        DateTime selectedDateEnd = DateTime(selectedDateTime.year,
            selectedDateTime.month, selectedDateTime.day, 23, 59, 59);

        print(
            "Filtering for date range: $selectedDateStart to $selectedDateEnd");

        DateTime now = DateTime.now();
        DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
        DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
        DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
        DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));

        int filteredCount = 0;

        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime enquiryDate = DateTime.now();
          DateTime followUpDate = DateTime.now();
          DateTime followedUpDate = DateTime.now();
          if (map['ENQUIRY_DATE'] != null) {
            Timestamp timestamp = map['ENQUIRY_DATE'];
            enquiryDate = timestamp.toDate();
          }

          if (map['FOLLOW_UP_DATE'] != null) {
            Timestamp timestamp = map['FOLLOW_UP_DATE'];
            followUpDate = timestamp.toDate();
          }
          if (map['FOLLOWUP_STATUS_DATE'] != null) {
            Timestamp timestamp = map['FOLLOWUP_STATUS_DATE'];
            followedUpDate = timestamp.toDate();
          }
          bool includeRecord = true;
          if (isDateFilterActive) {
            if (status == "FOLLOW_UP") {
              // For FOLLOW_UP, check FOLLOW_UP_DATE regardless of ENQUIRY_STATUS
              includeRecord = followUpDate.isAfter(selectedDateStart) &&
                  followUpDate.isBefore(selectedDateEnd);
            } else {
              includeRecord = enquiryDate.isAfter(selectedDateStart) &&
                  enquiryDate.isBefore(selectedDateEnd);
            }
          } else {
            // Default filter for today/tomorrow based on ENQUIRY_DATE
            bool isToday = enquiryDate.isAfter(todayStart) &&
                enquiryDate.isBefore(todayEnd);
            bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
                enquiryDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          }

          if (includeRecord) {
            filteredCount++;
            driverEnquiryList.add(EnquiryModel(
              element.id,
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BUILDING_ID"] ?? "",
              map["SORT_NUMBER"] ?? 0,
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["CUSTOMER_ID"] ?? "",
              map["ROUTE_NUMBER"] ?? "",
              map["BUILDING_NUMBER"] ?? "",
              map["BUILDING_LOCATION"] ?? "",
              map["DND_STATUS"] ?? "",
              map["RECENTLY_ADDED"] ?? "",
              map["VACATION_STATUS"] ?? "",
              map["ENQUIRY_STATUS"] ?? '',
              map["FOLLOWUP_STATUS"] ?? '',
              map["ROOM_NUMBER"] ?? '',
              map["FLOOR"] ?? '',
              _parseToInt(map["REQUIRED_BOTTLES"]),
              _parseToInt(map["DSR_BOTTLES"]),
              (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
              enquiryDate,
              followUpDate, followedUpDate,
              map["WHATSAPP_NUMBER"] ?? "",
              map["DELIVERY_DAY"] ?? "",
              map["EMAIL_ID"] ?? "",
              map["LOCATION"] ?? "",
              map["STREET_NAME"] ?? "",
              map["MAIN_ROAD"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              "",
              // map["LATITUDE"] ?? "",
              double.tryParse(map["LATITUDE"]?.toString() ?? "0") ?? 0.0,
              double.tryParse(map["LONGITUDE"]?.toString() ?? "0") ?? 0.0,
              // map["LONGITUDE"] ?? "",
              map["ADDED_ADMIN_TYPE"] ?? "", map["REGION"] ?? "",
              map["LAND_MARK"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              map["REMARKS"] ?? "",
              map["CUSTOMER_COMMON_REMARK"] ?? "",
              map["SECTION"] ?? "",
              map["CREDIT_LIMIT"] ?? "",
              map["PAYMENT_MODE"] ?? "",
              map["PAYMENT_TERM"] ?? "",
              map["CURRENT_SUPPLIER"] ?? "",
              map["ORDER_STATUS"] ?? "",
              map["PET_BOTTLE_CUSTOMER"] ?? "",
              map["IS_NEW_CUSTOMER_ENQUIRY"] ?? "",
              customerCode: (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
            ));
          }
        }

        // Update count
        if (status == "SAVED") {
          enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
        } else if (status == "SALE") {
          salesCount = isDateFilterActive ? filteredCount : salesCount;
        } else if (status == "FOLLOW_UP") {
          followUpCount = isDateFilterActive ? filteredCount : followUpCount;
        }

        // Apply search filter if searchQuery exists
        filterdriverEnquiryList = List.from(driverEnquiryList);
        if (searchQuery.isNotEmpty) {
          filterdriverEnquiryList = driverEnquiryList
              .where((enquiry) =>
                  enquiry.customerName
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase()) ||
                  enquiry.buildingName
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase()))
              .toList();
        }
      } else {
        print("No records found for query");
        if (status == "SAVED") {
          enquiriesCount = 0;
        } else if (status == "SALE") {
          salesCount = 0;
        } else if (status == "FOLLOW_UP") {
          followUpCount = 0;
        }
      }
    } catch (e, stackTrace) {
      print("Error fetching driver enquiries: $e\n$stackTrace");
    } finally {
      session.end();
      isStatusLoading = false;
      notifyListeners();
    }
  }

  void searchDriverEnquiry(String query) {
    searchQuery = query; // Store the query
    if (query.isEmpty) {
      filterdriverEnquiryList =
          List.from(driverEnquiryList); // Reset to full list
    } else {
      filterdriverEnquiryList = driverEnquiryList
          .where((enquiry) =>
              enquiry.customerName
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              enquiry.buildingName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void filterEnquiriesByDate(DateTime date) {
    _selectedDates = date;
    isDateFilterActive = true;
    setNeedsDataRefresh(true); // Trigge
    // Resetting filtered list each time to avoid cumulative filters
    _filterdriverEnquiryList.clear();

    DateTime selectedDateStart =
        DateTime(date.year, date.month, date.day, 0, 0, 0);
    DateTime selectedDateEnd =
        DateTime(date.year, date.month, date.day, 23, 59, 59);

    print("Filtering for date range: $selectedDateStart to $selectedDateEnd");

    // Always filter from the full unfiltered list
    _filterdriverEnquiryList = driverEnquiryList.where((item) {
      DateTime? filterDate = item.enquiryStatus == "FOLLOW_UP"
          ? item.followUpDate
          : item.enquiryDate;

      print("Status: ${item.enquiryStatus}");
      print(
          "Enquiry Date: ${item.enquiryDate} (${item.enquiryDate.runtimeType})");
      print(
          "Follow Up Date: ${item.followUpDate} (${item.followUpDate.runtimeType})");

      bool isIncluded = filterDate != null &&
          filterDate.isAfter(selectedDateStart) &&
          filterDate.isBefore(selectedDateEnd);

      print("Filter Date: $filterDate, Included: $isIncluded");

      return isIncluded;
    }).toList();
    filterdriverEnquiryList = _filterdriverEnquiryList;

    enquiriesCount = filterdriverEnquiryList
        .where((item) => item.enquiryStatus == "SAVED")
        .length;
    salesCount = filterdriverEnquiryList
        .where((item) => item.enquiryStatus == "SALE")
        .length;
    followUpCount = filterdriverEnquiryList
        .where((item) => item.enquiryStatus == "FOLLOW_UP")
        .length;

    print("Filtered list length: ${_filterdriverEnquiryList.length}");
    print(
        "Enquiries Count: $enquiriesCount, Sales Count: $salesCount, Follow Up Count: $followUpCount");

    notifyListeners();
  }

// Helper function to parse date (if needed, adjust based on your date format)
  DateTime? parseDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    try {
      return DateFormat('dd-MM-yyyy').parse(dateStr);
    } catch (e) {
      print("Error parsing date: $e");
      return null;
    }
  }

  // Reset filter to show all enquiries
  void resetFilter() {
    _selectedDates = null;
    _filterdriverEnquiryList = _originalEnquiryList;
    notifyListeners();
  }

  // Initialize or update enquiry list
  void setEnquiryList(List<EnquiryModel> enquiries) {
    _originalEnquiryList = enquiries;
    _filterdriverEnquiryList = enquiries;
    notifyListeners();
  }

  // Future<void> getDriverEnquiry(
  //     String staffId, String status, String region,
  //     {bool filterByDate = false}) async {
  //   print(staffId+region);
  //   try {
  //     isStatusLoading = true; // Set loading to true
  //     notifyListeners(); // Notify UI to show loader
  //
  //     if (!isDateFilterActive && !filterByDate) {
  //       await getDriverCounts(staffId);
  //     }
  //
  //     driverEnquiryList.clear();
  //
  //     // Create query base
  //     Query query = FirebaseFirestore.instance
  //         .collection("ENQUIRIES")
  //         .where("ADDED_BY_ID", isEqualTo: staffId)
  //         .where("ENQUIRY_STATUS", isEqualTo: status)
  //         .where("REGION", isEqualTo: region);
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       driverEnquiryList.clear();
  //
  //       // Date filtering logic
  //       DateTime selectedDateTime = DateFormat('dd-MM-yyyy').parse(selectedDate);
  //       DateTime selectedDateStart = DateTime(
  //           selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
  //           0, 0, 0);
  //       DateTime selectedDateEnd = DateTime(
  //           selectedDateTime.year, selectedDateTime.month, selectedDateTime.day,
  //           23, 59, 59);
  //
  //       // Today and tomorrow ranges for default filtering
  //       DateTime now = DateTime.now();
  //       DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
  //       DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
  //       DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
  //       DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));
  //
  //       int filteredCount = 0; // To count items after filtering
  //
  //       for (var element in querySnapshot.docs) {
  //         Map<String, dynamic> map = element.data() as Map<String, dynamic>;
  //
  //         DateTime enquiryDate = DateTime.now();
  //         DateTime followUpDate = DateTime.now();
  //
  //         if (map['ENQUIRY_DATE'] != null) {
  //           Timestamp timestamp = map['ENQUIRY_DATE'];
  //           enquiryDate = timestamp.toDate();
  //         }
  //
  //         if (map['FOLLOW_UP_DATE'] != null) {
  //           Timestamp timestamp = map['FOLLOW_UP_DATE'];
  //           followUpDate = timestamp.toDate();
  //         }
  //
  //         bool includeRecord = true;
  //
  //         if (isDateFilterActive) {
  //           // When a date is selected from the calendar
  //           if (status == "FOLLOW_UP") {
  //             // For follow-ups, filter by follow-up date
  //             includeRecord = followUpDate.isAfter(selectedDateStart) &&
  //                 followUpDate.isBefore(selectedDateEnd);
  //           } else {
  //             // For enquiries and sales, filter by enquiry date
  //             includeRecord = enquiryDate.isAfter(selectedDateStart) &&
  //                 enquiryDate.isBefore(selectedDateEnd);
  //           }
  //         } else if (isDateFilterActive) {
  //           // Default filtering for today/tomorrow
  //           if (status == "FOLLOW_UP") {
  //             // For follow-ups, filter by follow-up date
  //             bool isToday = followUpDate.isAfter(todayStart) &&
  //                 followUpDate.isBefore(todayEnd);
  //             bool isTomorrow = followUpDate.isAfter(tomorrowStart) &&
  //                 followUpDate.isBefore(tomorrowEnd);
  //             includeRecord = isToday || isTomorrow;
  //           } else {
  //             // For enquiries and sales, filter by enquiry date (today/tomorrow)
  //             bool isToday = enquiryDate.isAfter(todayStart) &&
  //                 enquiryDate.isBefore(todayEnd);
  //             bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
  //                 enquiryDate.isBefore(tomorrowEnd);
  //             includeRecord = isToday || isTomorrow;
  //           }
  //         }
  //
  //         if (includeRecord) {
  //           filteredCount++;
  //           driverEnquiryList.add(EnquiryModel(
  //             element.id,
  //             map["CUSTOMER_CATEGORY"] ?? "",
  //             map["BUILDING_NAME"] ?? "",
  //             map["BUILDING_ID"] ?? "",
  //             map["CUSTOMER_NAME"] ?? "",
  //             map["CUSTOMER_PHONE"] ?? "",
  //             map["CUSTOMER_ID"] ?? "",
  //             map["ROUTE_NUMBER"] ?? "",
  //             map["BUILDING_NUMBER"] ?? "",
  //             map["DND_STATUS"] ?? "",
  //             map["RECENTLY_ADDED"] ?? "",
  //             map["VACATION_STATUS"] ?? "",
  //             map["ENQUIRY_STATUS"] ?? '',
  //             map["FOLLOWUP_STATUS"] ?? '',
  //             map["ROOM_NUMBER"] ?? '',
  //             map["FLOOR"] ?? '',
  //             map["REQUIRED_BOTTLES"] ?? 0,
  //             map["DSR_BOTTLES"] ?? 0,
  //             map["CUSTOMER_PRICE"] ?? 0,
  //             enquiryDate,
  //             followUpDate,
  //             map["WHATSAPP_NUMBER"] ?? "",
  //             map["DELIVERY_DAY"] ?? "",
  //             map["EMAIL_ID"] ?? "",
  //             map["LOCATION"] ?? "",
  //             map["STREET_NAME"] ?? "",
  //             map["MAIN_ROAD"] ?? "",
  //             map["ADDED_BY_NAME"] ?? "",
  //             "",
  //             map["LATITUDE"] ?? "",
  //             map["LONGITUDE"] ?? "",
  //           ));
  //         }
  //       }
  //
  //       // Update the count for the current tab
  //       if (status == "SAVED") {
  //         enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
  //       } else if (status == "SALE") {
  //         salesCount = isDateFilterActive ? filteredCount : salesCount;
  //         print("Sales Count ${salesCount}");
  //       } else if (status == "FOLLOW_UP") {
  //         followUpCount = isDateFilterActive ? filteredCount : followUpCount;
  //         print("Follow Count ${followUpCount}");
  //       }
  //       filterdriverEnquiryList = driverEnquiryList;
  //     } else {
  //       // If no records found, set the count to 0
  //       if (status == "SAVED") {
  //         enquiriesCount = 0;
  //       } else if (status == "SALE") {
  //         salesCount = 0;
  //       } else if (status == "FOLLOW_UP") {
  //         followUpCount = 0;
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching driver enquiries: $e");
  //   } finally {
  //     isStatusLoading = false; // Set loading to false
  //     notifyListeners(); // Notify UI to hide loader
  //   }
  // }

  // fetch customer inside salesmen , executive,...........

  List<CustomerModel> customerListForExecutive = [];
  List<CustomerModel> customerListForSalesMen = [];

  Future<void> getCustomerEnquiry(
    String staffId,
    String status,
    String region, {
    bool filterByDate = false,
    DateTime? filterDate,
  }) async {
    bool dataExists = customerListForSalesMen.isNotEmpty;

    if (!dataExists) {
      return fetchCustomerEnquiries(staffId, status, region,
          filterByDate: filterByDate, filterDate: filterDate);
    }
    return Future.value();
  }

  Future<void> fetchCustomerEnquiries(
    String staffId,
    String status,
    String region, {
    bool filterByDate = false,
    DateTime? filterDate,
  }) async {
    print("Staff ID: $staffId, Region: $region");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerEnquiries',
    );
    try {
      isStatusLoading = true;
      notifyListeners();

      if (!isDateFilterActive && !filterByDate) {
        await getDriverCounts(staffId);
      }
      if (filterByDate) {
        isDateFilterActive = true;
      }

      customerListForSalesMen.clear();

      Query query = FirebaseFirestore.instance
          .collection("ENQUIRIES")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ENQUIRY_STATUS", isEqualTo: status)
          .where("REGION", isEqualTo: region);

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, REGION=$region, STATUS=$status', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        DateTime selectedDateTime =
            filterDate ?? _selectedDates ?? DateTime.now();
        DateTime selectedDateStart = DateTime(selectedDateTime.year,
            selectedDateTime.month, selectedDateTime.day, 0, 0, 0);
        DateTime selectedDateEnd = DateTime(selectedDateTime.year,
            selectedDateTime.month, selectedDateTime.day, 23, 59, 59);

        DateTime now = DateTime.now();
        DateTime todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
        DateTime todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
        DateTime tomorrowStart = todayStart.add(const Duration(days: 1));
        DateTime tomorrowEnd = todayEnd.add(const Duration(days: 1));

        int filteredCount = 0;

        for (var element in querySnapshot.docs) {
          Map<String, dynamic> data = element.data() as Map<String, dynamic>;
          data['ENQUIRY_ID'] = element.id; // Ensure enquiryId is set
          CustomerModel customer = CustomerModel.fromJson(data);

          DateTime enquiryDate = customer.enquiryDate.toDate();
          DateTime followUpDate = customer.followUpDate.toDate();

          bool includeRecord = true;
          if (isDateFilterActive) {
            if (status == "FOLLOW_UP") {
              includeRecord = followUpDate.isAfter(selectedDateStart) &&
                  followUpDate.isBefore(selectedDateEnd);
            } else {
              includeRecord = enquiryDate.isAfter(selectedDateStart) &&
                  enquiryDate.isBefore(selectedDateEnd);
            }
          } else {
            bool isToday = enquiryDate.isAfter(todayStart) &&
                enquiryDate.isBefore(todayEnd);
            bool isTomorrow = enquiryDate.isAfter(tomorrowStart) &&
                enquiryDate.isBefore(tomorrowEnd);
            includeRecord = isToday || isTomorrow;
          }

          if (includeRecord) {
            filteredCount++;
            customerListForSalesMen.add(customer);
          }
        }

        if (status == "SAVED") {
          enquiriesCount = isDateFilterActive ? filteredCount : enquiriesCount;
        } else if (status == "SALE") {
          salesCount = isDateFilterActive ? filteredCount : salesCount;
        } else if (status == "FOLLOW_UP") {
          followUpCount = isDateFilterActive ? filteredCount : followUpCount;
        }

        filteredCustomerListForSalesMen = customerListForSalesMen;
      } else {
        print("No records found for query");
        if (status == "SAVED") {
          enquiriesCount = 0;
        } else if (status == "SALE") {
          salesCount = 0;
        } else if (status == "FOLLOW_UP") {
          followUpCount = 0;
        }
      }
    } catch (e) {
      print("Error fetching customer enquiries: $e");
    } finally {
      session.end();
      isStatusLoading = false;
      notifyListeners();
    }
  }

  final Map<String, List<CustomerModel>> _cachedCustomersForExecutive = {};
  final Map<String, List<CustomerModel>> _cachedCustomersForSalesMen = {};
  bool _isExecutive = false;
  String _currentStatus = '';
  // Future<void> getCustomers(String staffId, bool isExecutive, String regionId, String status)
  // async {
  //   print("getCustomers called with staffId: $staffId, isExecutive: $isExecutive, regionId: $regionId, status: $status");
  //   _isExecutive = isExecutive;
  //   _currentStatus = status;
  //
  //   final cacheKey = "$staffId|$status";
  //   final cachedList = isExecutive
  //       ? _cachedCustomersForExecutive[cacheKey]
  //       : _cachedCustomersForSalesMen[cacheKey];
  //
  //   if (cachedList != null && cachedList.isNotEmpty) {
  //     if (isExecutive) {
  //       filteredCustomerListForExecutive = cachedList;
  //     } else {
  //       filteredCustomerListForSalesMen = cachedList;
  //     }
  //     notifyListeners();
  //     return;
  //   }
  //  print("Cache miss, fetching from Firestore");
  //   await fetchCustomersByStaffId(staffId, isExecutive, regionId, status);
  // }

  Future<void> getCustomers(
      String staffId, bool isExecutive, String regionId, String status) async {
    print("getCustomers called with staffId: $staffId, "
        "isExecutive: $isExecutive, regionId: $regionId, status: $status");

    _isExecutive = isExecutive;
    _currentStatus = status;
    _currentStaffId = staffId;

    await fetchCustomersByStaffId(staffId, isExecutive, regionId, status);
  }

  Future<void> fetchCustomersByStaffId(
      String staffId, bool isExecutive, String regionId, String status) async {
    print("Fetching customers for status: $status");
    print("Fetching customers for staffId: $staffId");
    print("regionid..............." + regionId);
    _isLoading = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByStaffId',
    );
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      final customersRef = FirebaseFirestore.instance.collection("ENQUIRIES");
      QuerySnapshot querySnapshot;
      print(status);
      print("ddddddddddddddddddddddddwwwwwwwwwgggggggggggggggggggg");
      if (status == "FOLLOW_UP") {
        querySnapshot = await customersRef
            .where("REGION_ID", isEqualTo: regionId)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ENQUIRY_STATUS", whereIn: ["FOLLOW_UP", "SAVED"])
            .where('FOLLOW_UP_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('FOLLOW_UP_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, REGION_ID=$regionId, STATUS=FOLLOW_UP', querySnapshot.docs.length);
      } else {
        querySnapshot = await customersRef
            .where("REGION_ID", isEqualTo: regionId)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ENQUIRY_STATUS", isEqualTo: status)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead('ENQUIRIES', 'ADDED_BY_ID=$staffId, REGION_ID=$regionId, STATUS=$status', querySnapshot.docs.length);
      }

      print("lllllllllllllllllllllllllll");
      final newCustomers = <CustomerModel>[];
      for (var doc in querySnapshot.docs) {
        print("Processing document ID: ${doc.id}");
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        CustomerModel customer = CustomerModel.fromJson(data);
        newCustomers.add(customer);
      }

      final cacheKey = "$staffId|$status";
      if (isExecutive) {
        filteredCustomerListForExecutive = newCustomers;
        _cachedCustomersForExecutive[cacheKey] = newCustomers;
      } else {
        filteredCustomerListForSalesMen = newCustomers;
        _cachedCustomersForSalesMen[cacheKey] = newCustomers;
      }

      print(
          "Loaded ${newCustomers.length} customers for staffId: $staffId, status: $status");
    } catch (error) {
      print("Error fetching customers: $error");
    } finally {
      session.end();
    }

    _isLoading = false;
    notifyListeners();
  }

  // search customer ......
  String searchQueryyy = '';
  bool isSearching = false;
  List<CustomerModel> filteredCustomerListForExecutive = [];
  List<CustomerModel> filteredCustomerListForSalesMen = [];
  // void searchCustomers(String query) {
  //   isSearching = query.isNotEmpty;
  //
  //   if (query.isEmpty) {
  //     // Restore the original or cached list
  //     if (_isExecutive) {
  //       filteredCustomerListForExecutive = _cachedCustomersForExecutive[_currentStatus] ?? [];
  //     } else {
  //       filteredCustomerListForSalesMen = _cachedCustomersForSalesMen[_currentStatus] ?? [];
  //     }
  //   } else {
  //     // Filter based on the query
  //     final sourceList = _isExecutive
  //         ? (_cachedCustomersForExecutive[_currentStatus] ?? [])
  //         : (_cachedCustomersForSalesMen[_currentStatus] ?? []);
  //
  //     if (_isExecutive) {
  //       filteredCustomerListForExecutive = sourceList
  //           .where((customer) =>
  //       customer.customerName.toLowerCase().contains(query.toLowerCase()) ||
  //           customer.customerPhone.contains(query))
  //           .toList();
  //     } else {
  //       filteredCustomerListForSalesMen = sourceList
  //           .where((customer) =>
  //       customer.customerName.toLowerCase().contains(query.toLowerCase()) ||
  //           customer.customerPhone.contains(query))
  //           .toList();
  //     }
  //   }
  //
  //   notifyListeners();
  // }
  String _currentStaffId = '';
  String getCurrentStaffId() => _currentStaffId;
  String get currentStatus => _currentStatus;

  bool get isExecutive => _isExecutive;
  void searchCustomers(String query, {String? currentStatus}) {
    isSearching = query.isNotEmpty;
    searchQueryyy = query;
    final statusToUse = currentStatus ?? _currentStatus;
    final cacheKey = "${getCurrentStaffId()}|$statusToUse";

    if (query.isEmpty) {
      if (_isExecutive) {
        final originalList = _cachedCustomersForExecutive[cacheKey] ?? [];
        filteredCustomerListForExecutive = List.from(originalList);
      } else {
        final originalList = _cachedCustomersForSalesMen[cacheKey] ?? [];
        filteredCustomerListForSalesMen = List.from(originalList);
      }
    } else {
      final sourceList = _isExecutive
          ? (_cachedCustomersForExecutive[cacheKey] ?? [])
          : (_cachedCustomersForSalesMen[cacheKey] ?? []);

      final filteredList = sourceList
          .where((customer) =>
              customer.customerName
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              customer.customerPhone.contains(query))
          .toList();

      if (_isExecutive) {
        filteredCustomerListForExecutive = filteredList;
      } else {
        filteredCustomerListForSalesMen = filteredList;
      }
    }

    notifyListeners();
  }

  void onTabChanged(
      String newStatus, String staffId, bool isExecutive, String regionId) {
    searchQueryyy = '';
    isSearching = false;
    getCustomers(staffId, isExecutive, regionId, newStatus);
  }

  /// Stock transfer report ....... function ......

  Future<List<StockTransferClass>> fetchStockTransferData(
      String staffId, String regionId) async {
    List<StockTransferClass> stockTransfers = [];
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStockTransferData',
    );
    try {
      print('Debug: staffId = $staffId, regionId = $regionId');
      print('Debug: Selected filter = $selectedFilter');
      print('Debug: Date range = $_fromDateForReport to $_toDateForReport');

      DateTime startDate = DateTime(_fromDateForReport.year,
          _fromDateForReport.month, _fromDateForReport.day, 0, 0, 0);

      DateTime endDate = DateTime(_toDateForReport.year, _toDateForReport.month,
          _toDateForReport.day, 23, 59, 59);

      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      if (selectedFilter == 'All') {
        final query = db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: staffId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE',
                whereIn: ["Driver", "Store Manager", "Store Operator"])
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

        final QuerySnapshot querySnapshot = await query.get();
        for (var doc in querySnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createStockTransferObject(data));
        }
      } else if (selectedFilter == 'Route') {
        final query1 = db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY', isEqualTo: staffId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TO', isEqualTo: 'Route')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

        //  Driver to Executive
        final query2 = db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: staffId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TO', isEqualTo: 'Sales Executive')
            .where('ADDED_BY_TYPE', isEqualTo: 'Driver')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

        final QuerySnapshot querySnapshot1 = await query1.get();
        final QuerySnapshot querySnapshot2 = await query2.get();

        session.trackRead('STOCK_TRANSFER', 'REGION_ID=$regionId, ADDED_BY=$staffId, TRANSFER_STATUS=Approved, TRANSFER_TO=Route', querySnapshot1.docs.length);
        session.trackRead('STOCK_TRANSFER', 'REGION_ID=$regionId, TRANSFER_TO_EXECUTIVE_ID=$staffId, TRANSFER_STATUS=Approved, TRANSFER_TO=Sales Executive, ADDED_BY_TYPE=Driver', querySnapshot2.docs.length);

        for (var doc in querySnapshot1.docs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createStockTransferObject(data));
        }

        for (var doc in querySnapshot2.docs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createStockTransferObject(data));
        }
      } else if (selectedFilter == 'Warehouse') {
        final query = db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: staffId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE',
                whereIn: ["Store Manager", "Store Operator"])
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

        final QuerySnapshot querySnapshot = await query.get();
        session.trackRead('STOCK_TRANSFER', 'REGION_ID=$regionId, TRANSFER_TO_EXECUTIVE_ID=$staffId, TRANSFER_STATUS=Approved, ADDED_BY_TYPE=Store Manager/Operator', querySnapshot.docs.length);
        for (var doc in querySnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createStockTransferObject(data));
        }
      }

      print('Total fetched transfers: ${stockTransfers.length}');
      return stockTransfers;
    } catch (e) {
      print('Error fetching inventory reports: $e');
      return [];
    } finally {
      session.end();
    }
  }

  StockTransferClass _createStockTransferObject(Map<String, dynamic> data) {
    return StockTransferClass(
      transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
      transferToExecutiveId: data["TRANSFER_TO_EXECUTIVE_ID"],
      executiveName: data['SALES_EXECUTIVE_NAME'],
      routeNumber: data['ROUTE_NUMBER'] != null
          ? (data['ROUTE_NUMBER'] is List
              ? (data['ROUTE_NUMBER'] as List).join(', ')
              : data['ROUTE_NUMBER'].toString())
          : '',
      regionName: data['REGION_NAME'],
      regionId: data['REGION_ID'],
      transferType: data['TRANSFER_TYPE'],
      transferId: data['TRANSFER_ID'],
      id: data['ID'],
      fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'],
      emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
      otherProducts: data['OTHER_PRODUCTS'] is List
          ? {'OTHER_PRODUCTS': data['OTHER_PRODUCTS']}
          : data['OTHER_PRODUCTS'],
      addedBy: data['ADDED_BY'],
      addedByType: data['ADDED_BY_TYPE'],
      addedDate: data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
          : data['ADDED_DATE'],
      transferTo: data['TRANSFER_TO'],
      transferStatus: data['TRANSFER_STATUS'],
      approvedDate: data['APPROVED_DATE'] is Timestamp
          ? (data['APPROVED_DATE'] as Timestamp).toDate().toString()
          : data['APPROVED_DATE'],
      approvedBy: data['APPROVED_BY'],
      approvedUserType: data['APPROVED_USER_TYPE'],
    );
  }

  List<List<String>> fetchAllReport(
      List<StockTransferClass> transfers, String selectedExecutiveId) {
    List<List<String>> rows = [];

    // Filter transfers where addedBy or transferToExecutiveId matches selectedExecutiveId
    var routeTransfers = transfers.where((transfer) {
      return transfer.addedBy == selectedExecutiveId ||
          transfer.transferToExecutiveId == selectedExecutiveId;
    }).toList();

    print("Filtered route transfers: ${routeTransfers.length}");

    for (var transfer in routeTransfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      final routeName = transfer.transferToRouteNumber != null &&
              transfer.transferToRouteNumber!.isNotEmpty
          ? " ${transfer.transferToRouteNumber}"
          : " ${transfer.routeNumber}";

      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        // Process filled bottles for UNLOADED
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles for UNLOADED
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products for UNLOADED
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  Future<List<StockTransferClass>> fetchStockTransferDriver(
      String routeId, String staffId) async {
    List<StockTransferClass> stockTransfers = [];
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStockTransferDriver',
    );
    try {
      print("jhfjhvhgfghfffffff");
      DateTime now = DateTime.now();
      DateTime fromDate = DateTime(
          _fromDateForReport?.year ?? now.year,
          _fromDateForReport?.month ?? now.month,
          _fromDateForReport?.day ?? now.day);
      DateTime toDate = DateTime(
          _toDateForReport?.year ?? now.year,
          _toDateForReport?.month ?? now.month,
          _toDateForReport?.day ?? now.day);
      String startDate =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
      // Timestamp startTimestamp = Timestamp.fromDate(startDate);
      // Timestamp endTimestamp = Timestamp.fromDate(endDate);

      if (selectedFilter == 'Route' || selectedFilter == 'All') {
        // incoming
        final receivedQuery = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE', isEqualTo: 'Driver')
            .where('TRANSFER_TO', isEqualTo: 'Route')
            .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();
        // outgoing
        final sentQuery = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE', isEqualTo: 'Driver')
            .where('TRANSFER_TO', isEqualTo: 'Route')
            .where('ADDED_BY', isEqualTo: staffId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();

        final allDocs = [...receivedQuery.docs, ...sentQuery.docs];

        for (var doc in allDocs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createTransferFromData(data));
        }
      }
      if (selectedFilter == 'Warehouse' || selectedFilter == 'All') {
        final querySnapshot = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE',
                whereIn: ["Store Operator", "Store Manager"])
            .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();

        for (var doc in querySnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createTransferFromData(data));
        }
      }
      if (selectedFilter == 'Sales Executive' || selectedFilter == 'All') {
        // incoming
        final receivedQuery = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE', isEqualTo: 'Sales Executive')
            .where('TRANSFER_TO', isEqualTo: 'Route')
            .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();

        // outgoing
        final sentQuery = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY_TYPE', isEqualTo: 'Driver')
            .where('TRANSFER_TO', isEqualTo: 'Sales Executive')
            .where('ADDED_BY', isEqualTo: staffId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();

        final allDocs = [...receivedQuery.docs, ...sentQuery.docs];

        for (var doc in allDocs) {
          final data = doc.data() as Map<String, dynamic>;
          stockTransfers.add(_createTransferFromData(data));
        }
      }
    } catch (e) {
      print('Error fetching inventory reports: $e');
    } finally {
      session.end();
    }

    return stockTransfers;
  }

  StockTransferClass _createTransferFromData(Map<String, dynamic> data) {
    return StockTransferClass(
      transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
      transferToExecutiveId: data["TRANSFER_TO_EXECUTIVE_ID"],
      executiveName: data['SALES_EXECUTIVE_NAME'],
      routeNumber: data['ROUTE_NUMBER'] != null
          ? (data['ROUTE_NUMBER'] is List
              ? (data['ROUTE_NUMBER'] as List).join(', ')
              : data['ROUTE_NUMBER'].toString())
          : '',
      regionName: data['REGION_NAME'],
      regionId: data['REGION_ID'],
      transferType: data['TRANSFER_TYPE'],
      transferId: data['TRANSFER_ID'],
      id: data['ID'],
      fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'],
      emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
      otherProducts: data['OTHER_PRODUCTS'] is List
          ? {'OTHER_PRODUCTS': data['OTHER_PRODUCTS']}
          : data['OTHER_PRODUCTS'],
      addedBy: data['ADDED_BY'],
      addedByType: data['ADDED_BY_TYPE'],
      addedDate: data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
          : data['ADDED_DATE'],
      transferTo: data['TRANSFER_TO'],
      transferStatus: data['TRANSFER_STATUS'],
      approvedDate: data['APPROVED_DATE'] is Timestamp
          ? (data['APPROVED_DATE'] as Timestamp).toDate().toString()
          : data['APPROVED_DATE'],
      approvedBy: data['APPROVED_BY'],
      approvedUserType: data['APPROVED_USER_TYPE'],
    );
  }

  // date filtter .........
  DateTime _fromDateForReport = DateTime.now();
  DateTime _toDateForReport = DateTime.now();
  bool _isForReport = false;

  DateTime get fromDateForReport => _fromDateForReport;
  DateTime get toDateForReport => _toDateForReport;
  bool get isForReport => _isForReport;

  void setFromDateForReport(DateTime date) {
    _fromDateForReport = date;
    notifyListeners();
    if (_toDateForReport != null) {
      fetchStockTransferData("", "");
    }
  }

  void setToDateForReport(DateTime date) {
    _toDateForReport = date;
    // Ensure "From Date" is not later than "To Date"
    if (_fromDateForReport.isAfter(_toDateForReport)) {
      _fromDateForReport = _toDateForReport;
    }
    notifyListeners();
    fetchStockTransferData("", "");
  }

  void toggleForReport(bool value) {
    _isForReport = value;
    notifyListeners();
  }

  Future<void> selectDateForReport(
    BuildContext context,
    DateTime initialDate,
    Function(DateTime) onDateSelected,
  ) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      onDateSelected(pickedDate);
    }
  }

  String selectedRouteForReport = '';
  List<String> assignedRoutesForReport = [];
  void setSelectedRouteForReport(String route) {
    selectedRouteForReport = route;
    notifyListeners();
  }

  List<List<String>> prepareAllData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    for (var transfer in transfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      final routeName =
          transfer.addedByType != null && transfer.addedByType!.isNotEmpty
              ? " ${transfer.addedByType}"
              : " ${transfer.addedByType}";

      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add(
                  [date, time, routeName, loadedValue, unloadedValue, "0"]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  List<List<String>> prepareRouteData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    for (var transfer in transfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';
      final routeName = transfer.transferToRouteNumber != null &&
              transfer.transferToRouteNumber!.isNotEmpty
          ? " ${transfer.transferToRouteNumber}"
          : " ${transfer.routeNumber}";
      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add(
                  [date, time, routeName, loadedValue, unloadedValue, "0"]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  List<List<String>> warehouseReportManager(
      List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    for (var transfer in transfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      final routeName =
          transfer.addedByType != null && transfer.addedByType!.isNotEmpty
              ? " ${transfer.addedByType}"
              : " ${transfer.addedByType}";

      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add(
                  [date, time, routeName, loadedValue, unloadedValue, "0"]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for warehouse data");
    return rows;
  }

  List<List<String>> prepareExecutiveData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    for (var transfer in transfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';
      final routeName =
          transfer.addedByType != null && transfer.addedByType!.isNotEmpty
              ? " ${transfer.addedByType}"
              : " ${transfer.addedByType}";
      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([date, time, routeName, loadedValue, unloadedValue, "0"]);
          }
        }

        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add(
                  [date, time, routeName, loadedValue, unloadedValue, "0"]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  /// warehouse......
  List<List<String>> warehouseReport(
      List<StockTransferClass> transfers, String selectedExecutiveId) {
    List<List<String>> rows = [];
    var routeTransfers = transfers.where((transfer) {
      bool isWarehouseAdded = (transfer.addedByType == "Store Operator" ||
              transfer.addedByType == "Store Manager") &&
          transfer.transferToExecutiveId == selectedExecutiveId;

      return isWarehouseAdded;
    }).toList();

    print("Filtered route transfers: ${routeTransfers.length}");

    for (var transfer in routeTransfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      final routeName = transfer.transferToRouteNumber != null &&
              transfer.transferToRouteNumber!.isNotEmpty
          ? " ${transfer.transferToRouteNumber}"
          : " ${transfer.routeNumber}";

      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        // Process filled bottles for UNLOADED
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles for UNLOADED
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products for UNLOADED
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  List<List<String>> prepareRouteDataExecutive(
      List<StockTransferClass> transfers, String selectedExecutiveId) {
    List<List<String>> rows = [];
    var routeTransfers = transfers.where((transfer) {
      bool isExecutiveToRoute = transfer.addedBy == selectedExecutiveId &&
          transfer.transferTo == "Route";
      bool isDriverToExecutive =
          transfer.transferToExecutiveId == selectedExecutiveId &&
              transfer.transferTo == "Sales Executive";

      bool routeMatch = selectedRouteForReport.isEmpty ||
          transfer.transferToRouteNumber == selectedRouteForReport ||
          transfer.routeNumber?.contains(selectedRouteForReport) == true;

      return (isExecutiveToRoute || isDriverToExecutive) && routeMatch;
    }).toList();

    print("Filtered route transfers: ${routeTransfers.length}");

    for (var transfer in routeTransfers) {
      final date = transfer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
          : '';
      final time = transfer.addedDate != null
          ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
          : '';

      final routeName = transfer.transferToRouteNumber != null &&
              transfer.transferToRouteNumber!.isNotEmpty
          ? " ${transfer.transferToRouteNumber}"
          : " ${transfer.routeNumber}";

      String loadedValue = "0";
      String unloadedValue = "0";

      if (transfer.transferType == "LOADED") {
        // Process filled bottles
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            loadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            loadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              loadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        // Process filled bottles for UNLOADED
        if (transfer.fiveGallonBottle != null &&
            transfer.fiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == fiveGallonProductName) {
            unloadedValue = "${transfer.fiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process empty bottles for UNLOADED
        if (transfer.emptyFiveGallonBottle != null &&
            transfer.emptyFiveGallonBottle! > 0) {
          if (selectedProduct.isEmpty ||
              selectedProduct == emptyFiveGallonProductName) {
            unloadedValue = "${transfer.emptyFiveGallonBottle}";
            rows.add([
              date,
              time,
              routeName,
              loadedValue,
              unloadedValue,
              "0",
            ]);
          }
        }

        // Process other products for UNLOADED
        if (transfer.otherProducts != null &&
            transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
          List<dynamic> products =
              transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
          for (var product in products) {
            if (selectedProduct.isEmpty ||
                selectedProduct == product['productName']) {
              unloadedValue = "${product['quantity']}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }
        }
      }
    }

    print("Generated ${rows.length} rows for route data");
    return rows;
  }

  List<String> productNamesListForReport = [];
  Map<String, String> productCategoryMap = {};
  String fiveGallonProductName = "";
  String emptyFiveGallonProductName = "";
  TextEditingController productController = TextEditingController();
  bool isDefaultSet = false;
  String selectedFilter = '';
  String selectedProduct = '';

  void setSelectedProduct(String productName) {
    productController.text = productName;
    notifyListeners();
  }

  void setSelectedFilterAndResetProduct(String filter) {
    selectedFilter = filter;
    selectedProduct = fiveGallonProductName;
    productController.text = fiveGallonProductName;
    notifyListeners();
  }

  void setSelectedProductFilter(String productName) {
    productController.text = productName;
    selectedProduct = productName;
    notifyListeners();
  }

  Future<void> getAllProductsNameForReport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsNameForReport',
    );
    try {
      final productData =
          await FirebaseFirestore.instance.collection("PRODUCTS").get();
      session.trackRead("PRODUCTS","query", productData.docs.length);
      Set<String> uniqueProductNames = {};

      for (var doc in productData.docs) {
        if (doc.data().containsKey('PRODUCT_NAME') &&
            doc.data().containsKey('PRODUCT_CATEGORY_NAME')) {
          String productName = doc['PRODUCT_NAME'];
          String categoryName = doc['PRODUCT_CATEGORY_NAME'];

          uniqueProductNames.add(productName);
          productCategoryMap[productName] = categoryName;

          if (categoryName == "Five Gallon Bottle") {
            if (productName.toLowerCase().contains("filled")) {
              fiveGallonProductName = productName;
            } else if (productName.toLowerCase().contains("empty")) {
              emptyFiveGallonProductName = productName;
            }
          }
        }
      }

      productNamesListForReport = uniqueProductNames.toList();

      if (!isDefaultSet && fiveGallonProductName.isNotEmpty) {
        productController.text = fiveGallonProductName;
        selectedProduct = fiveGallonProductName;
        isDefaultSet = true;
      }

      notifyListeners();
    } catch (e) {
      print("Errrrror fetching products...... $e");
    } finally {
      session.end();
    }
  }

  TextEditingController routeController = TextEditingController();
  String _selected = '';
  String get selectedForStock => _selected;
  String get selected => _selected;
  String _selectedRouteId = '';
  bool _isRouteSelected = false;
  bool get isRouteSelected => _isRouteSelected;

  void selectType(String value) {
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    notifyListeners();
  }

  Future<void> loadRoutesForStaffAndRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadRoutesForStaffAndRegion',
    );
    try {
      final QuerySnapshot routesSnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();
      session.trackRead("ROUTES", "query", routesSnapshot.docs.length);
      if (routesSnapshot.docs.isNotEmpty) {
        assignedRoutesForReport = routesSnapshot.docs
            .map((doc) => doc['ROUTE_NO'].toString())
            .toList();

        print(
            "Found ${assignedRoutesForReport.length} routes for region $regionName");
      } else {
        assignedRoutesForReport = ['No routes found'];
        print("No routes found for region $regionName");
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes for region: $e");
      assignedRoutesForReport = ['Error loading routes'];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbersByRegion',
    );
    try {
      final QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      session.trackRead("ROUTES", "query", querySnapshot.docs.length);

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    } finally {
      session.end();
    }
  }

  /// stock report end ....................................................................

  /// vehicle status report..............
  ///
  int _totalDamagedCount = 0;
  int get totalDamagedCount => _totalDamagedCount;
  String dailyClosingStatus = "No Status";

  Future<Map<String, List<StockTransferClass>>>
      getStoreOperatorAddedStockTransfer(String staffId) async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    final session = FirestoreLogger.I.startSession(
      functionName: 'getStoreOperatorAddedStockTransfer',
    );

    try {
      // print("Current route: $currentRoute");

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot stockTransferSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("SALES_EXECUTIVE_NAME", isEqualTo: staffId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("DAILY_CLOSING_STATUS",
              whereIn: ["Pending", "Approval Pending"]).get();

      session.trackRead("STOCK_TRANSFER", "query", stockTransferSnapshot.docs.length);

      print(
          "Found ${stockTransferSnapshot.docs.length} documents for route $routes");

      if (stockTransferSnapshot.docs.isEmpty) {
        return {
          'loadedOnly': loadedOnlyList,
          'unloadedOnly': unloadedOnlyList,
          'loadedAndUnloaded': loadedAndUnloadedList,
        };
      }

      // Create maps to group loaded and unloaded transfers by their transferId
      Map<String, StockTransferClass> loadedTransfers = {};
      Map<String, StockTransferClass> unloadedTransfers = {};

      for (var doc in stockTransferSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Handle OTHER_PRODUCTS correctly
        dynamic otherProductsRaw = data["OTHER_PRODUCTS"];

        try {
          Map<String, List<Map<String, dynamic>>> processedOtherProducts = {
            "PET_BOTTLES": [],
            "ACCESSORIES": [],
          };

          if (otherProductsRaw is List) {
            for (var product in otherProductsRaw) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";

                if (category.contains("Pet Bottles") ||
                    category.contains("Bottle")) {
                  processedOtherProducts["PET_BOTTLES"]!
                      .add(Map<String, dynamic>.from(product));
                } else {
                  processedOtherProducts["ACCESSORIES"]!
                      .add(Map<String, dynamic>.from(product));
                }
              }
            }
          }

          StockTransferClass transfer = StockTransferClass(
            executiveName: data["SALES_EXECUTIVE_NAME"],
            transferToExecutiveId: data["TRANSFER_TO_EXECUTIVE_ID"],
            dailyClosingStatus: data["DAILY_CLOSING_STATUS"],
            routeNumber: data["ROUTE_NUMBER"] is List
                ? (data["ROUTE_NUMBER"] as List).join(", ")
                : data["ROUTE_NUMBER"]?.toString(),
            regionName: data["REGION_NAME"],
            regionId: data["REGION_ID"],
            transferType: data["TRANSFER_TYPE"],
            transferId: data["TRANSFER_ID"],
            id: data["ID"],
            fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"],
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"],
            otherProducts: processedOtherProducts,
            addedBy: data["ADDED_BY"],
            addedByType: data["ADDED_BY_TYPE"],
            addedDate: data["ADDED_DATE"]?.toDate()?.toString(),
            transferTo: data["TRANSFER_TO"],
            transferStatus: data["TRANSFER_STATUS"],
            approvedDate: data["APPROVED_DATE"] != null
                ? (data["APPROVED_DATE"] is Timestamp
                    ? data["APPROVED_DATE"].toDate().toString()
                    : data["APPROVED_DATE"].toString())
                : null,
            approvedBy: data["APPROVED_BY"],
            approvedUserType: data["APPROVED_USER_TYPE"],
          );
          dailyClosingStatus = data["DAILY_CLOSING_STATUS"] ?? "Pending";

          if (data["TRANSFER_TYPE"] == "LOADED") {
            loadedTransfers[data["TRANSFER_ID"]] = transfer;
          } else if (data["TRANSFER_TYPE"] == "UNLOADED") {
            unloadedTransfers[data["TRANSFER_ID"]] = transfer;
          }
        } catch (e) {
          print("Error processing document: $e");
          // print("Document data: $data");
        }
      }

      Set<String> processedIds = {};

      for (var transferId in loadedTransfers.keys) {
        if (unloadedTransfers.containsKey(transferId)) {
          StockTransferClass loadedTransfer = loadedTransfers[transferId]!;
          StockTransferClass unloadedTransfer = unloadedTransfers[transferId]!;

          StockTransferClass combinedTransfer = StockTransferClass(
            executiveName: loadedTransfer.executiveName,
            routeNumber: loadedTransfer.routeNumber,
            regionName: loadedTransfer.regionName,
            regionId: loadedTransfer.regionId,
            transferType: "LOADED_AND_UNLOADED",
            transferId: transferId,
            id: loadedTransfer.id,
            fiveGallonBottle: loadedTransfer.fiveGallonBottle,
            emptyFiveGallonBottle: loadedTransfer.emptyFiveGallonBottle,
            unloadedFiveGallonBottle: unloadedTransfer.fiveGallonBottle,
            unloadedEmptyFiveGallonBottle:
                unloadedTransfer.emptyFiveGallonBottle,
            otherProducts: loadedTransfer.otherProducts,
            addedBy: loadedTransfer.addedBy,
            addedByType: loadedTransfer.addedByType,
            addedDate: loadedTransfer.addedDate,
            transferTo: loadedTransfer.transferTo,
            transferStatus: loadedTransfer.transferStatus,
            approvedDate: loadedTransfer.approvedDate,
            approvedBy: loadedTransfer.approvedBy,
            approvedUserType: loadedTransfer.approvedUserType,
          );

          loadedAndUnloadedList.add(combinedTransfer);
          processedIds.add(transferId);
        }
      }

      // Process remaining loaded transfers
      for (var transferId in loadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          loadedOnlyList.add(loadedTransfers[transferId]!);
        }
      }

      // Process remaining unloaded transfers
      for (var transferId in unloadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          unloadedOnlyList.add(unloadedTransfers[transferId]!);
        }
      }

      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } catch (e) {
      print("Error fetching stock transfers: $e");
      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } finally {
      session.end();
    }
  }

  /// fetch damaged bottles for salseMen vehicle status.

  Future<int> fetchDamagedBottlesCount(String route) async {
    int totalDamagedCount = 0;

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamagedBottlesCount',
    );
    try {
      if (route.isEmpty || route.contains("Select Route")) {
        // print("Invalid route: $route");
        return 0;
      }

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot damagedBottlesSnapshot = await db
          .collection("MARK_DAMAGE")
          .where("ROUTE_NUMBER", arrayContains: route)
          // .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          // .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      
      session.trackRead("MARK_DAMAGE", "query", damagedBottlesSnapshot.docs.length);

      // print("Found ${damagedBottlesSnapshot.docs.length} damage documents for route '$route'");

      // Print the first document to see its structure
      if (damagedBottlesSnapshot.docs.isNotEmpty) {
        // print("First document data: ${damagedBottlesSnapshot.docs.first.data()}");
      }

      for (var doc in damagedBottlesSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        if (data.containsKey("DAMAGE_COUNT")) {
          int damageCount = data["DAMAGE_COUNT"] ?? 0;
          totalDamagedCount += damageCount;
        } else {
          int emptyBottles = data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
          int filledBottles = data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;

          int docDamageCount = emptyBottles + filledBottles;

          totalDamagedCount += docDamageCount;
        }
      }

      updateTotalDamagedCount(totalDamagedCount);

      return totalDamagedCount;
    } catch (e) {
      print("Error fetching damaged bottles count: $e");
      return 0;
    } finally {
      session.end();
    }
  }

  int totalDamagedCountForSalesMenVehicleStatus = 0;

  void updateTotalDamagedCount(int count) {
    totalDamagedCountForSalesMenVehicleStatus = count;
    notifyListeners();
  }

  DriverStock? driverCurrentStatus;
  bool istockLoading = false;
  fetchSalesExeStatus(String stafId) async {
    istockLoading = true;
    notifyListeners();
    driverCurrentStatus = await getExecutiveStock(stafId);
    istockLoading = false;
    notifyListeners();
  }

  fetchSalesMenStatus(String routeId) async {
    istockLoading = true;
    notifyListeners();
    driverCurrentStatus = await getSalesMenStock(routeId);
    istockLoading = false;
    notifyListeners();
  }

  fetchDailyClosingStatus(
    String routeId,
    String regionId,
  ) async {
    dailyClosingStatus = "No Status";
    print("=== DEBUG DAILY CLOSING STATUS ===");
    print("Searching in collection: DAILY_CLOSING");
    print("RouteId: $routeId");
    print("RegionId: $regionId");
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyClosingStatus',
    );
    try {
      final query = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_BY_REGION_ID", isEqualTo: regionId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      session.trackRead("DAILY_CLOSING", "query", query.docs.length);

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        dailyClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily closing status found: $dailyClosingStatus");
      } else {
        dailyClosingStatus = "No Status";
        print("No daily closing data found for route: $routeId");
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      dailyClosingStatus = "Error";
      notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchDailyClosingStatusExecutive(String executiveId) async {
    dailyClosingStatus = "No Status";
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyClosingStatusExecutive',
    );
    try {
      final query = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_EXECUTIVE_ID", isEqualTo: executiveId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      session.trackRead("DAILY_CLOSING", "query", query.docs.length);

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        dailyClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily closing status found: $dailyClosingStatus");
      } else {
        dailyClosingStatus = "No Status";
        print("No daily closing data found for executiveId: $executiveId");
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      dailyClosingStatus = "Error";
      notifyListeners();
    } finally {
      session.end();
    }
  }

  String accountClosingStatus = "No Account Status";
  fetchAccountClosingStatusExecutive(String executiveId) async {
    dailyClosingStatus = "No Status";
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAccountClosingStatusExecutive',
    );
    try {
      final query = await db
          .collection("CASHIER_SETTLEMENT")
          .where("STAFF_ID", isEqualTo: executiveId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      session.trackRead("CASHIER_SETTLEMENT", "query", query.docs.length);

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        accountClosingStatus = map["STATUS"] ?? "No Status";
        print("account closing status found: $accountClosingStatus");
      } else {
        accountClosingStatus = "No Status";
        print("account closing data found for executiveId: $executiveId");
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      accountClosingStatus = "Error";
      notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchAccountClosingStatusSalesMen(String staffId) async {
    print("Fetching account closing status for Sales men: $staffId");
    dailyClosingStatus = "No Status";
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAccountClosingStatusSalesMen',
    );
    try {
      final query = await db
          .collection("CASHIER_SETTLEMENT")
          .where("STAFF_ID", isEqualTo: staffId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      session.trackRead("CASHIER_SETTLEMENT", "query", query.docs.length);

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        accountClosingStatus = map["STATUS"] ?? "No Status";
        print("account closing status found: $accountClosingStatus");
      } else {
        accountClosingStatus = "No Status";
        print("account closing data found for executiveId: $staffId");
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      accountClosingStatus = "Error";
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<DriverStock?> getSalesMenStock(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesMenStock',
    );
    try {
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? routeId = prefs.getStringList('routeId');
      print("Route Number.....: $routeId");
      // Await the document snapshot properly
      DocumentSnapshot stockSnapshot =
          await db.collection("STOCKS").doc(routeId).get();
      if (!stockSnapshot.exists) {
        return null;
      }

      Map<String, dynamic> driverData =
          stockSnapshot.data() as Map<String, dynamic>;
      String driverId = driverData["TYPE_ID"] ?? "";
      String driverName = driverData["TYPE_NAME"] ?? "";
      String regionId = driverData["REGION_ID"] ?? "";
      String regionName = driverData["REGION_NAME"] ?? "";
      List<String> routes = List<String>.from(driverData["ROUTE"] ?? []);
      List<String> routeIds = List<String>.from(driverData["ROUTE_ID"] ?? []);
      int filledStock = driverData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      int emptyStock = driverData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      DateTime lastUpdated = driverData["LAST_UPDATED"] is Timestamp
          ? (driverData["LAST_UPDATED"] as Timestamp).toDate()
          : DateTime.now();

      QuerySnapshot productsSnapshot = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("PRODUCTS")
          .get();
      
      session.trackRead("STOCKS/${routeId}/PRODUCTS", "query", productsSnapshot.docs.length);

      List<StockItem> petBottles = [];
      List<StockItem> accessories = [];
      List<StockItem> others = [];
      List<CouponItem> coupons = [];
      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;
        StockItem item = StockItem.fromMap(productData);

        switch (item.categoryName) {
          case "Pet Bottles":
            petBottles.add(item);
            break;
          case "Accessories":
            accessories.add(item);
            break;
          case "Others":
            others.add(item);
            break;
          default:
            break;
        }
      }

      return DriverStock(
        driverId: driverId,
        driverName: driverName,
        regionId: regionId,
        regionName: regionName,
        routes: routes,
        routeIds: routeIds,
        filledFiveGallonStock: filledStock,
        emptyFiveGallonStock: emptyStock,
        petBottles: petBottles,
        accessories: accessories,
        others: others,
        coupons: coupons,
        serviceCoolers: others,
        lastUpdated: lastUpdated,
      );
    } catch (e, stackTrace) {
      print("Error fetching driver stock: $e");
      print("StackTrace: $stackTrace");
      return null;
    } finally {
      session.end();
    }
  }

  Future<DriverStock?> getExecutiveStock(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutiveStock',
    );
    try {
      print("Staff Id.....: $staffId");

      QuerySnapshot stockQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: staffId)
          .get();

      if (stockQuery.docs.isEmpty) {
        return null;
      }

      // Get the document
      DocumentSnapshot stockSnapshot = stockQuery.docs.first;
      Map<String, dynamic> driverData =
          stockSnapshot.data() as Map<String, dynamic>;

      String driverId = driverData["TYPE_ID"] ?? "";
      String driverName = driverData["TYPE_NAME"] ?? "";
      String regionId = driverData["REGION_ID"] ?? "";
      String regionName = driverData["REGION_NAME"] ?? "";

      List<String> routes = [];
      List<String> routeIds = [];

      int filledStock = driverData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      int emptyStock = driverData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      DateTime lastUpdated = driverData["LAST_UPDATED"] is Timestamp
          ? (driverData["LAST_UPDATED"] as Timestamp).toDate()
          : DateTime.now();

      QuerySnapshot productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockSnapshot.id)
          .collection("PRODUCTS")
          .get();

      session.trackRead("STOCKS/${stockSnapshot.id}/PRODUCTS", "query", productsSnapshot.docs.length);

      List<StockItem> petBottles = [];
      List<StockItem> accessories = [];
      List<StockItem> others = [];
      List<CouponItem> coupons = [];

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;
        StockItem item = StockItem.fromMap(productData);

        switch (item.categoryName) {
          case "Pet Bottles":
            petBottles.add(item);
            break;
          case "Accessories":
            accessories.add(item);
            break;
          case "Others":
            others.add(item);
            break;
          default:
            break;
        }
      }

      return DriverStock(
        driverId: driverId,
        driverName: driverName,
        regionId: regionId,
        regionName: regionName,
        routes: routes,
        routeIds: routeIds,
        filledFiveGallonStock: filledStock,
        emptyFiveGallonStock: emptyStock,
        petBottles: petBottles,
        accessories: accessories,
        others: others,
        coupons: coupons,
        serviceCoolers: others,
        lastUpdated: lastUpdated,
      );
    } catch (e, stackTrace) {
      print("Error fetching executive stock: $e");
      print("StackTrace: $stackTrace");
      return null;
    } finally {
      session.end();
    }
  }

  int _totalDamagedCountHome = 0;

  int get totalDamagedCountHome => _totalDamagedCountHome;

  Future<void> getDamageDataHome(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDamageDataHome',
    );
    try {
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      //
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? routeNumber = prefs.getString('route');
      // String? regionId = prefs.getString('regionId');
      // print("regionid $regionId");
      // print("route $routeNumber");

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where("ROUTE_ID", arrayContains: routeId)
          .get();

      session.trackRead("MARK_DAMAGE", "query", querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
          totalFilledDamage +=
              (data['FILLED_FIVE_GALLON_BOTTLE'] as num).toInt();
        }

        if (data['EMPTY_FIVE_GALLON_BOTTLE'] != null) {
          totalEmptyDamage += (data['EMPTY_FIVE_GALLON_BOTTLE'] as num).toInt();
        }
      }

      int totalDamagedBottles = totalFilledDamage + totalEmptyDamage;

      _totalDamagedCountHome = totalDamagedBottles;
      print("total damage  $totalDamagedBottles");
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
    } finally {
      session.end();
    }
  }

  Future<Map<String, List<StockTransferClass>>>
      getStoreOperatorAddedStockTransferForSalesMen(String route) async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    final session = FirestoreLogger.I.startSession(
      functionName: 'getStoreOperatorAddedStockTransferForSalesMen',
    );

    try {
      // print("Current route: $currentRoute");
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      String singleRoute = route.split(',')[0].trim();
      dailyClosingStatus = "No Status";
      QuerySnapshot stockTransferSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: singleRoute)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("DAILY_CLOSING_STATUS",
              whereIn: ["Pending", "Approval Pending"]).get();

      session.trackRead("STOCK_TRANSFER", "query", stockTransferSnapshot.docs.length);

      print(
          "Found ${stockTransferSnapshot.docs.length} documents for route $routes");

      if (stockTransferSnapshot.docs.isEmpty) {
        return {
          'loadedOnly': loadedOnlyList,
          'unloadedOnly': unloadedOnlyList,
          'loadedAndUnloaded': loadedAndUnloadedList,
        };
      }

      // Create maps to group loaded and unloaded transfers by their transferId
      Map<String, StockTransferClass> loadedTransfers = {};
      Map<String, StockTransferClass> unloadedTransfers = {};

      for (var doc in stockTransferSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Handle OTHER_PRODUCTS correctly
        dynamic otherProductsRaw = data["OTHER_PRODUCTS"];

        try {
          Map<String, List<Map<String, dynamic>>> processedOtherProducts = {
            "PET_BOTTLES": [],
            "ACCESSORIES": [],
          };

          if (otherProductsRaw is List) {
            for (var product in otherProductsRaw) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";

                if (category.contains("Pet Bottles") ||
                    category.contains("Bottle")) {
                  processedOtherProducts["PET_BOTTLES"]!
                      .add(Map<String, dynamic>.from(product));
                } else {
                  processedOtherProducts["ACCESSORIES"]!
                      .add(Map<String, dynamic>.from(product));
                }
              }
            }
          }

          StockTransferClass transfer = StockTransferClass(
            executiveName: data["SALES_EXECUTIVE_NAME"],
            transferToExecutiveId: data["TRANSFER_TO_EXECUTIVE_ID"],
            dailyClosingStatus: data["DAILY_CLOSING_STATUS"],
            routeNumber: data["ROUTE_NUMBER"] is List
                ? (data["ROUTE_NUMBER"] as List).join(", ")
                : data["ROUTE_NUMBER"]?.toString(),
            regionName: data["REGION_NAME"],
            regionId: data["REGION_ID"],
            transferType: data["TRANSFER_TYPE"],
            transferId: data["TRANSFER_ID"],
            id: data["ID"],
            fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"],
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"],
            otherProducts: processedOtherProducts,
            addedBy: data["ADDED_BY"],
            addedByType: data["ADDED_BY_TYPE"],
            addedDate: data["ADDED_DATE"]?.toDate()?.toString(),
            transferTo: data["TRANSFER_TO"],
            transferStatus: data["TRANSFER_STATUS"],
            approvedDate: data["APPROVED_DATE"] != null
                ? (data["APPROVED_DATE"] is Timestamp
                    ? data["APPROVED_DATE"].toDate().toString()
                    : data["APPROVED_DATE"].toString())
                : null,
            approvedBy: data["APPROVED_BY"],
            approvedUserType: data["APPROVED_USER_TYPE"],
          );
          dailyClosingStatus = data["DAILY_CLOSING_STATUS"] ?? "Pending";

          if (data["TRANSFER_TYPE"] == "LOADED") {
            loadedTransfers[data["TRANSFER_ID"]] = transfer;
          } else if (data["TRANSFER_TYPE"] == "UNLOADED") {
            unloadedTransfers[data["TRANSFER_ID"]] = transfer;
          }
        } catch (e) {
          print("Error processing document: $e");
          // print("Document data: $data");
        }
      }

      Set<String> processedIds = {};

      for (var transferId in loadedTransfers.keys) {
        if (unloadedTransfers.containsKey(transferId)) {
          StockTransferClass loadedTransfer = loadedTransfers[transferId]!;
          StockTransferClass unloadedTransfer = unloadedTransfers[transferId]!;

          StockTransferClass combinedTransfer = StockTransferClass(
            executiveName: loadedTransfer.executiveName,
            routeNumber: loadedTransfer.routeNumber,
            regionName: loadedTransfer.regionName,
            regionId: loadedTransfer.regionId,
            transferType: "LOADED_AND_UNLOADED",
            transferId: transferId,
            id: loadedTransfer.id,
            fiveGallonBottle: loadedTransfer.fiveGallonBottle,
            emptyFiveGallonBottle: loadedTransfer.emptyFiveGallonBottle,
            unloadedFiveGallonBottle: unloadedTransfer.fiveGallonBottle,
            unloadedEmptyFiveGallonBottle:
                unloadedTransfer.emptyFiveGallonBottle,
            otherProducts: loadedTransfer.otherProducts,
            addedBy: loadedTransfer.addedBy,
            addedByType: loadedTransfer.addedByType,
            addedDate: loadedTransfer.addedDate,
            transferTo: loadedTransfer.transferTo,
            transferStatus: loadedTransfer.transferStatus,
            approvedDate: loadedTransfer.approvedDate,
            approvedBy: loadedTransfer.approvedBy,
            approvedUserType: loadedTransfer.approvedUserType,
          );

          loadedAndUnloadedList.add(combinedTransfer);
          processedIds.add(transferId);
        }
      }

      // Process remaining loaded transfers
      for (var transferId in loadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          loadedOnlyList.add(loadedTransfers[transferId]!);
        }
      }

      // Process remaining unloaded transfers
      for (var transferId in unloadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          unloadedOnlyList.add(unloadedTransfers[transferId]!);
        }
      }

      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } catch (e) {
      print("Error fetching stock transfers: $e");
      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } finally {
      session.end();
    }
  }

  Map<String, dynamic> calculateNetInventory(
      List<StockTransferClass> transfersList) {
    int netFilledBottles = 0;
    int netEmptyBottles = 0;

    // Maps to track product quantities by category and name
    Map<String, int> petBottlesMap = {};
    Map<String, int> accessoriesMap = {};

    for (var transfer in transfersList) {
      // Process 5 gallon bottles
      if (transfer.transferType == "LOADED") {
        netFilledBottles += transfer.fiveGallonBottle ?? 0;
        netEmptyBottles += transfer.emptyFiveGallonBottle ?? 0;

        // Process other products
        if (transfer.otherProducts != null) {
          // Process PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) + quantity;
          }

          // Process accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            accessoriesMap[productName] =
                (accessoriesMap[productName] ?? 0) + quantity;
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        netFilledBottles -= transfer.fiveGallonBottle ?? 0;
        netEmptyBottles -= transfer.emptyFiveGallonBottle ?? 0;

        // Process other products for unloaded items
        if (transfer.otherProducts != null) {
          // Process PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) - quantity;
          }

          // Process accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            accessoriesMap[productName] =
                (accessoriesMap[productName] ?? 0) - quantity;
          }
        }
      } else if (transfer.transferType == "LOADED_AND_UNLOADED") {
        // For combined transfers, calculate net quantities
        int loadedFilled = transfer.fiveGallonBottle ?? 0;
        int loadedEmpty = transfer.emptyFiveGallonBottle ?? 0;
        int unloadedFilled = transfer.unloadedFiveGallonBottle ?? 0;
        int unloadedEmpty = transfer.unloadedEmptyFiveGallonBottle ?? 0;

        netFilledBottles += (loadedFilled - unloadedFilled);
        netEmptyBottles += (loadedEmpty - unloadedEmpty);

        // Process other products for combined transfers
        if (transfer.otherProducts != null) {
          // Process loaded PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            if (product["transferType"] == "LOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              petBottlesMap[productName] =
                  (petBottlesMap[productName] ?? 0) + quantity;
            } else if (product["transferType"] == "UNLOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              petBottlesMap[productName] =
                  (petBottlesMap[productName] ?? 0) - quantity;
            }
          }

          // Process loaded accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            if (product["transferType"] == "LOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              accessoriesMap[productName] =
                  (accessoriesMap[productName] ?? 0) + quantity;
            } else if (product["transferType"] == "UNLOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              accessoriesMap[productName] =
                  (accessoriesMap[productName] ?? 0) - quantity;
            }
          }
        }
      }
    }

    return {
      "filledBottles": netFilledBottles,
      "emptyBottles": netEmptyBottles,
      "petBottles": petBottlesMap,
      "accessories": accessoriesMap,
    };
  }

  BuildingsSMData? salesBuildingsSMData;
  BuildingsSMData? filterSalesBuildingsSMData;
  List<BuildingsSMData> _filterSalesBuildingsSMData = [];
  bool isBuildingLoad = false;
  int buildingCustomerCount = 0;
  DateTime? _selectedDate2;
  DateTime? get selectedDate2 => _selectedDate2;

  void setSelectedDate2(DateTime date) {
    _selectedDate2 = date;
    notifyListeners();
  }

  Future<void> fetchRequiredBottlesForPendingBuilding(
      DateTime startDate,
      DateTime endDate,
      String id,
      String regionId,
      String routeId,
      String route,
      String section) async {
    buildingCustomerCount = 0;
    print('Starting fetchRequiredBottlesForPendingBuilding for ID: $id');
    print(
        'Starting fetchRequiredBottlesForPendingBuilding for section: $section');
    salesBuildingsSMData = await fetchBuildingFloorPendingEnquiry(
        startDate, endDate, regionId, routeId, route, section);

    // Print each building separately to avoid console truncation
    print('Total buildings: ${salesBuildingsSMData!.buildings.length}');
    salesBuildingsSMData!.buildings.forEach((key, building) {
      final floorCount = building.floors.length;
      final totalCustomers = building.floors.values
          .fold(0, (total, floor) => total + floor.enquiries.length);
      print(
          'Building: ${building.name} | ID: ${building.buildingId} | Section: ${building.section} | Route: ${building.routeNumber} | Floors: $floorCount | Customers: $totalCustomers');
    });

    filterSalesBuildingsSMData = salesBuildingsSMData;
    if (_searchQuery.isNotEmpty) {
      filterBuildingsBySearchQuery(_searchQuery); // Reapply search
    }

    buildingCustomerCount =
        salesBuildingsSMData?.buildings.values.fold<int>(0, (total, building) {
              return total +
                  building.floors.values.fold<int>(0, (floorTotal, floor) {
                    return floorTotal + floor.enquiries.length;
                  });
            }) ??
            0;

    print('buildingCustomersCount: $buildingCustomerCount');
    notifyListeners();
  }

  Future<BuildingsSMData> fetchBuildingFloorPendingEnquiry(
      DateTime startDate,
      DateTime endDate,
      String regionId,
      String routeId,
      String routeNumber,
      String section) async {
    isBuildingLoad = true;
    String today = DateFormat('EEEE').format(startDate);
    DateTime currentDate = DateTime.now();
    DateTime todayDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);

    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingFloorPendingEnquiry',
    );
    try {
      // ✅ Step 1: Update vacation status for THIS ROUTE only
      await _updateRouteVacationStatusSM(
          regionId, routeNumber, today, section, todayDate);

      // Execute all four queries in parallel instead of sequentially
      final results = await Future.wait([
        // Query 1: Get customers
        db
            .collection('CUSTOMERS')
            .where("DELIVERY_DAY", arrayContains: today)
            .where("SECTION", isEqualTo: section)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .get(),

        // Query 2: Get completed bills
        db
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("STATUS", isEqualTo: "COMPLETED")
            .get(),

        // Query 3: Get driver sales
        db
            .collection("DRIVER_SALES")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // Query 4: Get cancelled bills (without SECTION filter to reuse index)
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get(),
      ]);

      final customersSnapshot = results[0] as QuerySnapshot;
      final billQuerySnapshot = results[1] as QuerySnapshot;
      final driverSalesSnapshot = results[2] as QuerySnapshot;
      final cancelledQuerySnapshot = results[3] as QuerySnapshot;

      session.trackRead("CUSTOMERS", "DELIVERY_DAY=$today,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber", customersSnapshot.docs.length);
      session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=COMPLETED,ADDED_BY_DATE=$startDateStr to $endDateStr", billQuerySnapshot.docs.length);
      session.trackRead("DRIVER_SALES", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber", driverSalesSnapshot.docs.length);
      session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=CANCELLED,ADDED_BY_DATE=$startDateStr to $endDateStr", cancelledQuerySnapshot.docs.length);

      // Process customers data efficiently
      List<Map<String, dynamic>> rawData = customersSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();

      final Map<String, Map<String, dynamic>> customerMap = {
        for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
      };

      // Resolve sections for completed/cancelled bills with missing section field
      final allBillsDocs = [
        ...billQuerySnapshot.docs,
        ...cancelledQuerySnapshot.docs
      ];
      final extraSections =
          await _getSectionsForBills(allBillsDocs, customerMap);

      Set<String> completedCustomerIds = billQuerySnapshot.docs
          .where((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            if (data == null) return false;

            // Exclude bills added by Sales Executive

            final sectionVal = data["SECTION"];
            final customerId = (data["CUSTOMER_ID"] ?? "").toString();
            if (sectionVal != null && sectionVal.toString().isNotEmpty) {
              return sectionVal == section;
            }
            final custSection = customerMap[customerId]?["SECTION"] ??
                extraSections[customerId];
            return custSection == section;
          })
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return (data?["CUSTOMER_ID"] ?? "").toString();
          })
          .where((id) => id.isNotEmpty)
          .toSet();

      // Filter cancelled bills by SECTION in-memory
      Set<String> cancelledCustomerIds = cancelledQuerySnapshot.docs
          .where((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            if (data == null) return false;

            // Exclude bills added by Sales Executive

            final sectionVal = data["SECTION"];
            final customerId = (data["CUSTOMER_ID"] ?? "").toString();
            if (sectionVal != null && sectionVal.toString().isNotEmpty) {
              return sectionVal == section;
            }
            final custSection = customerMap[customerId]?["SECTION"] ??
                extraSections[customerId];
            return custSection == section;
          })
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return (data?["CUSTOMER_ID"] ?? "").toString();
          })
          .where((id) => id.isNotEmpty)
          .toSet();

      List<Map<String, dynamic>> filteredCustomers =
          rawData.where((customerData) {
        final cid = (customerData["CUSTOMER_ID"] ?? "").toString();
        return !completedCustomerIds.contains(cid) &&
            !cancelledCustomerIds.contains(cid);
      }).toList();

      // Process building IDs efficiently
      List<String> buildingIds = driverSalesSnapshot.docs
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return (data?["BUILDING_ID"] ?? "").toString();
          })
          .where((id) => id.isNotEmpty)
          .toList();

      isBuildingLoad = false;
      notifyListeners();

      return BuildingsSMData.fromEnquiries(filteredCustomers, buildingIds);
    } catch (e, st) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsSMData(buildings: {});
    } finally {
      session.end();
    }
  }

  // ✅ Updated version - removes problematic Firestore filter
  Future<void> _updateRouteVacationStatusSM(String regionId, String routeNumber,
      String today, String section, DateTime currentDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateRouteVacationStatusSM',
    );
    try {
      // Get ALL customers in this route (no vacation filter to avoid index issues)
      final snapshot = await db
          .collection('CUSTOMERS')
          .where("DELIVERY_DAY", arrayContains: today)
          .where("SECTION", isEqualTo: section)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead("CUSTOMERS", "DELIVERY_DAY=$today,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber", snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        print('⚠️ No customers found in this route');
        return;
      }

      WriteBatch batch = db.batch();
      int batchCount = 0;
      int customersWithVacation = 0;
      int statusUpdated = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data();

        // ✅ Filter in memory - check if has vacation dates
        bool hasVacationDates =
            data['VACATION_FROM'] != null && data['VACATION_TO'] != null;

        if (!hasVacationDates) {
          continue; // Skip customers without vacation dates
        }

        customersWithVacation++;
        String currentStatus = data['CUSTOMER_STATUS'] ?? '';

        bool isOnVacation = _isCustomerOnVacationSM(data, currentDate);
        String newStatus = isOnVacation ? 'VACATION' : 'ACTIVE';

        // Only update if status changed
        if (currentStatus != newStatus) {
          batch.update(doc.reference, {
            'CUSTOMER_STATUS': newStatus,
            'LAST_STATUS_UPDATE': FieldValue.serverTimestamp(),
          });
          batchCount++;
          statusUpdated++;
          if (batchCount >= 500) {
            await batch.commit();
            batch = db.batch();
            batchCount = 0;
          }
        }
      }

      if (batchCount > 0) {
        await batch.commit();
      }
    } catch (e) {
      print('Error updating vacation status: $e');
    } finally {
      session.end();
    }
  }

  bool _isCustomerOnVacationSM(
      Map<String, dynamic> customerData, DateTime currentDate) {
    // Check if required fields exist
    if (!customerData.containsKey("VACATION_FROM") ||
        !customerData.containsKey("VACATION_TO")) {
      return false;
    }

    // Check for null values
    if (customerData["VACATION_FROM"] == null ||
        customerData["VACATION_TO"] == null) {
      return false;
    }

    try {
      DateTime vacationFrom;
      DateTime vacationTo;

      // Parse VACATION_FROM
      var fromValue = customerData["VACATION_FROM"];
      if (fromValue is Timestamp) {
        vacationFrom = fromValue.toDate();
      } else if (fromValue is String) {
        vacationFrom = DateTime.parse(fromValue);
      } else {
        return false;
      }

      // Parse VACATION_TO
      var toValue = customerData["VACATION_TO"];
      if (toValue is Timestamp) {
        vacationTo = toValue.toDate();
      } else if (toValue is String) {
        vacationTo = DateTime.parse(toValue);
      } else {
        return false;
      }

      // Normalize dates to remove time portion (midnight)
      currentDate =
          DateTime(currentDate.year, currentDate.month, currentDate.day);
      vacationFrom =
          DateTime(vacationFrom.year, vacationFrom.month, vacationFrom.day);
      vacationTo = DateTime(vacationTo.year, vacationTo.month, vacationTo.day);

      // ✅ Explicit check:
      // If today == vacationFrom, immediately return true
      if (currentDate.isAtSameMomentAs(vacationFrom)) {
        return true;
      }

      // ✅ Check if today is within the vacation range (inclusive)
      bool isInVacation = (currentDate.isAfter(vacationFrom) ||
              currentDate.isAtSameMomentAs(vacationFrom)) &&
          (currentDate.isBefore(vacationTo) ||
              currentDate.isAtSameMomentAs(vacationTo));

      return isInVacation;
    } catch (e) {
      return false;
    }
  }

  Future<void> fetchRequiredBottlesForCompleteBuilding(
      var startDate,
      var endDate,
      String userId,
      String regionId,
      String routeId,
      String route,
      String section) async {
    buildingCustomerCount = 0;
    filterSalesBuildingsSMData = await fetchCompletedBuildingFloorEnquiry(
        startDate, endDate, userId, regionId, routeId, route, section);
    if (_searchQuery.isNotEmpty) {
      filterBuildingsBySearchQuery(_searchQuery); // Reapply search
    }
    buildingCustomerCount = filterSalesBuildingsSMData?.buildings.values
            .fold<int>(0, (total, building) {
          return total +
              building.floors.values.fold<int>(0, (floorTotal, floor) {
                return floorTotal + floor.enquiries.length;
              });
        }) ??
        0;
    notifyListeners();
    debugPrint("buildingCustomersCount : $buildingCustomerCount");
  }

  Future<BuildingsSMData> fetchCompletedBuildingFloorEnquiry(
      var startDate,
      var endDate,
      String userId,
      String regionId,
      String routeId,
      String routeNumber,
      String section) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCompletedBuildingFloorEnquiry',
    );
    try {
    isBuildingLoad = true;
    final DateTime dtStart = startDate is DateTime
        ? startDate
        : DateTime.parse(startDate.toString());
    final DateTime dtEnd =
        endDate is DateTime ? endDate : DateTime.parse(endDate.toString());
    String today = DateFormat('EEEE').format(dtStart);

    final String startDateStr =
        "${dtStart.year}-${dtStart.month.toString().padLeft(2, '0')}-${dtStart.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDateStr =
        "${dtEnd.year}-${dtEnd.month.toString().padLeft(2, '0')}-${dtEnd.day.toString().padLeft(2, '0')} 23:59:59";

    final results = await Future.wait([
      // Query 1: Get customers - only fetch required fields
      db
          .collection('CUSTOMERS')
          .where("DELIVERY_DAY", arrayContains: today)
          .where("SECTION", isEqualTo: section)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get(),

      // Query 2: Get completed bills from root BILLS collection
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("STATUS", isEqualTo: "COMPLETED")
          .get(),

      // Query 3: Get driver sales
      db
          .collection("DRIVER_SALES")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: dtStart)
          .where('ADDED_DATE', isLessThanOrEqualTo: dtEnd)
          .get(),
    ]);

    final customersSnapshot = results[0];
    final billQuerySnapshot = results[1];
    final driverSalesSnapshot = results[2];

    session.trackRead("CUSTOMERS", "DELIVERY_DAY=$today,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber", customersSnapshot.docs.length);
    session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=COMPLETED,ADDED_BY_DATE=$startDateStr to $endDateStr", billQuerySnapshot.docs.length);
    session.trackRead("DRIVER_SALES", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber", driverSalesSnapshot.docs.length);

    // Build customer map for O(1) lookups
    Map<String, Map<String, dynamic>> customerMap = {};
    for (var doc in customersSnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;

      String customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if (customerId.isNotEmpty) {
        customerMap[customerId] = data;
      }
    }

    // Resolve sections for completed bills with missing section field
    final extraSections =
        await _getSectionsForBills(billQuerySnapshot.docs, customerMap);

    // Sort docs in memory descending by ADDED_BY_DATE
    final sortedDocs = List<QueryDocumentSnapshot>.from(billQuerySnapshot.docs);
    sortedDocs.sort((a, b) {
      final aData = a.data() as Map<String, dynamic>?;
      final bData = b.data() as Map<String, dynamic>?;
      final aDateStr = aData?["ADDED_BY_DATE"] ?? "";
      final bDateStr = bData?["ADDED_BY_DATE"] ?? "";
      return bDateStr.toString().compareTo(aDateStr.toString());
    });

    // Include completed billed customers who are not in customerMap
    for (var doc in sortedDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      // Exclude bills added by Sales Executive

      final sectionVal = data["SECTION"];
      final customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if (sectionVal != null && sectionVal.toString().isNotEmpty) {
        if (sectionVal != section) continue;
      } else {
        final custSection =
            customerMap[customerId]?["SECTION"] ?? extraSections[customerId];
        if (custSection != section) continue;
      }

      if (customerId.isEmpty) continue;
      if (!customerMap.containsKey(customerId)) {
        // Build virtual customer map from bill details
        customerMap[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'CUSTOMER_NAME': data['CUSTOMER_NAME'] ?? data['CUSTOMER_ID'] ?? '',
          'CUSTOMER_PHONE': data['CUSTOMER_PHONE'] ?? '',
          'BUILDING_NAME': data['BUILDING_NAME'] ?? '',
          'BUILDING_ID': data['BUILDING_ID'] ?? '',
          'FLOOR': data['FLOOR'] ?? '',
          'ROOM_NUMBER': data['ROOM_NUMBER'] ?? '',
          'DSR_BOTTLES':
              data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
          'REQUIRED_BOTTLES':
              data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
          'ROUTE': data['ROUTE_NUMBER'] ?? '',
          'SECTION': sectionVal ?? extraSections[customerId] ?? '',
          'CUSTOMER_STATUS': 'ACTIVE',
        };
      }
    }

    // Build optimized customer-bill mapping with dates
    Map<String, Timestamp> customerBillDates = {};
    for (var doc in sortedDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      // Exclude bills added by Sales Executive
      final addedAdminType =
          (data["ADDED_ADMIN_TYPE"] ?? "").toString().toUpperCase();
      if (addedAdminType == "SALES EXECUTIVE") continue;

      final sectionVal = data["SECTION"];
      final customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if (sectionVal != null && sectionVal.toString().isNotEmpty) {
        if (sectionVal != section) continue;
      } else {
        final custSection =
            customerMap[customerId]?["SECTION"] ?? extraSections[customerId];
        if (custSection != section) continue;
      }

      if (customerId.isNotEmpty && customerMap.containsKey(customerId)) {
        // Only store if we haven't seen this customer yet (since bills are already sorted)
        customerBillDates.putIfAbsent(customerId, () {
          final addedByDateVal = data["ADDED_BY_DATE"];
          if (addedByDateVal is Timestamp) {
            return addedByDateVal;
          } else if (addedByDateVal is String) {
            final parsed = DateTime.tryParse(addedByDateVal) ?? DateTime.now();
            return Timestamp.fromDate(parsed);
          } else {
            return Timestamp.now();
          }
        });
      }
    }

    // Create filtered and sorted customers list
    List<Map<String, dynamic>> filteredCustomers =
        customerBillDates.keys.map((customerId) {
      Map<String, dynamic> customerData = Map.from(customerMap[customerId]!);
      customerData['BILL_DATE'] = customerBillDates[customerId];
      return customerData;
    }).toList();

    // Sort by bill date (already sorted from database, but ensuring consistency)
    filteredCustomers.sort((a, b) {
      final dateA = a['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
      final dateB = b['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
      return dateB.compareTo(dateA);
    });

    // Process building IDs efficiently
    Set<String> buildingIdsSet = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet();

    List<String> buildingIds = buildingIdsSet.toList();

    isBuildingLoad = false;
    notifyListeners();

    return BuildingsSMData.fromEnquiries(filteredCustomers, buildingIds);
    } finally {
      session.end();
    }
  }

  Future<void> fetchCancelledForBuilding(
      var startDate,
      var endDate,
      String staffId,
      String regionId,
      String routeId,
      String route,
      String section) async {
    buildingCustomerCount = 0;
    filterSalesBuildingsSMData = await fetchCancelledBuildingFloorEnquiry(
        startDate, endDate, staffId, regionId, routeId, route, section);
    if (_searchQuery.isNotEmpty) {
      filterBuildingsBySearchQuery(_searchQuery); // Reapply search
    }
    buildingCustomerCount = filterSalesBuildingsSMData?.buildings.values
            .fold<int>(0, (total, building) {
          return total +
              building.floors.values.fold<int>(0, (floorTotal, floor) {
                return floorTotal + floor.enquiries.length;
              });
        }) ??
        0;
    notifyListeners();
  }

  Future<BuildingsSMData> fetchCancelledBuildingFloorEnquiry(
      var startDate,
      var endDate,
      String staffId,
      String regionId,
      String routeId,
      String routeNumber,
      String section) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledBuildingFloorEnquiry',
    );
    try {
    isBuildingLoad = true;
    final DateTime dtStart = startDate is DateTime
        ? startDate
        : DateTime.parse(startDate.toString());
    final DateTime dtEnd =
        endDate is DateTime ? endDate : DateTime.parse(endDate.toString());

    final String startDateStr =
        "${dtStart.year}-${dtStart.month.toString().padLeft(2, '0')}-${dtStart.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDateStr =
        "${dtEnd.year}-${dtEnd.month.toString().padLeft(2, '0')}-${dtEnd.day.toString().padLeft(2, '0')} 23:59:59";

    // notifyListeners();
    final results = await Future.wait([
      // Query 1: Get cancelled bills with sorting at database level
      db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("SECTION", isEqualTo: section)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get(),

      // Query 2: Get ALL completed bills in one query from root BILLS collection
      db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get(),
    ]);

    final cancelledSnapshot = results[0];
    final completedSnapshot = results[1];

    session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,SECTION=$section,STATUS=CANCELLED,ADDED_BY_DATE=$startDateStr to $endDateStr", cancelledSnapshot.docs.length);
    session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=COMPLETED,ADDED_BY_DATE=$startDateStr to $endDateStr", completedSnapshot.docs.length);

    // Build cancelled bills data with efficient processing
    List<Map<String, dynamic>> cancelledData = [];
    Set<String> cancelledCustomerIds = {};

    for (var doc in cancelledSnapshot.docs) {
      final data = doc.data();
      data['id'] = doc.id;

      // Exclude bills added by Sales Executive

      cancelledData.add(data);

      String customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if (customerId.isNotEmpty) {
        cancelledCustomerIds.add(customerId);
      }
    }

    // Resolve sections for completed bills with missing section field
    final extraSections =
        await _getSectionsForBills(completedSnapshot.docs, {});

    // Build Set of completed customer IDs for O(1) lookup with in-memory section filtering
    Set<String> completedCustomerIds = completedSnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>?;
          if (data == null) return false;

          // Exclude bills added by Sales Executive

          final sectionVal = data["SECTION"];
          final customerId = (data["CUSTOMER_ID"] ?? "").toString();
          if (sectionVal != null && sectionVal.toString().isNotEmpty) {
            return sectionVal == section;
          }
          final custSection = extraSections[customerId];
          return custSection == section;
        })
        .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet();

    // Filter cancelled bills that don't have completed counterparts
    // Since cancelledData is already sorted from database, maintain that order
    final filteredData = cancelledData
        .where((data) => !completedCustomerIds.contains(data["CUSTOMER_ID"]))
        .toList();

    isBuildingLoad = false;
    notifyListeners();
    return BuildingsSMData.fromEnquiries(filteredData, []);
    } finally {
      session.end();
    }
  }

  void collapseAllBuildings() {
    // notifyIsExpandingList(true);
    if (filterSalesBuildingsSMData == null ||
        filterSalesBuildingsSMData!.buildings.isEmpty) return;
    final updatedBuildings =
        filterSalesBuildingsSMData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
      });

      return MapEntry(
          key, building.copyWith(isExpanded: false, floors: updatedFloors));
    });

    filterSalesBuildingsSMData =
        filterSalesBuildingsSMData!.copyWith(buildings: updatedBuildings);
    // notifyIsExpandingList(false);
    notifyListeners();
  }

  String _searchQuery = '';

  void setSearchQuery(String query) {
    _searchQuery = query;
    filterBuildingsBySearchQuery(query);
  }

  void filterBuildingsBySearchQuery(String query) {
    if (query.trim().isEmpty || salesBuildingsSMData == null) {
      // Reset to original data if query is empty
      filterSalesBuildingsSMData = salesBuildingsSMData;
    } else {
      // Use the searchEnquiries method to filter data

      filterSalesBuildingsSMData = salesBuildingsSMData!.searchEnquiries(query);
    }

    // Recalculate buildingCustomerCount
    buildingCustomerCount = filterSalesBuildingsSMData?.buildings.values
            .fold<int>(0, (total, building) {
          return total +
              building.floors.values.fold<int>(0, (floorTotal, floor) {
                return floorTotal + floor.enquiries.length;
              });
        }) ??
        0;

    notifyListeners();
  }

  /// Change day or Route Function..........

  final List<String> routess = [
    'Route 108',
    'Route 201',
    'Route 305',
    'Route 417',
    'Route 523'
  ];

  final List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday'
  ];
  bool _isRouteTab = true;
  String _selectedRouteForChange = 'Route 108';
  String _selectedDay = 'Select Day';

  String get selectedRouteForChange => _selectedRouteForChange;
  String get selectedDay => _selectedDay;
  bool get isRouteTab => _isRouteTab;

  void setRoute(String route) {
    _selectedRouteForChange = route;
    notifyListeners();
  }

  void setDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }

  void setTab(bool isRoute) {
    _isRouteTab = isRoute;
    notifyListeners();
  }

  String _forChangeRoute = "Select Route";
  String get forChangeRoute => _forChangeRoute;
  clearChangeRoute() {
    _forChangeRoute = "Select Route";
    notifyListeners();
  }

  void forChangeRouteUpdate(String newRoute) {
    _forChangeRoute = newRoute;
    notifyListeners();
  }

  Future<void> updateRouteOrDay({
    required String buildingId,
    required bool isRouteUpdate,
    required String newValue,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateRouteOrDay',
    );
    try {
      final db = FirebaseFirestore.instance;

      final buildingFieldToUpdate = isRouteUpdate ? 'ROUTE' : 'DELIVERY_DAY';

      final customerFieldToUpdate =
          isRouteUpdate ? 'ROUTE_NUMBER' : 'DELIVERY_DAY';

      print('Updating ${isRouteUpdate ? "route" : "day"} to: $newValue');
      print('Building field: $buildingFieldToUpdate');
      print('Customer field: $customerFieldToUpdate');

      await db.collection('BUILDINGS').doc(buildingId).update({
        buildingFieldToUpdate: newValue,
      });

      final customersQuery = await db
          .collection('CUSTOMERS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .get();
      session.trackRead("CUSTOMERS", "BUILDING_ID=$buildingId", customersQuery.docs.length);

      final batch = db.batch();
      for (var doc in customersQuery.docs) {
        batch.update(doc.reference, {customerFieldToUpdate: newValue});
      }

      await batch.commit();
    } catch (e) {
      print('Error updating route or day: $e');
      rethrow;
    } finally {}
      session.end();
  }

  List<CustomerModel> salesmenCustomerList = [];

  Future<void> fetchCustomersSalseMen(String staffId, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersSalseMen',
    );
    try {
      salesmenCustomerList.clear();

      final customersRef = FirebaseFirestore.instance.collection("CUSTOMERS");
      QuerySnapshot querySnapshot;

      querySnapshot =
          await customersRef.where("ADDED_BY_ID", isEqualTo: staffId).get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        CustomerModel customer = CustomerModel.fromJson(data);
        salesmenCustomerList.add(customer);
      }

      notifyListeners();
    } catch (error) {
      print("Error fetching customers: $error");
    } finally {
      session.end();
    }
  }

  Future<void> loadCustomerForSalseMen(String staffId, String regionId) async {
    return fetchCustomersSalseMen(staffId, regionId);
  }

  /// Followup History for executive.....

  List<FollowupHistoryModel> followUpList = [];

  Future<void> getCustomerFollowUps(String customerId, bool executive) async {
    if (!executive) return;

    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerFollowUps',
    );
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();
      session.trackRead("CUSTOMERS", "CUSTOMER_ID=$customerId", querySnapshot.docs.length);

      followUpList.clear();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        final data = doc.data();

        List<dynamic> followupHistoryData = data['FOLLOWUP_HISTORY'] ?? [];

        followUpList = followupHistoryData.map<FollowupHistoryModel>((item) {
          return FollowupHistoryModel.fromJson(item);
        }).toList();

        followUpList.sort((a, b) => b.dateMilli.compareTo(a.dateMilli));
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching follow-ups: $e');
    } finally {
      session.end();
    }
  }

  /// Executive customer fetching ...................

  List<CustomerModel> customerListExecutive = [];
  List<CustomerModel> filteredCustomerListForExecutiveCurtomer = [];
  bool isSearchingForExecutive = false;

  Future<void> getCustomersExecutive(String staffId) async {
    isSearchingForExecutive = true;
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomersExecutive',
    );
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('ADDED_BY_ID', isEqualTo: staffId)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead("CUSTOMERS", "ADDED_BY_ID=$staffId,CUSTOMER_STATUS=ACTIVE", querySnapshot.docs.length);
      isSearchingForExecutive = true;
      customerListExecutive.clear();
      filteredCustomerListForExecutiveCurtomer.clear();

      for (var doc in querySnapshot.docs) {
        CustomerModel customer =
            CustomerModel.fromJson(doc.data() as Map<String, dynamic>);
        customerListExecutive.add(customer);
      }
      filteredCustomerListForExecutiveCurtomer =
          List.from(customerListExecutive);

      print('Total fetched: ${customerListExecutive.length}');
    } catch (e) {
      isSearchingForExecutive = false;
      print('Error fetching customer data: $e');
    } finally {
      session.end();
      isSearchingForExecutive = false;
      notifyListeners();
    }
  }

  void searchCustomersForExecutive(String query) {
    isSearchingForExecutive = query.isNotEmpty;

    if (query.isEmpty) {
      filteredCustomerListForExecutiveCurtomer =
          List.from(customerListExecutive);
    } else {
      filteredCustomerListForExecutiveCurtomer = customerListExecutive
          .where((customer) =>
              customer.customerName.toLowerCase().contains(query.toLowerCase()))
          .toList();

      filteredCustomerListForExecutiveCurtomer.sort((a, b) {
        final aName = a.customerName.toLowerCase();
        final bName = b.customerName.toLowerCase();
        final search = query.toLowerCase();

        if (aName.startsWith(search) && !bName.startsWith(search)) {
          return -1;
        } else if (!aName.startsWith(search) && bName.startsWith(search)) {
          return 1;
        }
        return aName.compareTo(bName);
      });
    }

    notifyListeners();
  }

  /// fetch notifications for salesmen

  List<NotificationModel> salesNotifications = [];
  Future<void> fetchNotificationsForSalesManager() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNotificationsForSalesManager',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('regionId') ?? '';

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where('NOTIFICATION_JOB_ROLE', arrayContains: "Sales Manager")
          .get();
      session.trackRead("NOTIFICATIONS", "NOTIFICATION_JOB_ROLE contains Sales Manager", querySnapshot.docs.length);
      salesNotifications.clear();
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List<String> regionIds =
            List<String>.from(data['NOTIFICATION_REGION_ID'] ?? []);

        if (regionIds.contains(regionId)) {
          NotificationModel notification = NotificationModel(
            data['NOTIFICATION_ID'] ?? '',
            data['NOTIFICATION_TITLE'] ?? '',
            data['NOTIFICATION_DESCRIPTION'] ?? '',
            (data['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            List<String>.from(data['NOTIFICATION_ROUTES'] ?? []),
          );
          salesNotifications.add(notification);
        }
      }

      salesNotifications.sort((a, b) =>
          (b.time ?? DateTime.now()).compareTo(a.time ?? DateTime.now()));

      notifyListeners();
    } catch (e) {
      print('Error fetching notifications: $e');
    } finally {
      session.end();
    }
  }

  String _changeSection = "";
  String get changeSection => _changeSection;

  String? currentRoute;
  String? currentSection;

  void initializeCurrentValues(String route, String section) {
    currentRoute = route;
    currentSection = section;
    _changeroutes = "";
    _changeSection = "";
    notifyListeners();
  }

  void setChangeRoutes(String route) {
    _changeroutes = route;
    String routeId = routeIdMap[route] ?? route;
    _selectedRouteId = routeId;
    print("Selected Route: $route");
    print("Route ID: $routeId");

    notifyListeners();
  }

  void setChangeSection(String section) {
    _changeSection = section;
    notifyListeners();
  }

  /// new function graph...........
  Future<void> fetchSalesGraphDataForSalesMen(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String addedById,
    String section,
  ) async {
    print(section);
    print("section123");

    isBuildingLoad = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesGraphDataForSalesMen',
    );
    try {
      // print(" fetchSalesGraphDataForSalesMen Called with:");
      // print("Start Date: $startDate");
      // print(" End Date: $endDate");
      // print("Route ID: $routeId");
      // print(" Route Number: $routeNumber");
      // print(" Region ID: $regionId");
      // print(" Added By ID: $addedById");
      String today = DateFormat('EEEE').format(startDate);
      final startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      print(today);
      print(regionId);
      print(section);
      print(routeNumber);
      print("routeNumber1122222");

      final results = await Future.wait([
        // Query 1: Get customers
        db
            .collection("CUSTOMERS")
            .where("DELIVERY_DAY", arrayContains: today)
            .where("REGION_ID", isEqualTo: regionId)
            .where("SECTION", isEqualTo: section)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .get(),

        // 2. Completed Bills - BILLS STATUS="COMPLETED" (no SECTION filter to reuse index)
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .get(),

        // 3. Cancelled Bills - BILLS STATUS="CANCELLED" (no SECTION filter to reuse index)
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .get(),

        // 4. Total Bottles - CUSTOMERS collection
        db
            .collection('CUSTOMERS')
            .where("DELIVERY_DAY", arrayContains: today)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", isEqualTo: section)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .aggregate(sum('DSR_BOTTLES'))
            .get(),

        // 5. Phone Orders Timestamp range
        db
            .collection('PHONE_ORDERS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // 6. Phone Orders String date range
        db
            .collection('PHONE_ORDERS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
            .get(),
      ]);

      // Results extract
      final totalCustomersSnapshot = results[0] as QuerySnapshot;
      final completedBillsSnapshot = results[1] as QuerySnapshot;
      final cancelledBillsSnapshot = results[2] as QuerySnapshot;
      final totalBottlesAggSnapshot = results[3] as AggregateQuerySnapshot;
      final phoneSnapTS =
          results.length > 4 ? (results[4] as QuerySnapshot) : null;
      final phoneSnapStr =
          results.length > 5 ? (results[5] as QuerySnapshot) : null;

      session.trackRead("CUSTOMERS", "DELIVERY_DAY=$today,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,SECTION=$section,CUSTOMER_STATUS=ACTIVE", totalCustomersSnapshot.docs.length);
      session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=COMPLETED,ADDED_BY_DATE=$startDateStr to $endDateStr", completedBillsSnapshot.docs.length);
      session.trackRead("BILLS", "REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,STATUS=CANCELLED,ADDED_BY_DATE=$startDateStr to $endDateStr", cancelledBillsSnapshot.docs.length);
      session.trackRead("CUSTOMERS", "DELIVERY_DAY=$today,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,SECTION=$section,CUSTOMER_STATUS=ACTIVE", 1); // For aggregate query, we can log as 1 since it's a single result
      session.trackRead("PHONE_ORDERS", "REGION_ID=$regionId,ADDED_DATE=$startDateStr to $endDateStr", phoneSnapStr?.docs.length ?? 0);
      session.trackRead("PHONE_ORDERS", "REGION_ID=$regionId,ADDED_DATE=$startDate to $endDate", phoneSnapTS?.docs.length ?? 0);  

      final Map<String, QueryDocumentSnapshot> phoneDocsMap = {};
      if (phoneSnapTS != null) {
        for (final doc in phoneSnapTS.docs) {
          phoneDocsMap[doc.id] = doc;
        }
      }
      if (phoneSnapStr != null) {
        for (final doc in phoneSnapStr.docs) {
          phoneDocsMap[doc.id] = doc;
        }
      }
      final allPhoneDocs = phoneDocsMap.values.toList();

      final salesManPhoneDocs = allPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) return false;
        final rNum = (data['ROUTE_NUMBER'] ??
                data['routeNumber'] ??
                data['ROUTE_ID'] ??
                data['routeId'] ??
                '')
            .toString();
        final pSection =
            (data['SECTION'] ?? data['section'] ?? data['STAFF_SECTION'] ?? '')
                .toString();
        final orderToId = (data['ORDER_TO_ID'] ??
                data['SALESMAN_ID'] ??
                data['STAFF_ID'] ??
                data['ASSIGNED_TO_ID'] ??
                data['ORDER_BY_ID'] ??
                '')
            .toString();

        bool routeMatches =
            rNum == routeNumber || rNum == routeId || rNum.isEmpty;
        bool sectionMatches =
            section.isEmpty || pSection.isEmpty || pSection == section;
        bool staffMatches =
            addedById.isEmpty || orderToId.isEmpty || orderToId == addedById;

        return (routeMatches || staffMatches) && sectionMatches;
      }).toList();

      int completedPhoneOrdersSalesMen = salesManPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
            .toString()
            .toUpperCase();
        return status == 'COMPLETED';
      }).length;

      int cancelledPhoneOrdersSalesMen = salesManPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
            .toString()
            .toUpperCase();
        return status == 'CANCELLED';
      }).length;

      int pendingPhoneOrdersSalesMen = salesManPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
            .toString()
            .toUpperCase();
        return status == 'PENDING' ||
            (status != 'COMPLETED' && status != 'CANCELLED');
      }).length;

      int totalPhoneOrdersSalesMen = completedPhoneOrdersSalesMen +
          pendingPhoneOrdersSalesMen +
          cancelledPhoneOrdersSalesMen;

      // Process customers data efficiently, converting totalCustomersSnapshot docs to maps
      List<Map<String, dynamic>> rawData =
          totalCustomersSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();

      final Map<String, Map<String, dynamic>> rawDataMap = {
        for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
      };

      // Resolve sections for completed/cancelled bills with missing section field
      final allBillsDocs = [
        ...completedBillsSnapshot.docs,
        ...cancelledBillsSnapshot.docs
      ];
      final extraSections =
          await _getSectionsForBills(allBillsDocs, rawDataMap);

      // Filter completed/cancelled bills by SECTION in-memory
      final completedBillsFiltered = completedBillsSnapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) return false;

        // Exclude bills added by Sales Executive

        final sectionVal = data["SECTION"];
        final customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (sectionVal != null && sectionVal.toString().isNotEmpty) {
          return sectionVal == section;
        }
        final custSection =
            rawDataMap[customerId]?["SECTION"] ?? extraSections[customerId];
        return custSection == section;
      }).toList();

      final cancelledBillsFiltered = cancelledBillsSnapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) return false;

        // Exclude bills added by Sales Executive

        final sectionVal = data["SECTION"];
        final customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (sectionVal != null && sectionVal.toString().isNotEmpty) {
          return sectionVal == section;
        }
        final custSection =
            rawDataMap[customerId]?["SECTION"] ?? extraSections[customerId];
        return custSection == section;
      }).toList();

      // Add any completed billed customer to rawData if missing
      for (final doc in completedBillsFiltered) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;
        if (isPhoneOrderDoc(data)) continue;
        final customerId = (data['CUSTOMER_ID'] ?? '').toString();
        if (customerId.isEmpty) continue;
        if (!rawDataMap.containsKey(customerId)) {
          final buildingId = data['BUILDING_ID'] as String? ?? '';
          final buildingName = data['BUILDING_NAME'] as String? ?? '';
          final dsrBottles =
              data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          final newItem = {
            'id': customerId,
            'CUSTOMER_ID': customerId,
            'BUILDING_ID': buildingId,
            'BUILDING_NAME': buildingName,
            'DSR_BOTTLES': dsrBottles,
          };
          rawDataMap[customerId] = newItem;
          rawData.add(newItem);
        }
      }

      // Add any cancelled billed customer to rawData if missing
      for (final doc in cancelledBillsFiltered) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;
        if (isPhoneOrderDoc(data)) continue;
        final customerId = (data['CUSTOMER_ID'] ?? '').toString();
        if (customerId.isEmpty) continue;
        if (!rawDataMap.containsKey(customerId)) {
          final buildingId = data['BUILDING_ID'] as String? ?? '';
          final buildingName = data['BUILDING_NAME'] as String? ?? '';
          final dsrBottles =
              data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          final newItem = {
            'id': customerId,
            'CUSTOMER_ID': customerId,
            'BUILDING_ID': buildingId,
            'BUILDING_NAME': buildingName,
            'DSR_BOTTLES': dsrBottles,
          };
          rawDataMap[customerId] = newItem;
          rawData.add(newItem);
        }
      }

      // ============ BUILDINGS CALCULATION ============
      Map<String, Set<String>> buildingCustomerMap = {};

      for (final item in rawData) {
        String buildingId = (item["BUILDING_ID"] ?? "").toString();
        String customerId = (item["CUSTOMER_ID"] ?? "").toString();

        if (buildingId.isNotEmpty && customerId.isNotEmpty) {
          if (!buildingCustomerMap.containsKey(buildingId)) {
            buildingCustomerMap[buildingId] = {};
          }
          buildingCustomerMap[buildingId]!.add(customerId);
        }
      }

      // 2. Completed customers
      Set<String> completedCustomerIds = completedBillsFiltered
          .where((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return !isPhoneOrderDoc(data);
          })
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return (data?["CUSTOMER_ID"] ?? "").toString();
          })
          .where((id) => id.isNotEmpty)
          .toSet();

      // 3. Cancelled customers
      Set<String> cancelledCustomerIds = cancelledBillsFiltered
          .where((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return !isPhoneOrderDoc(data);
          })
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            return (data?["CUSTOMER_ID"] ?? "").toString();
          })
          .where((id) => id.isNotEmpty && !completedCustomerIds.contains(id))
          .toSet();

      int completedBuildingsCount = 0;
      int cancelledBuildingsCount = 0;

      buildingCustomerMap.forEach((buildingId, customerIds) {
        bool allProcessed = customerIds.every((custId) =>
            completedCustomerIds.contains(custId) ||
            cancelledCustomerIds.contains(custId));
        bool atLeastOneCompleted =
            customerIds.any((custId) => completedCustomerIds.contains(custId));
        bool allCancelled = customerIds
            .every((custId) => cancelledCustomerIds.contains(custId));

        if (allProcessed && atLeastOneCompleted) {
          completedBuildingsCount++;
        } else if (allCancelled) {
          cancelledBuildingsCount++;
        }
      });

      totalBuildingsSalesMen = buildingCustomerMap.length;
      totalDeliveredBuildingSalesMen = completedBuildingsCount;
      totalCancelledBuildingsSalesMen = cancelledBuildingsCount;
      totalPendingBuildingSalesMen = totalBuildingsSalesMen -
          totalDeliveredBuildingSalesMen -
          totalCancelledBuildingsSalesMen;
      if (totalPendingBuildingSalesMen < 0) totalPendingBuildingSalesMen = 0;

      totalCustomersCountSalesMen = rawData.length;

      completedCustomersCountSalesMen = completedCustomerIds.length;

      cancelledCustomersCountSalesMen = cancelledCustomerIds.length;

      int pendingCustomersCountSalesMen = totalCustomersCountSalesMen -
          (completedCustomersCountSalesMen + cancelledCustomersCountSalesMen);
      if (pendingCustomersCountSalesMen < 0) pendingCustomersCountSalesMen = 0;

      // Calculate total expected bottles using rawData DSR_BOTTLES
      totalBottlesCountSalesMen = rawData.fold<num>(0, (p, e) {
        final value = e['DSR_BOTTLES'];
        if (value is int) return p + value;
        if (value is double) return p + value;
        if (value is num) return p + value;
        return p;
      }).toDouble();

      // Sum completed bottles in-memory
      double totalCompletedBottles = 0.0;
      for (final doc in completedBillsFiltered) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;
        final mainVal =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        final focVal = data['FOC_BOTTLES'] ?? 0;
        final mfocVal = data['M_FOC_BOTTLES'] ?? 0;

        if (mainVal is num)
          totalCompletedBottles += mainVal.toDouble();
        else if (mainVal is String)
          totalCompletedBottles += double.tryParse(mainVal) ?? 0.0;

        if (focVal is num)
          totalCompletedBottles += focVal.toDouble();
        else if (focVal is String)
          totalCompletedBottles += double.tryParse(focVal) ?? 0.0;

        if (mfocVal is num)
          totalCompletedBottles += mfocVal.toDouble();
        else if (mfocVal is String)
          totalCompletedBottles += double.tryParse(mfocVal) ?? 0.0;
      }
      totalCompletedBottlesCountSalesMen = totalCompletedBottles;

      // Sum cancelled bottles in-memory
      double totalCancelledBottles = 0.0;
      for (final doc in cancelledBillsFiltered) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;
        final customerId = (data['CUSTOMER_ID'] ?? '').toString();
        if (customerId.isNotEmpty &&
            completedCustomerIds.contains(customerId)) {
          continue;
        }
        final dsrBottles = data['DSR_BOTTLES'] as int? ?? 0;
        totalCancelledBottles += dsrBottles;
      }
      totalCancelledBottlesCountSalesMen = totalCancelledBottles;

      final Map<String, double> customerDeliveredBottles = {};
      for (final doc in completedBillsFiltered) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;
        final customerId = (data['CUSTOMER_ID'] ?? '').toString();
        if (customerId.isEmpty) continue;
        final value =
            data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
        double amt = 0.0;
        if (value is num)
          amt = value.toDouble();
        else if (value is String) amt = double.tryParse(value) ?? 0.0;
        customerDeliveredBottles[customerId] =
            (customerDeliveredBottles[customerId] ?? 0.0) + amt;
      }

      double pendingBottlesCountSalesMen = 0.0;
      for (final e in rawData) {
        final custId = (e['CUSTOMER_ID'] ?? e['id'] ?? '').toString();
        if (custId.isEmpty) continue;

        double dsrBottles = 0.0;
        final value = e['DSR_BOTTLES'];
        if (value is num)
          dsrBottles = value.toDouble();
        else if (value is String) dsrBottles = double.tryParse(value) ?? 0.0;

        if (completedCustomerIds.contains(custId)) {
          final delivered = customerDeliveredBottles[custId] ?? 0.0;
          if (dsrBottles > delivered) {
            pendingBottlesCountSalesMen += (dsrBottles - delivered);
          }
        } else if (!cancelledCustomerIds.contains(custId)) {
          pendingBottlesCountSalesMen += dsrBottles;
        }
      }
      totalPendingBottlesCountSalesMen = pendingBottlesCountSalesMen;
      totalPendingBottlesCount = pendingBottlesCountSalesMen;
      totalBottlesCountSalesMen = totalCompletedBottlesCountSalesMen +
          totalPendingBottlesCountSalesMen +
          totalCancelledBottlesCountSalesMen;

      buildingOverViewFromRouteSalesMen = [
        ChartData(
          delivered: totalDeliveredBuildingSalesMen,
          pending: totalPendingBuildingSalesMen,
          cancelled: totalCancelledBuildingsSalesMen,
        ),
      ];

      totalProgressItemsSalesMen = [
        totalCustomersCountSalesMen,
        totalBottlesCountSalesMen.toInt(),
        totalPhoneOrdersSalesMen,
        totalPetBottlesSalesMen,
      ];

      deliveredProgressItemsSalesMen = [
        completedCustomersCountSalesMen,
        totalCompletedBottlesCountSalesMen.toInt(),
        completedPhoneOrdersSalesMen,
        0,
      ];

      cancelledProgressItemsSalesMen = [
        cancelledCustomersCountSalesMen,
        totalCancelledBottlesCountSalesMen.toInt(),
        cancelledPhoneOrdersSalesMen,
        0,
      ];

      pendingProgressItemsSalesMen = [
        pendingCustomersCountSalesMen,
        pendingBottlesCountSalesMen.toInt(),
        pendingPhoneOrdersSalesMen,
        0,
      ];
    } catch (e) {
      print('Error fetching sales graph data: $e');
      rethrow;
    } finally {
      session.end();
      isBuildingLoad = false;
      notifyListeners();
    }
  }

  DateTime? routeFromDate;
  DateTime? routeToDate;

  void setRouteFromDate(DateTime? date) {
    routeFromDate = date;
    notifyListeners();
  }

  void setRouteToDate(DateTime? date) {
    routeToDate = date;
    notifyListeners();
  }

  void clearRouteDateRange() {
    routeFromDate = null;
    routeToDate = null;
    notifyListeners();
  }

  Future<Map<String, String>> _getSectionsForBills(
      List<QueryDocumentSnapshot> bills,
      Map<String, Map<String, dynamic>> activeCustomerMap) async {
    Map<String, String> extraCustomerSections = {};
    List<String> missingSectionCustomerIds = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_getSectionsForBills',
    );

    for (var doc in bills) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final sectionVal = data["SECTION"];
      final customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if ((sectionVal == null || sectionVal.toString().isEmpty) &&
          customerId.isNotEmpty) {
        if (!activeCustomerMap.containsKey(customerId) &&
            !missingSectionCustomerIds.contains(customerId)) {
          missingSectionCustomerIds.add(customerId);
        }
      }
    }

    if (missingSectionCustomerIds.isNotEmpty) {
      for (var i = 0; i < missingSectionCustomerIds.length; i += 30) {
        final chunk = missingSectionCustomerIds.sublist(
            i,
            i + 30 > missingSectionCustomerIds.length
                ? missingSectionCustomerIds.length
                : i + 30);
        try {
          final custSnap = await db
              .collection("CUSTOMERS")
              .where(FieldPath.documentId, whereIn: chunk)
              .get();
          session.trackRead("CUSTOMERS", "CUSTOMER_ID in $chunk", custSnap.docs.length);
          for (var doc in custSnap.docs) {
            final data = doc.data();
            final sect = (data["SECTION"] ?? "").toString();
            if (sect.isNotEmpty) {
              extraCustomerSections[doc.id] = sect;
            }
          }
        } catch (e) {
          print("Error fetching missing customer sections: $e");
        }
      }
    }
    session.end();
    return extraCustomerSections;
  }
}
