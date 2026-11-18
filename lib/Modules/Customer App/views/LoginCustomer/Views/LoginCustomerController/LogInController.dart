import 'dart:async';
import 'dart:developer' as dev;
import 'dart:io';
import 'dart:math';

import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart' as MaterialColors;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/my_functions.dart';
import '../../../../../../updateScreen.dart';
import '../../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Admin(web)/controllers/admin_web_controller.dart';
import '../../../../../Admin(web)/views/LoginScreen/loginScreen.dart';
import '../../../../../Admin(web)/views/homeScreen/home_screen.dart';
import '../../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../../Sales Executive/controller/authProviderForSE.dart';
import '../../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../Customer Controller/subscriberController.dart';
import '../../../../Models/subscribedCustomerModel.dart';
import '../../../GuestCustomer/Views/Subscription/Views/subscribe_details_screen.dart';
import '../../../Login Screen/getOtpScreen.dart';
import '../../../Login Screen/otpScreen.dart';
import '../../../SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../../../SubscriberCustomer/Profile/switchAccountScreen.dart';

class LoginProvider extends ChangeNotifier {
  //LogIn home screen coupon expiry change container
  FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRootReference = FirebaseDatabase.instance.ref();

  LoginProvider() {
    dev.log("LoginProvider initialized");
    getPackageName();
    getAppVersion();
    lockApp();
    fixedOtpChecking();
    // firbaseOtpHeader();
  }

