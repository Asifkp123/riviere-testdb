import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/myColors.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/locationModel.dart';
import '../../modalClass/modalClass.dart';

class SalesManagerMainProvider with ChangeNotifier {
  SalesManagerMainProvider() {
    getCustomersDetailsSalesManager();
    getAddCustomerCategory();
    getSalesExecutive();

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
    String categoryId = DateTime.now().millisecondsSinceEpoch.toString();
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
  Future<void> addCustomersBySalesManager() async {
    String customerId = DateTime.now().millisecondsSinceEpoch.toString();
    await getAddCustomerCategory();

    Map<String, dynamic> addCustomerDetails = {
      "CUSTOMER_ID": customerId,
      "ADDED_BY_NAME": 'sreerag',
      "ADDED_ADMIN_TYPE": 'SalesManager',
      "ADDED_BY_PHONE": '799123123',
      "BOTTLE_PRICE": '6.5',
      "REGION": 'DUBAI',
      "SAME_AS_MOBILE": isSameAsMobileTwo ? "YES" : "NO",
      "REGION_ID": '',
      "CUSTOMER_STATUS": 'ACTIVE',
      "ADDED_BY_DATE_MILLIS": customerId,
      "DELIVERY_DAY": customerDeliveryDayNameController.text,
      "ADDED_DATE": DateTime.now(),
      "CUSTOMER_CATEGORY": buttonName[selectedIndexCustomerTab],
      "ROUTE": customerRouteController.text,
      "ROUTE_ID": selectedRouteId,
      "NAME": customerName.text,
      "BACHELOR": isBachelor ? "YES" : "NO",
      "EXISTING_CUSTOMER": isExistingCustomer ? "YES" : "NO",
      "PHONE": customerMobileNumber.text,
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
    getCustomersDetailsSalesManager();
    notifyListeners();
  }

  // Get Customer details...........
  List<CustomerDetailsSalesManager> customersListSalesManager = [];

  Future<void> getCustomersDetailsSalesManager() async {
    try {
      var snapshot = await db.collection("CUSTOMERS").get();

      if (snapshot.docs.isNotEmpty) {
        customersListSalesManager.clear();

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();
          FieldValue.serverTimestamp();
          customersListSalesManager.add(CustomerDetailsSalesManager(
            customerId: data["CUSTOMER_ID"],
            customerCategoryName: data["CUSTOMER_CATEGORY"],
            customerCategoryId: data["CUSTOMER_CATEGORY_ID"],
            customerRoute: data["ROUTE"],
            customerName: data["NAME"],
            customerBachelor: data["BACHELOR"],
            existingCustomer: data["EXISTING_CUSTOMER"],
            customerMobileNumber: data["PHONE"],
            customerWhatsappNumber: data["WHATSAPP_NUMBER"],
            customerEmail: data["EMAIL"],
            customerLocation: data["LOCATION"],
            customerBuildingName: data["BUILDING_NAME"],
            customerBuildingNumber: data["BUILDING_NUMBER"],
            customerDeliveryDate: data["DELIVERY_DATE"],
            customerFloorNumber: data["FLOOR"],
            customerRoomNumber: data["ROOM"],
            customerBuildingLocation: data["BUILDING_LOCATION"],
            customerLatitude: data["LATITUDE"],
            customerLongitude: data["LONGITUDE"],
            customerStreetName: data["STREET_NAME"],
            customerMainRoad: data["MAIN_RODE"],
            customerLandmark: data["LANDMARK"],
            // Corporate, Shop, Customer and Shop specific fields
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

  // validate and save ............
  void validateAndSave(BuildContext context) async {
    if (customerName.text.isEmpty ||
        customerMobileNumber.text.isEmpty ||
        customerLocationController.text.isEmpty ||
        customerBuildingLocationController.text.isEmpty ||
        customerRouteController.text.isEmpty ||
        customerBuildingNameController.text.isEmpty ||
        customerStreetName.text.isEmpty ||
        customerLandmark.text.isEmpty ||
        customerCompanyPhoneNumber.text.isEmpty ||
        customerAuthorityName.text.isEmpty ||
        customerDesignation.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all the required details before saving.'),
          backgroundColor: redF0303,
        ),
      );
      return;
    }

    await addCustomersBySalesManager();
    clearAllCustomerData();
    back(context);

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

  void validateAndSaveNormal(BuildContext context) async {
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

    await addCustomersBySalesManager();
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
  List<StaffDetailsClass> salesExecutiveList = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> getSalesExecutive() async {
    try {
      _isLoading = true;
      notifyListeners();

      salesExecutiveList.clear();

      var datas = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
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

          StaffDetailsClass staff = StaffDetailsClass(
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
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",
          );

          salesExecutiveList.add(staff);
        }
      } else {
        print("No Sales Executive records found in Firebase");
      }
    } catch (e) {
      print("Error fetching Sales Executive details: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

// get saleseExecutive Enquiry.......

  List<EnquiryModel> salesExecutiveEnquiryList = [];

  // Date Format Function (Convert DateTime to "day/month/year" format)
  String formatDate(DateTime date) {
    return DateFormat('d/M/yyyy').format(date);
  }

  Future<void> getSalesExecutiveEnquiry(String staffId,String status) async {
    salesExecutiveEnquiryList.clear();

    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: status)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      salesExecutiveEnquiryList.clear();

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

        salesExecutiveEnquiryList.add(EnquiryModel(
          element.id,
          map["CUSTOMER_CATEGORY"] ?? "",
          map["BUILDING_NAME"] ?? "",
          map["NAME"] ?? "",
          map["PHONE"] ?? "",
          map["CUSTOMER_ID"] ?? "",
          map["ROUTE"] ?? "",
          map["BUILDING_NUMBER"] ?? "",
          map["DND_STATUS"] ?? "",
          map["ENQUIRY_STATUS"] ?? '',
          map["FOLLOWUP_STATUS"] ?? '',
          map["ROOM_NUMBER"] ?? '',
          map["FLOOR"] ?? '',
          map["REQUIRED_BOTTLES"] ?? 0,
          map["BOTTLE_PRIZE"] ?? 0,
          enquiryDate,
          followUpDate,
        ));
      }
    }
    notifyListeners();
  }
  int salesCount = 0; // New variable for sales count
  int followUpCount = 0; // New variable for follow-up count
  int enruiries = 0; // New variable for follow-up count
  Future<void> getExecutiveCounts(String staffId) async {
    // Get SALE count
    QuerySnapshot salesSnapshot = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .get();

    salesCount = salesSnapshot.docs.length;

    // Get FOLLOW_UP count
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

    enruiries = enruiriesSnapShot.docs.length;




    notifyListeners();
  }
}