  void lockApp() {
    mRootReference.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions =
            map[!Platform.isIOS ? 'CUSTOMER_VERSION' : 'iOSVersion']
                .toString()
                .split(',');
        print(versions);
        print("${appVersion}app version22222");
        if (!versions.contains(appVersion)) {
          String ADDRESS =
              map[!Platform.isIOS ? 'ADDRESS' : 'ADDRESS_iOS'].toString();
          String button = map['BUTTON'].toString();
          String text = map['TEXT'].toString();
          runApp(MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Update(
              ADDRESS: ADDRESS,
              button: button,
              text: text,
            ),
          ));
        }
      }
    });
  }

  String? appVersion;
  String currentVersion = '';
  String buildNumber = "";
  Future<void> getAppVersion() async {
    PackageInfo.fromPlatform().then((value) {
      currentVersion = value.version;
      buildNumber = value.buildNumber;
      appVersion = buildNumber;
      print("${appVersion}edfesappversion111111");

      notifyListeners();
    });
  }

  String? packageName;

  Future<void> getPackageName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    packageName = packageInfo.packageName;
    notifyListeners();
    print("$packageName  packagenameee");
  }

  int number = 25;

  void updateNumber(int newValue) {
    number = newValue;
    notifyListeners();
  }

  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

  // loginx app day selection...
  String _selectedDay = '';

  String get selectedDay => _selectedDay;

  void selectDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }

  // sub app day selection...
  String _selectedDaySubApp = '';

  String get selectedDaySubApp => _selectedDaySubApp;

  void selectDaySubApp(String day) {
    _selectedDaySubApp = day;
    notifyListeners();
  }

  bool isSameAsMobileCA = false;

  void toggleSameAsMobileNumber(bool value) {
    isSameAsMobileCA = value;
    if (isSameAsMobileCA) {
      if (mobileNumberController.text.isNotEmpty) {
        whatsappNumberController.text = mobileNumberController.text;
      }
      whatsAppCountryCode = primaryCountryCode;
      whatsAppCountryCodeISO = primaryCountryCodeISO;
    } else {
      whatsappNumberController.clear();
    }

    notifyListeners();
  }

  void updateWhatsAppNumber(String value) {
    whatsappNumberController.text = value;
    notifyListeners();
  }

  ///registerCustomer

  final customerNameController = TextEditingController();
  final customerEmailController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final secondaryNumberController = TextEditingController();
  List<TextEditingController> additionalPhoneControllers = [];

  bool addPhoneField() {
    bool canAdd = true;
    if (additionalPhoneControllers.isEmpty) {
      if (secondaryNumberController.text.trim().isEmpty) {
        canAdd = false;
      }
    } else {
      if (additionalPhoneControllers.last.text.trim().isEmpty) {
        canAdd = false;
      }
    }

    if (!canAdd) {
      return false;
    }

    if (additionalPhoneControllers.length < 4) {
      additionalPhoneControllers.add(TextEditingController());
      additionalCountryCodes.add('+971');
      additionalCountryCodesISO.add('AE');
      notifyListeners();
      return true;
    }
    return false;
  }

  void removePhoneField(int index) {
    if (index >= 0 && index < additionalPhoneControllers.length) {
      additionalPhoneControllers[index].dispose();
      additionalPhoneControllers.removeAt(index);
      if (index < additionalCountryCodes.length) {
        additionalCountryCodes.removeAt(index);
      }
      if (index < additionalCountryCodesISO.length) {
        additionalCountryCodesISO.removeAt(index);
      }
      notifyListeners();
    }
  }

  final whatsappNumberController = TextEditingController();
  final regionController = TextEditingController();
  final buildingNameController = TextEditingController();
  final buildingNumberController = TextEditingController();
  final floorController = TextEditingController();
  final roomNumberController = TextEditingController();
  final referralCodeController = TextEditingController();

  TextEditingController customerLocationCt = TextEditingController();

  // Building location (map pin)
  final buildingLocationController = TextEditingController();
  double buildingLocationLatitude = 0.0;
  double buildingLocationLongitude = 0.0;
  final streetNameController = TextEditingController();
  final mainRoadController = TextEditingController();
  final landmarkController = TextEditingController();

  void pickBuildingLocation(double lat, double lng, String address) {
    buildingLocationLatitude = lat;
    buildingLocationLongitude = lng;
    buildingLocationController.text = address;
    notifyListeners();
  }
  TextEditingController enquiryCustomerDeliveryDayCt = TextEditingController();
  List<String> selectedDeliveryDays = [];
  void setSelectedDeliveryDays() {
    if (enquiryCustomerDeliveryDayCt.text.isNotEmpty) {
      selectedDeliveryDays = enquiryCustomerDeliveryDayCt.text
          .split(",")
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    } else {
      selectedDeliveryDays = [];
    }
    notifyListeners();
  }
  List<DeliveryModel> deliveryDayList = [];
  void pickWeekkk(DeliveryModel selectedDay) {
    if (selectedDeliveryDays.contains(selectedDay.day)) {
      selectedDeliveryDays.remove(selectedDay.day);
    } else {
      selectedDeliveryDays.add(selectedDay.day);
    }
    enquiryCustomerDeliveryDayCt.text = selectedDeliveryDays.join(", ");
    notifyListeners();
  }
  void toggleSelectAllDays(List<DeliveryModel> allDays) {
    if (selectedDeliveryDays.length == allDays.length) {
      // If all selected → clear all
      selectedDeliveryDays.clear();
    } else {
      // Otherwise select all
      selectedDeliveryDays = allDays.map((e) => e.day).toList();
    }

    enquiryCustomerDeliveryDayCt.text = selectedDeliveryDays.join(", ");

    notifyListeners();
  }

  Future<void> fetchDeliveryDays() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection("DEFAULTS")
          .doc("DELIVERY_DAYS")
          .get();

      if (doc.exists) {
        deliveryDayList.clear();
        print("Document found: ${doc.data()}");
        final List<dynamic> fetchedDays = doc.data()?['DELIVERY_DAYS'] ?? [];

        if (fetchedDays.isNotEmpty) {
          deliveryDayList =
              fetchedDays.map((e) => DeliveryModel(day: e.toString())).toList();
          // print("Mapped Days: ${deliveryDayList.map((e) => e.day).toList()}");
        } else {
          // print("No 'DELIVERY_DAYS' array found or it's empty.");
        }
      } else {
        // print("Document 'DELIVERY_DAYS' not found.");
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching DELIVERY_DAYS: $e");
    }
  }
  // List<LocationModel> locationList = [];
  // List<LocationModel> filteredLocationList = [];
  // bool isLocationLoading = false;
  // //fetch locations
  // Future<void> fetchLocation(String identifier) async {
  //   try {
  //     if (identifier.isEmpty) {
  //       dev.log("Identifier is empty");
  //       return;
  //     }

  //     isLocationLoading = true;
  //     notifyListeners();
  //     filteredLocationList.clear();
  //     locationList.clear();

  //     // Parse piped identifier (handles both single value and piped ID|Name)
  //     final parts = identifier.split('|');
  //     final String targetId = parts[0].trim().toLowerCase();
  //     final String targetName =
  //         (parts.length > 1 ? parts[1] : parts[0]).trim().toLowerCase();

  //     dev.log("Fetching for  ID: $targetId | Name: $targetName");

  //     // Robust Query: Try both String and Integer for route number to handle type inconsistencies
  //     final QuerySnapshot querySnapshot = await db
  //         .collection("LOCATIONS")
  //         .where("LOCATION_ROUTE_ID", isEqualTo: targetId).get();

  //     if (querySnapshot.docs.isNotEmpty) {
  //       locationList = querySnapshot.docs.where((doc) {
  //         final data = doc.data() as Map<String, dynamic>;
  //         String locRegion = data["LOCATION_REGION"]?.toString() ?? "";
  //         String locRegionId = data["LOCATION_REGION_ID"]?.toString() ?? "";

  //         // Match against EITHER provided ID OR provided Name
  //         return locRegion.trim().toLowerCase() == targetName ||
  //             locRegionId.trim().toLowerCase() == targetId ||
  //             locRegion.trim().toLowerCase() == targetId;
  //       }).map((doc) {
  //         final data = doc.data() as Map<String, dynamic>;
  //         return LocationModel(
  //           data["LOCATION_ID"]?.toString() ?? "",
  //           data["LOCATION_NAME"]?.toString() ?? "",
  //           data["LOCATION_REGION"]?.toString() ?? "",
  //           data["LOCATION_ROUTE"]?.toString() ?? "",
  //         );
  //       }).toList();

  //       debugPrint(
  //           "Raw route total: ${querySnapshot.docs.length} | Matches: ${locationList.length}");
  //     } else {
  //       locationList = [];
  //       debugPrint("No locations found for route: $route");
  //     }

  //     // ✅ Print count
  //     debugPrint("Final Location count: ${locationList.length}");

  //     filteredLocationList = locationList;
  //   } catch (error) {
  //     debugPrint("Error fetching locations: $error");
  //   } finally {
  //     isLocationLoading = false;
  //     notifyListeners();
  //   }
  // }

  bool registerLoad = false;

  void setRegisterLoad(bool value) {
    registerLoad = value;
    notifyListeners();
  }

  // setSelectedLocation() {
  //   debugPrint("dddddddddddddd ${customerLocationCt.text}");
  //   filteredLocationList = locationList
  //       .where((location) => location.locationName
  //           .toLowerCase()
  //           .contains(customerLocationCt.text.toLowerCase()))
  //       .toList();
  //   notifyListeners();
  // }

  String primaryCountryCode = '+971';
  String primaryCountryCodeISO = 'AE';
  String whatsAppCountryCode = '+971';
  String whatsAppCountryCodeISO = 'AE';

  String secondaryCountryCode = '+971';
  String secondaryCountryCodeISO = 'AE';

  List<String> additionalCountryCodes = [];
  List<String> additionalCountryCodesISO = [];

  String getIsoFromDialCode(String dialCode) {
    String cleanCode = dialCode.replaceAll('+', '').trim();
    if (cleanCode == '971') return 'AE';
    if (cleanCode == '91') return 'IN';
    return 'AE';
  }

  Map<String, String> parsePhoneAndDialCode(String fullPhone) {
    String clean = fullPhone.trim();
    if (clean.startsWith('+971')) {
      return {'dialCode': '+971', 'number': clean.substring(4)};
    } else if (clean.startsWith('971')) {
      return {'dialCode': '+971', 'number': clean.substring(3)};
    } else if (clean.startsWith('+91')) {
      return {'dialCode': '+91', 'number': clean.substring(3)};
    } else if (clean.startsWith('91')) {
      return {'dialCode': '+91', 'number': clean.substring(2)};
    }
    return {'dialCode': '+971', 'number': clean};
  }

  void setPrimaryCountryCode(String code, String iso) {
    primaryCountryCode = code;
    primaryCountryCodeISO = iso;
    if (isSameAsMobileCA) {
      whatsAppCountryCode = code;
      whatsAppCountryCodeISO = iso;
    }
    notifyListeners();
  }

  void setWhatsAppCountryCode(String code, String iso) {
    whatsAppCountryCode = code;
    whatsAppCountryCodeISO = iso;
    notifyListeners();
  }

  void setSecondaryCountryCode(String code, String iso) {
    secondaryCountryCode = code;
    secondaryCountryCodeISO = iso;
    notifyListeners();
  }

  void setAdditionalCountryCode(int index, String code, String iso) {
    if (index >= 0 && index < additionalCountryCodes.length) {
      additionalCountryCodes[index] = code;
    }
    if (index >= 0 && index < additionalCountryCodesISO.length) {
      additionalCountryCodesISO[index] = iso;
    }
    notifyListeners();
  }

  void clearCARegistration(BuildContext context) {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);
    customerNameController.clear();
    customerEmailController.clear();
    mobileNumberController.clear();
    secondaryNumberController.clear();
    for (var controller in additionalPhoneControllers) {
      controller.dispose();
    }
    additionalPhoneControllers.clear();
    additionalCountryCodes.clear();
    additionalCountryCodesISO.clear();
    whatsappNumberController.clear();
    regionController.clear();
    buildingNameController.clear();
    floorController.clear();
    roomNumberController.clear();
    referralCodeController.clear();
    referralCodeController.clear();
    isSameAsMobileCA = false;
    custPro.selectedRegionId = "";
    buildingNumberController.clear();
    customerLocationCt.clear();
    buildingLocationController.clear();
    buildingLocationLatitude = 0.0;
    buildingLocationLongitude = 0.0;
    streetNameController.clear();
    mainRoadController.clear();
    landmarkController.clear();
    whatsAppCountryCode = '+971';
    whatsAppCountryCodeISO = 'AE';
    primaryCountryCode = '+971';
    primaryCountryCodeISO = 'AE';
    secondaryCountryCode = '+971';
    secondaryCountryCodeISO = 'AE';
    notifyListeners();
  }

  Future<void> registerCustomer(BuildContext context) async {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);

    String customerName = customerNameController.text.trim();
    String customerEmail = customerEmailController.text.trim();
    String mobileNumber = mobileNumberController.text.trim();
    String secondaryNumber = secondaryNumberController.text.trim();
    String whatsappNumber = whatsappNumberController.text.trim();
    // String whatsappNumber =
    //     isSameAsMobileCA ? mobileNumber : whatsappNumberController.text.trim();

    String countryCode = primaryCountryCode;
    String whatsAppCode = whatsAppCountryCode;
    List<String> customerPhoneNumbers = [];
    if (secondaryNumber.isNotEmpty) {
      customerPhoneNumbers.add("$secondaryCountryCode$secondaryNumber");
    }
    for (int i = 0; i < additionalPhoneControllers.length; i++) {
      String num = additionalPhoneControllers[i].text.trim();
      if (num.isNotEmpty) {
        String code = i < additionalCountryCodes.length ? additionalCountryCodes[i] : '+971';
        customerPhoneNumbers.add("$code$num");
      }
    }

    String region = custPro.regionController.text.trim();
    String buildingName = buildingNameController.text.trim();
    String floor = floorController.text.trim();
    String roomNumber = roomNumberController.text.trim();
    String referralCode = referralCodeController.text.trim();
    String regionId = custPro.selectedRegionId;

    Future<bool> checkNumberExist(String mobileNumber) async {
      final snapshot = await db
          .collection('CUSTOMERS')
          .where('CUSTOMER_PHONE', isEqualTo: mobileNumber)
          .get();
      return snapshot.docs.isNotEmpty;
    }

    // Check if number already exists
    bool numberExists = await checkNumberExist(mobileNumber);
    if (numberExists) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Phone number already registered. Please log in."),
        duration: Duration(milliseconds: 3000),
      ));
      return;
    }

    // Set loading state
    setRegisterLoad(true);

    try {
      // Generate a unique customer ID
      String customerId =
          'CT${DateTime.now().millisecondsSinceEpoch.toString()}';

      // Create customer data map
      Map<String, dynamic> customerMap = {
        "CUSTOMER_ID": customerId,
        "CUSTOMER_STATUS": "ACTIVE",
        "ADDED_DATE": Timestamp.now(), // Use Firestore's Timestamp
        "ADDED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,

        // User info
        "CUSTOMER_NAME": customerName,
        "NAME_SEARCH": customerName.toLowerCase(),
        "CUSTOMER_EMAIL": customerEmail,
        "CUSTOMER_PHONE": mobileNumber,
        "SAME_AS_MOBILE": isSameAsMobileCA,
        "WHATSAPP_NUMBER": whatsappNumber,
        "COUNTRY_CODE": countryCode,
        "WHATSAPP_COUNTRY_CODE": whatsAppCode,
        "CUSTOMER_PHONE_NUMBERS": customerPhoneNumbers,
       "DELIVERY_DAY" :selectedDeliveryDays,
        // Location info
        "REGION": region,
        "REGION_ID": regionId,
        "BUILDING_NAME": buildingName,
        "BUILDING_NAME_SEARCH": buildingName.toLowerCase(),
        "FLOOR": floor,
        "ROOM_NUMBER": roomNumber,
        "BUILDING_NUMBER": buildingNumberController.text.trim(),
        "LOCATION": customerLocationCt.text.trim(),
        "BUILDING_LOCATION": buildingLocationController.text.trim(),
        "LATITUDE": buildingLocationLatitude,
        "LONGITUDE": buildingLocationLongitude,
        "STREET_NAME": streetNameController.text.trim(),
        "MAIN_ROAD": mainRoadController.text.trim(),
        "LANDMARK": landmarkController.text.trim(),

        // Additional info
        "REFERRAL_CODE": referralCode,
        'LOGIN_USER_TYPE': 'CUSTOMER',
        'NEW_REGISTERED': 'TRUE'
      };

      // Add data to Firestore
      dev.log("CUSTOMER ID ||$customerId");

      await FirebaseFirestore.instance
          .collection("CUSTOMERS")
          .doc(customerId)
          .set(customerMap, SetOptions(merge: true));

      // Migrate any guest cart items to the new customer ID
      try {
        final SharedPreferences prefsForGuest =
            await SharedPreferences.getInstance();
        final String? guestId = prefsForGuest.getString('guestId');
        if (guestId != null && guestId.isNotEmpty) {
          final cartSnapshot = await FirebaseFirestore.instance
              .collection('CART')
              .where('CUSTOMER_ID', isEqualTo: guestId)
              .get();
          if (cartSnapshot.docs.isNotEmpty) {
            final WriteBatch cartBatch =
                FirebaseFirestore.instance.batch();
            for (final doc in cartSnapshot.docs) {
              cartBatch.update(
                  doc.reference, {'CUSTOMER_ID': customerId});
            }
            await cartBatch.commit();
            dev.log(
                'Migrated ${cartSnapshot.docs.length} guest cart item(s) from $guestId → $customerId');
          }
          // Clear the guest ID now that the user is registered
          await prefsForGuest.remove('guestId');
        }
      } catch (e) {
        print('Error migrating guest cart during registration: $e');
      }

      // Success message
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.green,
        content: Text("Registration successful! Sending OTP..."),
        duration: Duration(milliseconds: 3000),
      ));

      // Call the OTP function
      await getOtpApi(whatsappNumber, customerId, customerName, context);
    } catch (e) {
      print("Error during registration: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Registration failed. Please try again."),
        duration: Duration(milliseconds: 3000),
      ));
    } finally {
      // Hide loading indicator
      setRegisterLoad(false); // Reset loading state using provider
    }
  }

  void fetchToEditCustomer(SubscribedCustomerModel c) {
    customerNameController.text = c.name != '_' ? c.name : '';
    customerEmailController.text = c.email != '_' ? c.email : '';
    mobileNumberController.text = c.phone != '_' ? c.phone : '';

    // Secondary phone number
    if (c.phoneNumbers.isNotEmpty) {
      var parsed = parsePhoneAndDialCode(c.phoneNumbers[0].toString());
      secondaryCountryCode = parsed['dialCode']!;
      secondaryCountryCodeISO = getIsoFromDialCode(secondaryCountryCode);
      secondaryNumberController.text = parsed['number']!;
    } else {
      secondaryCountryCode = '+971';
      secondaryCountryCodeISO = 'AE';
      secondaryNumberController.clear();
    }

    // Clear existing additional controllers
    for (var controller in additionalPhoneControllers) {
      controller.dispose();
    }
    additionalPhoneControllers.clear();
    additionalCountryCodes.clear();
    additionalCountryCodesISO.clear();

    // Add additional controllers for phone numbers beyond secondary
    if (c.phoneNumbers.length > 1) {
      for (int i = 1; i < c.phoneNumbers.length; i++) {
        var parsed = parsePhoneAndDialCode(c.phoneNumbers[i].toString());
        var controller = TextEditingController(text: parsed['number']!);
        additionalPhoneControllers.add(controller);
        additionalCountryCodes.add(parsed['dialCode']!);
        additionalCountryCodesISO.add(getIsoFromDialCode(parsed['dialCode']!));
      }
    }

    whatsappNumberController.text = c.whatsApp != '_' ? c.whatsApp : '';
    primaryCountryCode = c.countryCode != '_' ? c.countryCode : '+971';
    primaryCountryCodeISO = getIsoFromDialCode(primaryCountryCode);
    whatsAppCountryCode = c.whatsAppCountryCode != '_' && c.whatsAppCountryCode != 'null' ? c.whatsAppCountryCode : (c.countryCode != '_' ? c.countryCode : '+971');
    whatsAppCountryCodeISO = getIsoFromDialCode(whatsAppCountryCode);
    buildingNameController.text = c.buildingName != '_' ? c.buildingName : '';
    buildingNumberController.text =
        c.buildingNumber != '_' ? c.buildingNumber : '';
    buildingLocationController.text =
        c.buildingLocation != '_' ? c.buildingLocation : '';
    buildingLocationLatitude = c.latitude;
    buildingLocationLongitude = c.longitude;
    customerLocationCt.text = c.location != '_' ? c.location : '';
    streetNameController.text = c.streetName != '_' ? c.streetName : '';
    mainRoadController.text = c.mainRoad != '_' ? c.mainRoad : '';
    landmarkController.text = c.landmark != '_' ? c.landmark : '';
    floorController.text = c.floor != '_' ? c.floor : '';
    roomNumberController.text = c.roomNumber != '_' ? c.roomNumber : '';
    regionController.text = c.region != '_' ? c.region : '';
    isSameAsMobileCA = c.isSameAsMobile ?? false;
    referralCodeController.text = c.referralCode != '_' ? c.referralCode : '';
    enquiryCustomerDeliveryDayCt.text = c.serviceDay != '_' ? c.serviceDay : '';
    setSelectedDeliveryDays();
    notifyListeners();
  }

  Future<void> editCustomer(BuildContext context) async {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);
    String oldPhone = custPro.customer.phone;
    String newPhone = mobileNumberController.text.trim();

    if (oldPhone != newPhone) {
      await getOtpApiForEditProfile(newPhone, custPro.customer.customerId, custPro.customer.name, context);
    } else {
      await updateCustomerData(context);
    }
  }

  Future<void> updateCustomerData(BuildContext context) async {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);
    final subScriberPro =
        Provider.of<SubscriberProvider>(context, listen: false);

    String customerName = customerNameController.text.trim();
    String region = custPro.regionController.text.trim();
    String regionId = custPro.selectedRegionId;

    setRegisterLoad(true);

    try {
      List<String> customerPhoneNumbers = [];
      if (secondaryNumberController.text.trim().isNotEmpty) {
        customerPhoneNumbers.add("$secondaryCountryCode${secondaryNumberController.text.trim()}");
      }
      for (int i = 0; i < additionalPhoneControllers.length; i++) {
        String num = additionalPhoneControllers[i].text.trim();
        if (num.isNotEmpty) {
          String code = i < additionalCountryCodes.length ? additionalCountryCodes[i] : '+971';
          customerPhoneNumbers.add("$code$num");
        }
      }

      Map<String, dynamic> updatedMap = {
        "CUSTOMER_NAME": customerName,
        "NAME_SEARCH": customerName.toLowerCase(),
        "CUSTOMER_EMAIL": customerEmailController.text.trim(),
        "CUSTOMER_PHONE": mobileNumberController.text.trim(),
        "WHATSAPP_NUMBER": whatsappNumberController.text.trim(),
        "COUNTRY_CODE": primaryCountryCode,
        "WHATSAPP_COUNTRY_CODE": whatsAppCountryCode,
        "SAME_AS_MOBILE": isSameAsMobileCA,
        "CUSTOMER_PHONE_NUMBERS": customerPhoneNumbers,
        "REGION": region,
        "REGION_ID": regionId,
        "BUILDING_NAME": buildingNameController.text.trim(),
        "BUILDING_NAME_SEARCH":
            buildingNameController.text.trim().toLowerCase(),
        "BUILDING_NUMBER": buildingNumberController.text.trim(),
        "FLOOR": floorController.text.trim(),
        "ROOM_NUMBER": roomNumberController.text.trim(),
        "LOCATION": customerLocationCt.text.trim(),
        "BUILDING_LOCATION": buildingLocationController.text.trim(),
        "LATITUDE": buildingLocationLatitude,
        "LONGITUDE": buildingLocationLongitude,
        "STREET_NAME": streetNameController.text.trim(),
        "MAIN_ROAD": mainRoadController.text.trim(),
        "LANDMARK": landmarkController.text.trim(),
        "REFERRAL_CODE": referralCodeController.text.trim(),
        "DELIVERY_DAY": selectedDeliveryDays,
      };

      final docRef = FirebaseFirestore.instance
          .collection("CUSTOMERS")
          .doc(custPro.customer.customerId);

      await docRef.set(updatedMap, SetOptions(merge: true));

      final updatedDoc = await docRef.get();

      if (!updatedDoc.exists) {
        throw Exception("Customer document not found after update.");
      }

      Map<String, dynamic> map = updatedDoc.data()!;
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String name              = map['CUSTOMER_NAME'] ?? '';
      String id                = updatedDoc.id;
      String custId            = map['CUSTOMER_ID'] ?? '';
      String phone             = map['CUSTOMER_PHONE'] ?? '';
      String registerType      = map['NEW_REGISTERED'] ?? '';
      String whatsAppNumber    = map['WHATSAPP_NUMBER'] ?? '';
      String fetchedRegion     = map['REGION'] ?? '';
      String fetchedRegionId   = map['REGION_ID'] ?? '';
      String dndStatus         = map['DND_STATUS'] ?? '';
      String vacationStatus    = map['VACATION_STATUS'] ?? '';
      String buildingLocation  = map['BUILDING_LOCATION'] ?? '';
      String imageUrl          = map['CUSTOMER_IMAGE'] ?? '';
      String routeNo           = map['ROUTE_NUMBER'] ?? '';

      await prefs.setString('customerId', custId);
      await prefs.setString('customerPhone', phone);
      await prefs.setString('customerName', name);
      await prefs.setString('region', fetchedRegion);
      await prefs.setString('registerType', registerType);
      await prefs.setString('whatsAppNumber', whatsAppNumber);
      await prefs.setString('regionId', fetchedRegionId);
      await prefs.setString('dndStatus', dndStatus);
      await prefs.setString('vacationStatus', vacationStatus);
      await prefs.setString('buildingLocation', buildingLocation);
      await prefs.setString('routeNo', routeNo);

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.green,
        content: Text("Customer updated successfully."),
        duration: Duration(milliseconds: 3000),
      ));

      if (!kIsWeb) {
        await prefs.setString("CUSTOMER_PHONE", phone); // Fixed: was `pref`

        custPro.photoUrlController.text = imageUrl;
        custPro.fetchCustDetails(id);
        // await custPro.getCurrentLocationDetails();
        custPro.fetchBanners();
        custPro.fetchCoupons();
        custPro.fetchPetBottlesAndAccessories();
        custPro.fetchWaterPriceByRegion();
        custPro.fetchAllCartProducts();
        await custPro.fetchFiveGallon();
        custPro.fetchTotalStock();
        custPro.fetchCartProducts();
        custPro.isAnyPendingOrder = await custPro.hasPendingOrder(custId);
        subScriberPro.updateSubscriberAppBottomBarIndex(3);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => BottomNavigationBarForSubscriberCustomer(
              customerId: custId,
              registerType: registerType,
              customerName: name,
              buildingLocation: buildingLocation,
              regionName: fetchedRegion,
            ),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      print("Error during edit: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Update failed. Please try again."),
        duration: Duration(milliseconds: 3000),
      ));
    } finally {
      setRegisterLoad(false);
    }
  }

  String VerificationId = "";
  String apiHeaderLock = "";
  String firbaseOtp = "";
  String randomOtp = "";

  String loginUserid = '';

  String loginName = '';
  String loginAddress = '';
  String loginPhone = '';

  bool loader = false;
  bool otpLoader = false;
  bool showLoading = false;
  bool _isResending = false;

  TextEditingController Loginphnnumber = TextEditingController();
  TextEditingController LoginUserName = TextEditingController();
  TextEditingController LoginUserAddress = TextEditingController();
  TextEditingController otpverifycontroller = TextEditingController();
  String currentOtp = "";

  bool get isResending => _isResending;

  bool isFixedNumber(String phone) {
    return fixedOtpList.contains(phone);
  }

  String getFixedOtp(String phone) {
    return fixedOtpMap?[phone]?.toString() ?? "";
  }

  String hashedOtp = "";

  Future<bool> getOtpApi(String phone, String loginUserId, String loginUserName,
      BuildContext context,
      {bool isResend = false}) async {
    if (isResend) {
      _isResending = true;
      notifyListeners();
    }

    randomOtp = "";
    currentOtp = "";
    showLoading = true;
    otpController.clear();
    
    if (!isResend) {
      Provider.of<CustomerProvider>(context, listen: false).otpControllerCA.clear();
    }

    notifyListeners();

    loginPhone = phone;

    try {
      var querySnapshot = await db
          .collection('CUSTOMERS')
          .where('WHATSAPP_NUMBER', isEqualTo: loginPhone)
          .get();

      if (querySnapshot.docs.isEmpty) {
        showLoading = false;
        otpLoader = false;
        _isResending = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: MaterialColors.Colors.red,
            content: Center(
              child: Text(
                "No User Found In this Number, Please Register",
                style: TextStyle(color: MaterialColors.Colors.white),
              ),
            ),
            duration: Duration(milliseconds: 3000),
          ),
        );
        return false;
      }
      final customerData = querySnapshot.docs.first.data();
      final String countryCode = customerData['COUNTRY_CODE'] ?? '+971';

      if (isFixedNumber(phone)) {
        randomOtp = getFixedOtp(phone);
        currentOtp = randomOtp;

        showLoading = false;
        otpLoader = false;
        _isResending = false;

        resetCountdown();
        startCountdown();
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: MaterialColors.Colors.green,
            content: Text("OTP sent successfully"),
          ),
        );

        if (!isResend) {
          callNext(
            OtpScreenCA(
              phoneNumber: phone,
              from: '',
              customerId: loginUserId,
              customerName: loginUserName,
              otp: currentOtp,
            ),
            context,
          );
        }

        return true;
      }

      /// ------------------------------------------------

      Random random = Random();
      int otpNumber = 100000 + random.nextInt(900000);

      randomOtp = otpNumber.toString();
      currentOtp = randomOtp; // store OTP

      final Dio dio = Dio();

      /// SEND WHATSAPP OTP (YOUR API)

      final response = await dio.post(
        "https://otp-backend-riviere-286707382981.us-central1.run.app/whatsapp-otp",
        data: {
          "mobileNumber": "$countryCode$phone",
          "projectName": "riviere",
          "otp": randomOtp,
        },
        options: Options(headers: {
          "Content-Type": "application/json",
        }),
      );

      if (response.statusCode == 200) {
        hashedOtp = response.data["hashedOtp"] ?? "";

        /// Update OTP count in Firestore
        await db.collection("OTP_COUNT").doc("OTP_COUNT").set(
          {"OTP_COUNT": FieldValue.increment(1)},
          SetOptions(merge: true),
        );

        /// Reset UI
        showLoading = false;
        otpLoader = false;
        _isResending = false;

        resetCountdown();
        startCountdown();

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: MaterialColors.Colors.green,
          content: Text("OTP sent to phone successfully"),
        ));

        /// First time → go to OTP screen
        if (!isResend) {
          callNext(
            OtpScreenCA(
              phoneNumber: phone,
              from: '',
              customerId: loginUserId,
              customerName: loginUserName,
              otp: currentOtp,
            ),
            context,
          );
        }

        return true;
      }

      // API FAILED
      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Failed to send OTP. Please try again."),
      ));

      return false;
    } catch (e) {
      print("Error sending OTP: $e");

      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("Failed to send OTP: $e"),
        ),
      );

      return false;
    }
  }

  Future<bool> getOtpApiForEditProfile(String phone, String loginUserId, String loginUserName, BuildContext context, {bool isResend = false}) async {
    if (isResend) {
      _isResending = true;
      notifyListeners();
    }

    randomOtp = "";
    currentOtp = "";
    showLoading = true;
    otpController.clear();
    
    if (!isResend) {
      Provider.of<CustomerProvider>(context, listen: false).otpControllerCA.clear();
    }
    notifyListeners();

    loginPhone = phone;

    try {
      if (isFixedNumber(phone)) {
        randomOtp = getFixedOtp(phone);
        currentOtp = randomOtp;

        showLoading = false;
        otpLoader = false;
        _isResending = false;

        resetCountdown();
        startCountdown();
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: MaterialColors.Colors.green,
            content: Text("OTP sent successfully"),
          ),
        );

        if (!isResend) {
          callNext(
            OtpScreenCA(
              phoneNumber: phone,
              from: 'editProfile',
              customerId: loginUserId,
              customerName: loginUserName,
              otp: currentOtp,
            ),
            context,
          );
        }

        return true;
      }

      Random random = Random();
      int otpNumber = 100000 + random.nextInt(900000);

      randomOtp = otpNumber.toString();
      currentOtp = randomOtp; 

      final Dio dio = Dio();
      String countryCode = whatsAppCountryCode; // from state

      final response = await dio.post(
        "https://otp-backend-riviere-286707382981.us-central1.run.app/whatsapp-otp",
        data: {
          "mobileNumber": "$countryCode$phone",
          "projectName": "riviere",
          "otp": randomOtp,
        },
        options: Options(headers: {
          "Content-Type": "application/json",
        }),
      );

      if (response.statusCode == 200) {
        hashedOtp = response.data["hashedOtp"] ?? "";

        await db.collection("OTP_COUNT").doc("OTP_COUNT").set(
          {"OTP_COUNT": FieldValue.increment(1)},
          SetOptions(merge: true),
        );

        showLoading = false;
        otpLoader = false;
        _isResending = false;

        resetCountdown();
        startCountdown();

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: MaterialColors.Colors.green,
          content: Text("OTP sent to phone successfully"),
        ));

        if (!isResend) {
          callNext(
            OtpScreenCA(
              phoneNumber: phone,
              from: 'editProfile',
              customerId: loginUserId,
              customerName: loginUserName,
              otp: currentOtp,
            ),
            context,
          );
        }

        return true;
      }

      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Failed to send OTP. Please try again."),
      ));

      return false;
    } catch (e) {
      print("Error sending OTP: $e");

      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("Failed to send OTP: $e"),
        ),
      );

      return false;
    }
  }

  int _countdown = 60;
  Timer? _timer;

  int get countdown => _countdown;

  bool get canResendOtp => _countdown <= 0 && !_isResending && !showLoading;

  void startCountdown() {
    if (kDebugMode) {
      print('Countdown started: $_countdown seconds');
    }

    // Cancel existing timer if any
    _timer?.cancel();

    // Reset countdown to initial value
    _countdown = 60;

    // Start new timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        _countdown--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _timer = null;
      }
    });

    // Notify listeners to update UI
    notifyListeners();
  }

  void resetCountdown() {
    _timer?.cancel();
    _timer = null;
    _countdown = 60;
    notifyListeners();
  }

  Future<bool> resendOtp(String phone, String loginUserId, String loginUserName,
      BuildContext context) async {
    // Only allow resend if countdown is complete
    if (_countdown > 0 || _isResending) {
      return false;
    }

    return await getOtpApi(phone, loginUserId, loginUserName, context,
        isResend: true);
  }

  Future<int> verifyOtp({
    required String hashedOtp,
    required String otp,
  }) async {
    final Dio dio = Dio();

    const String apiUrl =
        "https://otp-backend-riviere-286707382981.us-central1.run.app/verify-otp";

    try {
      final response = await dio.post(
        apiUrl,
        data: {
          "hashedOtp": hashedOtp,
          "otp": otp,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      print("OTP Verification API Response: ${response.data}");

      return response.statusCode ?? 0;
    } on DioException catch (e) {
      print("OTP Verification Failed: ${e.response?.data ?? e.message}");
      return e.response?.statusCode ?? 0;
    } catch (e) {
      print("Unexpected OTP Verification Error: $e");
      return 0;
    }
  }

  Future<void> verifyApi(
      String pin, BuildContext context, String userId, String userName, {String from = ''}) async {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);

    otpLoader = true;
    notifyListeners();

    try {
      if (fixedOtpList.contains(loginPhone)) {
        checkValueForKey(
          loginPhone,
          pin,
          context,
          from: from,
        );
      } else {
        final dio = Dio();
        String phone = loginPhone.trim();

        /// CASE 1: INTERNATIONAL NUMBER → VERIFY VIA API

        if (!phone.startsWith("91") && !phone.startsWith("+91")) {
          int status = await verifyOtp(
            hashedOtp: hashedOtp,
            otp: pin,
          );

          if (status == 200) {
            /// Success login
            if (from == 'editProfile') {
              await updateCustomerData(context);
            } else {
              userAuthorized(phone, context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: MaterialColors.Colors.green,
                  content: Text("Login Success"),
                  duration: Duration(milliseconds: 3000),
                ),
              );
            }
          } else {
            otpLoader = false;
            notifyListeners();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: MaterialColors.Colors.red,
                content: Text("Invalid OTP. Please check your entered code"),
              ),
            );
          }

          return;
        }

        /// -------------------------------------------------------
        /// CASE 2: INDIA (+91) → NORMAL MATCH WITH randomOtp
        /// -------------------------------------------------------
        if (pin == randomOtp) {
          print("Expected OTP: $randomOtp");

          if (from == 'editProfile') {
            await updateCustomerData(context);
          } else {
            userAuthorized(phone, context);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: MaterialColors.Colors.green,
                content: Text("Login Success"),
                duration: Duration(milliseconds: 3000),
              ),
            );
          }
        } else {
          otpLoader = false;
          notifyListeners();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: MaterialColors.Colors.red,
              content: Text("Invalid OTP. Please check your entered code"),
            ),
          );
        }
      }
    } catch (e) {
      otpLoader = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("OTP verification failed"),
        ),
      );
    }
  }

  Map<dynamic, dynamic>? fixedOtpMap;
  Future<void> fetchFixedOtpData() async {
    try {
      DatabaseEvent event = await mRootReference.child('FIXED_OTP').once();
      fixedOtpMap = event.snapshot.value as Map<dynamic, dynamic>?;
      notifyListeners();
    } catch (e) {
      print('An error occurred while fetching data: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    super.dispose();
  }

  bool isFixedMobileNumber(String mobileNumber) {
    print(fixedOtpMap);
    return fixedOtpMap?.containsKey(mobileNumber) ?? false;
  }

  bool verifyFixedOtp(String mobileNumber, String enteredOtp) {
    final correctOtp = fixedOtpMap?[mobileNumber]?.toString();
    return correctOtp == enteredOtp;
  }

  List<String> fixedOtpList = [];
  void fixedOtpChecking() {
    fixedOtpList.clear();
    mRootReference.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        fixedOtpList.clear();
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
        map.forEach((key, value) {
          fixedOtpList.add(key.toString());
        });
      }
      notifyListeners();
    });
  }

  Future<void> checkValueForKey(
    String targetKey,
    String pin,
    BuildContext context, {
    String from = '',
  }) async {
    otpLoader = true;
    notifyListeners();

    try {
      final event = await mRootReference.child("FIXED_OTP").once();

      if (!event.snapshot.exists) {
        otpLoader = false;
        notifyListeners();
        return;
      }

      final map = Map<String, dynamic>.from(event.snapshot.value as Map);

      if (!map.containsKey(targetKey)) {
        otpLoader = false;
        notifyListeners();
        return;
      }

      final valueControllerValue = map[targetKey].toString();

      if (valueControllerValue == pin) {
        // otpLoader = false;
        notifyListeners();

        if (from == 'editProfile') {
          await updateCustomerData(context);
        } else {
          await userAuthorized(targetKey, context);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text("Login Success"),
            ),
          );
        }
      } else {
        otpLoader = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Invalid OTP"),
          ),
        );
      }
    } catch (e) {
      otpLoader = false;
      notifyListeners();
      print("OTP ERROR: $e");
    }
  }

  Future<void> checkValueForKeyForAdmin(
    String targetKey,
    String pin,
    BuildContext context,
  ) async {
    otpLoader = true;
    notifyListeners();

    try {
      final event = await mRootReference.child("FIXED_OTP").once();

      if (!event.snapshot.exists) {
        otpLoader = false;
        notifyListeners();
        return;
      }

      final map = Map<String, dynamic>.from(event.snapshot.value as Map);

      if (!map.containsKey(targetKey)) {
        otpLoader = false;
        notifyListeners();
        return;
      }

      final valueControllerValue = map[targetKey].toString();

      if (valueControllerValue == pin) {
        // otpLoader = false;
        notifyListeners();

        await adminAuthorized(targetKey, context);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.green,
            content: Text("Login Success"),
          ),
        );
      } else {
        otpLoader = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Invalid OTP"),
          ),
        );
      }
    } catch (e) {
      otpLoader = false;
      notifyListeners();
      print("OTP ERROR: $e");
    }
  }

  void firbaseOtpHeader() {
    print("fvkjfnvjkfv");
    mRootReference.child('0').child('CURRENT_OTP').onValue.listen((event) {
      if (event.snapshot.exists) {
        firbaseOtp = event.snapshot.value.toString();
        print("fvnkfjvf");
      }
    });
    notifyListeners();
  }

  bool permanentCustomer = false;

  Future<void> userAuthorized(String? phoneNumber, BuildContext context,
      {String? savedCustomerId}) async {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      throw Exception("Phone number is null or empty");
    }

    try {
      if (savedCustomerId != null && savedCustomerId.isNotEmpty) {
        DocumentSnapshot? targetDoc;
        try {
          final directDoc =
              await db.collection("CUSTOMERS").doc(savedCustomerId).get();
          if (directDoc.exists) {
            targetDoc = directDoc;
          }
        } catch (_) {}

        if (targetDoc == null || !targetDoc.exists) {
          final directSnap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_ID", isEqualTo: savedCustomerId)
              .get();
          if (directSnap.docs.isNotEmpty) {
            targetDoc = directSnap.docs.first;
          }
        }

        if (targetDoc != null && targetDoc.exists) {
          var element = targetDoc;
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          String name = map['CUSTOMER_NAME'] ?? '';
          String id = element.id;
          String custId = map['CUSTOMER_ID'] ?? '';
          String phone = map['CUSTOMER_PHONE'] ?? '';
          String type = map['LOGIN_USER_TYPE'] ?? '';
          String registerType = map['NEW_REGISTERED'] ?? '';
          String whatsAppNumber = map['WHATSAPP_NUMBER'] ?? '';
          String region = map['REGION'] ?? '';
          String regionId = map['REGION_ID'] ?? '';
          String dndStatus = map['DND_STATUS'] ?? '';
          String vacationStatus = map['VACATION_STATUS'] ?? '';
          String buildingLocation = map['BUILDING_LOCATION'] ?? '';
          String imageUrl = map['CUSTOMER_IMAGE'] ?? '';
          String routeNo = map['ROUTE_NUMBER'] ?? '';
          String section = map['SECTION'] ?? '';

          final SharedPreferences pref = await SharedPreferences.getInstance();
          await pref.setString('customerId', custId);
          await pref.setString('customerPhone', phone);
          await pref.setString('customerName', name);
          await pref.setString('region', region);
          await pref.setString('registerType', registerType);
          await pref.setString('whatsAppNumber', whatsAppNumber);
          await pref.setString('regionId', regionId);
          await pref.setString('dndStatus', dndStatus);
          await pref.setString('buildingLocation', buildingLocation);
          await pref.setString('routeNo', routeNo);
          await pref.setString("CUSTOMER_PHONE", phone);

          String routeId = '';
          try {
            final routeSnapshot = await db
                .collection('ROUTES')
                .where('ROUTE_NO', isEqualTo: routeNo)
                .get();

            if (routeSnapshot.docs.isNotEmpty) {
              routeId = routeSnapshot.docs.first.data()['ROUTE_ID'] ?? '';
            }
          } catch (e) {
            print('Error fetching ROUTE_ID: $e');
          }
          await pref.setString('routeId', routeId);

          final dynamic vacationToRaw = map['VACATION_TO'];
          if (vacationToRaw != null && vacationStatus == 'ON_VACATION') {
            DateTime? vacationTo;

            if (vacationToRaw is Timestamp) {
              vacationTo = vacationToRaw.toDate();
            } else if (vacationToRaw is String && vacationToRaw.isNotEmpty) {
              vacationTo = DateTime.tryParse(vacationToRaw);
            }

            if (vacationTo != null && vacationTo.isBefore(DateTime.now())) {
              vacationStatus = 'COMPLETED';
              await db.collection("CUSTOMERS").doc(element.id).update({
                'VACATION_STATUS': 'COMPLETED',
              });
            }
          }
          await pref.setString('vacationStatus', vacationStatus);

          if (!kIsWeb) {
            CustomerProvider custPro =
                Provider.of<CustomerProvider>(context, listen: false);
            CustomerCareWebMainProvider custWebMainPro =
                Provider.of<CustomerCareWebMainProvider>(context, listen: false);
            custPro.photoUrlController.text = imageUrl;
            custPro.fetchCustDetails(id);
            String salesManName =
                await custWebMainPro.fetchSalesManName(routeNo, region, section);
            custPro.calculateNextDay(days: custPro.customer.serviceDay);
            custPro.fetchBanners();
            custPro.fetchCoupons();
            custPro.fetchPetBottlesAndAccessories();
            custPro.fetchWaterPriceByRegion();
            custPro.fetchAllCartProducts();
            custPro.loadInHandProductData(custId);
            await custPro.fetchFiveGallon();
            custPro.fetchTotalStock();
            custPro.fetchCartProducts();

            custPro.isAnyPendingOrder = await custPro.hasPendingOrder(custId);

            otpLoader = false;
            notifyListeners();

            if (context.mounted) {
              if (custPro.isFromToSubscribe == true) {
                custPro.isNewUnregisteredCustomer = true;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubscribeDetailsScreen(
                      item: custPro.productFiveGallonList.first,
                    ),
                  ),
                  (route) => false,
                );
              } else {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        BottomNavigationBarForSubscriberCustomer(
                      customerId: custId,
                      registerType: registerType,
                      customerName: name,
                      buildingLocation: buildingLocation,
                      regionName: region,
                    ),
                  ),
                  (route) => false,
                );
              }
            }
          }
          return;
        }
      }

      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("WHATSAPP_NUMBER", isEqualTo: phoneNumber)
          .get();
print("########################################${querySnapshot.docs.length}#######################");
      if (querySnapshot.docs.isNotEmpty) {
        final SharedPreferences pref = await SharedPreferences.getInstance();
        // Capture guestId BEFORE clearing prefs so we can migrate the cart
        final String? guestId = pref.getString('guestId');
        await pref.clear();
        if (guestId != null && guestId.isNotEmpty) {
          await pref.setString('guestId', guestId);
        }

        List<SubscribedCustomerModel> accounts = querySnapshot.docs
            .map((doc) => SubscribedCustomerModel.fromMap(
                doc.data()))
            .toList();

        if (accounts.length > 1) {
          otpLoader = false;
          notifyListeners();

          if (context.mounted) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => SwitchAccountScreen(
                  accounts: accounts,
                  currentCustomerId: '',
                  isFromLogin: true,
                ),
              ),
              (route) => false,
            );
          }
        } else {
          // Single account -> keep original login flow
          var element = querySnapshot.docs.first;
          Map<String, dynamic> map = element.data();
          String name = map['CUSTOMER_NAME'] ?? '';
          String id = element.id;
          String custId = map['CUSTOMER_ID'] ?? '';
          String phone = map['CUSTOMER_PHONE'] ?? '';
          String type = map['LOGIN_USER_TYPE'] ?? '';
          String registerType = map['NEW_REGISTERED'] ?? '';
          String whatsAppNumber = map['WHATSAPP_NUMBER'] ?? '';
          String region = map['REGION'] ?? '';
          String regionId = map['REGION_ID'] ?? '';
          String dndStatus = map['DND_STATUS'] ?? '';
          String vacationStatus = map['VACATION_STATUS'] ?? '';
          String buildingLocation = map['BUILDING_LOCATION'] ?? '';
          String imageUrl = map['CUSTOMER_IMAGE'] ?? '';
          String routeNo = map['ROUTE_NUMBER'] ?? '';
          String section = map['SECTION'] ?? '';

          await pref.setString('customerId', custId);
          await pref.setString('customerPhone', phone);
          await pref.setString('customerName', name);
          await pref.setString('region', region);
          await pref.setString('registerType', registerType);
          await pref.setString('whatsAppNumber', whatsAppNumber);
          await pref.setString('regionId', regionId);
          await pref.setString('dndStatus', dndStatus);
          await pref.setString('buildingLocation', buildingLocation);
          await pref.setString('routeNo', routeNo);
          await pref.setString("CUSTOMER_PHONE", phone);

          String routeId = '';
          try {
            final routeSnapshot = await db
                .collection('ROUTES')
                .where('ROUTE_NO', isEqualTo: routeNo)
                .get();

            if (routeSnapshot.docs.isNotEmpty) {
              routeId = routeSnapshot.docs.first.data()['ROUTE_ID'] ?? '';
            }
          } catch (e) {
            print('Error fetching ROUTE_ID: $e');
          }
          await pref.setString('routeId', routeId);

          final dynamic vacationToRaw = map['VACATION_TO'];
          if (vacationToRaw != null && vacationStatus == 'ON_VACATION') {
            DateTime? vacationTo;

            if (vacationToRaw is Timestamp) {
              vacationTo = vacationToRaw.toDate();
            } else if (vacationToRaw is String && vacationToRaw.isNotEmpty) {
              vacationTo = DateTime.tryParse(vacationToRaw);
            }

            if (vacationTo != null && vacationTo.isBefore(DateTime.now())) {
              vacationStatus = 'COMPLETED';
              await db.collection("CUSTOMERS").doc(element.id).update({
                'VACATION_STATUS': 'COMPLETED',
              });
            }
          }
          await pref.setString('vacationStatus', vacationStatus);

          // Migrate guest cart items to the logged-in customer's ID
          if (guestId != null && guestId.isNotEmpty) {
            try {
              final cartSnapshot = await db
                  .collection('CART')
                  .where('CUSTOMER_ID', isEqualTo: guestId)
                  .get();
              if (cartSnapshot.docs.isNotEmpty) {
                final WriteBatch cartBatch = db.batch();
                for (final doc in cartSnapshot.docs) {
                  cartBatch.update(doc.reference, {'CUSTOMER_ID': custId});
                }
                await cartBatch.commit();
                dev.log(
                    'Migrated ${cartSnapshot.docs.length} guest cart item(s) from $guestId → $custId on login');
              }
            } catch (e) {
              print('Error migrating guest cart on login: $e');
            }
          }

          if (!kIsWeb) {
            CustomerProvider custPro =
                Provider.of<CustomerProvider>(context, listen: false);
            CustomerCareWebMainProvider custWebMainPro =
                Provider.of<CustomerCareWebMainProvider>(context, listen: false);
            custPro.photoUrlController.text = imageUrl;
            custPro.fetchCustDetails(id);
            String salesManName =
                await custWebMainPro.fetchSalesManName(routeNo, region, section);
            custPro.calculateNextDay(days: custPro.customer.serviceDay);
            custPro.fetchBanners();
            custPro.fetchCoupons();
            custPro.fetchPetBottlesAndAccessories();
            custPro.fetchWaterPriceByRegion();
            custPro.fetchAllCartProducts();
            custPro.loadInHandProductData(custId);
            await custPro.fetchFiveGallon();
            custPro.fetchTotalStock();
            custPro.fetchCartProducts();

            custPro.isAnyPendingOrder = await custPro.hasPendingOrder(custId);

            otpLoader = false;
            notifyListeners();

            if (context.mounted) {
              if (custPro.isFromToSubscribe == true) {
                custPro.isNewUnregisteredCustomer = true;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubscribeDetailsScreen(
                      item: custPro.productFiveGallonList.first,
                    ),
                  ),
                  (route) => false,
                );
              } else {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        BottomNavigationBarForSubscriberCustomer(
                      customerId: custId,
                      registerType: registerType,
                      customerName: name,
                      buildingLocation: buildingLocation,
                      regionName: region,
                    ),
                  ),
                  (route) => false,
                );
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: MaterialColors.Colors.green,
                  content: Text("Login Success"),
                  duration: Duration(milliseconds: 3000),
                ),
              );
            }
          }
        }
      } else {
        // User not found scenario
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.clear();

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginScreenAdmin()),
          (Route<dynamic> route) => false,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("User Not Found!"),
            duration: Duration(milliseconds: 3000),
          ),
        );

        Loginphnnumber.clear();
        otpverifycontroller.clear();
      }
    } catch (e) {
      print("Error in userAuthorized: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("An error occurred. Please try again."),
          duration: Duration(milliseconds: 3000),
        ),
      );
    }
    otpLoader = false;
    notifyListeners();
  }

  void clearLogin() {
    mobileNumberController.clear();
    otpController.clear();
    notifyListeners();
  }

  logOutAlert(BuildContext context) {
    CustomerProvider custPro =
        Provider.of<CustomerProvider>(context, listen: false);
    AlertDialog alert = AlertDialog(
      backgroundColor: Colors.white,
      scrollable: true,
      title: const Text(
        "Do you want to Logout",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 35,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(
                    child:
                        const Text('No', style: TextStyle(color: Colors.black)),
                    onPressed: () async {
                      Navigator.pop(context);
                      // final prefs = await SharedPreferences.getInstance();
                      // await prefs.clear();
                    }),
              ),
              Container(
                height: 35,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.deepPurple),
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(
                    child: const Text(
                      'Yes',
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () async {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      clearLogin();
                      custPro.otpControllerCA.clear();
                      clearCARegistration(context);
                      prefs.clear();
                      pushAndRemoveUntil(Getotpscreen(), context);

                      notifyListeners();
                    }),
              ),
            ],
          ),
        ],
      ),
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  ///admin authorized
  TextEditingController loginPhoneController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool showOtpWidForAdmin = false;
  bool sendOtpLoading = false;

  Future<void> adminAuthorized(
    String? phoneNumber,
    BuildContext context,
  ) async {
    var adWebPro = Provider.of<AdminWebProvider>(
      context,
      listen: false,
    );
    //
    try {
      if (phoneNumber == null || phoneNumber.trim().isEmpty) {
        throw Exception("Phone number is null or empty.");
      }
      var phone = phoneNumber.trim();
      String adminName = '';
      String adminPhone = '';
      String adminId = '';
      String adminRegion = '';
      var adminDoc = await db
          .collection("ADMINS")
          .where("ADMIN_PHONE", isEqualTo: phone)
          .get();
      if (adminDoc.docs.isNotEmpty && kIsWeb) {
        debugPrint("dfghj");
        // Handle admin login for web
        var adminDoc = await db
            .collection("ADMINS")
            .where("ADMIN_PHONE", isEqualTo: phone)
            .get();
        if (adminDoc.docs.isNotEmpty) {
          print("Admin found for phone: $phone");
          var userDatas = adminDoc.docs.first.data();
          adminPhone = phone;
          adminName = userDatas['ADMIN_NAME']?.toString() ?? "";
          adminRegion = userDatas['STAFF_REGION']?.toString() ?? "";
          adminId = adminDoc.docs.first.id.toString();
          debugPrint(
            "Admin Username: $adminName, Phone: $adminPhone, ID: $adminId",
          );
          notifyListeners();

          final SharedPreferences pref = await SharedPreferences.getInstance();
          await pref.setString("adminPhone", phone);
          await pref.setString('adminName', adminName);
          await pref.setString('adminId', adminId);
          await pref.setString('adminRegion', adminRegion);

          final now = DateTime.now();
          adWebPro.fromEnquiryDate = DateTime(now.year, now.month, now.day);
          adWebPro.toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
          adWebPro.selectedEnquiryPeriod = 'Today';

          adWebPro.fetchInitialEnquiriesAlgolia(
              fromDate: adWebPro.fromEnquiryDate,
              toDate: adWebPro.toEnquiryDate,
              statusQuery: 'SAVED');
          if (kIsWeb && context.mounted) {
            try {
              await Provider.of<AdminProvider>(context, listen: false)
                  .fetchAuthenticatedAdminPermissions(adminPhone);
            } catch (e) {
              debugPrint("Error pre-fetching admin permissions in adminAuthorized: $e");
            }
            try {
              // callNextReplacement(
              callNextReplacement(
                HomeScreenForAdmin(
                  addedByName: adminName,
                  addedById: adminId,
                  addedByPhone: adminPhone,
                ),
                context,
              );
            } catch (e) {
              debugPrint("Error in admin web flow: $e");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  // backgroundColor,
                  duration: const Duration(milliseconds: 3000),
                  content: Text(
                    "Failed to load admin dashboard: $e",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontFamily: 'Amikosemi',
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            }
          } else if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.transparent,
                duration: Duration(milliseconds: 3000),
                content: Text(
                  "Sorry, admin access is only available on the web platform",
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Amikosemi',
                    color: Colors.black,
                  ),
                ),
              ),
            );
          }
        } else {
          throw Exception(
            "No user or admin found for the provided phone number",
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        debugPrint("Error in userAuthorizedddddd: $e");

        String errorMessage = "Sorry, Some Error Occurred: $e";

        // Existing error handling for network and Firebase
        if (e is SocketException) {
          errorMessage = "No Internet Connection. Please check your network.";
        } else if (e is FirebaseException && e.code == 'unavailable') {
          errorMessage = "Cannot connect to Firebase. Please try again later.";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              textAlign: TextAlign.center,
              softWrap: true,
              style: const TextStyle(
                fontSize: 15,
                fontFamily: 'Amikosemi',
                color: Colors.white,
              ),
            ),
          ),
        );
      }
    }
  }
}
