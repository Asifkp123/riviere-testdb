import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:core';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:firebase_database/firebase_database.dart' as realtime;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/navigator_key.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Models/couponModel.dart';
import '../../../Models/productModel.dart';
import '../../../Services/PrefsHelper.dart';
import '../../../Widgets/backendCheck.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../Branch Manager (web)/views/sales/Sales Executives/models/BranchExecutiveModel.dart';
import '../../Driver/Provider/Driver_provider.dart';
import '../../SalesManager/modalClass/coupenModel.dart';
import '../../SalesManager/modalClass/discountProductModelClass.dart';
import '../../SalesManager/modalClass/modalClass.dart';
import 'package:riviere/Modules/Salesman/models/selectedCoupon_model.dart';
import '../../Salesman/models/ticketPendingModel.dart';
import '../../Store Operator/modals/class.dart';
import '../../store manager (Web)/modal/modalClass.dart';
import '../models/EnquiryModel.dart';
import '../models/ProductDistributionReportModel.dart';
import '../models/buildingModel.dart';
import '../models/cancelDeliveriesModel.dart';
import '../models/customerDetailsModel.dart';
import '../models/locationModel.dart';
import '../models/routessModel.dart';
import '../models/salesReportModelForSe.dart';
import '../models/stockTransferModel.dart';
import '../views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';

class SalesExecutiveProvider with ChangeNotifier {
  double bankTransferAmountNew = 0.0;
  String? bankTransferTypeNew;
  String? cardTypeNew;
  TextEditingController searchCountryCode = TextEditingController();
  List<String> locallyAddedLocations = [];
  List<Map<String, String>> locallyAddedBuildings = [];
  // SalesManProvider salesmanPro;
  // // First unnamed constructor
  // SalesExecutiveProvider(this.salesmanPro);

  // Loading state for initialization
  bool _isInitializing = false;
  bool get isInitializing => _isInitializing;

  SalesExecutiveProvider() {
    // Call initialize method (runs asynchronously)
    initialize();
  }

  /// Initialize provider with async operations
  /// This method loads all required data when provider is created
  Future<void> initialize() async {
    // Prevent multiple simultaneous initializations
    if (_isInitializing) {
      return;
    }

    _isInitializing = true;
    notifyListeners();

    try {
      // Initialize SharedPreferences first (needed by other operations)
      await _initPrefs();

      // Configure global context for Firestore Logger from SharedPreferences
      final userId = _prefs.getString('userId');
      final userName = _prefs.getString('userName');
      final route = _prefs.getString('route');
      final region = _prefs.getString('region');
      final jobRole = _prefs.getString('job_role');

      FirestoreLogger.I.setGlobalContext(
        userId: userId,
        userName: userName,
        userRole: 'Sales Executive',
        route: route,
        region: region,
        jobRole: jobRole,
        appVersion: '1.0.0',
        deviceInfo: kIsWeb ? 'Web Browser' : defaultTargetPlatform.name,
      );
      FirestoreLogger.I.setLocalContext();

      // Run all async operations in parallel for better performance
      await Future.wait<void>([]);

      print('SalesExecutiveProvider initialized successfully111');
    } catch (e) {
      print('Error initializing SalesExecutiveProvider: $e');
      // Continue even if some operations fail
    } finally {
      _isInitializing = false;
      notifyListeners();
    }
  }

  // Bill details for invoice
  Map<String, dynamic>? _billData;
  bool _isBillDataLoading = false;

  Map<String, dynamic>? get billData => _billData;
  bool get isBillDataLoading => _isBillDataLoading;

  bool isAddEnquiryLoading = false;
  setAddEnquiryLoading(bool value) {
    isAddEnquiryLoading = value;
    notifyListeners();
  }

  bool isLocationLoading = false;
  bool hasFetchedLocations = false;
  bool hasFetchedBuildings = false;

  // Fetch bill details by billId
  Future<void> fetchBillDetails(String billId) async {
    if (billId.isEmpty) return;

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillDetails',
      customTag: 'bill-$billId',
    );

    _isBillDataLoading = true;
    notifyListeners();

    try {
      DocumentSnapshot billDoc = await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(billId)
          .get();
      session.trackRead('BILLS', billId);

      if (billDoc.exists) {
        _billData = billDoc.data() as Map<String, dynamic>?;
      } else {
        _billData = null;
      }
    } catch (e) {
      session.trackError(e.toString());
      print('Error fetching bill details: $e');
      _billData = null;
    }

    _isBillDataLoading = false;
    notifyListeners();
    session.end();
  }

  // Get credit customer status from bill data
  String? getBillCreditCustomerStatus() {
    // If bill data exists and has CREDIT_CUSTOMER_STATUS field, return it
    if (_billData != null && _billData!.containsKey('CREDIT_CUSTOMER_STATUS')) {
      String? status = _billData!['CREDIT_CUSTOMER_STATUS'];
      return status?.isNotEmpty == true ? status : "PENDING";
    }
    // If bill document doesn't have CREDIT_CUSTOMER_STATUS field, default to PENDING
    return "PENDING";
  }

  // void update(SalesManProvider newProvider) {
  //   salesmanPro = newProvider;
  //   notifyListeners();
  // }
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final realtime.DatabaseReference mRoot =
      realtime.FirebaseDatabase.instance.ref();

  bool is220mlselected = false;
  bool is300mlselected = false;
  bool is500mlselected = false;
  bool is1Lselected = false;
  bool isHotCoolDispenser = false;
  bool isBottleRak = false;
  bool isMiniWaterDispenser = false;
  bool isManualPump = false;
  bool isTissueDoubleply = false;
  bool isDropdown = false;
  bool isCouponGenerated = false;
  bool isExpanded = false;
  int depositQuantity = 0;
  int facilityQuantity = 0;
  int sales220mlCount = 0;
  int sales300mlCount = 0;
  int sales500mlCount = 0;
  int sales1LCount = 0;
  int salesHotCoolDispenser = 0;
  int salesBottleRak = 0;
  int salesMiniWaterDispenser = 0;
  int salesManualPamp = 0;
  int salesTissueDoublePly = 0;
  // int numberBottlesFOC = 0;

  Set<int> selectedManualCoupons = {};
  Set<int> selectedDigitalCoupons = {};

  TextEditingController watchmanFocRemarkCt = TextEditingController();
  TextEditingController enquiryCustomerMarketingFOCBottleCt =
      TextEditingController();
  TextEditingController enquiryCustomerPriceUpdateRequestCt =
      TextEditingController();
  clearSalesDetailsControllers(BuildContext context) {
    SalesManProvider salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);
    approvedFocBottles = 0;
    approvedMarketingFocBottles = 0;
    salesPaymentControllers = {};
    facilityCountCt.text = '0';
    depositCountCt.text = '0';
    focRequestStatus = "";
    marketingFocRequestStatus = "";
    petBottleFocRequestStatus = "";
    petBottleFocProducts = null;
    priceApprovalStatus = "";
    rejectedCustomerPrice = 0.0;
    revertedRegionPrice = 0.0;
    checkGrandAmountEqual = false;
    isContinueEnquiry = false;
    isExpanded = false;
    isDropdown = false;
    isFocRequestSuccess = false;
    watchmanFocRemarkCt.clear();
    salesPaymentType.clear();
    saleGrandTotalAmount = 0;
    numberOfCoupons = 0;
    depositQuantity = 0;
    facilityQuantity = 0;
    errorText1 = null;
    errorText2 = null;
    errorText3 = null;
    for (var element in salesManProvider.couponsDataList) {
      element.isSelected = false;
    }
    for (var element in petBottleList) {
      element.price = element.editedPrice;
      element.priceController.text = element.editedPrice.toString();
      element.focCount = 0;
      element.focController.text = '0';
    }
    for (var element in accessoriesList) {
      element.price = element.editedPrice;
      element.priceController.text = element.editedPrice.toString();
      element.focCount = 0;
      element.focController.text = '0';
    }
    if ((regionWaterPrice > 0) &&
        (double.parse(enquiryCustomerWaterPriceCt.text) <= regionWaterPrice)) {
      enquiryCustomerWaterPriceCt.text = regionWaterPrice.toString();
    }
    notifyListeners();
  }

  bool isFocRequestSuccess = false;
  requestSendForFocWatchMan(
      BuildContext context,
      String addedId,
      String addedName,
      String addedPhone,
      String region,
      String regionId,
      String route,
      String customerId,
      String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'requestSendForFocWatchMan',
      customTag: 'cust-$customerId-enq-$enquiryId',
    );
    try {
      // Check if FOC request exists for this specific enquiry (not just customer)
      // This ensures each enquiry gets its own FOC request
      final queryByEnquiry = await db
          .collection("FOC_REQUESTS")
          .where("ENQUIRY_ID", isEqualTo: enquiryId)
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();
      session.trackQuery(
          'FOC_REQUESTS', 'ENQUIRY_ID=$enquiryId, CUSTOMER_ID=$customerId');

      // Also check by customerId only (for backward compatibility)
      final queryByCustomer = await db
          .collection("FOC_REQUESTS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();
      session.trackQuery('FOC_REQUESTS', 'CUSTOMER_ID=$customerId');

      print(customerId);
      print(
          "Searching for FOC request with customerId: $customerId, enquiryId: $enquiryId");
      print("Query by enquiry found: ${queryByEnquiry.docs.length} documents");
      print(
          "Query by customer found: ${queryByCustomer.docs.length} documents");

      // Only update if FOC request exists for THIS specific enquiry
      // For new enquiries, always create a new FOC request (even if customer has old ones)
      if (queryByEnquiry.docs.isNotEmpty) {
        final docId = queryByEnquiry.docs.first.id;
        print("Found FOC request by ENQUIRY_ID: $docId");
        print("Updating existing FOC request for this enquiry");
        // Update existing FOC request with new enquiry details
        try {
          HashMap<String, Object> updateMap = HashMap();
          updateMap["NUMBER_OF_BOTTLES"] =
              int.tryParse(enquiryCustomerFOCBottleCt.text) ?? 0;
          updateMap["ENQUIRY_ID"] = enquiryId; // Link to current enquiry
          updateMap["ADDED_DATE"] = DateTime.now(); // Update timestamp
          updateMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
          updateMap["STATUS"] = "PENDING"; // Reset status for new request
          updateMap["ADDED_BY"] = addedId;
          updateMap["ADDED_BY_NAME"] = addedName;
          updateMap["ADDED_BY_PHONE"] = addedPhone;
          updateMap["REMARKS"] = watchmanFocRemarkCt.text;
          print("Updating FOC request document: $docId");
          await db
              .collection("FOC_REQUESTS")
              .doc(docId)
              .set(updateMap, SetOptions(merge: true));
          session.trackWrite('FOC_REQUESTS', docId);

          isFocRequestSuccess = true;
          notifyListeners();
        } catch (e) {
          print("Error updating FOC request: $e");
          print("Stack trace: ${StackTrace.current}");
          session.trackError(e.toString());
          isFocRequestSuccess = false;
          notifyListeners();
          rethrow; // Re-throw to see the error in calling code
        }
      } else {
        // No FOC request for this enquiry - create a new one
        // Even if customer has old FOC requests, create new one for new enquiry
        print("No FOC request found for this enquiry - creating new one");
        print("CustomerId: $customerId, EnquiryId: $enquiryId");
        String key = "FR${DateTime.now().millisecondsSinceEpoch}";
        HashMap<String, Object> focMap = HashMap();
        focMap["ADDED_DATE"] = DateTime.now();
        focMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
        focMap["REMARKS"] = watchmanFocRemarkCt.text;
        focMap["NUMBER_OF_BOTTLES"] =
            int.tryParse(enquiryCustomerFOCBottleCt.text) ?? 0;
        focMap["REGION"] = region;
        focMap["REGION_ID"] = regionId;
        focMap["ROUTE_NUMBER"] = route;
        focMap["ROUTE"] = route;
        focMap["ROUTE_ID"] = selectedRouteId;
        focMap["CUSTOMER_ID"] = customerId;
        focMap["ENQUIRY_ID"] = enquiryId;
        focMap["ADDED_BY"] = addedId;
        focMap["ADDED_BY_NAME"] = addedName;
        focMap["ADDED_BY_PHONE"] = addedPhone;
        focMap["STATUS"] = "PENDING";
        focMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        focMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
        focMap["CUSTOMER_EXISTING_CUSTOMER"] =
            isExistingCustomer ? "YES" : "NO";
        focMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        focMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        focMap["SAME_AS_MOBILE"] = isSameAsMobile;
        focMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        focMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        focMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
        if (isSameAsMobile) {
          focMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          focMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(focMap);

        focMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        focMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        focMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        focMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        focMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        focMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        focMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        focMap["LOCATION"] = enquiryCustomerLocationCt.text;
        focMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        focMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.parse(enquiryCustomerRequiredBottleCt.text);
        focMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
        focMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        focMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        focMap["VACATION_STATUS"] = "NO";
        focMap["REMARKS"] = enquiryCustomerRemarkCt.text;
        focMap["DELIVERY_DAY"] = selectedDeliveryDays;
        focMap["DELIVERY_DAY"] = selectedDeliveryDays;
        focMap["LOCATION"] = enquiryCustomerLocationCt.text;
        focMap["CUSTOMER_PRICE"] = waterPrice;
        focMap["CURRENT_WEEKLY_CONSUMPTION"] =
            enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
                : 0;
        focMap["CURRENT_PRICE"] = enquiryCustomerCurrentPrizeCt.text.isNotEmpty
            ? double.parse(enquiryCustomerCurrentPrizeCt.text)
            : 0;
        focMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        focMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        focMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
        focMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        focMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        focMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        focMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        focMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        focMap["REQUEST_FROM"] = 'ENQUIRY';
        await db.collection("FOC_REQUESTS").doc(key).set(focMap);
        session.trackWrite('FOC_REQUESTS', key);

        isFocRequestSuccess = true;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  bool isPetBottleFocRequestSuccess = false;
  requestSendForPetBottleFOC(
      BuildContext context,
      String addedId,
      String addedName,
      String addedPhone,
      String region,
      String regionId,
      String route,
      String customerId,
      String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'requestSendForPetBottleFOC',
      customTag: 'cust-$customerId-enq-$enquiryId',
    );
    try {
      // Check if Pet Bottle FOC request exists for this specific enquiry
      final queryByEnquiry = await db
          .collection("PETBOTTLE_FOC_REQUESTS")
          .where("ENQUIRY_ID", isEqualTo: enquiryId)
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("IS_PET_BOTTLE_FOC", isEqualTo: true)
          .get();
      session.trackQuery('PETBOTTLE_FOC_REQUESTS',
          'ENQUIRY_ID=$enquiryId, CUSTOMER_ID=$customerId');

      Map<String, dynamic> petBottlesFocMap = {};
      for (var product in petBottleList) {
        if (product.isSelected && product.focCount > 0) {
          petBottlesFocMap[product.productName] = {
            'PRODUCT_ID': product.productId,
            'NAME': product.productName,
            'FOC_QUANTITY': product.focCount,
            'FOC_APPROVAL_STATUS': product.focApprovalStatus,
            'PRICE': product.price,
            'ORIGINAL_PRICE': product.editedPrice,
            'CATEGORY': product.productCategory,
            'PLAN': product.plans,
          };
        }
      }

      if (queryByEnquiry.docs.isNotEmpty) {
        final docId = queryByEnquiry.docs.first.id;
        try {
          HashMap<String, Object> updateMap = HashMap();
          updateMap["PET_BOTTLE_PRODUCTS"] = petBottlesFocMap;
          updateMap["ENQUIRY_ID"] = enquiryId;
          updateMap["ADDED_DATE"] = DateTime.now();
          updateMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
          updateMap["STATUS"] = "PENDING";
          updateMap["ADDED_BY"] = addedId;
          updateMap["ADDED_BY_NAME"] = addedName;
          updateMap["ADDED_BY_PHONE"] = addedPhone;
          updateMap["REMARKS"] = watchmanFocRemarkCt.text;
          updateMap["IS_PET_BOTTLE_FOC"] = true;

          await db
              .collection("PETBOTTLE_FOC_REQUESTS")
              .doc(docId)
              .set(updateMap, SetOptions(merge: true));
          session.trackWrite('PETBOTTLE_FOC_REQUESTS', docId);

          isPetBottleFocRequestSuccess = true;
          notifyListeners();
        } catch (e) {
          session.trackError(e.toString());
          print("Error updating Pet Bottle FOC request: $e");
          isPetBottleFocRequestSuccess = false;
          notifyListeners();
        }
      } else {
        String key = "PBFOC${DateTime.now().millisecondsSinceEpoch}";
        HashMap<String, Object> focMap = HashMap();
        focMap["ADDED_DATE"] = DateTime.now();
        focMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
        focMap["REMARKS"] = watchmanFocRemarkCt.text;
        focMap["NUMBER_OF_BOTTLES"] = 0;
        focMap["IS_PET_BOTTLE_FOC"] = true;
        focMap["PET_BOTTLE_PRODUCTS"] = petBottlesFocMap;
        focMap["REGION"] = region;
        focMap["REGION_ID"] = regionId;
        focMap["ROUTE_NUMBER"] = route;
        focMap["ROUTE"] = route;
        focMap["ROUTE_ID"] = selectedRouteId;
        focMap["CUSTOMER_ID"] = customerId;
        focMap["ENQUIRY_ID"] = enquiryId;
        focMap["ADDED_BY"] = addedId;
        focMap["ADDED_BY_NAME"] = addedName;
        focMap["ADDED_BY_PHONE"] = addedPhone;
        focMap["STATUS"] = "PENDING";
        focMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        focMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
        focMap["CUSTOMER_EXISTING_CUSTOMER"] =
            isExistingCustomer ? "YES" : "NO";
        focMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        focMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        focMap["SAME_AS_MOBILE"] = isSameAsMobile;
        focMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        focMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        focMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
        if (isSameAsMobile) {
          focMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          focMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(focMap);

        focMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        focMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        focMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        focMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        focMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        focMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        focMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        focMap["LOCATION"] = enquiryCustomerLocationCt.text;
        focMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        focMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.tryParse(enquiryCustomerRequiredBottleCt.text) ?? 0;
        focMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
        focMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        focMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        focMap["VACATION_STATUS"] = "NO";
        focMap["DELIVERY_DAY"] = selectedDeliveryDays;
        focMap["CUSTOMER_PRICE"] = waterPrice;
        focMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        focMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        focMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
        focMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        focMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        focMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        focMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        focMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        focMap["REQUEST_FROM"] = 'ENQUIRY';
        await db.collection("PETBOTTLE_FOC_REQUESTS").doc(key).set(focMap);
        session.trackWrite('PETBOTTLE_FOC_REQUESTS', key);

        isPetBottleFocRequestSuccess = true;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  bool isMarketingFocRequestSuccess = false;
  requestSendForMarketingFOC(
      BuildContext context,
      String addedId,
      String addedName,
      String addedPhone,
      String region,
      String regionId,
      String route,
      String customerId,
      String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'requestSendForMarketingFOC',
      customTag: 'cust-$customerId-enq-$enquiryId',
    );
    try {
      // Check if M-FOC request exists for this specific enquiry
      final queryByEnquiry = await db
          .collection("MARKETING_FOC_REQUESTS")
          .where("ENQUIRY_ID", isEqualTo: enquiryId)
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();
      session.trackQuery('MARKETING_FOC_REQUESTS',
          'ENQUIRY_ID=$enquiryId, CUSTOMER_ID=$customerId');

      if (queryByEnquiry.docs.isNotEmpty) {
        final docId = queryByEnquiry.docs.first.id;
        try {
          HashMap<String, Object> updateMap = HashMap();
          updateMap["NUMBER_OF_BOTTLES"] =
              int.parse(enquiryCustomerMarketingFOCBottleCt.text);
          updateMap["ENQUIRY_ID"] = enquiryId;
          updateMap["ADDED_DATE"] = DateTime.now();
          updateMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
          updateMap["STATUS"] = "PENDING";
          updateMap["ADDED_BY"] = addedId;
          updateMap["ADDED_BY_NAME"] = addedName;
          updateMap["ADDED_BY_PHONE"] = addedPhone;
          updateMap["REMARKS"] = watchmanFocRemarkCt.text;
          updateMap["REQUEST_FROM"] = 'ENQUIRY';

          await db
              .collection("MARKETING_FOC_REQUESTS")
              .doc(docId)
              .set(updateMap, SetOptions(merge: true));
          session.trackWrite('MARKETING_FOC_REQUESTS', docId);

          isMarketingFocRequestSuccess = true;
          notifyListeners();
        } catch (e) {
          session.trackError(e.toString());
          print("Error updating Marketing FOC request: $e");
          isMarketingFocRequestSuccess = false;
          notifyListeners();
          rethrow;
        }
      } else {
        String key = "MFOC${DateTime.now().millisecondsSinceEpoch}";
        HashMap<String, Object> focMap = HashMap();
        focMap["ADDED_DATE"] = DateTime.now();
        focMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
        focMap["REMARKS"] = watchmanFocRemarkCt.text;
        focMap["NUMBER_OF_BOTTLES"] =
            int.parse(enquiryCustomerMarketingFOCBottleCt.text);
        focMap["REGION"] = region;
        focMap["REGION_ID"] = regionId;
        focMap["ROUTE_NUMBER"] = route;
        focMap["ROUTE"] = route;
        focMap["ROUTE_ID"] = selectedRouteId;
        focMap["CUSTOMER_ID"] = customerId;
        focMap["ENQUIRY_ID"] = enquiryId;
        focMap["ADDED_BY"] = addedId;
        focMap["ADDED_BY_NAME"] = addedName;
        focMap["ADDED_BY_PHONE"] = addedPhone;
        focMap["STATUS"] = "PENDING";
        focMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        focMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
        focMap["CUSTOMER_EXISTING_CUSTOMER"] =
            isExistingCustomer ? "YES" : "NO";
        focMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        focMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        focMap["SAME_AS_MOBILE"] = isSameAsMobile;
        focMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;

        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        focMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        focMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;

        if (isSameAsMobile) {
          focMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          focMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(focMap);

        focMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        focMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        focMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        focMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        focMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        focMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        focMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        focMap["LOCATION"] = enquiryCustomerLocationCt.text;
        focMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        focMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.parse(enquiryCustomerRequiredBottleCt.text);
        focMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
        focMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        focMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        focMap["VACATION_STATUS"] = "NO";
        focMap["REMARKS"] = enquiryCustomerRemarkCt.text;
        focMap["DELIVERY_DAY"] = selectedDeliveryDays;
        focMap["DELIVERY_DAY"] = selectedDeliveryDays;
        focMap["LOCATION"] = enquiryCustomerLocationCt.text;
        focMap["CUSTOMER_PRICE"] = waterPrice;
        focMap["CURRENT_WEEKLY_CONSUMPTION"] =
            enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
                : 0;
        focMap["CURRENT_PRICE"] = enquiryCustomerCurrentPrizeCt.text.isNotEmpty
            ? double.parse(enquiryCustomerCurrentPrizeCt.text)
            : 0;
        focMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        focMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        focMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
        focMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        focMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        focMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        focMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        focMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        focMap["REQUEST_FROM"] = 'ENQUIRY';
        await db.collection("MARKETING_FOC_REQUESTS").doc(key).set(focMap);
        session.trackWrite('MARKETING_FOC_REQUESTS', key);

        isMarketingFocRequestSuccess = true;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  void showAddFOC() {
    isExpanded = true;
    notifyListeners();
  }

  void addSelectedAccessory(int index) {
    if (!selectedAccessories.contains(index)) {
      selectedAccessories.add(index);
      notifyListeners();
    }
  }

  void removeSelectedBottle(int index) {
    selectedBottles.remove(index);
    notifyListeners();
  }

  void removeSelectedAccessory(int index) {
    selectedAccessories.remove(index);
    notifyListeners();
  }

  void toggleDropDown() {
    isDropdown = !isDropdown;
    notifyListeners();
  }

  void generateCoupon() {
    isCouponGenerated = true;
    notifyListeners();
  }

  void toggleManualCoupon(int index) {
    if (selectedManualCoupons.contains(index)) {
      selectedManualCoupons.remove(index);
    } else {
      selectedManualCoupons.add(index);
    }
    notifyListeners();
  }

  void toggleDigitalCoupon(int index) {
    if (selectedDigitalCoupons.contains(index)) {
      selectedDigitalCoupons.remove(index);
    } else {
      selectedDigitalCoupons.add(index);
    }
    notifyListeners();
  }

  void selectHotCoolDispenser() {
    isHotCoolDispenser = true;
    notifyListeners();
  }

  void selectBottleRak() {
    isBottleRak = true;
    notifyListeners();
  }

  void selectMiniWaterDispenser() {
    isMiniWaterDispenser = true;
    notifyListeners();
  }

  void selectManualPamp() {
    isManualPump = true;
    notifyListeners();
  }

  void selectTissueDoublePly() {
    isTissueDoubleply = true;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void unSelectHotCoolDispenser() {
    isHotCoolDispenser = false;
    notifyListeners();
  }

  void unSelectBottleRak() {
    isBottleRak = false;
    notifyListeners();
  }

  void unselectMiniWaterDispenser() {
    isMiniWaterDispenser = false;
    notifyListeners();
  }

  void unselectManualPamp() {
    isManualPump = false;
    notifyListeners();
  }

  void unselectTissueDoublePly() {
    isTissueDoubleply = false;
    notifyListeners();
  }

  selectPetBottles(String product) {
    int index =
        petBottleList.indexWhere((element) => element.productName == product);
    petBottleList[index].isSelected = true;
    petBottleList[index].salesCount = 0;
    petBottleList[index].plans = "One Time";
    petBottleList[index].approvalStatus = "PENDING";
    notifyListeners();
  }

  unselectPetBottles(String product) {
    _localSerialNumbers.removeWhere((serial) => serial.productId == product);
    int index =
        petBottleList.indexWhere((element) => element.productName == product);
    petBottleList[index].isSelected = false;
    petBottleList[index].plans = '';
    petBottleList[index].salesCount = 0;
    petBottleList[index].focCount = 0;
    petBottleList[index].focController.text = '0';
    notifyListeners();
  }

  setPetBottlesPaymentPlans(String productName, String value) {
    int index = petBottleList
        .indexWhere((element) => element.productName == productName);
    petBottleList[index].plans = value;
    notifyListeners();
  }

  setAccessoriesPaymentPlans(String productName, String value) {
    int index = accessoriesList
        .indexWhere((element) => element.productName == productName);
    accessoriesList[index].plans = value;
    notifyListeners();
  }

  selectAccessories(String product, List<ProductModel> productList,
      {bool isStandby = false}) {
    int index =
        productList.indexWhere((element) => element.productName == product);
    productList[index].isSelected = true;
    productList[index].salesCount = isStandby ? 1 : 0;
    productList[index].plans = "Sale";
    notifyListeners();
  }

  // unselectAccessories(String product,List<ProductModel>productList){
  //   _localSerialNumbers.removeWhere((serial) => serial.productId == product);
  //   int index = productList.indexWhere((element) => element.productName == product);
  //   productList[index].isSelected=false;
  //   productList[index].plans='Sale';
  //   productList[index].salesCount=0;
  //   notifyListeners();
  // }
  unselectAccessories(String product, List<ProductModel> productList) {
    int index =
        productList.indexWhere((element) => element.productName == product);
    if (index != -1) {
      String productId = productList[index].productId;
      int removedCount = _localSerialNumbers.length;
      _localSerialNumbers
          .removeWhere((serial) => serial.productId == productId);
      removedCount = removedCount - _localSerialNumbers.length;
      productList[index].isSelected = false;
      productList[index].plans = 'Sale';
      productList[index].salesCount = 0;

      print("Product unselected: ${productList[index].productName}");
    } else {
      print("ERROR: Product not found in list: $product");
    }
    notifyListeners();
  }

  double fiveGallonBottlePrice = 0;
  double waterPrice = 0;

  StreamSubscription? _fiveGallonSubscription;

  void fetchFiveGallonBottlePrice(String region) {
    _fiveGallonSubscription?.cancel();
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFiveGallonBottlePrice',
      customTag: region,
    );

    _fiveGallonSubscription = db
        .collection("FIVE_GALLON_BOTTLE")
        .doc(region)
        .snapshots()
        .listen((docSnapshot) {
      session.trackListen("FIVE_GALLON_BOTTLE", region);
      if (docSnapshot.exists) {
        Map<String, dynamic> map = docSnapshot.data() ?? {};

        fiveGallonBottlePrice = (map["BOTTLE_PRICE"] as num? ?? 0).toDouble();
        waterPrice = (map["WATER_PRICE"] as num? ?? 0).toDouble();

        debugPrint("fiveGallonBottlePrice $fiveGallonBottlePrice");
        debugPrint("waterPrice $waterPrice");
      } else {
        fiveGallonBottlePrice = 0.0;
        waterPrice = 0.0;
      }

      notifyListeners();
      session.end();
    }, onError: (e) {
      session.trackError(e.toString());
      debugPrint('Error listening to five gallon bottle price: $e');
      fiveGallonBottlePrice = 0.0;
      waterPrice = 0.0;
      notifyListeners();
      session.end();
    });
  }

  Future<void> getCustomerWiseBottlePrice(String id, String from) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerWiseBottlePrice',
      customTag: '$from-$id',
    );
    try {
      final collectionName = from == 'ENQUIRY' ? 'ENQUIRIES' : 'CUSTOMERS';
      final docSnapshot = await db.collection(collectionName).doc(id).get();
      session.trackRead(collectionName, id);

      if (docSnapshot.exists) {
        final data = docSnapshot.data() ?? {};

        final priceValue = data['CUSTOMER_PRICE'];
        if (priceValue != null) {
          waterPrice = double.tryParse(priceValue.toString()) ?? 0.0;
        } else {
          waterPrice = 0.0;
        }
        print('$waterPrice FK RFRKFRnnFNR $from');
        notifyListeners();
      } else {
        // Document not found — set default value
        waterPrice = 0.0;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      print('❌ Error fetching customer bottle price: $e');
      waterPrice = 0.0;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  String agreementIdOfCust = '';
  Future<void> getCustomerAgreement(
    String id,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerAgreement',
      customTag: id,
    );
    try {
      agreementIdOfCust = '';
      notifyListeners();
      final docSnapshot = await db.collection('ENQUIRIES').doc(id).get();
      session.trackRead('ENQUIRIES', id);

      if (docSnapshot.exists) {
        final data = docSnapshot.data() ?? {};

        agreementIdOfCust = data['AGREEMENT_ID']?.toString() ?? '';

        notifyListeners();
      } else {
        agreementIdOfCust = '';
        notifyListeners();
      }
      print(agreementIdOfCust);
      print("agreementIdOfCust");
    } catch (e) {
      session.trackError(e.toString());
      print('❌ Error fetching AGREEMENT_ID: $e');
      agreementIdOfCust = '';
      notifyListeners();
    } finally {
      session.end();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _debounceTimer?.cancel();
    focSubscription?.cancel();
    _fiveGallonSubscription?.cancel();
    stockTransferSubscription?.cancel();
    super.dispose();
  }

  double fiveGallonTotalPrize = 0;
  Future<void> increaseDepositQuantity(
    BuildContext context,
    String stockId,
    String productId,
  ) async {
    numberOfCoupons = 0;
    salesPaymentType = [];

    // 🔹 Step 1: Fetch available stock
    final int stockCount = await getStockCount(stockId, productId);

    // 🔹 Step 2: Calculate total usage (Deposit + Facility)
    final int totalUsed = depositQuantity + facilityQuantity;

    // 🔹 Step 3: Check if adding one more deposit exceeds stock
    if (totalUsed + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      return;
    }

    // 🔹 Step 4: Safe to increment deposit count
    depositQuantity++;
    depositCountCt.text = depositQuantity.toString();

    // 🔹 Step 5: Recalculate total price if needed
    fiveGallonTotalPrize = depositQuantity * fiveGallonBottlePrice;

    notifyListeners();
    calculateOrderTotal(context);
  }

  Future<int> getStockCount(String stockId, String productId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockCount',
      customTag: 'stock-$stockId-prod-$productId',
    );
    try {
      final docRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockId)
          .collection('PRODUCTS')
          .doc(productId);

      final docSnapshot = await docRef.get();
      session.trackRead('STOCKS/$stockId/PRODUCTS', productId);

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null && data.containsKey('STOCK')) {
          final stockValue = (data['STOCK'] ?? 0);
          if (stockValue is num) {
            return stockValue.toInt();
          }
        }
      }
      return 0;
    } catch (e) {
      session.trackError(e.toString());
      print('Error getting stock count: $e');
      return 0;
    } finally {
      session.end();
    }
  }

  TextEditingController depositCountCt = TextEditingController();
  TextEditingController facilityCountCt = TextEditingController();

  Future<void> setDepositQuantity(
    BuildContext context,
    int value,
    String stockId,
    String productId,
  ) async {
    numberOfCoupons = 0;
    salesPaymentType = [];

    // 🔹 Step 1: Fetch available stock
    final int stockCount = await getStockCount(stockId, productId);

    // 🔹 Step 2: Calculate total used including facility
    final int totalUsed = value + facilityQuantity;

    // 🔹 Step 3: Validate combined total
    if (totalUsed > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );

      // Allow only up to available stock (minus facility usage)
      final int allowedDepositQty = stockCount - facilityQuantity;

      depositQuantity = allowedDepositQty.clamp(0, stockCount);
      depositCountCt.text = depositQuantity.toString();
    } else if (value < 0) {
      depositQuantity = 0;
      depositCountCt.text = '0';
      showWarningSnackBar(context, '⚠️ Quantity cannot be negative');
    } else {
      // ✅ Safe to set
      depositQuantity = value;
      depositCountCt.text = value.toString();
    }

    // 🔹 Step 4: Recalculate total
    fiveGallonTotalPrize = depositQuantity * fiveGallonBottlePrice;

    notifyListeners();
  }

  clearDepositQuantity() {
    depositCountCt.text = '0';
    depositQuantity = 0;
    fiveGallonTotalPrize = 0;
    notifyListeners();
  }

  clearFacilityQuantity() {
    facilityCountCt.text = '0';
    facilityQuantity = 0;
    fiveGallonTotalPrize = 0;
    notifyListeners();
  }

  void clearAllWaterQuantities() {
    depositQuantity = 0;
    depositCountCt.text = '0';
    facilityQuantity = 0;
    facilityCountCt.text = '0';
    fiveGallonTotalPrize = 0;
    notifyListeners();
  }
  // Future<void> decreaseDepositQuantity(
  //     BuildContext context,
  //     String stockId,
  //     String productId,
  //     ) async {
  //   numberOfCoupons = 0;
  //   salesPaymentType = [];
  //
  //   // 🔹 Step 1: Prevent going below zero
  //   if (depositQuantity <= 0) {
  //     showWarningSnackBar(context, '⚠️ Quantity cannot be less than zero');
  //     return;
  //   }
  //
  //   // 🔹 Step 2: Get available stock
  //   final int stockCount = await getStockCount(stockId, productId);
  //
  //   // 🔹 Step 3: If no stock, block decrement
  //   if (stockCount <= 0) {
  //     showWarningSnackBar(context, '⚠️ No stock available for this item');
  //     return;
  //   }
  //
  //   // 🔹 Step 4: Safe to decrease
  //   depositQuantity--;
  //   depositCountCt.text = depositQuantity.toString();
  //
  //   // ✅ Update total price (only deposit part)
  //   fiveGallonTotalPrize = depositQuantity * fiveGallonBottlePrice;
  //
  //   notifyListeners();
  // }

  // inside your provider/state class
  bool _isDecreasing = false;
  bool get isDecreasing => _isDecreasing;

  Future<void> decreaseDepositQuantity(
    BuildContext context,
    String stockId,
    String productId,
  ) async {
    print('Attempting to decrease deposit quantity...');
    // Prevent concurrent calls (double-tap)
    if (_isDecreasing) return;
    _isDecreasing = true;

    try {
      numberOfCoupons = 0;
      salesPaymentType = [];

      // 🔹 Step 1: Prevent going below zero
      if (depositQuantity <= 0) {
        showWarningSnackBar(context, '⚠️ Quantity cannot be less than zero');
        return;
      }

      // 🔹 Step 2: Get available stock (await safely while lock is held)
      final int stockCount = await getStockCount(stockId, productId);

      // 🔹 Step 3: If no stock, block decrement
      if (stockCount <= 0) {
        print("8888888888");

        showWarningSnackBar(context, '⚠️ No stock available for this item');
        return;
      }

      // 🔹 Step 4: Safe to decrease
      depositQuantity--;
      depositCountCt.text = depositQuantity.toString();

      // ✅ Update total price (only deposit part)
      fiveGallonTotalPrize = depositQuantity * fiveGallonBottlePrice;

      notifyListeners();
    } finally {
      // Always release the lock
      _isDecreasing = false;
    }
  }

  Future<void> setFacilityQuantity(
    BuildContext context,
    int value,
    String stockId,
    String productId,
  ) async {
    // Reset related fields
    numberOfCoupons = 0;
    salesPaymentType = [];

    // 🔹 Step 1: Fetch available stock
    final int stockCount = await getStockCount(stockId, productId);

    // 🔹 Step 2: Calculate combined total
    final int totalUsed = value + depositQuantity;

    if (value == 0) {
      selectedCoupons.clear();
    }
    // 🔹 Step 3: Validate
    if (totalUsed > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );

      // Allow only up to available stock (minus deposit usage)
      final int allowedFacilityQty = stockCount - depositQuantity;

      facilityQuantity = allowedFacilityQty.clamp(0, stockCount);
      facilityCountCt.text = facilityQuantity.toString();
      selectedCoupons.clear();
    } else if (value < 0) {
      showWarningSnackBar(context, '⚠️ Quantity cannot be negative');
      facilityQuantity = 0;
      facilityCountCt.text = '0';
    } else {
      // ✅ Safe to set
      facilityQuantity = value;
      facilityCountCt.text = value.toString();
    }
    calculateOrderTotal(context);
    notifyListeners();
  }

  Future<void> increaseFacilityQuantity(
    BuildContext context,
    String stockId,
    String productId,
  ) async {
    numberOfCoupons = 0;
    salesPaymentType = [];

    print('$stockId FKRMFRF $productId');
    final int stockCount = await getStockCount(stockId, productId);

    final int totalUsed = depositQuantity + facilityQuantity;
    if (totalUsed + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available',
      );
      return;
    }

    facilityQuantity++;
    facilityCountCt.text = facilityQuantity.toString();
    selectedCoupons.clear();
    calculateOrderTotal(context);
    notifyListeners();
  }

  bool _isDecreasingFacility = false;
  bool get isDecreasingFacility => _isDecreasingFacility;

  Future<void> decreaseFacilityQuantity(
    BuildContext context,
    String stockId,
    String productId,
  ) async {
    // 🔒 Prevent multiple rapid taps
    if (_isDecreasingFacility) return;
    _isDecreasingFacility = true;

    try {
      numberOfCoupons = 0;
      salesPaymentType = [];

      // 🔹 Step 1: Prevent going below zero
      if (facilityQuantity <= 0) {
        showWarningSnackBar(context, '⚠️ Quantity cannot be less than zero');
        return;
      }

      // 🔹 Step 2: Get stock count
      final int stockCount = await getStockCount(stockId, productId);

      if (stockCount <= 0) {
        print("77777777");

        showWarningSnackBar(context, '⚠️ No stock available for this item');
        return;
      }

      // 🔹 Step 3: Safe to decrement
      facilityQuantity--;
      facilityCountCt.text = facilityQuantity.toString();
      selectedCoupons.clear();
      if (facilityQuantity <= 0) {
        selectedCoupons.clear();
      }
      calculateOrderTotal(context);
      notifyListeners();
    } finally {
      // 🔓 Always release the lock
      _isDecreasingFacility = false;
    }
  }

  Future<void> incrementPetBottleSale(
    BuildContext context,
    String productName,
    String productId,
  ) async {
    // final prefs = await SharedPreferences.getInstance();
    // final staffRouteId = prefs.getStringList('routeId');
    //
    // if (staffRouteId == null || staffRouteId.isEmpty) {
    //   showWarningSnackBar(context, '⚠️ No route ID found');
    //   return;
    // }
    //
    // String stockId = staffRouteId.first;

    salesPaymentType = [];

    // 🔹 Step 1: Find the product
    int index = petBottleList
        .indexWhere((element) => element.productName == productName);

    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found');
      return;
    }
    final selectedId = await PrefsHelper.getSelectedId();

    // 🔹 Step 2: Get available stock
    final int stockCount = await getStockCount(selectedId, productId);

    // 🔹 Step 3: Check if increment would exceed stock
    if (petBottleList[index].salesCount + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      return;
    }

    // 🔹 Step 4: Safe to increment
    petBottleList[index].salesCount++;

    notifyListeners();
  }

  bool _isDecreasingPetBottle = false;
  bool get isDecreasingPetBottle => _isDecreasingPetBottle;

  Future<void> decrementPetBottleSale(
    BuildContext context,
    String productName,
    String productId,
  ) async {
    // 🔒 Prevent fast double taps
    if (_isDecreasingPetBottle) return;
    _isDecreasingPetBottle = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final staffRouteId = prefs.getStringList('routeId');
      String stockId = staffRouteId!.first;

      salesPaymentType = [];

      // 🔹 Step 1: Find the product in list
      int index = petBottleList.indexWhere(
        (element) => element.productName == productName,
      );

      if (index == -1) {
        showWarningSnackBar(context, '⚠️ Product not found');
        return;
      }

      // 🔹 Step 2: Prevent going below minimum (1)
      if (petBottleList[index].salesCount <= 1) {
        showWarningSnackBar(context, '⚠️ Minimum quantity reached');
        return;
      }
      final selectedId = await PrefsHelper.getSelectedId();

      // 🔹 Step 3: Check stock
      final int stockCount = await getStockCount(selectedId, productId);

      if (stockCount <= 0) {
        print("6666666");
        showWarningSnackBar(context, '⚠️ No stock available for this item');
        return;
      }

      // 🔹 Step 4: Safe to decrement
      petBottleList[index].salesCount--;

      notifyListeners();
    } finally {
      // 🔓 Always release lock
      _isDecreasingPetBottle = false;
    }
  }

  Future<void> incrementPetBottleFoc(
    BuildContext context,
    String productName,
    String productId,
    int maxApproved,
  ) async {
    int index = petBottleList
        .indexWhere((element) => element.productName == productName);

    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found');
      return;
    }

    final selectedId = await PrefsHelper.getSelectedId();
    final int stockCount = await getStockCount(selectedId, productId);

    if (petBottleList[index].focCount + 1 > maxApproved) {
      showWarningSnackBar(
        context,
        '⚠️ Cannot exceed approved FOC count ($maxApproved)',
      );
      return;
    }

    if (petBottleList[index].focCount + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      return;
    }

    petBottleList[index].focCount++;
    petBottleList[index].focController.text =
        petBottleList[index].focCount.toString();

    notifyListeners();
  }

  Future<void> decrementPetBottleFoc(
    BuildContext context,
    String productName,
    String productId,
  ) async {
    print("dasdasdasdsa");
    int index = petBottleList.indexWhere(
      (element) => element.productName == productName,
    );

    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found');
      return;
    }

    if (petBottleList[index].focCount <= 0) {
      return;
    }

    petBottleList[index].focCount--;
    petBottleList[index].focController.text =
        petBottleList[index].focCount.toString();

    notifyListeners();
  }

  Future<void> setPetBottleFocQuantity(
    BuildContext context,
    int quantity,
    String productId,
    int maxApproved,
  ) async {
    int index =
        petBottleList.indexWhere((element) => element.productId == productId);
    if (index == -1) return;

    final selectedId = await PrefsHelper.getSelectedId();
    final int stockCount = await getStockCount(selectedId, productId);

    if (quantity > maxApproved) {
      showWarningSnackBar(
          context, '⚠️ Cannot exceed approved FOC count ($maxApproved)');
      petBottleList[index].focCount = 0;
      petBottleList[index].focController.text = '0';
    } else if (quantity > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      petBottleList[index].focCount = 0;
      petBottleList[index].focController.text = '0';
    } else {
      petBottleList[index].focCount = quantity;
      petBottleList[index].focController.text = quantity.toString();
    }
    notifyListeners();
  }

  // void incrementAccessoriesSale(String product) {
  //   salesPaymentType = [];
  //   int index = accessoriesList.indexWhere((element) => element.productName == product);
  //   accessoriesList[index].salesCount++;
  //   notifyListeners();
  // }
  //
  // void decrementAccessoriesSale(String product) {
  //   salesPaymentType = [];
  //   int index = accessoriesList.indexWhere((element) => element.productName == product);
  //   if (accessoriesList[index].salesCount > 1) {
  //     accessoriesList[index].salesCount--;
  //     accessoriesList[index].plans='Sale';
  //     // accessoriesList[index].isSelected=false;
  //   }
  //   notifyListeners();
  // }
  bool _isIncrementingAccessory = false;
  bool get isIncrementingAccessory => _isIncrementingAccessory;
  Future<void> incrementAccessoriesSale(
    BuildContext context,
    String product,
  ) async {
    if (_isIncrementingAccessory) return;
    _isIncrementingAccessory = true;
    notifyListeners();

    salesPaymentType = [];

    // ✅ Step 1: Find the product
    int index =
        accessoriesList.indexWhere((element) => element.productName == product);
    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found in accessories list');
      _isIncrementingAccessory = false;
      notifyListeners();
      return;
    }

    final currentProduct = accessoriesList[index];

    // ✅ Step 2: Get route ID safely (works for both Salesman & Driver)
    final stockId = await getUnifiedRouteId(context);
    if (stockId == null) return;
    final selectedId = await PrefsHelper.getSelectedId();

    // ✅ Step 3: Fetch available stock
    // final int stockCount = await getStockCount(stockId, currentProduct.productId);
    final int stockCount =
        await getStockCount(selectedId, currentProduct.productId);

    // ✅ Step 4: Check if increment exceeds stock
    if (currentProduct.salesCount + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      _isIncrementingAccessory = false;
      notifyListeners();
      return;
    }

    // ✅ Step 5: Safe to increment
    currentProduct.salesCount++;
    String productNameTrimmed = currentProduct.productName.trim();

    // ✅ Step 6: Check if this product requires QR scanning
    List<String> qrRequiredProducts = [
      "Used Hot & Cool Dispenser",
      "Fresh Hot & Cool Dispenser"
    ];

    bool isQRRequired = qrRequiredProducts.any((qrProduct) => productNameTrimmed
        .toLowerCase()
        .contains(qrProduct.trim().toLowerCase()));

    if (isQRRequired) {
      if (!_isShowingQRDialog) {
        _selectedProductsForQR.clear();
        _selectedProductsForQR.add(currentProduct);
        _currentQRIndex = 0;
        _isShowingQRDialog = true;
        notifyListeners();

        // ✅ Directly open dialog from here
        await showQRDialog(context, accessoriesList);
      }
    }
    _isIncrementingAccessory = false;
    notifyListeners();
  }

  Future<void> decrementAccessoriesSale(
    BuildContext context,
    String product,
  ) async {
    salesPaymentType = [];

    // ✅ Step 1: Find the product index
    int index =
        accessoriesList.indexWhere((element) => element.productName == product);
    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found in accessories list');
      return;
    }

    final currentItem = accessoriesList[index];

    // ✅ Step 2: Get route ID safely (works for both Salesman & Driver)
    // final stockId = await getUnifiedRouteId(context);
    final selectedId = await PrefsHelper.getSelectedId();

    // ✅ Step 3: Fetch available stock count
    final int stockCount =
        await getStockCount(selectedId, currentItem.productId);

    // ✅ Step 4: Check stock availability before decrement
    if (stockCount <= 0) {
      print("55555");

      showWarningSnackBar(context, '⚠️ No stock available for this item');
      return;
    }

    // ✅ Step 5: Safe to decrement only if salesCount > 0
    if (currentItem.salesCount > 1) {
      currentItem.salesCount--;
      currentItem.plans = 'Sale';

      String currentProductId = currentItem.productId;
      String productNameTrimmed = currentItem.productName.trim();

      List<String> qrRequiredProducts = [
        "Used Hot & Cool Dispenser",
        "Fresh Hot & Cool Dispenser"
      ];

      bool isQRProduct = qrRequiredProducts.any((qrProduct) =>
          productNameTrimmed
              .toLowerCase()
              .contains(qrProduct.trim().toLowerCase()));

      // ✅ Step 6: Remove last serial number if QR-based product
      if (isQRProduct && _localSerialNumbers.isNotEmpty) {
        for (int i = _localSerialNumbers.length - 1; i >= 0; i--) {
          if (_localSerialNumbers[i].productId == currentProductId) {
            _localSerialNumbers.removeAt(i);
            print('🧾 Serial number removed for: $productNameTrimmed');
            break;
          }
        }
      }
    } else {
      showWarningSnackBar(context, '⚠️ Cannot reduce below 1');
    }

    notifyListeners();
  }

  // Add this
  FocusNode priceFocusNode = FocusNode();

  void validateAndSetPrice(BuildContext context, dynamic item, String value) {
    double? enteredPrice = double.tryParse(value);
    double minAllowedPrice = (item.fetchedPrice ?? 0) * 0.80;

    if (enteredPrice != null && enteredPrice >= minAllowedPrice) {
      // ✅ Valid
      item.price = enteredPrice;
      calculateOrderTotal(context);
    } else {
      // ❌ Reset to original fetched price
      item.price = item.fetchedPrice ?? 0;
      item.priceController.text = item.fetchedPrice!.toStringAsFixed(2);
      item.priceController.selection = TextSelection.fromPosition(
        TextPosition(offset: item.priceController.text.length),
      );
    }
    notifyListeners();
  }

  Future<bool> checkStockAvailabilityForSalesExecutive(
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkStockAvailabilityForSalesExecutive',
    );
    try {
      final selectedId = await PrefsHelper.getSelectedId();

      if (selectedId == null) {
        log("No selectedId found");
        return true;
      }

      // Get STOCKS doc where TYPE_ID == selectedId
      final stocksQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: selectedId)
          .get();
      session.trackQuery('STOCKS', 'TYPE_ID=$selectedId');

      if (stocksQuery.docs.isEmpty) {
        log("No stock document found for selectedId: $selectedId");
        return true;
      }

      final stockDoc = stocksQuery.docs.first;

      // Get all PRODUCTS sub-collection docs
      final productsSnapshot =
          await stockDoc.reference.collection('PRODUCTS').get();
      session.trackRead('STOCKS/${stockDoc.id}/PRODUCTS', 'ALL',
          productsSnapshot.docs.length);

      if (productsSnapshot.docs.isEmpty) {
        log("No products found in STOCKS sub-collection");
        return true;
      }

      // Build stockMap: PRODUCT_ID -> { STOCK, productName }
      final Map<String, Map<String, dynamic>> stockMap = {};
      for (var doc in productsSnapshot.docs) {
        final data = doc.data();
        final productId = data['PRODUCT_ID']?.toString();
        if (productId != null) {
          stockMap[productId] = {
            'STOCK': (data['STOCK'] is int)
                ? data['STOCK']
                : int.tryParse(data['STOCK'].toString()) ?? 0,
            'productName': data['PRODUCT_NAME'] ?? productId,
          };
        }
      }

      final List<Map<String, dynamic>> insufficientProducts = [];

      // ── Check 1: Five Gallon ─────────────────────────────────────────────
      // Sum of deposit + facility + approvedFocBottles + approvedMarketingFocBottles
      final int depositCount = int.tryParse(depositCountCt.text) ?? 0;
      final int facilityCount = int.tryParse(facilityCountCt.text) ?? 0;
      final int fiveGallonTotal = depositCount +
          facilityCount +
          approvedFocBottles +
          approvedMarketingFocBottles;

      log("fiveGallonTotal: $fiveGallonTotal (deposit:$depositCount + facility:$facilityCount + foc:$approvedFocBottles + mfoc:$approvedMarketingFocBottles)");

      if (fiveGallonTotal > 0) {
        // Get fiveGallonProductId from SalesManProvider
        final salesManProvider =
            Provider.of<SalesManProvider>(context, listen: false);
        final String? fiveGallonProductId =
            salesManProvider.fiveGallonProductId;

        if (fiveGallonProductId != null) {
          final fiveGallonStock = stockMap[fiveGallonProductId];
          if (fiveGallonStock != null) {
            final int availableStock = fiveGallonStock['STOCK'];
            log("Five gallon available stock: $availableStock, required: $fiveGallonTotal");
            if (fiveGallonTotal > availableStock) {
              insufficientProducts.add({
                'productName': fiveGallonStock['productName'],
                'stock': availableStock,
              });
            }
          } else {
            log("fiveGallonProductId $fiveGallonProductId not found in stock map");
          }
        }
      }

      // ── Check 2: Pet Bottles (salesCount + focCount) ─────────────────────
      final selectedPetBottles =
          petBottleList.where((p) => p.isSelected || p.focCount > 0).toList();

      for (var item in selectedPetBottles) {
        final int totalRequired = item.salesCount + item.focCount;
        if (totalRequired > 0) {
          final productStock = stockMap[item.productId];
          if (productStock != null) {
            final int availableStock = productStock['STOCK'];
            log("PetBottle ${item.productName}: required=$totalRequired, available=$availableStock");
            if (totalRequired > availableStock) {
              insufficientProducts.add({
                'productName': item.productName,
                'stock': availableStock,
              });
            }
          } else {
            log("PetBottle product ${item.productId} not found in stock map");
          }
        }
      }

      // ── Check 3: Accessories ─────────────────────────────────────────────
      final selectedAccessories = accessoriesList
          .where((a) => a.isSelected && a.salesCount > 0)
          .toList();

      for (var item in selectedAccessories) {
        final productStock = stockMap[item.productId];
        if (productStock != null) {
          final int availableStock = productStock['STOCK'];
          log("Accessory ${item.productName}: required=${item.salesCount}, available=$availableStock");
          if (item.salesCount > availableStock) {
            insufficientProducts.add({
              'productName': item.productName,
              'stock': availableStock,
            });
          }
        } else {
          log("Accessory product ${item.productId} not found in stock map");
        }
      }

      // ── Show popup if any insufficient ────────────────────────────────────
      if (insufficientProducts.isNotEmpty) {
        log("🔴 Insufficient stock for ${insufficientProducts.length} product(s)");
        await _showInsufficientStockDialog(context, insufficientProducts);
        return false;
      }

      return true;
    } catch (e, stack) {
      session.trackError(e.toString());
      log("Error checking stock availability (SE): $e\n$stack");
      return true;
    } finally {
      session.end();
    }
  }

  Future<void> _showInsufficientStockDialog(
    BuildContext context,
    List<Map<String, dynamic>> insufficientProducts,
  ) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 26),
            SizedBox(width: 8),
            Text(
              'Insufficient Stock',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'The following products do not have enough stock:',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: insufficientProducts.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, index) {
                  final product = insufficientProducts[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product['productName'] ?? 'Unknown Product',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            'Stock: ${product['stock']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'OK',
              style: TextStyle(fontWeight: FontWeight.bold, color: cl000000),
            ),
          ),
        ],
      ),
    );
  }

  List<ProductModel> petBottleList = [];
  List<ProductModel> accessoriesList = [];
  List<ProductModel> extraAgreementAccessoriesList = [];
  List<ExistingProductModel> existingAccessoriesList = [];
  List<ProductModel> productsList = [];

  void setExistingAccessoriesList(List<ExistingProductModel> accessories) {
    existingAccessoriesList = accessories;
    notifyListeners();
    print(
        "Assigned existingAccessoriesList: ${existingAccessoriesList.map((p) => '${p.productName}: Sale=${p.productSaleQuantity.text}, Facility=${p.productFacilityQuantity.text}, SalesCount=${p.salesCount}, Plans=${p.plans}, IsSelected=${p.isSelected}').toList()}");
  }

  void clearAllSelections() {
    isOneTimeCustomer = false;
    for (var acc in existingAccessoriesList) {
      acc.productSaleQuantity.clear();
      acc.productFacilityQuantity.clear();
      acc.salesCount = 0;
      acc.isSelected = false;
      acc.plans = '';
    }
    for (var pet in petBottleList) {
      pet.productSaleQuantity.clear();
      pet.productFacilityQuantity.clear();
      pet.salesCount = 0;
      pet.isSelected = false;
      pet.plans = '';
      pet.focCount = 0;
      pet.editedPrice = pet.price;
    }
    notifyListeners();
  }

  clearExtraAgreements() {
    for (var element in extraAgreementAccessoriesList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    notifyListeners();
  }

  bool isFetchingInitialData = false;
  // Future<void> fetchPetBottlesAndAccessories(String region) async {
  //   debugPrint("Fetching products for region: $region");
  //   try {
  //     petBottleList.clear();
  //     productsList.clear();
  //     accessoriesList.clear();
  //     discountedPetBottleList.clear();
  //     extraAgreementAccessoriesList.clear();
  //     final QuerySnapshot snapshot = await db.collection("PRODUCTS").get();
  //     if (snapshot.docs.isEmpty) return;
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var document in snapshot.docs) {
  //         Map<String, dynamic> map = document.data() as Map<String, dynamic>;

  //         final regionData = map["PRODUCT_PRICE"]?[region];

  //         final double price = (regionData?['PRICE'] ?? 0).toDouble();
  //         final double offerPrice =
  //             (regionData?['OFFER_PRICE'] ?? 0).toDouble();
  //         final double offPrice = (regionData?['OFF_PRICE'] ?? 0).toDouble();

  //         String productCategory = map["PRODUCT_CATEGORY_NAME"] ?? "";
  //         final productName = map["PRODUCT_NAME"] ?? "";
  //         final product = ProductModel(
  //           map["PRODUCT_ID"] ?? "",
  //           map["PRODUCT_IMAGE"] ?? "",
  //           productName,
  //           price,
  //           0,
  //           false,
  //           '',
  //           productCategory,
  //           offerPrice,
  //           offPrice,
  //           region,
  //           TextEditingController(), // or preload a value if needed
  //           TextEditingController(),
  //           price,
  //           map["RETURN_PRODUCT_ID"] ?? "",
  //           map["APPROVAL_STATUS"] ?? "",
  //           map["FOC_APPROVAL_STATUS"] ?? "",
  //           map["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0.0,

  //           // or preload a value if needed
  //         );

  //         productsList.add(product);

  //         // ✅ Categorize inside loop (faster)
  //         if (productCategory == "Pet Bottles" ||
  //             productName == "Tissue (5pcs)") {
  //           petBottleList.add(product);
  //         } else if ((productCategory == "Accessories" ||
  //                 productCategory == "Others") &&
  //             productName != "Tissue (5pcs)") {
  //           accessoriesList.add(product);
  //         }
  //       }
  //       extraAgreementAccessoriesList = accessoriesList.toSet().toList();
  //       existingAccessoriesList = extraAgreementAccessoriesList.map((e) {
  //         return ExistingProductModel(
  //           e.productId,
  //           e.productImage,
  //           e.productName,
  //           e.price,
  //           e.salesCount,
  //           e.isSelected,
  //           e.plans,
  //           e.productCategory,
  //           e.offerPrice,
  //           e.offPrice,
  //           e.region,
  //           TextEditingController(), // or preload a value if needed
  //           TextEditingController(), // or preload a value if needed
  //         );
  //       }).toList();
  //       notifyListeners();
  //     }
  //   } catch (error) {
  //     debugPrint("Error fetching products: ${productsList.length}");
  //   }
  // }

  Future<void> fetchPetBottlesAndAccessories(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesAndAccessories',
      customTag: region,
    );
    debugPrint("Fetching products for region: $region");
    try {
      petBottleList.clear();
      productsList.clear();
      accessoriesList.clear();
      discountedPetBottleList.clear();
      extraAgreementAccessoriesList.clear();

      QuerySnapshot snapshot;

      try {
        snapshot = await db
            .collection("PRODUCTS")
            .get(const GetOptions(source: Source.cache));
        session.trackRead("PRODUCTS", "cache", snapshot.docs.length);
        debugPrint(
            "✅ PRODUCTS fetched from cache: ${snapshot.docs.length} docs");
      } catch (_) {
        debugPrint("⚠️ Cache empty, trying server...");
        snapshot = await db
            .collection("PRODUCTS")
            .get(const GetOptions(source: Source.server))
            .timeout(const Duration(seconds: 15));
        session.trackRead("PRODUCTS", "server", snapshot.docs.length);
        debugPrint(
            "✅ PRODUCTS fetched from server: ${snapshot.docs.length} docs");
      }

      if (snapshot.docs.isEmpty) {
        debugPrint("⚠️ No products found in PRODUCTS collection");
        return;
      }

      _processProductDocs(snapshot.docs, region);
    } catch (error, stack) {
      session.trackError(error.toString());
      debugPrint("❌ Error fetching products: $error");
      debugPrint("❌ StackTrace: $stack");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void _processProductDocs(List<QueryDocumentSnapshot> docs, String region) {
    for (var document in docs) {
      Map<String, dynamic> map = document.data() as Map<String, dynamic>;

      final regionData = map["PRODUCT_PRICE"]?[region];
      final double price = (regionData?['PRICE'] ?? 0).toDouble();
      final double offerPrice = (regionData?['OFFER_PRICE'] ?? 0).toDouble();
      final double offPrice = (regionData?['OFF_PRICE'] ?? 0).toDouble();

      String productCategory = map["PRODUCT_CATEGORY_NAME"] ?? "";
      final productName = map["PRODUCT_NAME"] ?? "";

      final product = ProductModel(
        map["PRODUCT_ID"] ?? "",
        map["PRODUCT_IMAGE"] ?? "",
        productName,
        price,
        0,
        false,
        '',
        productCategory,
        offerPrice,
        offPrice,
        region,
        TextEditingController(),
        TextEditingController(),
        price,
        map["RETURN_PRODUCT_ID"] ?? "",
        map["APPROVAL_STATUS"] ?? "",
        map["FOC_APPROVAL_STATUS"] ?? "",
        map["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0.0,
        productStatus: map["PRODUCT_STATUS"] ?? "Stand By",
        piecesCount: map["PIECES_COUNT"] != null
            ? (map["PIECES_COUNT"] as num).toInt()
            : null,
      );

      productsList.add(product);

      if (productCategory == "Pet Bottles" || productName == "Tissue (5pcs)") {
        petBottleList.add(product);
      } else if ((productCategory == "Accessories" ||
              productCategory == "Others") &&
          productName != "Tissue (5pcs)") {
        accessoriesList.add(product);
      }
    }

    extraAgreementAccessoriesList = accessoriesList.toSet().toList();
    existingAccessoriesList = extraAgreementAccessoriesList.map((e) {
      return ExistingProductModel(
        e.productId,
        e.productImage,
        e.productName,
        e.price,
        e.salesCount,
        e.isSelected,
        e.plans,
        e.productCategory,
        e.offerPrice,
        e.offPrice,
        e.region,
        TextEditingController(),
        TextEditingController(),
      );
    }).toList();

    notifyListeners();
    debugPrint(
        "✅ fetchPetBottlesAndAccessories COMPLETE - products: ${productsList.length} | petBottles: ${petBottleList.length} | accessories: ${accessoriesList.length}");
  }

  List<int> selectedBottles = [];
  List<int> selectedAccessories = [];
  // Add new methods for multiple selection
  void addSelectedBottle(int index) {
    if (!selectedBottles.contains(index)) {
      selectedBottles.add(index);
      notifyListeners();
    }
  }

  void clearSelections() {
    selectedBottles.clear();
    selectedAccessories.clear();
    notifyListeners();
  }

  Future<void> loopCoupon() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loopCoupon',
    );
    try {
      List<Map<String, dynamic>> coupons = [
        {
          "NAME": "28 bottle + Cooler",
          "PRICE": 425,
          "SYMBOL": "AED",
          "OFFER_PRICE": 0,
          "OFFER": "NO",
          "REGION": "Abu dhabi",
          "OFFER_PERCENTAGE": ""
        },
        {
          "NAME": "58 bottle",
          "PRICE": 320,
          "SYMBOL": "AED",
          "OFFER_PRICE": 377,
          "OFFER": "YES",
          "REGION": "Abu dhabi",
          "OFFER_PERCENTAGE": "15.1%"
        },
        {
          "NAME": "28 bottle",
          "PRICE": 160,
          "SYMBOL": "AED",
          "OFFER_PRICE": 182,
          "OFFER": "YES",
          "REGION": "Abu dhabi",
          "OFFER_PERCENTAGE": "12.1%"
        },
        {
          "NAME": "11 bottle",
          "PRICE": 65,
          "SYMBOL": "AED",
          "OFFER_PRICE": 71.5,
          "OFFER": "YES",
          "REGION": "Abu dhabi",
          "OFFER_PERCENTAGE": "9.1%"
        }
      ];

      for (var coupon in coupons) {
        final value = await db
            .collection("COUPONS")
            .where("REGION", isEqualTo: "Abu dhabi")
            .get();
        session.trackQuery("COUPONS", "REGION=Abu dhabi", value.docs.length);

        if (value.docs.isNotEmpty) {
          for (var element in value.docs) {
            await db
                .collection("COUPONS")
                .doc(element.id)
                .set(coupon, SetOptions(merge: true));
            session.trackWrite("COUPONS", element.id);
          }
        }
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  List<CouponModel> manualCouponList = [];

  Future<void> fetchCouponRegionWise(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponRegionWise',
      customTag: region,
    );
    try {
      manualCouponList.clear();

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("COUPONS")
          .where("REGION", isEqualTo: region)
          .get();
      session.trackQuery("COUPONS", "REGION=$region");

      if (querySnapshot.docs.isNotEmpty) {
        manualCouponList = querySnapshot.docs.map((doc) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          return CouponModel(
            qty: _toInt(map['QUANTITY']), // ✅ FIXED

            couponId: map["COUPON_ID"] ?? "",
            name: map["NAME"] ?? "",
            price: _toDouble(map["PRICE"]),
            symbol: map["SYMBOL"] ?? "",
            offerPrice: _toDouble(map["OFFER_PRICE"]),
            offer: _toDouble(map["OFFER"]),
            region: map["REGION"] ?? "",
            offerPercentage: map["OFFER_PERCENTAGE"] ?? "",
            isSelected: false,
            couponVatAmountTotal: _toDouble(map["COUPON_VAT_AMOUNT_TOTAL"]),
          );
        }).toList();

        debugPrint("manualCouponList : ${manualCouponList.length}");
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Error fetching coupons by region: $e');
    } finally {
      session.end();
    }
  }

  double _toDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  int _toInt(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    if (value is double) return value.toInt();

    if (value is String) {
      return int.tryParse(value) ?? 0;
    }

    return 0;
  }

  manualCouponSelection(int index) {
    manualCouponList[index].isSelected = !manualCouponList[index].isSelected!;
    notifyListeners();
  }

  String currentIndexName = "Residence Customer";
  void updateIndex(String itemName) {
    currentIndexName = itemName;
    notifyListeners();
  }

  String selectedCustomerCategory = "Residence Customer";

  void setSelectedCategory(String category) {
    selectedCustomerCategory = category;
    notifyListeners();
  }

  bool isBachelor = false;
  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  bool isExistingCustomer = false;
  void existingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  bool isPetBottleCustomer = false;
  void togglePetBottleCustomer(bool value) {
    isPetBottleCustomer = value;
    notifyListeners();
  }

  bool isOneTimeCustomer = false;

  void toggleOneTimeCustomer(bool value) {
    isOneTimeCustomer = value;
    if (value) {
      selectedDeliveryDays.clear();
      enquiryCustomerDeliveryDayCt.clear();
    }
    notifyListeners();
  }

  bool isCreditCustomer = false;
  void creditCustomer(bool value) {
    isCreditCustomer = value;
    notifyListeners();
  }

  String mobileNumber = '';
  String whatsappNumber = '';
  bool isSameAsMobile = false;

  String primaryCountryCode = '+971';
  String primaryCountryCodeISO = 'AE';
  String whatsAppCountryCode = '+971';
  String whatsAppCountryCodeISO = 'AE';
  List<String> alternateCountryCodes = ['+971', '+971', '+971'];
  List<String> alternateCountryCodesISO = ['AE', 'AE', 'AE'];

  Map<String, String> parsePhoneNumber(String phone) {
    String clean = phone.trim();
    if (!clean.startsWith('+')) {
      if (clean.startsWith('971')) {
        return {
          'dialCode': '+971',
          'codeISO': 'AE',
          'number': clean.substring(3)
        };
      }
      return {'dialCode': '+971', 'codeISO': 'AE', 'number': clean};
    }
    final prefixes = {
      '+971': 'AE',
      '+91': 'IN',
      '+966': 'SA',
      '+968': 'OM',
      '+974': 'QA',
      '+973': 'BH',
      '+965': 'KW',
    };
    for (var prefix in prefixes.keys) {
      if (clean.startsWith(prefix)) {
        return {
          'dialCode': prefix,
          'codeISO': prefixes[prefix]!,
          'number': clean.substring(prefix.length)
        };
      }
    }
    return {'dialCode': '+971', 'codeISO': 'AE', 'number': clean};
  }

  void setPrimaryCountryCode(String code, String iso) {
    primaryCountryCode = code;
    primaryCountryCodeISO = iso;
    if (isSameAsMobile) {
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

  void setAlternateCountryCode(int index, String code, String iso) {
    while (alternateCountryCodes.length <= index) {
      alternateCountryCodes.add('+971');
      alternateCountryCodesISO.add('AE');
    }
    alternateCountryCodes[index] = code;
    alternateCountryCodesISO[index] = iso;
    notifyListeners();
  }

  List<String> getPrependedPhoneNumbers() {
    List<String> phoneNumbers = [];
    for (int i = 0; i < customerPhoneControllers.length; i++) {
      String num = customerPhoneControllers[i].text.trim();
      if (i == 0) {
        phoneNumbers.add(primaryCountryCode + num);
      } else {
        String code = (i - 1 < alternateCountryCodes.length)
            ? alternateCountryCodes[i - 1]
            : '+971';
        phoneNumbers.add(code + num);
      }
    }
    return phoneNumbers;
  }

  void addCountryCodesToMap(Map<String, dynamic> map) {
    map["COUNTRY_CODE"] = primaryCountryCode;
    map["WHATSAPP_COUNTRY_CODE"] = whatsAppCountryCode;
    map["CUSTOMER_PHONE_NUMBERS"] = getPrependedPhoneNumbers();
  }

  void toggleSameAsMobileNumber(bool value) {
    isSameAsMobile = value;

    if (isSameAsMobile && customerPhoneControllers[0].text.isNotEmpty) {
      enquiryCustomerWhatsappCt.text = customerPhoneControllers[0].text;
      whatsAppCountryCode = primaryCountryCode;
      whatsAppCountryCodeISO = primaryCountryCodeISO;
      validateRoomAndPhones(changedPhoneIndex: 999);

      print("eeeeeeeeeeeeeeeeeeee : ${enquiryCustomerWhatsappCt.text}");
    } else {
      enquiryCustomerWhatsappCt.clear();
    }

    notifyListeners();
  }

  void updateWhatsAppNumber(String value) {
    enquiryCustomerWhatsappCt.text = value;
    validateRoomAndPhones(changedPhoneIndex: 999);

    notifyListeners();
  }

  List<CustomerTypeModel> customerCategoryList = [];
  fetchCustomerCategory() {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerCategory',
    );
    customerCategoryList.clear();
    db.collection("CUSTOMER_TYPES").get().then((value) {
      session.trackRead("CUSTOMER_TYPES", "ALL", value.docs.length);
      if (value.docs.isNotEmpty) {
        customerCategoryList.clear();
        for (var element in value.docs) {
          Map<dynamic, dynamic> map = element.data();
          customerCategoryList.add(CustomerTypeModel(
            map["CUSTOMER_NAME"] ?? '',
            map["CUSTOMER_ID"] ?? '',
          ));
        }
        notifyListeners();
      }
      session.end();
    }).catchError((e) {
      session.trackError(e.toString());
      session.end();
    });
  }

  /// add enquiry settings
  TextEditingController enquiryCustomerNameCt = TextEditingController();
  TextEditingController enquiryCustomerPhoneCt = TextEditingController();
  TextEditingController enquiryCustomerWhatsappCt = TextEditingController();
  TextEditingController enquiryCustomerEmailCt = TextEditingController();
  TextEditingController enquiryCustomerLocationCt = TextEditingController();
  TextEditingController enquiryCustomerAuthorityNameCt =
      TextEditingController();
  TextEditingController enquiryCustomerDesignationCt = TextEditingController();
  TextEditingController enquiryCustomerStaffPhoneCt = TextEditingController();
  TextEditingController enquiryCustomerLandmarkCt = TextEditingController();
  TextEditingController enquiryCustomerMainRoadCt = TextEditingController();
  TextEditingController enquiryCustomerStreetCt = TextEditingController();
  TextEditingController enquiryCustomerFloorCt = TextEditingController();
  TextEditingController enquiryCustomerRoomNumberCt = TextEditingController();
  TextEditingController enquiryCustomerRequiredBottleCt =
      TextEditingController();
  TextEditingController enquiryCustomerWaterPriceCt = TextEditingController();
  TextEditingController enquiryCustomerFOCBottleCt = TextEditingController();
  TextEditingController enquiryCustomerCreditLimitCt = TextEditingController();
  TextEditingController enquiryCustomerNoOfDispenserCt =
      TextEditingController();
  TextEditingController enquiryCustomerRemarkCt = TextEditingController();
  TextEditingController enquiryCustomerFollowUpDateCt = TextEditingController();
  TextEditingController enquiryCustomerBuildingLocationCt =
      TextEditingController();
  TextEditingController enquiryCustomerCurrentPrizeCt = TextEditingController();
  TextEditingController enquiryCustomerCurrentWeeklyConsumptionCt =
      TextEditingController();
  TextEditingController enquiryCustomerBuildingNameCt = TextEditingController();
  TextEditingController enquiryCustomerBuildingIdCt = TextEditingController();
  TextEditingController enquiryCustomerBuildingSectionCt =
      TextEditingController();
  TextEditingController enquiryCustomerBuildingNumberCt =
      TextEditingController();
  TextEditingController enquiryCustomerCurrentSupplierCt =
      TextEditingController();
  TextEditingController enquiryCustomerCurrentSupplierIdCt =
      TextEditingController();
  TextEditingController enquiryCustomerDeliveryDayCt = TextEditingController();
  List<String> selectedDeliveryDays = [];
  TextEditingController existingDepositCt = TextEditingController();
  TextEditingController existingFacilityCt = TextEditingController();
  TextEditingController enquiryTrnNumberController = TextEditingController();

  String? currentEnquiryId;
  DateTime enquiryFollowUpDate = DateTime.now();
  double enquiryBuildingLocationLatitude = 0;
  double enquiryBuildingLocationLongitude = 0;
  String paymentMode = "";
  String paymentTerm = "";
  bool enquiryDndStatus = false;
  List<dynamic> salesPaymentType = [];
  Map<String, TextEditingController> salesPaymentControllers = {};

  void setSelectedPaymentType(String value) {
    if (salesPaymentType.contains(value)) {
      salesPaymentType.remove(value);
      // Clear the controller before removing it
      salesPaymentControllers[value]?.clear();
      salesPaymentControllers.remove(value);
      // Also clear error text for this payment type
      if (value == "Cash") {
        errorText1 = null;
      } else if (value == "Card") {
        errorText2 = null;
      } else if (value == "Coupon") {
        errorText3 = null;
        removeFullSelectedCoupon();
      }
    } else {
      salesPaymentType.add(value);
      salesPaymentControllers[value] = TextEditingController();
    }
    if (salesPaymentType.length > 1) {
      checkGrandAmountEqual = true;
    } else {
      checkGrandAmountEqual = false;
    }
    notifyListeners();
  }

  void removeFullSelectedCoupon() {
    selectedCoupons.clear();

    notifyListeners();
  }

  String? errorText1;
  String? errorText2;
  String? errorText3;
  String? errorText4;
  bool checkGrandAmountEqual = false;
  int numberOfCoupons = 0;

  // Clear payment selections (checkboxes and amounts) when products/coupon books change
  void clearPaymentSelections() {
    salesPaymentType.clear();
    salesPaymentControllers['Cash']?.clear();
    salesPaymentControllers['Card']?.clear();
    salesPaymentControllers['Coupon']?.clear();
    errorText1 = null;
    errorText2 = null;
    errorText3 = null;
    checkGrandAmountEqual = false;
    notifyListeners();
  }

  void checkGrandTotalAmount(
    String field,
    BuildContext context,
  ) {
    // ---------------------------------------
    // 1️⃣ BASIC PAYMENT VALUES (Cash + Card only)
    // ---------------------------------------
    double cashAmount = salesPaymentType.length == 1 &&
            salesPaymentType.contains("Cash")
        ? saleGrandTotalAmount
        : double.tryParse(salesPaymentControllers["Cash"]?.text ?? "0") ?? 0.0;

    double cardAmount = salesPaymentType.length == 1 &&
            salesPaymentType.contains("Card")
        ? saleGrandTotalAmount
        : double.tryParse(salesPaymentControllers["Card"]?.text ?? "0") ?? 0.0;
    double bankAmountNew =
        salesPaymentType.length == 1 && salesPaymentType.contains("Online")
            ? saleGrandTotalAmount
            : double.tryParse(salesPaymentControllers["Online"]?.text ?? "0") ??
                0.0;
    bankTransferAmountNew = bankAmountNew;

    // double userEnteredAmount = cashAmount + cardAmount;
    double userEnteredAmount = cashAmount + cardAmount + bankAmountNew;
    // ---------------------------------------
    // 2️⃣ MULTI–COUPON COUNT
    // ---------------------------------------
    int totalCouponUnits = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );

    // ---------------------------------------
    // 3️⃣ RE-CALCULATE ORDER TOTAL
    // coupon deduction is already applied inside calculateOrderTotal()
    // ---------------------------------------
    calculateOrderTotal(context);
    double grandTotal = saleGrandTotalAmount; // Already coupon-deducted

    // ---------------------------------------
    // 4️⃣ RESET ERRORS
    // ---------------------------------------
    errorText1 = null;
    errorText2 = null;
    errorText3 = null;
    errorText4 = null;
    checkGrandAmountEqual = false;

    // ---------------------------------------
    // 5️⃣ COUPON LIMIT CHECK
    // ---------------------------------------
    int maxCouponsAllowed = depositQuantity + facilityQuantity;

    if (totalCouponUnits > maxCouponsAllowed) {
      errorText3 = "Coupon quantity cannot exceed $maxCouponsAllowed";
      checkGrandAmountEqual = true;
      notifyListeners();
      return;
    }

    // ---------------------------------------
    // 6️⃣ PAYMENT AMOUNT MATCH VALIDATION
    // ---------------------------------------
    print(
        "${userEnteredAmount.toStringAsFixed(2)}  <<ENTERED | TOTAL>>  ${grandTotal.toStringAsFixed(2)} $totalCouponUnits");

    if (userEnteredAmount.toStringAsFixed(2) != grandTotal.toStringAsFixed(2)) {
      // MISMATCH
      if (field == "Cash") {
        errorText1 = "Amount must equal Total";
      } else if (field == "Card") {
        errorText2 = "Amount must equal Total";
      } else if (field.contains("COUPON")) {
        errorText3 = "Coupon mismatch";
      } else if (field == "Online") {
        errorText4 = "Amount must equal Total";
      }

      checkGrandAmountEqual = true;
    } else {
      // PERFECT MATCH
      checkGrandAmountEqual = false;
    }

    notifyListeners();
  }

  void checkGrandTotalAmountOld(
    String field,
    BuildContext context,
  ) {
    final double cashAmount =
        double.tryParse(salesPaymentControllers["Cash"]?.text ?? '') ?? 0.0;
    final double cardAmount =
        double.tryParse(salesPaymentControllers["Card"]?.text ?? '') ?? 0.0;
    final int couponCount =
        int.tryParse(salesPaymentControllers["Coupon"]?.text ?? '') ?? 0;
    numberOfCoupons = couponCount;
    final double couponAmount = couponCount * waterPrice;
    final double totalEntered = cashAmount + cardAmount;
    // final double totalEntered = cashAmount + cardAmount + couponAmount ;

    // Call method to update salesDetailsGrandTotal
    calculateOrderTotal(context);

    // Reset all errors
    errorText1 = '';
    errorText2 = '';
    errorText3 = '';
    checkGrandAmountEqual = false;

    print('$totalEntered JR FRFJRFR $saleGrandTotalAmount');
    if (couponCount > (depositQuantity + facilityQuantity)) {
      errorText3 =
          "Coupon count cannot exceed ${(depositQuantity + facilityQuantity)}";
      salesPaymentControllers["Coupon"]?.clear();
      checkGrandAmountEqual = true;
    } else if (totalEntered != saleGrandTotalAmount) {
      print(' Code enters here ');
      if (field == "Cash") {
        errorText1 = "Amount must equal Total";
      } else if (field == "Card") {
        errorText2 = "Amount must equal Total";
      } else if (field == "Coupon") {
        errorText3 = "Amount must equal Total";
      }
      checkGrandAmountEqual = true;
    } else {
      checkGrandAmountEqual = false;
    }
    if (totalEntered == saleGrandTotalAmount) {
      errorText1 = null;
      errorText2 = null;
      errorText3 = null;
      checkGrandAmountEqual = false;
    } else {
      checkGrandAmountEqual = true;
    }
    notifyListeners();
  }

  // String salesPaymentType = '';
  // void setSelectedPaymentType(String? value) {
  //   salesPaymentType = value ?? '';
  //   notifyListeners();
  // }
  setDndStatus(bool value) {
    enquiryDndStatus = value;
    notifyListeners();
  }

  final List<String> daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday',
  ];
  List<String> paymentModesList = [
    'Cash',
    'Upi',
    'Cheque',
  ];
  List<String> paymentTermsList = [
    '30 days',
    '60 days',
    '3 Month',
    '4 Month',
  ];

  /// add enquiry
  bool isEnquiryLoading = false;
  isEnquiryLoaderOn() {
    isEnquiryLoading = true;
    notifyListeners();
  }

  isEnquiryLoaderOff() {
    isEnquiryLoading = false;
    notifyListeners();
  }

  double enquiryBottlePrice = 0;
  fetchBottlePriceCalculation(String bottleCount) {
    int requiredBottle = bottleCount.isNotEmpty
        ? int.tryParse(bottleCount) ?? 1
        : 1; // Default to 1 if empty or invalid
    enquiryBottlePrice = waterPrice * requiredBottle;
    notifyListeners();
  }

  // bool checkWaterPriceChange() {
  //   double? newPrice = double.tryParse(enquiryCustomerWaterPriceCt.text);
  //   print('Wtttttttttttttttt');
  //   if (newPrice == null) return false;
  //
  //   bool hasChanged = false;
  //
  //   if (newPrice > waterPrice) {
  //     hasChanged = true;
  //     print('Water price increased to $newPrice');
  //   } else if (newPrice < waterPrice) {
  //     hasChanged = true;
  //     print('Water price decreased to $newPrice');
  //   } else {
  //     hasChanged = false;
  //     print('Water price unchanged (6.5 AED)');
  //   }
  //
  //   notifyListeners();
  //   return hasChanged;
  // }
  // bool checkWaterPriceChange() {
  //   double? newPrice = double.tryParse(enquiryCustomerWaterPriceCt.text);
  //   if (newPrice == null) return false;
  //
  //   bool hasChanged = false;
  //
  //   if (newPrice > regionWaterPrice) {
  //     hasChanged = true;
  //     print('Water price increased to $newPrice');
  //   } else if (newPrice < regionWaterPrice) {
  //     hasChanged = true;
  //     print('Water price decreased to $newPrice');
  //   } else {
  //     hasChanged = false;
  //     print('Water price unchanged (6.5 AED)');
  //   }
  //
  //   notifyListeners();
  //   return hasChanged;
  // }
  bool checkWaterPriceChange() {
    double? newPrice = double.tryParse(enquiryCustomerWaterPriceCt.text);

    double currentPrice = regionWaterPrice;

    if (currentPrice <= 0) {
      print("CHECK_PRICE: No valid baseline price found (region price is 0).");
      return false;
    }

    print("CHECK_PRICE: Entered Price: ${enquiryCustomerWaterPriceCt.text}");
    print(
        "CHECK_PRICE: Baseline Price: $currentPrice (Region: $regionWaterPrice)");

    if (newPrice == null) {
      print("CHECK_PRICE: New price is null or empty");
      return false;
    }

    // Trigger approval only when entered price is lower than the baseline
    if (newPrice < currentPrice) {
      print(
          "CHECK_PRICE: Water price decreased from $currentPrice to $newPrice");
      return true;
    }

    print(
        "CHECK_PRICE: No discount detected (New: $newPrice, Baseline: $currentPrice)");
    return false;
  }

  addEnquiry(
    BuildContext context,
    String callType,
    String route,
    String region,
    String regionId,
    String userName,
    String userId,
    String userPhone,
    String docId,
    String addedType,
    String fromWhere,
    String custId,
    String logId,
    bool isFromTask,
    bool isFromCustReq,
  ) async {
    isEnquiryLoaderOn();
    try {
      log("Document Id : $docId");
      log("Document Id : $docId");
      print("Adding enquiry from $fromWhere with docId $docId");
      HashMap<String, Object> enquiryMap = HashMap();
      HashMap<String, Object> customerMap = HashMap();

      DateTime now = DateTime.now();
      String enquiryId = "";
      String recentlyAdded = "NO";
      String customerId = "";
      // final userData = await getUserData();

      final prefs = await SharedPreferences.getInstance();

      String? loginUserId = prefs.getString('userId');
      String? loginUserName = prefs.getString('userName');
      String? loginPhoneNumber = prefs.getString('phoneNumber');
      // String? loginRoute =  prefs.getString('route');
      // String? loginRouteId =  prefs.getString('routeId');
      // String? loginRegion =   prefs.getString('region');
      // String? loginRegionId = prefs.getString('regionId');
      String? loginJobRole = prefs.getString('job_role');

      // Set enquiryId
      enquiryId = docId;
      final session = FirestoreLogger.I.startSession(
        functionName: 'addEnquiry',
        customTag: 'enquiry-$enquiryId',
      );
      DocumentSnapshot<Map<String, dynamic>>? existingEnquiryDoc;
      try {
        existingEnquiryDoc =
            await db.collection("ENQUIRIES").doc(enquiryId).get();
        session.trackRead("ENQUIRIES", enquiryId);
      } catch (e) {
        session.trackError(e.toString());
        print("Error fetching existing enquiry: $e");
      } finally {
        session.end();
      }
      final existingEnquiryData = existingEnquiryDoc?.exists == true
          ? existingEnquiryDoc?.data()
          : null;

      print(
          "Adding enquiry - custId: $custId, docId: $docId, logId: $logId, fromWhere: $fromWhere, isFromTask: $isFromTask");

      // Determine customerId: For NEW_CONNECTION, CUSTOMER_ID should be same as DOC_ID
      if (isFromTask && fromWhere == "NEW_CONNECTION") {
        // ✅ For NEW_CONNECTION, CUSTOMER_ID = DOC_ID (same as docId/enquiryId)
        customerId = docId;
        print("NEW_CONNECTION: Setting CUSTOMER_ID = DOC_ID: $customerId");
      } else if (isFromTask && custId.isNotEmpty) {
        // ✅ Use actual customer ID when provided (for other task-based flows like ENQUIRY)
        customerId = custId;
        print("Using custId from task: $customerId");
      } else {
        // Fallback: derive from docId (for normal cases where docId starts with "EN" or "CCE")
        String newCode = docId.replaceFirst("CCE", "").replaceFirst("EN", "");
        customerId = "CT$newCode";
        print("Fallback customerId: $customerId");
      }

      log("Final customerId: $customerId");
      String enquiryStatus = "";
      print(enquiryCustomerFOCBottleCt.text);
      print("enquiryCustomerFOCBottleCt.text ");
      int focBottles = int.tryParse(enquiryCustomerFOCBottleCt.text) ?? 0;
      if (focBottles > 0) {
        await requestSendForFocWatchMan(
            navigatorKey.currentContext!,
            userId,
            userName,
            userPhone,
            region,
            regionId,
            route,
            customerId,
            enquiryId);
      }

      bool anyPetBottleFoc =
          petBottleList.any((p) => p.isSelected && p.focCount > 0);
      if (anyPetBottleFoc) {
        await requestSendForPetBottleFOC(
            navigatorKey.currentContext!,
            userId,
            userName,
            userPhone,
            region,
            regionId,
            route,
            customerId,
            enquiryId);
      }

      int marketingFocBottles =
          int.tryParse(enquiryCustomerMarketingFOCBottleCt.text) ?? 0;
      if (marketingFocBottles > 0) {
        await requestSendForMarketingFOC(
            navigatorKey.currentContext!,
            userId,
            userName,
            userPhone,
            region,
            regionId,
            route,
            customerId,
            enquiryId);
      }
      enquiryMap["NUMBER_OF_MARKETING_FOC_BOTTLES"] = marketingFocBottles;
      enquiryMap["MARKETING_FOC_STATUS"] =
          marketingFocBottles > 0 ? "PENDING" : "";

      if (addedType == "Continue") {
        enquiryStatus = "SALE";
        debugPrint("added tpe $addedType");
      } else {
        enquiryStatus = "SAVED";
        bool changed = checkWaterPriceChange();
        if (changed) {
          print("Water price has been changed — update in data");
        }
      }

      /// add new location
      bool isLocallyAdded = locallyAddedLocations
          .contains(enquiryCustomerLocationCt.text.trim().toLowerCase());
      if (isLocallyAdded) {
        addNewLocation(route, region, regionId, selectedRouteId, userId,
            userName, userPhone);
      }

      bool isBuildingLocallyAdded = locallyAddedBuildings.any((b) =>
          b['name'] ==
              enquiryCustomerBuildingNameCt.text.trim().toLowerCase() &&
          b['number'] ==
              enquiryCustomerBuildingNumberCt.text.trim().toLowerCase());
      if (isBuildingLocallyAdded) {
        addNewBuildingName(
            route, region, regionId, userId, userName, userPhone);
      }

      /// add new suppliers
      bool containsCurrentSuppliers = filteredCurrentSupplierList.any(
        (location) =>
            location.supplierId == enquiryCustomerCurrentSupplierIdCt.text,
      );
      // if(!containsCurrentSuppliers){
      //   addNewCurrentSupplierName(route,region,regionId,userId,userName,userPhone);
      // }
      enquiryMap["CUSTOMER_TAX_CATEGORY"] = customerVatType;
      enquiryMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";

      enquiryMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
      enquiryMap["NAME_SEARCH"] = enquiryCustomerNameCt.text.toLowerCase();
      List<String> phoneNumbers = customerPhoneControllers
          .map((controller) => controller.text.trim())
          .toList();
      enquiryMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
      enquiryMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
      enquiryMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
      enquiryMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
      enquiryMap["CUSTOMER_EXISTING_CUSTOMER"] =
          isExistingCustomer ? "YES" : "NO";
      enquiryMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
      enquiryMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";

      enquiryMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
      if (isCreditCustomer && fromWhere == "NEW") {
        enquiryMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
        enquiryMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
      }
      enquiryMap["SAME_AS_MOBILE"] = isSameAsMobile;
      if (roomExists || hasAnyPhoneConflict) {
        enquiryMap["SAME_CUSTOMER_STATUS"] = "REQUESTED";
      }
      enquiryMap['SEARCHABLE_FIELD'] = generateSearchKeywords(
        enquiryCustomerNameCt.text.toLowerCase(),
        phoneNumbers.first,
        customerId.toLowerCase(),
      );

      if (isSameAsMobile) {
        enquiryMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
      } else {
        enquiryMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
      }
      addCountryCodesToMap(enquiryMap);
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      // enquiryMap["CUSTOMER_TAX_CATEGORY"]=customerVatType;
      enquiryMap["TRN_NUMBER"] = enquiryTrnNumberController.text;
      enquiryMap["REGION"] = region;
      enquiryMap["REGION_ID"] = regionId;
      enquiryMap["ROUTE_NUMBER"] = route;
      enquiryMap["ROUTE"] = route;
      enquiryMap["ROUTE_ID"] = selectedRouteId;
      enquiryMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
      enquiryMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
      enquiryMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
      enquiryMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text.isEmpty
          ? "NIL"
          : enquiryCustomerBuildingNameCt.text;
      enquiryMap["BUILDING_NAME_SEARCH"] =
          enquiryCustomerBuildingNameCt.text.toLowerCase();
      enquiryMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
      enquiryMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
      enquiryMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
      enquiryMap["REQUIRED_BOTTLES"] =
          enquiryCustomerRequiredBottleCt.text.isEmpty
              ? 0
              : int.parse(enquiryCustomerRequiredBottleCt.text);
      enquiryMap["FLOOR"] = enquiryCustomerFloorCt.text.toUpperCase();
      enquiryMap["ROOM_NUMBER"] =
          enquiryCustomerRoomNumberCt.text.toUpperCase();
      enquiryMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
      enquiryMap["VACATION_STATUS"] = "NO";
      enquiryMap["REMARKS"] = enquiryCustomerRemarkCt.text;
      enquiryMap["DELIVERY_DAY"] = selectedDeliveryDays;
      enquiryMap["DELIVERY_DAY"] = selectedDeliveryDays;
      enquiryMap["LOCATION"] = enquiryCustomerLocationCt.text;
      // enquiryMap["CUSTOMER_PRICE"]=waterPrice;
      enquiryMap["CUSTOMER_PRICE"] =
          double.parse(enquiryCustomerWaterPriceCt.text);
      enquiryMap["CURRENT_WEEKLY_CONSUMPTION"] =
          enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
              ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
              : 0;
      enquiryMap["CURRENT_PRICE"] =
          enquiryCustomerCurrentPrizeCt.text.isNotEmpty
              ? double.parse(enquiryCustomerCurrentPrizeCt.text)
              : 0;
      enquiryMap["LATITUDE"] = enquiryBuildingLocationLatitude;
      enquiryMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
      enquiryMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
      enquiryMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
      enquiryMap["CURRENT_SUPPLIER_ID"] =
          enquiryCustomerCurrentSupplierIdCt.text;
      enquiryMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
      enquiryMap["FOLLOW_UP_DATE_MILLIS"] =
          enquiryFollowUpDate.millisecondsSinceEpoch;
      enquiryMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
      enquiryMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
      if (fromWhere == "NEW" || fromWhere == "NEW_CONNECTION") {
        enquiryMap["ENQUIRY_DATE"] = now;
        enquiryMap["ENQUIRY_STATUS"] = enquiryStatus;
        enquiryMap["ORDER_STATUS"] = "PENDING";
        enquiryMap["FOLLOWUP_STATUS"] = "NOT_VIEWED";
        enquiryMap["ENQUIRY_ID"] = enquiryId;
        enquiryMap["CUSTOMER_ID"] = customerId;
        enquiryMap["ADDED_DATE"] = now;
        if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
            loginJobRole?.trim().toLowerCase() != "sales manager") {
          enquiryMap["ADDED_BY_ID"] = loginUserId!;
          enquiryMap["ADDED_BY_NAME"] = loginUserName!;
          enquiryMap["ADDED_BY_PHONE"] = loginPhoneNumber!;
        }
        enquiryMap["ADDED_ADMIN_TYPE"] = loginJobRole!.toLowerCase();
        enquiryMap["ADDED_BY_DATE"] = addedDate;
        enquiryMap["ADDED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;
        Map<String, dynamic> newFollowUp = {
          "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
          "ADDED_DATE": now,
          "DATE": enquiryFollowUpDate,
          "DATE_MILLI": enquiryFollowUpDate.millisecondsSinceEpoch,
          "REMARKS": enquiryCustomerRemarkCt.text,
        };
        enquiryMap["FOLLOWUP_HISTORY"] = FieldValue.arrayUnion([newFollowUp]);

        // Add ADDED_BY fields for NEW_CONNECTION when isFromTask is true
        if (isFromTask &&
            fromWhere == "NEW_CONNECTION" &&
            logId.isNotEmpty &&
            logId != "ENQUIRY") {
          try {
            final queryCc =
                await db.collection("CUSTOMER_CARE_LOGS").doc(logId).get();
            if (queryCc.exists && queryCc.data() != null) {
              final data = queryCc.data()!;
              enquiryMap["ADDED_BY_ADMIN_TYPE"] =
                  data["ADDED_ADMIN_TYPE"] ?? "";
              enquiryMap["ADDED_BY_BUILDING_LOCATION"] =
                  data["ADDED_BY_BUILDING_LOCATION"] ?? "";
              enquiryMap["ADDED_BY_BUILDING_NAME"] =
                  data["ADDED_BY_BUILDING_NAME"] ?? "";
              enquiryMap["ADDED_BY_CUSTOMER_CATEGORY"] =
                  data["ADDED_BY_CUSTOMER_CATEGORY"] ?? "";
              enquiryMap["ADDED_BY_CUSTOMER_NAME"] =
                  data["ADDED_BY_CUSTOMER_NAME"] ?? "";
              enquiryMap["ADDED_BY_CUSTOMER_PHONE"] =
                  data["ADDED_BY_CUSTOMER_PHONE"] ?? "";
              enquiryMap["ADDED_BY_DATE"] = data["ADDED_BY_DATE"] ?? addedDate;
              enquiryMap["ADDED_BY_DATE_MILLIS"] =
                  data["ADDED_BY_DATE_MILLIS"] ??
                      DateTime.now().millisecondsSinceEpoch;
              enquiryMap["ADDED_BY_DSR"] = data["ADDED_BY_DSR"] ?? 0;
              if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
                  loginJobRole?.trim().toLowerCase() != "sales manager") {
                enquiryMap["ADDED_BY_ID"] = data["ADDED_BY_ID"] ?? "";
                enquiryMap["ADDED_BY_NAME"] = data["ADDED_BY_NAME"] ?? "";
                enquiryMap["ADDED_BY_PHONE"] = data["ADDED_BY_PHONE"] ?? "";
              }
              enquiryMap["ADDED_BY_REGION"] = data["ADDED_BY_REGION"] ?? "";
              enquiryMap["ADDED_BY_ROOM_NUMBER"] =
                  data["ADDED_BY_ROOM_NUMBER"] ?? "";
              enquiryMap["ADDED_BY_ROUTE_NUMBER"] =
                  data["ADDED_BY_ROUTE_NUMBER"] ?? "";
              enquiryMap["ADDED_BY_SERVICE_DAY"] =
                  data["ADDED_BY_SERVICE_DAY"] ?? "";
              enquiryMap["ADDED_BY_FLOOR_NUMBER"] =
                  data["ADDED_BY_FLOOR_NUMBER"] ?? "";
              print(
                  "✅ Added ADDED_BY fields from CUSTOMER_CARE_LOGS for NEW_CONNECTION");
            } else {
              print(
                  "⚠️ CUSTOMER_CARE_LOGS document not found for logId: $logId");
            }
          } catch (e) {
            print("Error fetching ADDED_BY fields from CUSTOMER_CARE_LOGS: $e");
          }
        }
      } else {
        enquiryMap["EDITED_DATE"] = DateTime.now();
        enquiryMap["EDITED_BY_ID"] = loginUserId!;
        enquiryMap["EDITED_BY_NAME"] = loginUserName!;
        enquiryMap["EDITED_BY_PHONE"] = loginPhoneNumber!;
        enquiryMap["EDITED_ADMIN_TYPE"] = loginJobRole!.toLowerCase();
        enquiryMap["EDITED_BY_DATE"] = now;
        enquiryMap["EDITED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;
        double currentPrice =
            double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0;
        if (addedType != "Continue") {
          if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
              loginJobRole?.trim().toLowerCase() != "sales manager") {
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_ID"] == null ||
                existingEnquiryData["ADDED_BY_ID"].toString().isEmpty) {
              enquiryMap["ADDED_BY_ID"] = loginUserId;
            } else {
              enquiryMap["ADDED_BY_ID"] = existingEnquiryData["ADDED_BY_ID"];
            }
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_NAME"] == null ||
                existingEnquiryData["ADDED_BY_NAME"].toString().isEmpty) {
              enquiryMap["ADDED_BY_NAME"] = loginUserName;
            } else {
              enquiryMap["ADDED_BY_NAME"] =
                  existingEnquiryData["ADDED_BY_NAME"];
            }
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_PHONE"] == null ||
                existingEnquiryData["ADDED_BY_PHONE"].toString().isEmpty) {
              enquiryMap["ADDED_BY_PHONE"] = loginPhoneNumber;
            } else {
              enquiryMap["ADDED_BY_PHONE"] =
                  existingEnquiryData["ADDED_BY_PHONE"];
            }
          } else {
            if (existingEnquiryData != null) {
              if (existingEnquiryData["ADDED_BY_ID"] != null) {
                enquiryMap["ADDED_BY_ID"] = existingEnquiryData["ADDED_BY_ID"];
              }
              if (existingEnquiryData["ADDED_BY_NAME"] != null) {
                enquiryMap["ADDED_BY_NAME"] =
                    existingEnquiryData["ADDED_BY_NAME"];
              }
              if (existingEnquiryData["ADDED_BY_PHONE"] != null) {
                enquiryMap["ADDED_BY_PHONE"] =
                    existingEnquiryData["ADDED_BY_PHONE"];
              }
            }
          }
          if (existingEnquiryData == null ||
              existingEnquiryData["ADDED_ADMIN_TYPE"] == null ||
              existingEnquiryData["ADDED_ADMIN_TYPE"].toString().isEmpty) {
            enquiryMap["ADDED_ADMIN_TYPE"] = loginJobRole.toLowerCase();
          } else {
            enquiryMap["ADDED_ADMIN_TYPE"] =
                existingEnquiryData["ADDED_ADMIN_TYPE"];
          }
          if (existingEnquiryData == null ||
              existingEnquiryData["ADDED_DATE"] == null) {
            enquiryMap["ADDED_DATE"] = now;
          } else {
            enquiryMap["ADDED_DATE"] = existingEnquiryData["ADDED_DATE"];
          }
        } else if (isFromTask && fromWhere != "NEW_CONNECTION") {
          if (existingEnquiryData == null ||
              existingEnquiryData["ADDED_DATE"] == null) {
            enquiryMap["ADDED_DATE"] = now;
          } else {
            enquiryMap["ADDED_DATE"] = existingEnquiryData["ADDED_DATE"];
          }
          if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
              loginJobRole?.trim().toLowerCase() != "sales manager") {
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_ID"] == null ||
                existingEnquiryData["ADDED_BY_ID"].toString().isEmpty) {
              enquiryMap["ADDED_BY_ID"] = loginUserId;
            } else {
              enquiryMap["ADDED_BY_ID"] = existingEnquiryData["ADDED_BY_ID"];
            }
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_NAME"] == null ||
                existingEnquiryData["ADDED_BY_NAME"].toString().isEmpty) {
              enquiryMap["ADDED_BY_NAME"] = loginUserName;
            } else {
              enquiryMap["ADDED_BY_NAME"] =
                  existingEnquiryData["ADDED_BY_NAME"];
            }
            if (existingEnquiryData == null ||
                existingEnquiryData["ADDED_BY_PHONE"] == null ||
                existingEnquiryData["ADDED_BY_PHONE"].toString().isEmpty) {
              enquiryMap["ADDED_BY_PHONE"] = loginPhoneNumber;
            } else {
              enquiryMap["ADDED_BY_PHONE"] =
                  existingEnquiryData["ADDED_BY_PHONE"];
            }
          } else {
            if (existingEnquiryData != null) {
              if (existingEnquiryData["ADDED_BY_ID"] != null) {
                enquiryMap["ADDED_BY_ID"] = existingEnquiryData["ADDED_BY_ID"];
              }
              if (existingEnquiryData["ADDED_BY_NAME"] != null) {
                enquiryMap["ADDED_BY_NAME"] =
                    existingEnquiryData["ADDED_BY_NAME"];
              }
              if (existingEnquiryData["ADDED_BY_PHONE"] != null) {
                enquiryMap["ADDED_BY_PHONE"] =
                    existingEnquiryData["ADDED_BY_PHONE"];
              }
            }
          }
          if (existingEnquiryData == null ||
              existingEnquiryData["ADDED_ADMIN_TYPE"] == null ||
              existingEnquiryData["ADDED_ADMIN_TYPE"].toString().isEmpty) {
            enquiryMap["ADDED_ADMIN_TYPE"] = loginJobRole.toLowerCase();
          } else {
            enquiryMap["ADDED_ADMIN_TYPE"] =
                existingEnquiryData["ADDED_ADMIN_TYPE"];
          }
        }

        if (currentPrice == regionWaterPrice) {
          enquiryMap["PRICE_CHANGE_STATUS"] = "APPROVED";
          print(
              "✅ Price changed back to region price - Status set to APPROVED");
        } else if (currentPrice < regionWaterPrice) {
          enquiryMap["PRICE_CHANGE_STATUS"] = "PENDING";
        }
        //// customer details
        // String newCode = docId.replaceFirst("EN", "");
        // key= "CT$newCode";
      }

      /// corporate customer
      switch (selectedCustomerCategory) {
        case "Corporate Customer":
          enquiryMap["AUTHORITY_NAME"] = enquiryCustomerAuthorityNameCt.text;
          enquiryMap["DESIGNATION"] = enquiryCustomerDesignationCt.text;
          enquiryMap["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt.text;
          enquiryMap["CREDIT_LIMIT"] = enquiryCustomerCreditLimitCt.text;
          enquiryMap["PAYMENT_MODE"] = paymentMode;
          enquiryMap["PAYMENT_TERM"] = paymentTerm;

          break;
        case "Shop":
          enquiryMap["AUTHORITY_NAME"] = enquiryCustomerAuthorityNameCt.text;
          enquiryMap["DESIGNATION"] = enquiryCustomerDesignationCt.text;
          enquiryMap["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt.text;
        case "Watchman":
          enquiryMap["NUMBER_OF_FOC_BOTTLES"] =
              int.tryParse(enquiryCustomerFOCBottleCt.text) ?? 0;
          break;
        default:
          break;
      }

      log("Enquiry Id $enquiryId");

      Map<String, dynamic> productsMap = {};
      if (fromWhere == "NEW") {
        if (isPetBottleCustomer || petBottleList.any((product) => product.isSelected)) {
          for (var petBottle in petBottleList
              .where((product) => product.isSelected)
              .toSet()
              .toList()) {
            bool isNotDiscounted = !discountedPetBottleList.any(
                (discounted) => discounted.productId == petBottle.productId);

            String approvalStatus;
            if (isNotDiscounted) {
              approvalStatus = 'APPROVED';
            } else {
              approvalStatus = petBottle.approvalStatus.isEmpty
                  ? 'PENDING'
                  : petBottle.approvalStatus;
            }

            productsMap[petBottle.productName] = {
              'PRODUCT_ID': petBottle.productId,
              'NAME': petBottle.productName,
              'PRICE': petBottle.price,
              'QUANTITY': petBottle.salesCount,
              'FOC_QUANTITY': petBottle.focCount,
              'FOC_APPROVAL_STATUS': 'PENDING',
              'APPROVAL_STATUS': approvalStatus,
              'ORIGINAL_PRICE': petBottle.fetchedPrice,
              'PLAN': petBottle.plans,
              'CATEGORY': petBottle.productCategory,
            };
          }

          if (addedType == "Continue") {
            customerMap["PRODUCTS"] = productsMap;
          }
          enquiryMap["PRODUCTS"] = productsMap;
        }
      } else {
        if (isPetBottleCustomer || petBottleList.any((product) => product.isSelected)) {
          for (var petBottle in petBottleList
              .where((product) => product.isSelected)
              .toSet()
              .toList()) {
            bool isDiscounted =
                petBottle.price < (petBottle.fetchedPrice! * 0.8);

            if (isDiscounted == false) {
              _removeProductFromDiscountApprovals(
                  enquiryId, petBottle.productId);
            }
            productsMap[petBottle.productName] = {
              'PRODUCT_ID': petBottle.productId,
              'NAME': petBottle.productName,
              'PRICE': petBottle.price,
              'QUANTITY': petBottle.salesCount,
              'FOC_QUANTITY': petBottle.focCount,
              'APPROVAL_STATUS': petBottle.approvalStatus == ''
                  ? 'PENDING'
                  : isDiscounted == false
                      ? 'APPROVED'
                      : petBottle.approvalStatus,
              'FOC_APPROVAL_STATUS': petBottle.focApprovalStatus == ''
                  ? 'PENDING'
                  : petBottle.focApprovalStatus,
              'ORIGINAL_PRICE': petBottle.fetchedPrice,
              'PLAN': petBottle.plans,
              'CATEGORY': petBottle.productCategory,
            };
          }
          if (addedType == "Continue") {
            customerMap["PRODUCTS"] = productsMap;
          }
          enquiryMap["PRODUCTS"] = productsMap;
        }
      }

      // bool changed = checkWaterPriceChange();
      // if (changed) {
      //   print(enquiryId);
      //   print("Water price has been changed — update in data");
      //   double discountPrice =
      //       double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0;
      //   await db
      //       .collection("WATER_PRICE_DISCOUNT_APPROVALS")
      //       .doc(enquiryId)
      //       .set({
      //     ...enquiryMap,
      //     "ADDED_DATE": now,
      //     "ADDED_BY_ID": loginUserId,
      //     "ADDED_BY_NAME": loginUserName,
      //     "ADDED_BY_PHONE": loginPhoneNumber,
      //     "ADDED_ADMIN_TYPE": loginJobRole.toLowerCase(),
      //     "ADDED_BY_DATE": FieldValue.serverTimestamp(),
      //     "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
      //     "DISCOUNT_PRICE": discountPrice,
      //     "APPROVAL_STATUS": 'PENDING',
      //     "UPDATED_CUSTOMER_PRICE": discountPrice,
      //     "PREVIOUS_CUSTOMER_PRICE":
      //         double.tryParse(enquiryCustomerCurrentPrizeCt.text) ?? 0,
      //     "NEW_CHANGED_CUSTOMER_PRICE": discountPrice,
      //     "ENQUIRY_DETAILS": enquiryMap,
      //     "ENQUIRY_ID": enquiryId,
      //   }, SetOptions(merge: true));
      //   print("Water price has been changed — update in data");
      // }
      bool changed = checkWaterPriceChange();
      if (changed) {
        print(enquiryId);
        print("Water price has been changed — update in data");
        double discountPrice =
            double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0;
        try {
          final wpSession = FirestoreLogger.I.startSession(
            functionName: 'addEnquiry_waterPriceDiscount',
            customTag: 'enquiry-$enquiryId',
          );
          try {
            await db
                .collection("WATER_PRICE_DISCOUNT_APPROVALS")
                .doc(enquiryId)
                .set({
              ...enquiryMap,
              "ADDED_DATE": now,
              if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
                  loginJobRole?.trim().toLowerCase() != "sales manager") ...{
                "ADDED_BY_ID": loginUserId,
                "ADDED_BY_NAME": loginUserName,
                "ADDED_BY_PHONE": loginPhoneNumber,
              },
              "ADDED_ADMIN_TYPE": loginJobRole.toLowerCase(),
              "ADDED_BY_DATE": FieldValue.serverTimestamp(),
              "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
              "DISCOUNT_PRICE": discountPrice,
              "APPROVAL_STATUS": 'PENDING',
              "UPDATED_CUSTOMER_PRICE": discountPrice,
              "PREVIOUS_CUSTOMER_PRICE":
                  double.tryParse(enquiryCustomerCurrentPrizeCt.text) ?? 0,
              "NEW_CHANGED_CUSTOMER_PRICE": discountPrice,
              "ENQUIRY_DETAILS": enquiryMap,
              "ENQUIRY_ID": enquiryId,
            }, SetOptions(merge: true));
            wpSession.trackWrite("WATER_PRICE_DISCOUNT_APPROVALS", enquiryId);
            print("Water price has been changed — update in data");
          } catch (e) {
            wpSession.trackError(e.toString());
            print("❌ WATER_PRICE_DISCOUNT_APPROVALS failed: $e");
            try {
              await FirebaseFirestore.instance
                  .collection('STOCK_NOT_UPDATING')
                  .doc(enquiryId)
                  .set({
                "ENQUIRY_ID": enquiryId,
                "CUSTOMER_ID": customerId,
                "CUSTOMER_NAME": enquiryCustomerNameCt.text,
                "CUSTOMER_PHONE": customerPhoneControllers.first.text.trim(),
                "DISCOUNT_PRICE": discountPrice,
                "PREVIOUS_PRICE":
                    double.tryParse(enquiryCustomerCurrentPrizeCt.text) ?? 0,
                "APPROVAL_STATUS": "PENDING",
                "ERROR": e.toString(),
                "ISSUE_TYPE": "WATER_PRICE_DISCOUNT_APPROVAL_FAILED",
                "ADDED_DATE": DateTime.now().toString(),
                "ADDED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
                "FROM_WHERE": fromWhere,
                "ROUTE": route,
                "REGION": region,
                "REGION_ID": regionId,
              }, SetOptions(merge: true));
              wpSession.trackWrite('STOCK_NOT_UPDATING', enquiryId);
            } catch (e2) {
              wpSession.trackError(e2.toString());
              print("❌ Safety net also failed: $e2");
            }
          } finally {
            wpSession.end();
          }
        } catch (_) {}
      } else if (!changed) {
        final wpSession = FirestoreLogger.I.startSession(
          functionName: 'addEnquiry_waterPriceDiscount_delete',
          customTag: 'enquiry-$enquiryId',
        );
        try {
          final docRef =
              db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(enquiryId);
          final docSnapshot = await docRef.get();
          wpSession.trackRead("WATER_PRICE_DISCOUNT_APPROVALS", enquiryId);

          if (docSnapshot.exists &&
              docSnapshot.get("APPROVAL_STATUS") != 'REJECTED') {
            await docRef.delete();
            wpSession.trackDelete("WATER_PRICE_DISCOUNT_APPROVALS", enquiryId);
          }
        } catch (e) {
          wpSession.trackError(e.toString());
        } finally {
          wpSession.end();
        }
      }

      if (addedType == "Continue") {
        print("entered to from continue .. ");
        recentlyAdded = "YES";
        print("🟢 [2] recentlyAdded set");

        customerMap["ENQUIRY_ID"] = enquiryId;
        print("🟢 [3] ENQUIRY_ID set => $enquiryId");

        customerMap["ENQUIRY_DATE"] = now;
        print("🟢 [4] ENQUIRY_DATE set => $now");

        customerMap["CUSTOMER_STATUS"] = "ACTIVE";
        print("🟢 [5] CUSTOMER_STATUS set");

        customerMap["CUSTOMER_ID"] = customerId;
        log("🟢 [6] CUSTOMER_ID set => '$customerId'");

        if (loginJobRole?.trim().toLowerCase() != "salesmanager" &&
            loginJobRole?.trim().toLowerCase() != "sales manager") {
          customerMap["ADDED_DATE"] = DateTime.now();
          print("🟢 [7] ADDED_DATE set");

          customerMap["ADDED_BY_ID"] = loginUserId ?? "";
          print("🟢 [8] ADDED_BY_ID => $loginUserId");

          customerMap["ADDED_BY_NAME"] = loginUserName ?? "";
          customerMap["ADDED_BY_PHONE"] = loginPhoneNumber ?? "";
        }

        customerMap["ADDED_ADMIN_TYPE"] = loginJobRole;
        customerMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
        customerMap["ADDED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;

        customerMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
        customerMap["NAME_SEARCH"] = enquiryCustomerNameCt.text.toLowerCase();
        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        customerMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        customerMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
        customerMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        customerMap["BACHELOR"] = isBachelor ? "YES" : "NO";
        customerMap["EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
        customerMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        customerMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        customerMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
        if (isCreditCustomer) {
          customerMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
          customerMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
        }
        customerMap["SAME_AS_MOBILE"] = isSameAsMobile;
        if (isSameAsMobile) {
          customerMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          customerMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(customerMap);
        customerMap["REGION"] = region;
        customerMap["REGION_ID"] = regionId;
        customerMap["ROUTE_NUMBER"] = route;
        customerMap["ROUTE"] = route;
        customerMap["ROUTE_ID"] = selectedRouteId;
        customerMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        customerMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        customerMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        customerMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        print("🟢 [18] CUSTOMER_PHONE_NUMBERS set");

        customerMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        customerMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        customerMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        customerMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        customerMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.parse(enquiryCustomerRequiredBottleCt.text);
        customerMap["FLOOR"] = enquiryCustomerFloorCt.text.toUpperCase();
        customerMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        customerMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        customerMap["VACATION_STATUS"] = "NO";
        customerMap["REMARKS"] = enquiryCustomerRemarkCt.text;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["LOCATION"] = enquiryCustomerLocationCt.text;
        // customerMap["CUSTOMER_PRICE"] =waterPrice;
        customerMap["CUSTOMER_PRICE"] =
            double.parse(enquiryCustomerWaterPriceCt.text);
        customerMap["CURRENT_WEEKLY_CONSUMPTION"] =
            enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
                : 0;
        customerMap["CURRENT_PRICE"] =
            enquiryCustomerCurrentPrizeCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentPrizeCt.text)
                : 0;
        customerMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        customerMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        customerMap["BUILDING_LOCATION"] =
            enquiryCustomerBuildingLocationCt.text;
        customerMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        customerMap["CURRENT_SUPPLIER_ID"] =
            enquiryCustomerCurrentSupplierIdCt.text;
        customerMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        customerMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        customerMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        customerMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        customerMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";
        customerMap["NEW_REGISTERED"] = "FALSE";
        customerMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";
        customerMap["RECENTLY_ADDED"] = "YES";
        print("🟢 [28] REGION => $region ($regionId)");

        customerMap['SEARCHABLE_FIELD'] = [
          enquiryCustomerNameCt.text.toLowerCase(),
          phoneNumbers.first,
          customerId.toLowerCase(),
        ];
        print("🚨 [56] BEFORE FIRESTORE SAVE | customerId='$customerId'");
        print("🚨 [56] BEFORE FIRESTORE SAVE | dddddddd='$docId'");
        final queryCc = await db.collection("CUSTOMERS").doc(docId).get();
        session.trackRead("CUSTOMERS", docId);
        final oldData = queryCc.data();
        final oldAdminType = oldData?["ADDED_ADMIN_TYPE"];
        print('$customerId New Customer Doc ID ');
        if (oldAdminType == "Customer Care") {
          // 🚨 BLOCK ownership change
          customerMap["ADDED_ADMIN_TYPE"] = "Customer Care";
          await db
              .collection("CUSTOMERS")
              .doc(docId)
              .set(customerMap, SetOptions(merge: true));
          session.trackWrite("CUSTOMERS", docId);
          print("qwertyuiop[");
        } else {
          print("qwerty6u7i8op[");

          await db
              .collection("CUSTOMERS")
              .doc(customerId)
              .set(customerMap, SetOptions(merge: true));
          session.trackWrite("CUSTOMERS", customerId);
        }
        print("✅ [57] FIRESTORE SAVE SUCCESS");

        print('customerId is snackbar  $customerId');
        // await db.collection("CUSTOMERS").doc(customerId).set(customerMap,SetOptions(merge: true));
      }

      if (enquiryCustomerFloorCt.text.isNotEmpty) {
        bool floorExists = await checkFloorNumberExist(
            enquiryCustomerFloorCt.text.toLowerCase(),
            enquiryCustomerBuildingIdCt.text);
        if (!floorExists) {
          HashMap<String, Object> addMap = HashMap();
          String floorId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = loginUserName ?? "";
          addMap["ADDED_BY_NAME"] = loginUserName ?? "";
          addMap["ADDED_BY_PHONE"] = loginPhoneNumber ?? "";
          addMap["ADDED_BY_ID"] = loginUserId ?? "";
          addMap["ADDED_BY_TYPE"] = loginJobRole ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["REGION"] = region;
          addMap["NEW_REGISTERED"] = "FALSE";
          addMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";

          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["FLOOR_ID"] = floorId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("FLOOR_NUMBERS").doc(floorId).set(addMap);
          session.trackWrite("FLOOR_NUMBERS", floorId);
        }
      }
      if (enquiryCustomerRoomNumberCt.text.isNotEmpty) {
        bool roomExists = await checkRoomNumberExist(
            enquiryCustomerRoomNumberCt.text.toUpperCase(),
            enquiryCustomerBuildingIdCt.text,
            enquiryCustomerFloorCt.text.toLowerCase());
        if (!roomExists) {
          HashMap<String, Object> addMap = HashMap();
          String roomId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = loginUserName ?? "";
          addMap["ADDED_BY_NAME"] = loginUserName ?? "";
          addMap["ADDED_BY_PHONE"] = loginPhoneNumber ?? "";
          addMap["ADDED_BY_ID"] = loginUserId ?? "";
          addMap["ADDED_BY_TYPE"] = loginJobRole ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["REGION"] = region;
          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["ROOM_ID"] = roomId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("ROOM_NUMBERS").doc(roomId).set(addMap);
          session.trackWrite("ROOM_NUMBERS", roomId);
        }
      }
      log('$enquiryId Enquiry IDDD ');
      await db
          .collection("ENQUIRIES")
          .doc(enquiryId)
          .set(enquiryMap, SetOptions(merge: true));
      session.trackWrite("ENQUIRIES", enquiryId);
      if (roomExists || hasAnyPhoneConflict) {
        await db
            .collection("SAME_CUSTOMERS")
            .doc(enquiryId)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("SAME_CUSTOMERS", enquiryId);
      }

      if (isFromTask &&
          logId.isNotEmpty &&
          logId != "ENQUIRY" &&
          fromWhere == "NEW_CONNECTION") {
        print(
            "Updating CUSTOMER_CARE_LOGS for NEW_CONNECTION - logId: $logId, customerId: $customerId");

        final queryCc =
            await db.collection("CUSTOMER_CARE_LOGS").doc(logId).get();
        session.trackRead("CUSTOMER_CARE_LOGS", logId);

        if (queryCc.exists) {
          // Update CUSTOMER_CARE_LOGS with CUSTOMER_ID and enquiry data
          await db.collection("CUSTOMER_CARE_LOGS").doc(logId).set(
            {
              // "CALLED_STATUS": "Completed",
              "CUSTOMER_ID": customerId, // ✅ Add CUSTOMER_ID
              ...enquiryMap, // ✅ Merge all enquiry data including ADDED_BY fields
            },
            SetOptions(merge: true),
          );
          session.trackWrite("CUSTOMER_CARE_LOGS", logId);
          print("✅ Updated CUSTOMER_CARE_LOGS with CUSTOMER_ID: $customerId");
        } else {
          print("⚠️ CUSTOMER_CARE_LOGS document not found for logId: $logId");
        }
      }

      addEnquiryToPendingTasks(enquiryId, enquiryMap);
      List<String> deliveryDays =
          selectedDeliveryDays.map((e) => e.toString()).toList();

      EnquiryModel newEnquiry = EnquiryModel(
        enquiryId,
        selectedCustomerCategory,
        enquiryCustomerBuildingNameCt.text,
        enquiryCustomerBuildingIdCt.text,
        0,
        enquiryCustomerNameCt.text,
        phoneNumbers.first,
        customerId,
        route,
        enquiryCustomerBuildingNumberCt.text,
        enquiryCustomerBuildingLocationCt.text,
        enquiryDndStatus ? "YES" : "NO",
        enquiryStatus,
        recentlyAdded,
        'NO',
        "NOT_VIEWED",
        enquiryCustomerRoomNumberCt.text,
        enquiryCustomerFloorCt.text,
        enquiryCustomerRequiredBottleCt.text.isEmpty
            ? 0
            : int.parse(enquiryCustomerRequiredBottleCt.text),
        enquiryCustomerRequiredBottleCt.text.isEmpty
            ? 0
            : int.parse(enquiryCustomerRequiredBottleCt.text),
        double.parse(
            enquiryCustomerWaterPriceCt.text), // BOTTLE_PRIZE from your map
        now,
        enquiryFollowUpDate,
        DateTime.now().add(const Duration(days: 7)),
        enquiryCustomerWhatsappCt.text,
        deliveryDays,
        enquiryCustomerEmailCt.text,
        enquiryCustomerLocationCt.text,
        enquiryCustomerStreetCt.text,
        enquiryCustomerMainRoadCt.text,
        '',
        '',
        0,
        0,
        loginJobRole,
        region,
        enquiryCustomerLandmarkCt.text,
        '',
        enquiryCustomerRemarkCt.text,
        '',
        enquiryCustomerBuildingSectionCt.text,
        enquiryCustomerCreditLimitCt.text,
        paymentMode,
        paymentTerm,
        paymentTerm,
        'PENDING',
        isPetBottleCustomer ? "YES" : "NO",
        'TRUE',
      );
      if (fromWhere == "NEW" || fromWhere == "NEW_CONNECTION") {
        if (filterEnquiriesList.isEmpty ||
            filterEnquiriesList.any((enquiry) => enquiry.route == route)) {
          filterEnquiriesList.insert(0, newEnquiry);
        }
      } else {
        int index = filterEnquiriesList
            .indexWhere((enquiry) => enquiry.enquiryId == enquiryId);
        if (index != -1) {
          filterEnquiriesList[index] = newEnquiry;
        }
      }

      print("🔍 [DEBUG] isFromTask: $isFromTask");
      print("🔍 [DEBUG] addedType: $addedType");
      print("🔍 [DEBUG] fromWhere: $fromWhere");
      print("🔍 [DEBUG] callType: $callType");
      print("🔍 [DEBUG] logId: $logId");
      print("🔍 [DEBUG] loginJobRole: $loginJobRole");

      final userData = await getUserData();
      final String cleanRole =
          (userData["job_role"] ?? "").trim().toUpperCase();
      final bool isSalesManager =
          cleanRole == "SALES MANAGER" || cleanRole == "SALES_MANAGER";

      if (!isSalesManager) {
        if (isFromTask == true && addedType != "Save") {
          print(
              "🔍 [DEBUG] Triggering addOtherCallCompletedStatus for docId: $docId");
          await addOtherCallCompletedStatus(docId);
          try {
            final salesManProvider =
                Provider.of<SalesManProvider>(context, listen: false);
            salesManProvider.removeTaskFromList(docId);
          } catch (e) {
            print("Error removing task from SalesManProvider list: $e");
          }
        }
        if (fromWhere == "EDIT" &&
            (callType.trim().toUpperCase() == "EXISTING CUSTOMER" ||
                callType.trim().toUpperCase() == "NEW CUSTOMER") &&
            logId.isNotEmpty &&
            logId != "ENQUIRY") {
          print(
              "🔍 [DEBUG] Triggering addOtherCallCompletedStatus for logId: $logId");
          await addOtherCallCompletedStatus(logId);
          try {
            final salesManProvider =
                Provider.of<SalesManProvider>(context, listen: false);
            salesManProvider.removeTaskFromList(logId);
          } catch (e) {
            print("Error removing task from SalesManProvider list: $e");
          }
        } else {
          print("🔍 [DEBUG] Condition for completing task logId NOT met");
        }
      } else {
        print("🔍 [DEBUG] User is Sales Manager. Skipping task completion.");
      }
      if (addedType == "Save") {
        String content = (fromWhere == "NEW") ? "added" : "edited";
        ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
          SnackBar(
            content: Text('Enquiry $content successfully'),
            backgroundColor: green00A82A,
          ),
        );

        if (isFromTask == true) {
          final ctx = context ?? navigatorKey.currentContext;
          if (ctx != null) {
            navigateToPendingTaskScreen(
              context: ctx,
              regionId: regionId,
              route: route,
              region: region,
              userId: userId,
              userName: userName,
              userPhone: userPhone,
              userJobRole: loginJobRole ?? "",
              routeId: selectedRouteId,
            );
          } else {
            navigatorKey.currentState?.pop();
          }
        } else {
          if (fromWhere == "EDIT") {
            navigatorKey.currentState?.pop();
          }
          if (!isFromCustReq) {
            navigatorKey.currentState?.pop();
          }
        }
      }
    } catch (e) {
      log("Error in addEnquiry: $e");
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(
          content: Text("Something went wrong: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isEnquiryLoaderOff();
    }
  }

  Future<void> navigateToPendingTaskScreen({
    BuildContext? context,
    required String regionId,
    required String route,
    required String region,
    required String userId,
    required String userName,
    required String userPhone,
    required String userJobRole,
    required String routeId,
  }) async {
    try {
      final ctx = context ?? navigatorKey.currentContext;
      if (ctx == null) return;

      final prefs = await SharedPreferences.getInstance();

      String readSafePref(String key, String fallback) {
        try {
          final raw = prefs.get(key);
          if (raw == null) return fallback;
          if (raw is String) return raw;
          if (raw is List) {
            return raw.isNotEmpty ? raw.first.toString() : fallback;
          }
          return raw.toString();
        } catch (_) {
          return fallback;
        }
      }

      final String finalUserId =
          userId.isNotEmpty ? userId : readSafePref('userId', '');
      final String finalUserName =
          userName.isNotEmpty ? userName : readSafePref('userName', '');
      final String finalUserPhone =
          userPhone.isNotEmpty ? userPhone : readSafePref('phoneNumber', '');
      final String finalRegion =
          region.isNotEmpty ? region : readSafePref('region', '');
      final String finalRegionId =
          regionId.isNotEmpty ? regionId : readSafePref('regionId', '');
      final String finalJobRole = userJobRole.trim().isNotEmpty
          ? userJobRole
          : readSafePref('job_role', '');
      final String finalRoute =
          route.isNotEmpty ? route : readSafePref('route', selectedRoute);
      final String finalRouteId = routeId.isNotEmpty
          ? routeId
          : readSafePref('routeId', selectedRouteId);

      final serviceController =
          Provider.of<Servicerequestcontrollers>(ctx, listen: false);
      final salesManProvider =
          Provider.of<SalesManProvider>(ctx, listen: false);

      serviceController.setCategory('Pending');

      final String cleanRole = finalJobRole.trim().toUpperCase();
      final String taskRole =
          cleanRole == 'SALESMAN' ? 'SALESMAN' : 'SALES_EXECUTIVE';

      print("🔍 [DEBUG] navigateToPendingTaskScreen:");
      print("  - finalUserId: $finalUserId");
      print("  - finalRegionId: $finalRegionId");
      print("  - finalRoute: $finalRoute");
      print("  - taskRole: $taskRole");
      print("pending tasks function called");
      final List<Future<dynamic>> futures = [
        salesManProvider.fetchAssignedPendingTasks(
            finalRegionId, finalRoute, taskRole, finalUserId),
        salesManProvider.fetchAssignedShiftedLocationTasks(finalUserId),
        serviceController.fetchPendingServiceRequests(
            finalRoute, finalRegionId),
      ];
      if (cleanRole != 'SALESMAN') {
        futures.add(fetchDeliveriesCount(finalRegionId, 'PENDING'));
      }
      await Future.wait(futures);
      print("pending tasks function completeddddddd");

      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => PendingTaskScreenForSalesMan(
              addedById: finalUserId,
              addedbyName: finalUserName,
              addedbyPhone: finalUserPhone,
              addedRoute: finalRoute,
              region: finalRegion,
              regionId: finalRegionId,
              taskId: '',
              fromWhere: cleanRole == 'SALESMAN' ? 'SM' : 'SE',
              routeId: finalRouteId,
            ),
          ),
          (route) => route.isFirst,
        );
      } else if (ctx.mounted) {
        Navigator.pushAndRemoveUntil(
          ctx,
          MaterialPageRoute(
            builder: (context) => PendingTaskScreenForSalesMan(
              addedById: finalUserId,
              addedbyName: finalUserName,
              addedbyPhone: finalUserPhone,
              addedRoute: finalRoute,
              region: finalRegion,
              regionId: finalRegionId,
              taskId: '',
              fromWhere: cleanRole == 'SALESMAN' ? 'SM' : 'SE',
              routeId: finalRouteId,
            ),
          ),
          (route) => route.isFirst,
        );
      }
    } catch (e, stack) {
      print("Error navigating to PendingTaskScreenForSalesMan: $e");
      print("Stack trace: $stack");
    }
  }

  Future<void> cancelEnquiry(String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'cancelEnquiry',
      customTag: 'enquiry-$enquiryId',
    );
    isEnquiryLoaderOn();
    try {
      await db.collection("ENQUIRIES").doc(enquiryId).update({
        "ORDER_STATUS": "CANCEL",
        "ENQUIRY_STATUS": "CANCELLED",
      });
      session.trackWrite("ENQUIRIES", enquiryId);

      // Update local list
      int index =
          filterEnquiriesList.indexWhere((e) => e.enquiryId == enquiryId);
      if (index != -1) {
        filterEnquiriesList[index].orderStatus = "CANCEL";
        notifyListeners();
      }

      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        const SnackBar(
          content: Text("Enquiry cancelled successfully"),
          backgroundColor: Colors.green,
        ),
      );
      navigatorKey.currentState?.pop(); // Go back from details screen
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error in cancelEnquiry: $e");
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(
          content: Text("Failed to cancel enquiry: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isEnquiryLoaderOff();
      notifyListeners();
      session.end();
    }
  }

  addPetBottleDiscountRequest(
    BuildContext context,
    String callType,
    String route,
    String region,
    String regionId,
    String userName,
    String userId,
    String userPhone,
    String docId,
    String addedType,
    String fromWhere,
    String custId,
    String logId,
    bool isFromTask,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    String? loginUserId = prefs.getString('userId');
    String? loginUserName = prefs.getString('userName');
    String? loginPhoneNumber = prefs.getString('phoneNumber');
    String? loginJobRole = prefs.getString('job_role');
    String enquiryId = "";
    String? customerId;
    if (isFromTask && fromWhere == "NEW_CONNECTION") {
      // ✅ For NEW_CONNECTION, CUSTOMER_ID = DOC_ID (same as docId/enquiryId)
      customerId = docId;
      print("NEW_CONNECTION: Setting CUSTOMER_ID = DOC_ID: $customerId");
    } else if (isFromTask && custId.isNotEmpty) {
      // ✅ Use actual customer ID when provided (for other task-based flows like ENQUIRY)
      customerId = custId;
      print("Using custId from task: $customerId");
    } else {
      // Fallback: derive from docId (for normal cases where docId starts with "EN" or "CCE")
      String newCode = docId.replaceFirst("CCE", "").replaceFirst("EN", "");
      customerId = "CT$newCode";
      print("Fallback customerId: $customerId");
    }

    enquiryId = docId;
    if (discountedPetBottleList.isNotEmpty) {
      Map<String, Map<String, dynamic>> productsMap = {
        for (var item in discountedPetBottleList)
          item.productId: {
            "PRODUCT_ID": item.productId,
            "PRODUCT_NAME": item.productName,
            "PLAN": item.plans,
            "ACTUAL_PRICE": item.fetchedPrice ?? item.price,
            "PRODUCT_PRICE": item.price,
            "APPROVAL_STATUS": "PENDING",
            "DISCOUNT_AMOUNT": (item.fetchedPrice ?? item.price) - item.price,
            "DISCOUNT_PERCENTAGE":
                (((item.fetchedPrice ?? item.price) - item.price) /
                        (item.fetchedPrice ?? item.price) *
                        100)
                    .toStringAsFixed(2),
            "COUNT": item.salesCount,
            "TOTAL_EDITED_AMOUNT": item.price * item.salesCount,
            "TOTAL_ACTUAL_AMOUNT":
                (item.fetchedPrice ?? item.price) * item.salesCount,
          }
      };

      HashMap<String, dynamic> discountRequestMap = HashMap();
      discountRequestMap["PRODUCTS"] = productsMap;
      discountRequestMap["DOC_ID"] = docId;
      discountRequestMap["ENQUIRY_ID"] = docId;
      discountRequestMap["CUSTOMER_ID"] = customerId!;
      String customerCodeVal = "";
      if (customerId.isNotEmpty) {
        final custDoc = await db.collection("CUSTOMERS").doc(customerId).get();
        if (custDoc.exists && custDoc.data() != null) {
          customerCodeVal = custDoc.data()!["CUSTOMER_CODE"] ?? "";
        }
      }
      discountRequestMap["CUSTOMER_CODE"] = customerCodeVal;
      // discountRequestMap["LOG_ID"] = logId;
      discountRequestMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
      discountRequestMap["REGION"] = region;
      discountRequestMap["REGION_ID"] = regionId;
      discountRequestMap["ROUTE_NUMBER"] = route;
      discountRequestMap["ROUTE"] = route;
      discountRequestMap["ROUTE_ID"] = selectedRouteId;
      discountRequestMap["ADDED_BY_JOBROLE"] = loginJobRole!;
      discountRequestMap["ADDED_BY_ID"] = loginUserId!;
      discountRequestMap["ADDED_BY_NAME"] = loginUserName!;
      discountRequestMap["ADDED_BY_PHONE"] = loginPhoneNumber!;
      discountRequestMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      discountRequestMap["ADDED_BY_DATE_MILLIS"] =
          DateTime.now().millisecondsSinceEpoch;
      // discountRequestMap["APPROVAL_STATUS"] = "PENDING";
      discountRequestMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
      discountRequestMap["NAME_SEARCH"] =
          enquiryCustomerNameCt.text.toLowerCase();
      List<String> phoneNumbers = customerPhoneControllers
          .map((controller) => controller.text.trim())
          .toList();
      discountRequestMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
      discountRequestMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
      discountRequestMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
      discountRequestMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
      discountRequestMap["CUSTOMER_EXISTING_CUSTOMER"] =
          isExistingCustomer ? "YES" : "NO";
      discountRequestMap["PET_BOTTLE_CUSTOMER"] =
          isPetBottleCustomer ? "YES" : "NO";
      discountRequestMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";

      discountRequestMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
      if (isCreditCustomer) {
        discountRequestMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
        discountRequestMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
      }
      discountRequestMap["SAME_AS_MOBILE"] = isSameAsMobile;
      if (roomExists || hasAnyPhoneConflict) {
        discountRequestMap["SAME_CUSTOMER_STATUS"] = "REQUESTED";
      }
      discountRequestMap['SEARCHABLE_FIELD'] = generateSearchKeywords(
        enquiryCustomerNameCt.text.toLowerCase(),
        phoneNumbers.first,
        customerId!.toLowerCase(),
      );

      if (isSameAsMobile) {
        discountRequestMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
      } else {
        discountRequestMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
      }
      addCountryCodesToMap(discountRequestMap);

      discountRequestMap["TRN_NUMBER"] = enquiryTrnNumberController.text;
      discountRequestMap["REGION"] = region;
      discountRequestMap["REGION_ID"] = regionId;
      discountRequestMap["ROUTE_NUMBER"] = route;
      discountRequestMap["ROUTE"] = route;
      discountRequestMap["ROUTE_ID"] = selectedRouteId;
      discountRequestMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
      discountRequestMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
      discountRequestMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
      discountRequestMap["BUILDING_NAME"] =
          enquiryCustomerBuildingNameCt.text.isEmpty
              ? "NIL"
              : enquiryCustomerBuildingNameCt.text;
      discountRequestMap["BUILDING_NAME_SEARCH"] =
          enquiryCustomerBuildingNameCt.text.toLowerCase();
      discountRequestMap["BUILDING_NUMBER"] =
          enquiryCustomerBuildingNumberCt.text;
      discountRequestMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
      discountRequestMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
      discountRequestMap["REQUIRED_BOTTLES"] =
          enquiryCustomerRequiredBottleCt.text.isEmpty
              ? 0
              : int.parse(enquiryCustomerRequiredBottleCt.text);
      discountRequestMap["FLOOR"] = enquiryCustomerFloorCt.text.toUpperCase();
      discountRequestMap["ROOM_NUMBER"] =
          enquiryCustomerRoomNumberCt.text.toUpperCase();
      discountRequestMap["LOCATION"] = enquiryCustomerLocationCt.text;
      discountRequestMap["CUSTOMER_PRICE"] =
          double.parse(enquiryCustomerWaterPriceCt.text);
      discountRequestMap["LATITUDE"] = enquiryBuildingLocationLatitude;
      discountRequestMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
      discountRequestMap["BUILDING_LOCATION"] =
          enquiryCustomerBuildingLocationCt.text;
      discountRequestMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
      discountRequestMap["ONE_TIME_CUSTOMER"] =
          isOneTimeCustomer ? "YES" : "NO";

      await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .doc(docId)
          .set(discountRequestMap, SetOptions(merge: true));

      debugPrint("PetBottle Discount Request Added => $docId");
    }

    notifyListeners();
  }

  Future<void> _removeProductFromDiscountApprovals(
    String docId,
    String productId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_removeProductFromDiscountApprovals',
      customTag: 'doc-$docId-prod-$productId',
    );
    try {
      final docRef =
          db.collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS").doc(docId);

      final docSnapshot = await docRef.get();
      session.trackRead("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        final products = data?['PRODUCTS'] as Map<String, dynamic>?;

        if (products != null && products.containsKey(productId)) {
          await docRef.update({
            'PRODUCTS.$productId': FieldValue.delete(),
          });
          session.trackWrite("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);

          debugPrint(
              "Removed product $productId from discount approvals for $docId");

          final updatedSnapshot = await docRef.get();
          session.trackRead("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);
          final updatedProducts =
              updatedSnapshot.data()?['PRODUCTS'] as Map<String, dynamic>?;

          if (updatedProducts == null || updatedProducts.isEmpty) {
            await docRef.delete();
            session.trackDelete("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);
            debugPrint(
                "No products left — deleted discount approval doc: $docId");
          }
        }
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error removing product from discount approvals: $e");
    } finally {
      session.end();
    }
  }

  Future<void> addEnquiryToPendingTasks(
      String enquiryId, Map<String, dynamic> enquiryMap) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addEnquiryToPendingTasks',
      customTag: 'enquiry-$enquiryId',
    );
    try {
      final docRef = db.collection("CUSTOMER_CARE_LOGS").doc(enquiryId);
      final snapshot = await docRef.get();
      session.trackRead("CUSTOMER_CARE_LOGS", enquiryId);

      if (snapshot.exists) {
        await docRef.set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMER_CARE_LOGS", enquiryId);
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  List<String> generateSearchKeywords(
    String name,
    String phone,
    String employeId,
  ) {
    List<String> keywords = [];

    String lowerCaseName = name.toLowerCase();
    for (int i = 1; i <= lowerCaseName.length; i++) {
      keywords.add(lowerCaseName.substring(0, i));
    }

    String lowerCasePlace = employeId.toLowerCase();
    for (int i = 1; i <= lowerCasePlace.length; i++) {
      keywords.add(lowerCasePlace.substring(0, i));
    }

    for (int i = 1; i <= phone.length; i++) {
      keywords.add(phone.substring(0, i));
    }
    return keywords;
  }

  addEnquiryForExistingCustomer(
      BuildContext context,
      String route,
      String region,
      String regionId,
      String userName,
      String userId,
      String userPhone,
      String docId,
      String addedType,
      String fromWhere,
      bool isFromTask,
      {String logId = ""}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addEnquiryForExistingCustomer',
      customTag: 'doc-$docId',
    );
    try {
      HashMap<String, Object> customerMap = HashMap();

      DateTime now = DateTime.now();
      String enquiryId = "";
      String recentlyAdded = "NO";
      String customerId = "";
      final userData = await getUserData();
      if (fromWhere == "NEW") {
        enquiryId = docId;
        String newCode = docId
            .replaceFirst("CCE", "")
            .replaceFirst("EN", "")
            .replaceFirst("CT", "");
        customerId = "CT$newCode";
      } else {
        enquiryId = docId;
        String newCode = docId
            .replaceFirst("CCE", "")
            .replaceFirst("EN", "")
            .replaceFirst("CT", "");
        customerId = "CT$newCode";
      }

      /// add new location
      bool isLocallyAdded = locallyAddedLocations
          .contains(enquiryCustomerLocationCt.text.trim().toLowerCase());
      if (isLocallyAdded) {
        addNewLocation(route, region, regionId, selectedRouteId, userId,
            userName, userPhone);
      }
      bool isBuildingLocallyAdded = locallyAddedBuildings.any((b) =>
          b['name'] ==
              enquiryCustomerBuildingNameCt.text.trim().toLowerCase() &&
          b['number'] ==
              enquiryCustomerBuildingNumberCt.text.trim().toLowerCase());
      if (isBuildingLocallyAdded) {
        addNewBuildingName(
            route, region, regionId, userId, userName, userPhone);
      }
      bool containsCurrentSuppliers = filteredCurrentSupplierList.any(
        (location) =>
            location.supplierId == enquiryCustomerCurrentSupplierIdCt.text,
      );
      // if(!containsCurrentSuppliers){
      //   addNewCurrentSupplierName(route,region,regionId,userId,userName,userPhone);
      // }

      if (addedType == "Continue" || addedType == "Save") {
        print("entered to from continue/save .. ");
        recentlyAdded = "YES";
        customerMap["ENQUIRY_ID"] = enquiryId;
        customerMap["ENQUIRY_DATE"] = now;
        customerMap["CUSTOMER_STATUS"] = "ACTIVE";
        customerMap["NEW_REGISTERED"] = "FALSE";
        customerMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";
        customerMap["CUSTOMER_ID"] = customerId;
        if (fromWhere == "NEW") {
          customerMap["ADDED_DATE"] = DateTime.now();
          customerMap["ADDED_BY_ID"] = ""; //its not show in referrals
          customerMap["ADDED_BY_NAME"] = userName;
          customerMap["ADDED_BY_PHONE"] = userPhone;
          customerMap["ADDED_ADMIN_TYPE"] = userData["job_role"] ?? "";
          customerMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
          customerMap["ADDED_BY_DATE_MILLIS"] =
              DateTime.now().millisecondsSinceEpoch;
        } else {
          customerMap["EDITED_DATE"] = DateTime.now();
          customerMap["EDITED_BY_ID"] = userId;
          customerMap["EDITED_BY_NAME"] = userName;
          customerMap["EDITED_BY_PHONE"] = userPhone;
          customerMap["EDITED_ADMIN_TYPE"] = userData["job_role"] ?? "";
          customerMap["EDITED_BY_DATE"] = FieldValue.serverTimestamp();
          customerMap["EDITED_BY_DATE_MILLIS"] =
              DateTime.now().millisecondsSinceEpoch;
        }
        customerMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
        customerMap["NAME_SEARCH"] = enquiryCustomerNameCt.text.toLowerCase();
        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        customerMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        customerMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
        customerMap['SEARCHABLE_FIELD'] = generateSearchKeywords(
          enquiryCustomerNameCt.text.toLowerCase(),
          phoneNumbers.first,
          customerId!.toLowerCase(),
        );
        customerMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        customerMap["BACHELOR"] = isBachelor ? "YES" : "NO";
        customerMap["EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
        customerMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        customerMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        customerMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
        if (isCreditCustomer) {
          customerMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
          customerMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
        }
        customerMap["SAME_AS_MOBILE"] = isSameAsMobile;
        if (isSameAsMobile) {
          customerMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          customerMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(customerMap);
        customerMap["REGION"] = region;
        customerMap["REGION_ID"] = regionId;
        customerMap["ROUTE_NUMBER"] = route;
        customerMap["ROUTE"] = route;
        customerMap["ROUTE_ID"] = selectedRouteId;
        customerMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        customerMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        customerMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        customerMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        customerMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        customerMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        customerMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        customerMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        customerMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.parse(enquiryCustomerRequiredBottleCt.text);
        customerMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
        customerMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        customerMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        customerMap["VACATION_STATUS"] = "NO";
        customerMap["REMARKS"] = enquiryCustomerRemarkCt.text;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["LOCATION"] = enquiryCustomerLocationCt.text;
        customerMap["CUSTOMER_PRICE"] = waterPrice;
        customerMap["CURRENT_WEEKLY_CONSUMPTION"] =
            enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
                : 0;
        customerMap["CURRENT_PRICE"] =
            enquiryCustomerCurrentPrizeCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentPrizeCt.text)
                : 0;
        customerMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        customerMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        customerMap["BUILDING_LOCATION"] =
            enquiryCustomerBuildingLocationCt.text;
        customerMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        customerMap["CURRENT_SUPPLIER_ID"] =
            enquiryCustomerCurrentSupplierIdCt.text;
        customerMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        customerMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        customerMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        customerMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        customerMap["CUSTOMER_PRICE"] =
            double.parse(enquiryCustomerWaterPriceCt.text);
        customerMap["RECENTLY_ADDED"] = "NO";

        List<String> productNamesList = [];
        productNamesList.addAll(
          petBottleList
              .where((p) => p.isSelected)
              .map((p) => p.productName)
              .where((name) => name.isNotEmpty),
        );
        productNamesList.addAll(
          existingAccessoriesList
              .where((p) =>
                  p.productSaleQuantity.text.trim().isNotEmpty ||
                  p.productFacilityQuantity.text.trim().isNotEmpty)
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );
        if (roomExists || hasAnyPhoneConflict) {
          customerMap["SAME_CUSTOMER_STATUS"] = "REQUESTED";
        }
        customerMap["PRODUCT_NAMES"] = productNamesList.toSet().toList();
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set(customerMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMERS", customerId);
        print('customerId is snackbar  $customerId');
        await db
            .collection("SERVICE_AGREEMENTS")
            .doc('EX$customerId')
            .set(customerMap, SetOptions(merge: true));
        session.trackWrite("SERVICE_AGREEMENTS", 'EX$customerId');
        if (roomExists || hasAnyPhoneConflict) {
          await db
              .collection("SAME_CUSTOMERS")
              .doc(enquiryId)
              .set(customerMap, SetOptions(merge: true));
          session.trackWrite("SAME_CUSTOMERS", enquiryId);
        }
      }
      if (enquiryCustomerFloorCt.text.isNotEmpty) {
        bool floorExists = await checkFloorNumberExist(
            enquiryCustomerFloorCt.text.toLowerCase(),
            enquiryCustomerBuildingIdCt.text);
        if (!floorExists) {
          HashMap<String, Object> addMap = HashMap();
          String floorId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = userName;
          addMap["ADDED_BY_NAME"] = userName;
          addMap["ADDED_BY_PHONE"] = userPhone;
          addMap["ADDED_BY_ID"] = userId;
          addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["REGION"] = region;
          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["FLOOR_ID"] = floorId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("FLOOR_NUMBERS").doc(floorId).set(addMap);
          session.trackWrite("FLOOR_NUMBERS", floorId);
        }
      }
      if (enquiryCustomerRoomNumberCt.text.isNotEmpty) {
        bool roomExists = await checkRoomNumberExist(
            enquiryCustomerRoomNumberCt.text.toUpperCase(),
            enquiryCustomerBuildingIdCt.text,
            enquiryCustomerFloorCt.text.toLowerCase());
        if (!roomExists) {
          HashMap<String, Object> addMap = HashMap();
          String roomId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = userName;
          addMap["ADDED_BY_NAME"] = userName;
          addMap["ADDED_BY_PHONE"] = userPhone;
          addMap["ADDED_BY_ID"] = userId;
          addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["REGION"] = region;
          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["ROOM_ID"] = roomId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("ROOM_NUMBERS").doc(roomId).set(addMap);
          session.trackWrite("ROOM_NUMBERS", roomId);
        }
      }
      print("Existing Customer Flow: Finalizing enquiry save...");
      bool changed = checkWaterPriceChange();

      print("Changed Status : $changed");

      if (changed) {
        print("Creating discount approval request");

        double discountPrice =
            double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0;

        double previousPrice =
            double.tryParse(enquiryCustomerCurrentPrizeCt.text) ?? 0;

        Map<String, dynamic> approvalMap = {
          ...customerMap,
          "DISCOUNT_PRICE": discountPrice,
          "APPROVAL_STATUS": 'PENDING',
          "UPDATED_CUSTOMER_PRICE": discountPrice,
          "PREVIOUS_CUSTOMER_PRICE":
              double.tryParse(enquiryCustomerCurrentPrizeCt.text) ?? 0,
          "NEW_CHANGED_CUSTOMER_PRICE": discountPrice,
          "ENQUIRY_DETAILS": customerMap,
          "ENQUIRY_ID": enquiryId,
          "CUSTOMER_ID": customerId,
          "ADDED_DATE": DateTime.now(),
          "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
        };

        await db
            .collection("WATER_PRICE_DISCOUNT_APPROVALS")
            .doc(enquiryId)
            .set(approvalMap, SetOptions(merge: true));
        session.trackWrite("WATER_PRICE_DISCOUNT_APPROVALS", enquiryId);

        print("Approval request added successfully");
      }

      print("🔍 [DEBUG] addEnquiryForExistingCustomer:");
      print("  - isFromTask: $isFromTask");
      print("  - addedType: $addedType");
      print("  - logId: $logId");
      print("  - docId: $docId");

      final String cleanRole =
          (userData["job_role"] ?? "").trim().toUpperCase();
      final bool isSalesManager =
          cleanRole == "SALES MANAGER" || cleanRole == "SALES_MANAGER";

      if (isFromTask == true && !isSalesManager) {
        final taskCompletedId = logId.isNotEmpty ? logId : docId;
        print(
            "🔍 [DEBUG] Conditions met! Calling addOtherCallCompletedStatus with: $taskCompletedId");
        await addOtherCallCompletedStatus(taskCompletedId);
        try {
          final salesManProvider =
              Provider.of<SalesManProvider>(context, listen: false);
          salesManProvider.removeTaskFromList(taskCompletedId);
        } catch (e) {
          print("Error removing task from SalesManProvider list: $e");
        }
      } else {
        print(
            "🔍 [DEBUG] Conditions NOT met or user is Sales Manager. Skipping task completion.");
      }

      if (addedType == "Save") {
        String content = (fromWhere == "NEW") ? "added" : "edited";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Enquiry $content successfully'),
            backgroundColor: green00A82A,
          ),
        );

        if (isFromTask == true) {
          print("navigation called");
          await addExistingCustomerProducts(enquiryId, customerId, context,
              isFromTask: true);
          navigateToPendingTaskScreen(
            context: context,
            regionId: regionId,
            route: route,
            region: region,
            userId: userId,
            userName: userName,
            userPhone: userPhone,
            userJobRole: cleanRole,
            routeId: selectedRouteId,
          );
        }
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      isEnquiryLoaderOff();
      notifyListeners();
      session.end();
    }
  }

  addCustomersFromEnquiries(
      BuildContext context,
      String route,
      String region,
      String regionId,
      String userName,
      String userId,
      String userPhone,
      String docId,
      String addedType,
      String fromWhere,
      String loginUserType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCustomersFromEnquiries',
      customTag: 'doc-$docId',
    );
    try {
      HashMap<String, Object> enquiryMap = HashMap();
      HashMap<String, Object> customerMap = HashMap();

      DateTime now = DateTime.now();
      String enquiryId = "";
      String recentlyAdded = "NO";
      String customerId = "";
      final userData = await getUserData();
      if (fromWhere == "NEW") {
        enquiryId = docId;
        String newCode = docId
            .replaceFirst("CCE", "")
            .replaceFirst("EN", "")
            .replaceFirst("CT", "");
        customerId = "CT$newCode";
      } else {
        enquiryId = docId;
        String newCode = docId
            .replaceFirst("CCE", "")
            .replaceFirst("EN", "")
            .replaceFirst("CT", "");
        customerId = "CT$newCode";
      }
      String enquiryStatus = "";
      if (addedType == "Continue") {
        enquiryStatus = "SALE";
        debugPrint("added tpe $addedType");
      } else {
        enquiryStatus = "SAVED";
      }

      /// add new location
      bool isLocallyAdded = locallyAddedLocations
          .contains(enquiryCustomerLocationCt.text.trim().toLowerCase());
      if (isLocallyAdded) {
        addNewLocation(route, region, regionId, selectedRouteId, userId,
            userName, userPhone);
      }
      bool isBuildingLocallyAdded = locallyAddedBuildings.any((b) =>
          b['name'] ==
              enquiryCustomerBuildingNameCt.text.trim().toLowerCase() &&
          b['number'] ==
              enquiryCustomerBuildingNumberCt.text.trim().toLowerCase());
      if (isBuildingLocallyAdded) {
        addNewBuildingName(
            route, region, regionId, userId, userName, userPhone);
      }
      if (enquiryCustomerCurrentSupplierCt.text.isNotEmpty) {
        bool containsCurrentSuppliers = filteredCurrentSupplierList.any(
          (location) =>
              location.supplierId == enquiryCustomerCurrentSupplierIdCt.text,
        );
        // if(!containsCurrentSuppliers){
        //   addNewCurrentSupplierName(route,region,regionId,userId,userName,userPhone);
        // }
      }

      enquiryMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
      List<String> phoneNumbers = customerPhoneControllers
          .map((controller) => controller.text.trim())
          .toList();
      enquiryMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
      enquiryMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
      enquiryMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
      enquiryMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
      enquiryMap["CUSTOMER_EXISTING_CUSTOMER"] =
          isExistingCustomer ? "YES" : "NO";
      enquiryMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
      enquiryMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";

      enquiryMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
      if (isCreditCustomer) {
        enquiryMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
        enquiryMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
      }
      enquiryMap["SAME_AS_MOBILE"] = isSameAsMobile;
      if (isSameAsMobile) {
        enquiryMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
      } else {
        enquiryMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
      }
      addCountryCodesToMap(enquiryMap);
      enquiryMap["REGION"] = region;
      enquiryMap["REGION_ID"] = regionId;
      enquiryMap["ROUTE_NUMBER"] = route;
      enquiryMap["ROUTE"] = route;
      enquiryMap["ROUTE_ID"] = selectedRouteId;
      enquiryMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
      enquiryMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
      enquiryMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
      enquiryMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
      enquiryMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
      enquiryMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
      enquiryMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
      enquiryMap["REQUIRED_BOTTLES"] =
          enquiryCustomerRequiredBottleCt.text.isEmpty
              ? 0
              : int.parse(enquiryCustomerRequiredBottleCt.text);
      enquiryMap["FLOOR"] = enquiryCustomerFloorCt.text;
      enquiryMap["ROOM_NUMBER"] =
          enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
      enquiryMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
      enquiryMap["VACATION_STATUS"] = "NO";
      enquiryMap["REMARKS"] = enquiryCustomerRemarkCt.text;
      enquiryMap["DELIVERY_DAY"] = selectedDeliveryDays;
      enquiryMap["DELIVERY_DAY"] = selectedDeliveryDays;
      enquiryMap["LOCATION"] = enquiryCustomerLocationCt.text;
      enquiryMap["CUSTOMER_PRICE"] = waterPrice;
      enquiryMap["CURRENT_WEEKLY_CONSUMPTION"] =
          enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
              ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
              : 0;
      enquiryMap["CURRENT_PRICE"] =
          enquiryCustomerCurrentPrizeCt.text.isNotEmpty
              ? double.parse(enquiryCustomerCurrentPrizeCt.text)
              : 0;
      enquiryMap["LATITUDE"] = enquiryBuildingLocationLatitude;
      enquiryMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
      enquiryMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
      enquiryMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
      enquiryMap["CURRENT_SUPPLIER_ID"] =
          enquiryCustomerCurrentSupplierIdCt.text;
      enquiryMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
      enquiryMap["FOLLOW_UP_DATE_MILLIS"] =
          enquiryFollowUpDate.millisecondsSinceEpoch;
      enquiryMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
      enquiryMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";

      if (fromWhere == "NEW") {
        enquiryMap["ENQUIRY_DATE"] = now;
        enquiryMap["ENQUIRY_STATUS"] = enquiryStatus;
        enquiryMap["FOLLOWUP_STATUS"] = "NOT_VIEWED";
        enquiryMap["ENQUIRY_ID"] = enquiryId;
        enquiryMap["CUSTOMER_ID"] = customerId;
        enquiryMap["ADDED_DATE"] = now;
        enquiryMap["ADDED_BY_ID"] = userId;
        enquiryMap["ADDED_BY_NAME"] = userName;
        enquiryMap["ADDED_BY_PHONE"] = userPhone;
        enquiryMap["ADDED_ADMIN_TYPE"] = userData["job_role"] ?? "";
        enquiryMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
        enquiryMap["ADDED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;
        Map<String, dynamic> newFollowUp = {
          "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
          "ADDED_DATE": FieldValue.serverTimestamp(),
          "DATE": enquiryFollowUpDate,
          "DATE_MILLI": enquiryFollowUpDate.millisecondsSinceEpoch,
          "REMARKS": enquiryCustomerRemarkCt.text,
        };
        enquiryMap["FOLLOWUP_HISTORY"] = FieldValue.arrayUnion([newFollowUp]);
      } else {
        enquiryMap["EDITED_DATE"] = DateTime.now();
        enquiryMap["EDITED_BY_ID"] = userId;
        enquiryMap["EDITED_BY_NAME"] = userName;
        enquiryMap["EDITED_BY_PHONE"] = userPhone;
        enquiryMap["EDITED_ADMIN_TYPE"] = loginUserType;
        enquiryMap["EDITED_BY_DATE"] = now;
        enquiryMap["EDITED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;
        //// customer details
        // String newCode = docId.replaceFirst("EN", "");
        // key= "CT$newCode";
      }

      /// corporate customer
      switch (selectedCustomerCategory) {
        case "Corporate Customer":
          enquiryMap["AUTHORITY_NAME"] = enquiryCustomerAuthorityNameCt.text;
          enquiryMap["DESIGNATION"] = enquiryCustomerDesignationCt.text;
          enquiryMap["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt.text;
          enquiryMap["CREDIT_LIMIT"] = enquiryCustomerCreditLimitCt.text;
          enquiryMap["PAYMENT_MODE"] = paymentMode;
          enquiryMap["PAYMENT_TERM"] = paymentTerm;
          break;
        case "Shop":
          enquiryMap["AUTHORITY_NAME"] = enquiryCustomerAuthorityNameCt.text;
          enquiryMap["DESIGNATION"] = enquiryCustomerDesignationCt.text;
          enquiryMap["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt.text;
          break;
        default:
          break;
      }

      if (addedType == "Continue") {
        print("entered to from continue .. ");
        recentlyAdded = "YES";
        customerMap["ENQUIRY_ID"] = enquiryId;
        customerMap["ENQUIRY_DATE"] = now;
        customerMap["CUSTOMER_STATUS"] = "ACTIVE";
        customerMap["CUSTOMER_ID"] = customerId;
        customerMap["ADDED_DATE"] = DateTime.now();

        customerMap["ADDED_BY_ID"] = userId;
        customerMap["ADDED_BY_NAME"] = userName;
        customerMap["ADDED_BY_PHONE"] = userPhone;
        customerMap["ADDED_ADMIN_TYPE"] = userData["job_role"] ?? "";
        customerMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
        customerMap["ADDED_BY_DATE_MILLIS"] =
            DateTime.now().millisecondsSinceEpoch;
        customerMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
        customerMap["NAME_SEARCH"] = enquiryCustomerNameCt.text.toLowerCase();
        List<String> phoneNumbers = customerPhoneControllers
            .map((controller) => controller.text.trim())
            .toList();
        customerMap["CUSTOMER_PHONE"] = phoneNumbers.first.toString();
        customerMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
        customerMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;
        customerMap["BACHELOR"] = isBachelor ? "YES" : "NO";
        customerMap["EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
        customerMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
        customerMap["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
        customerMap["APPROVED_CREDIT_CUSTOMER"] = "NO";
        if (isCreditCustomer) {
          customerMap["CREDIT_CUSTOMER_STATUS"] = "PENDING";
          customerMap["HEAD_CASHIER_APPROVAL"] = "PENDING";
        }
        customerMap["SAME_AS_MOBILE"] = isSameAsMobile;
        if (isSameAsMobile) {
          customerMap["WHATSAPP_NUMBER"] = phoneNumbers.first;
        } else {
          customerMap["WHATSAPP_NUMBER"] = enquiryCustomerWhatsappCt.text;
        }
        addCountryCodesToMap(customerMap);
        customerMap["REGION"] = region;
        customerMap["REGION_ID"] = regionId;
        customerMap["ROUTE_NUMBER"] = route;
        customerMap["ROUTE"] = route;
        customerMap["ROUTE_ID"] = selectedRouteId;
        customerMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
        customerMap["MAIN_ROAD"] = enquiryCustomerMainRoadCt.text;
        customerMap["LAND_MARK"] = enquiryCustomerLandmarkCt.text;
        customerMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
        customerMap["BUILDING_NAME_SEARCH"] =
            enquiryCustomerBuildingNameCt.text.toLowerCase();
        customerMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
        customerMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
        customerMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
        customerMap["REQUIRED_BOTTLES"] =
            enquiryCustomerRequiredBottleCt.text.isEmpty
                ? 0
                : int.parse(enquiryCustomerRequiredBottleCt.text);
        customerMap["NUMBER_OF_MARKETING_FOC_BOTTLES"] =
            (int.tryParse(enquiryCustomerMarketingFOCBottleCt.text) ?? 0);
        customerMap["MARKETING_FOC_STATUS"] =
            (int.tryParse(enquiryCustomerMarketingFOCBottleCt.text) ?? 0) > 0
                ? "PENDING"
                : "";
        customerMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
        customerMap["ROOM_NUMBER"] =
            enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
        customerMap["DND_STATUS"] = enquiryDndStatus ? "YES" : "NO";
        enquiryMap["VACATION_STATUS"] = "NO";
        customerMap["REMARKS"] = enquiryCustomerRemarkCt.text;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["DELIVERY_DAY"] = selectedDeliveryDays;
        customerMap["LOCATION"] = enquiryCustomerLocationCt.text;
        customerMap["CUSTOMER_PRICE"] = waterPrice;
        customerMap["CURRENT_WEEKLY_CONSUMPTION"] =
            enquiryCustomerCurrentWeeklyConsumptionCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentWeeklyConsumptionCt.text)
                : 0;
        customerMap["CURRENT_PRICE"] =
            enquiryCustomerCurrentPrizeCt.text.isNotEmpty
                ? double.parse(enquiryCustomerCurrentPrizeCt.text)
                : 0;
        customerMap["LATITUDE"] = enquiryBuildingLocationLatitude;
        customerMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
        customerMap["BUILDING_LOCATION"] =
            enquiryCustomerBuildingLocationCt.text;
        customerMap["CURRENT_SUPPLIER"] = enquiryCustomerCurrentSupplierCt.text;
        customerMap["CURRENT_SUPPLIER_ID"] =
            enquiryCustomerCurrentSupplierIdCt.text;
        customerMap["FOLLOW_UP_DATE"] = enquiryFollowUpDate;
        customerMap["FOLLOW_UP_DATE_MILLIS"] =
            enquiryFollowUpDate.millisecondsSinceEpoch;
        customerMap["CUSTOMER_CATEGORY"] = selectedCustomerCategory;
        customerMap["ONE_TIME_CUSTOMER"] = isOneTimeCustomer ? "YES" : "NO";
        customerMap["RECENTLY_ADDED"] = "YES";
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set(customerMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMERS", customerId);
        print('customerId is snackbar  $customerId');
        // await db.collection("CUSTOMERS").doc(customerId).set(customerMap,SetOptions(merge: true));
      }
      if (enquiryCustomerFloorCt.text.isNotEmpty) {
        bool floorExists = await checkFloorNumberExist(
            enquiryCustomerFloorCt.text.toLowerCase(),
            enquiryCustomerBuildingIdCt.text);
        if (!floorExists) {
          HashMap<String, Object> addMap = HashMap();
          String floorId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = userName;
          addMap["ADDED_BY_NAME"] = userName;
          addMap["ADDED_BY_PHONE"] = userPhone;
          addMap["ADDED_BY_ID"] = userData["userId"] ?? "";
          addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["REGION"] = region;
          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["FLOOR_ID"] = floorId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("FLOOR_NUMBERS").doc(floorId).set(addMap);
          session.trackWrite("FLOOR_NUMBERS", floorId);
        }
      }
      if (enquiryCustomerRoomNumberCt.text.isNotEmpty) {
        bool roomExists = await checkRoomNumberExist(
            enquiryCustomerRoomNumberCt.text.toUpperCase(),
            enquiryCustomerBuildingIdCt.text,
            enquiryCustomerFloorCt.text.toLowerCase());
        if (!roomExists) {
          HashMap<String, Object> addMap = HashMap();
          String roomId = DateTime.now().microsecondsSinceEpoch.toString();
          addMap["ADDED_BY"] = userName;
          addMap["ADDED_BY_NAME"] = userName;
          addMap["ADDED_BY_PHONE"] = userPhone;
          addMap["ADDED_BY_ID"] = userData["userId"] ?? "";
          addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
          addMap["ADDED_DATE"] = DateTime.now();
          addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
          addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
          addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
          addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
          addMap["LOCATION"] = enquiryCustomerLocationCt.text;
          addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
          addMap["REGION"] = region;
          addMap["REGION_ID"] = regionId;
          addMap["ROUTE_NUMBER"] = route;
          addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
          addMap["FLOOR_ID"] = roomId;
          addMap["ROOM_NUMBER"] =
              enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
          db.collection("FLOOR_NUMBERS").doc(roomId).set(addMap);
          session.trackWrite("FLOOR_NUMBERS", roomId);
        }
      }
      await db
          .collection("ENQUIRIES")
          .doc(enquiryId)
          .set(enquiryMap, SetOptions(merge: true));
      session.trackWrite("ENQUIRIES", enquiryId);
      EnquiryModel newEnquiry = EnquiryModel(
        enquiryId,
        selectedCustomerCategory,
        enquiryCustomerBuildingNameCt.text,
        enquiryCustomerBuildingIdCt.text, 0,
        enquiryCustomerNameCt.text,
        enquiryCustomerPhoneCt.text,
        customerId,
        route,
        enquiryCustomerBuildingNumberCt.text,
        enquiryCustomerBuildingLocationCt.text,
        enquiryDndStatus ? "YES" : "NO",
        enquiryStatus,
        recentlyAdded,
        'NO',
        "NOT_VIEWED",
        enquiryCustomerRoomNumberCt.text,
        enquiryCustomerFloorCt.text,
        int.parse(enquiryCustomerRequiredBottleCt.text),
        int.parse(enquiryCustomerRequiredBottleCt.text),
        waterPrice, // BOTTLE_PRIZE from your map
        now,
        enquiryFollowUpDate, DateTime.now().add(const Duration(days: 7)),
        enquiryCustomerWhatsappCt.text,
        selectedDeliveryDays,
        enquiryCustomerEmailCt.text,
        enquiryCustomerBuildingLocationCt.text,
        enquiryCustomerStreetCt.text,
        enquiryCustomerMainRoadCt.text,
        '',
        '',
        0,
        0,
        userData["job_role"] ?? "",
        region,
        enquiryCustomerLandmarkCt.text,
        '',
        enquiryCustomerRemarkCt.text,
        '',
        enquiryCustomerBuildingSectionCt.text,
        enquiryCustomerCreditLimitCt.text, paymentMode, paymentTerm,
        paymentTerm,
        'PENDING',
        isPetBottleCustomer ? "YES" : "NO",
        'TRUE',
      );
      if (fromWhere == "NEW") {
        if (filterEnquiriesList.isEmpty ||
            filterEnquiriesList.any((enquiry) => enquiry.route == route)) {
          filterEnquiriesList.insert(0, newEnquiry);
        }
        // filterEnquiriesList.removeWhere((element)=>element.enquiryId==enquiryId);
      } else {
        int index = filterEnquiriesList
            .indexWhere((enquiry) => enquiry.enquiryId == enquiryId);
        filterEnquiriesList[index] = newEnquiry;
      }

      if (addedType == "Save") {
        String content = (fromWhere == "NEW") ? "added" : "edited";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Enquiry $content successfully'),
            backgroundColor: green00A82A,
          ),
        );
        if (fromWhere == "EDIT") {
          finish(context);
        }
        finish(context);
      }
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      isEnquiryLoaderOff();
      notifyListeners();
      session.end();
    }
  }

  Future<bool> checkFloorNumberExist(
      String floorNumber, String buildingId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkFloorNumberExist',
      customTag: 'bld-$buildingId-flr-$floorNumber',
    );
    try {
      final snapshot = await db
          .collection('FLOOR_NUMBERS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .where('FLOOR', isEqualTo: floorNumber)
          .get();
      session.trackRead(
          "FLOOR_NUMBERS", "query-bld-$buildingId", snapshot.docs.length);
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      session.trackError(e.toString());
      return false;
    } finally {
      session.end();
    }
  }

  Future<bool> checkRoomNumberExist(
      String roomNumber, String buildingId, String floorNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkRoomNumberExist',
      customTag: 'bld-$buildingId-flr-$floorNumber-rm-$roomNumber',
    );
    try {
      final snapshot = await db
          .collection('ROOM_NUMBERS')
          .where('BUILDING_ID', isEqualTo: buildingId)
          .where('FLOOR', isEqualTo: floorNumber)
          .where('ROOM_NUMBER', isEqualTo: roomNumber)
          .get();
      session.trackRead(
          "ROOM_NUMBERS", "query-bld-$buildingId", snapshot.docs.length);
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      session.trackError(e.toString());
      return false;
    } finally {
      session.end();
    }
  }

  bool editIsProcessing = false;
  void setProcessing(bool value) {
    editIsProcessing = value;
    notifyListeners();
  }

  void initializeControllers(CustomerDetailsModel customerDetails) {
    currentEnquiryId = customerDetails.enquiryId;
    print("FOC DEBUG: ${customerDetails.focBottlesCount}");
    print("MFOC DEBUG: ${customerDetails.marketingFocBottlesCount}");
    enquiryTrnNumberController.text = customerDetails.trnNumber;
    enquiryCustomerNameCt.text = customerDetails.customerName;
    enquiryCustomerPhoneCt.text = customerDetails.customerPhone;
    enquiryCustomerEmailCt.text = customerDetails.email;
    enquiryCustomerWhatsappCt.text = customerDetails.whatsappNumber;
    enquiryCustomerLocationCt.text = customerDetails.location;
    enquiryCustomerBuildingNameCt.text = customerDetails.buildingName;
    enquiryCustomerBuildingNumberCt.text = customerDetails.buildingNumber;
    enquiryCustomerBuildingIdCt.text = customerDetails.buildingId;
    enquiryCustomerBuildingSectionCt.text = customerDetails.section ?? "";
    enquiryCustomerStreetCt.text = customerDetails.streetName;
    enquiryCustomerMainRoadCt.text = customerDetails.mainRoad;
    enquiryCustomerLandmarkCt.text = customerDetails.landMark;
    enquiryCustomerBuildingLocationCt.text = customerDetails.buildingLocation;
    enquiryCustomerFloorCt.text = customerDetails.floor;
    enquiryCustomerRoomNumberCt.text = customerDetails.roomNumber;
    enquiryCustomerRequiredBottleCt.text =
        customerDetails.requiredBottles.toString();
    enquiryCustomerNoOfDispenserCt.text =
        customerDetails.noOfDispensers.toString();
    enquiryCustomerCurrentWeeklyConsumptionCt.text =
        customerDetails.weeklyConsumption.toString();
    enquiryCustomerCurrentPrizeCt.text =
        customerDetails.currentPrice.toString();
    if (customerDetails.customerPrice > 0.0) {
      enquiryCustomerWaterPriceCt.text =
          customerDetails.customerPrice.toString();
    } else if (regionWaterPrice > 0.0) {
      enquiryCustomerWaterPriceCt.text = regionWaterPrice.toString();
    } else {
      enquiryCustomerWaterPriceCt.text = "0.0";
    }
    enquiryCustomerCurrentSupplierCt.text = customerDetails.previousSupplier;
    enquiryCustomerCurrentSupplierIdCt.text = customerDetails.previousSupplier;
    enquiryCustomerRemarkCt.text = customerDetails.remarks;
    enquiryDndStatus = customerDetails.dndStatus == "YES";
    enquiryCustomerAuthorityNameCt.text = customerDetails.authorityName;
    enquiryCustomerDesignationCt.text = customerDetails.designation;
    enquiryCustomerStaffPhoneCt.text = customerDetails.staffPhone;
    enquiryCustomerCreditLimitCt.text = customerDetails.creditLimit.toString();
    paymentMode = customerDetails.paymentMode;
    paymentTerm = customerDetails.paymentTerm;
    // salesPaymentType = customerDetails.paymentType;
    salesPaymentType = customerDetails.paymentType;
    isSameAsMobile =
        customerDetails.whatsappNumber == customerDetails.customerPhone;
    isBachelor = customerDetails.isBachelor == "YES";
    isExistingCustomer = customerDetails.isExistingCustomer == "YES";
    isPetBottleCustomer = customerDetails.isPetBottleCustomer == "YES";
    isCreditCustomer = customerDetails.isCreditCustomer == "YES";
    _customerVatType = customerDetails.customerTaxCategory!;
    enquiryCustomerDeliveryDayCt.text = customerDetails.serviceDay.join(', ');
    if (customerDetails.serviceDay.isNotEmpty) {
      selectedDeliveryDays = List<String>.from(customerDetails.serviceDay);
    } else {
      selectedDeliveryDays = [];
    }
    enquiryCustomerDeliveryDayCt.text = customerDetails.serviceDay.join(', ');
    if (customerDetails.serviceDay.isNotEmpty) {
      selectedDeliveryDays = List<String>.from(customerDetails.serviceDay);
    } else {
      selectedDeliveryDays = [];
    }
    selectedCustomerCategory = customerDetails.classification;
    currentIndexName = customerDetails.classification;
    enquiryBuildingLocationLatitude = customerDetails.latitude;
    enquiryBuildingLocationLongitude = customerDetails.longitude;
    selectedRoute = customerDetails.route;
    int routeIndex = newRoutesListForSE.indexWhere((route) =>
        route.toString().trim().toLowerCase() ==
        customerDetails.route.toString().trim().toLowerCase());
    if (routeIndex != -1) {
      enquirySelectedRoute = routeIndex;
      if (routeIndex < salesExecutiveRouteDataList.length) {
        selectedRouteId =
            salesExecutiveRouteDataList[routeIndex]['ROUTE_ID'] ?? '';
      }
    }
    customerPhoneControllers.clear();
    alternateCountryCodes.clear();
    alternateCountryCodesISO.clear();
    for (int i = 0; i < customerDetails.customerPhoneNumbers.length; i++) {
      String phone = customerDetails.customerPhoneNumbers[i].toString();
      var parsed = parsePhoneNumber(phone);
      if (i == 0) {
        primaryCountryCode = parsed['dialCode']!;
        primaryCountryCodeISO = parsed['codeISO']!;
        customerPhoneControllers
            .add(TextEditingController(text: parsed['number']!));
      } else {
        alternateCountryCodes.add(parsed['dialCode']!);
        alternateCountryCodesISO.add(parsed['codeISO']!);
        customerPhoneControllers
            .add(TextEditingController(text: parsed['number']!));
      }
    }
    if (customerPhoneControllers.isEmpty) {
      customerPhoneControllers.add(TextEditingController());
    }
    if (customerDetails.whatsappNumber.isNotEmpty) {
      var parsed = parsePhoneNumber(customerDetails.whatsappNumber);
      whatsAppCountryCode = parsed['dialCode']!;
      whatsAppCountryCodeISO = parsed['codeISO']!;
      enquiryCustomerWhatsappCt.text = parsed['number']!;
    }
    if (customerDetails.followUpDate != null) {
      enquiryFollowUpDate = customerDetails.followUpDate!;
      enquiryCustomerFollowUpDateCt.text =
          outputDateFormat.format(customerDetails.followUpDate!);
    }
    print(customerDetails.classification);
    print(customerDetails.isPetBottleCustomer);
    print("customerDetails.classification");
    if (customerDetails.classification == "Corporate Customer") {
      enquiryCustomerAuthorityNameCt.text = customerDetails.authorityName;
      enquiryCustomerDesignationCt.text = customerDetails.designation;
      enquiryCustomerStaffPhoneCt.text = customerDetails.staffPhone;
      enquiryCustomerCreditLimitCt.text = customerDetails.creditLimit;
      paymentMode = customerDetails.paymentMode;
      paymentTerm = customerDetails.paymentTerm;
    } else if (customerDetails.classification == "Shop") {
      enquiryCustomerAuthorityNameCt.text = customerDetails.authorityName;
      enquiryCustomerDesignationCt.text = customerDetails.designation;
      enquiryCustomerStaffPhoneCt.text = customerDetails.staffPhone;
    }
    // else if (customerDetails.classification == "Watchman") {
    // enquiryCustomerFOCBottleCt.text = customerDetails.focBottlesCount.toString();
    enquiryCustomerFOCBottleCt.text =
        (customerDetails.focBottlesCount != null &&
                customerDetails.focBottlesCount! > 0)
            ? customerDetails.focBottlesCount.toString()
            : numberOfFocBottles.toString();
    enquiryCustomerMarketingFOCBottleCt.text =
        customerDetails.marketingFocBottlesCount.toString();
    // }
    fetchBottlePriceCalculation(customerDetails.requiredBottles.toString());

    log("customerDetails.products: ${customerDetails.products}");

    // Preload Products
    if (customerDetails.products.isNotEmpty) {
      isPetBottleCustomer = customerDetails.isPetBottleCustomer == "YES";
      customerDetails.products.forEach((key, value) {
        if (value is ProductsModel) {
          // Check Pet Bottles
          int petIndex =
              petBottleList.indexWhere((p) => p.productId == value.productId);
          if (petIndex != -1) {
            petBottleList[petIndex].isSelected = true;
            petBottleList[petIndex].salesCount = 0;
            petBottleList[petIndex].focCount = value.focCount;
            petBottleList[petIndex].focController.text =
                value.focCount?.toString() ?? "";

            petBottleList[petIndex].plans = value.plans;
            petBottleList[petIndex].price = value.price;
            petBottleList[petIndex].approvalStatus = value.approvalStatus;
            petBottleList[petIndex].focApprovalStatus = value.focApprovalStatus;
            petBottleList[petIndex].priceController.text =
                value.price.toString();
            petBottleList[petIndex].productSaleQuantity.text = "0";
          }

          // Check Accessories
          int accIndex =
              accessoriesList.indexWhere((a) => a.productId == value.productId);
          if (accIndex != -1) {
            accessoriesList[accIndex].isSelected = true;
            accessoriesList[accIndex].salesCount = value.quantity;
            accessoriesList[accIndex].focController.text =
                value.focCount.toString();
            accessoriesList[accIndex].focCount = value.focCount;
            accessoriesList[accIndex].focController.text =
                value.focCount?.toString() ?? "";
            accessoriesList[accIndex].plans = value.plans;
            accessoriesList[accIndex].price = value.price;
            accessoriesList[accIndex].priceController.text =
                value.price.toString();
            accessoriesList[accIndex].productSaleQuantity.text =
                value.quantity.toString();
          }
        }
      });
    }

    notifyListeners();
  }

  Future<void> preloadProductsSelectionsWithOriginalPrice(
      Map<String, dynamic> products) async {
    print("🟠 preload called - products count: ${products.length}");
    products.forEach((key, value) {
      print("🟠 value runtimeType: ${value.runtimeType}");
      if (value is ProductsModel) {
        // Check Pet Bottles
        int petIndex =
            petBottleList.indexWhere((p) => p.productName == value.productName);
        print(
            "🟠 productName: ${value.productName}, petIndex: $petIndex, focCount: ${value.focCount}");
        if (petIndex != -1) {
          petBottleList[petIndex].isSelected = true;
          petBottleList[petIndex].salesCount = 0;
          petBottleList[petIndex].focCount = value.focCount;
          print("🟠 set focCount: ${value.focCount} to petIndex: $petIndex");
          petBottleList[petIndex].focController.text =
              value.focCount?.toString() ?? "";
          petBottleList[petIndex].approvalStatus = value.approvalStatus;
          petBottleList[petIndex].focApprovalStatus = value.focApprovalStatus;
          petBottleList[petIndex].plans = value.plans;
          petBottleList[petIndex].fetchedPrice =
              value.approvalStatus == 'PENDING'
                  ? value.originalPrice
                  : value.price;
          petBottleList[petIndex].price = value.approvalStatus == 'PENDING'
              ? value.originalPrice
              : value.price;
          petBottleList[petIndex].priceController.text =
              value.approvalStatus == 'PENDING'
                  ? value.originalPrice.toStringAsFixed(2)
                  : value.price.toStringAsFixed(2);
          petBottleList[petIndex].productSaleQuantity.text = "0";
        }

        // Check Accessories
        int accIndex = accessoriesList
            .indexWhere((a) => a.productName == value.productName);
        if (accIndex != -1) {
          accessoriesList[accIndex].isSelected = true;
          accessoriesList[accIndex].salesCount = 0;
          accessoriesList[petIndex].focCount = value.focCount;
          accessoriesList[petIndex].focController.text =
              value.focCount?.toString() ?? "";
          accessoriesList[accIndex].plans = value.plans;
          accessoriesList[accIndex].productSaleQuantity.text = "0";
        }
      }
    });
    notifyListeners();
  }

  clearProductsSelection(CustomerDetailsModel customerData) {
    for (var element in petBottleList) {
      final bool existsInProducts = customerData.products.values
          .whereType<ProductsModel>()
          .any((p) => p.productId == element.productId);

      if (existsInProducts) {
        element.price = element.price;
        element.priceController.text = element.price.toString();
      } else {
        element.isSelected = false;
        element.plans = '';
        element.salesCount = 0;
        element.price = element.editedPrice;
        element.priceController.text = element.editedPrice.toString();
      }
    }

    for (var element in accessoriesList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
      element.price = element.editedPrice;
      element.priceController.text = element.editedPrice.toString();
    }

    _localSerialNumbers.clear();
    notifyListeners();
  }

  // clearProductsSelection() {
  //   for (var element in petBottleList) {
  //     element.isSelected = false;
  //     element.plans = '';
  //     element.salesCount = 0;
  //     element.price = element.editedPrice;
  //     element.priceController.text = element.editedPrice.toString();
  //   }
  //   for (var element in accessoriesList) {
  //     element.isSelected = false;
  //     element.plans = '';
  //     element.salesCount = 0;
  //     element.price = element.editedPrice;
  //     element.priceController.text = element.editedPrice.toString();
  //   }
  //   _localSerialNumbers.clear();
  //   notifyListeners();
  // }

  Future<void> clearAddEnquiryControllers() async {
    currentEnquiryId = null;
    primaryCountryCode = '+971';
    primaryCountryCodeISO = 'AE';
    whatsAppCountryCode = '+971';
    whatsAppCountryCodeISO = 'AE';
    alternateCountryCodes = ['+971', '+971', '+971'];
    alternateCountryCodesISO = ['AE', 'AE', 'AE'];

    _customerVatType = 'INCLUDING';
    salesPaymentControllers.clear();
    isCheckingRoom = false;
    roomErrorMessage = null;
    roomExists = false;
    phoneExistsMap.updateAll((key, value) => false);
    selectedCoupons.clear();
    isEnquiryLoading = false;
    isExistingCustomer = false;
    isPetBottleCustomer = false;
    isOneTimeCustomer = false;
    isCreditCustomer = false;
    isLocationLoading = false;
    isBuildingLoading = false;
    hasFetchedLocations = false;
    hasFetchedBuildings = false;
    phoneExistsMap.clear();
    for (var product in petBottleList) {
      product.isSelected = false;
      product.salesCount = 0;
      product.focCount = 0;
      product.focController.text = "0";
      product.productSaleQuantity.clear();
    }

    isBachelor = false;
    _localSerialNumbers.clear();
    customerPhoneControllers.clear();
    for (final controller in customerPhoneControllers) {
      controller.dispose();
    }

    customerPhoneControllers.clear(); // Clear the list
    customerPhoneControllers.add(TextEditingController());
    enquiryTrnNumberController.clear();
    enquiryCustomerNameCt.clear();
    enquiryCustomerPhoneCt.clear();
    enquiryCustomerEmailCt.clear();
    enquiryCustomerFOCBottleCt.clear();
    enquiryCustomerMarketingFOCBottleCt.clear();
    enquiryCustomerWhatsappCt.clear();
    enquiryCustomerLocationCt.clear();
    enquiryCustomerAuthorityNameCt.clear();
    enquiryCustomerDesignationCt.clear();
    enquiryCustomerStaffPhoneCt.clear();
    enquiryCustomerLandmarkCt.clear();
    enquiryCustomerMainRoadCt.clear();
    enquiryCustomerStreetCt.clear();
    enquiryCustomerFloorCt.clear();
    enquiryCustomerRoomNumberCt.clear();
    enquiryCustomerRequiredBottleCt.clear();
    enquiryCustomerWaterPriceCt.clear();
    locallyAddedLocations.clear();
    locallyAddedBuildings.clear();
    // enquiryCustomerWaterPriceCt.text='6.5';
    enquiryCustomerCreditLimitCt.clear();
    enquiryCustomerNoOfDispenserCt.clear();
    enquiryCustomerRemarkCt.clear();
    // enquiryCustomerFollowUpDateCt.clear();
    enquiryCustomerFollowUpDateCt.text =
        outputDateFormat.format(DateTime.now());
    enquiryCustomerBuildingLocationCt.clear();
    enquiryCustomerCurrentPrizeCt.clear();
    enquiryCustomerCurrentWeeklyConsumptionCt.clear();
    enquiryCustomerBuildingNameCt.clear();
    enquiryCustomerBuildingSectionCt.clear();
    enquiryCustomerBuildingNumberCt.clear();
    enquiryCustomerBuildingIdCt.clear();
    enquiryCustomerCurrentSupplierCt.clear();
    enquiryCustomerCurrentSupplierIdCt.clear();
    enquiryCustomerDeliveryDayCt.clear();
    selectedDeliveryDays.clear();
    selectedDeliveryDays.clear();
    existingFacilityCt.text = "0";
    existingDepositCt.text = "0";
    enquiryFollowUpDate = DateTime.now();
    enquiryBuildingLocationLatitude = 0;
    enquiryBuildingLocationLongitude = 0;
    enquiryBottlePrice = 0;
    enquiryCustomerDeliveryDayCt.text = "";
    selectedDeliveryDays.clear();
    selectedDeliveryDays.clear();
    paymentMode = "";
    paymentTerm = "";
    enquiryDndStatus = false;
    isSameAsMobile = false;
    salesPaymentType = [];
    selectedCustomerCategory = '';
    for (var element in petBottleList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    for (var element in accessoriesList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    for (var element in manualCouponList) {
      element.isSelected = false;
    }
    facilityQuantity = 0;
    depositQuantity = 0;
    depositCountCt.text = "0";
    facilityCountCt.text = "0";
    fiveGallonTotalPrize = 0;
    saleGrandTotalAmount = 0;
    numberOfCoupons = 0;
    notifyListeners();
  }

  Future<void> clearAddEnquiryControllersForCategory() async {
    primaryCountryCode = '+971';
    primaryCountryCodeISO = 'AE';
    whatsAppCountryCode = '+971';
    whatsAppCountryCodeISO = 'AE';
    alternateCountryCodes = ['+971', '+971', '+971'];
    alternateCountryCodesISO = ['AE', 'AE', 'AE'];

    _customerVatType = 'INCLUDING';
    salesPaymentControllers.clear();
    isCheckingRoom = false;
    roomErrorMessage = null;
    roomExists = false;
    phoneExistsMap.updateAll((key, value) => false);
    selectedCoupons.clear();
    isEnquiryLoading = false;
    isExistingCustomer = false;
    isPetBottleCustomer = false;
    isOneTimeCustomer = false;
    isCreditCustomer = false;
    phoneExistsMap.clear();
    for (var product in petBottleList) {
      product.isSelected = false;
      product.salesCount = 0;
      product.focCount = 0;
      product.focController.text = "0";
      product.productSaleQuantity.clear();
    }

    isBachelor = false;
    _localSerialNumbers.clear();
    customerPhoneControllers.clear();
    for (final controller in customerPhoneControllers) {
      controller.dispose();
    }

    customerPhoneControllers.clear(); // Clear the list
    customerPhoneControllers.add(TextEditingController());
    enquiryTrnNumberController.clear();
    enquiryCustomerNameCt.clear();
    enquiryCustomerPhoneCt.clear();
    enquiryCustomerEmailCt.clear();
    enquiryCustomerFOCBottleCt.clear();
    enquiryCustomerMarketingFOCBottleCt.clear();
    enquiryCustomerWhatsappCt.clear();
    enquiryCustomerLocationCt.clear();
    enquiryCustomerAuthorityNameCt.clear();
    enquiryCustomerDesignationCt.clear();
    enquiryCustomerStaffPhoneCt.clear();
    enquiryCustomerLandmarkCt.clear();
    enquiryCustomerMainRoadCt.clear();
    enquiryCustomerStreetCt.clear();
    enquiryCustomerFloorCt.clear();
    enquiryCustomerRoomNumberCt.clear();
    enquiryCustomerRequiredBottleCt.clear();
    enquiryCustomerWaterPriceCt.clear();
    locallyAddedLocations.clear();
    locallyAddedBuildings.clear();
    // enquiryCustomerWaterPriceCt.text='6.5';
    enquiryCustomerCreditLimitCt.clear();
    enquiryCustomerNoOfDispenserCt.clear();
    enquiryCustomerRemarkCt.clear();
    // enquiryCustomerFollowUpDateCt.clear();
    enquiryCustomerFollowUpDateCt.text =
        outputDateFormat.format(DateTime.now());
    enquiryCustomerBuildingLocationCt.clear();
    enquiryCustomerCurrentPrizeCt.clear();
    enquiryCustomerCurrentWeeklyConsumptionCt.clear();
    enquiryCustomerBuildingNameCt.clear();
    enquiryCustomerBuildingSectionCt.clear();
    enquiryCustomerBuildingNumberCt.clear();
    enquiryCustomerBuildingIdCt.clear();
    enquiryCustomerCurrentSupplierCt.clear();
    enquiryCustomerCurrentSupplierIdCt.clear();
    enquiryCustomerDeliveryDayCt.clear();
    selectedDeliveryDays.clear();
    selectedDeliveryDays.clear();
    existingFacilityCt.text = "0";
    existingDepositCt.text = "0";
    enquiryFollowUpDate = DateTime.now();
    enquiryBuildingLocationLatitude = 0;
    enquiryBuildingLocationLongitude = 0;
    enquiryBottlePrice = 0;
    enquiryCustomerDeliveryDayCt.text = "";
    selectedDeliveryDays.clear();
    selectedDeliveryDays.clear();
    paymentMode = "";
    paymentTerm = "";
    enquiryDndStatus = false;
    isSameAsMobile = false;
    salesPaymentType = [];
    selectedCustomerCategory = '';
    for (var element in petBottleList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    for (var element in accessoriesList) {
      element.isSelected = false;
      element.plans = '';
      element.salesCount = 0;
    }
    for (var element in manualCouponList) {
      element.isSelected = false;
    }
    facilityQuantity = 0;
    depositQuantity = 0;
    depositCountCt.text = "0";
    facilityCountCt.text = "0";
    fiveGallonTotalPrize = 0;
    saleGrandTotalAmount = 0;
    numberOfCoupons = 0;
    notifyListeners();
  }

  void setCustomerWaterPrice(double price) {
    enquiryCustomerWaterPriceCt.text = price.toString();
  }

  bool isContinueEnquiry = false;
  continueEnquiryOn() {
    isContinueEnquiry = true;
    notifyListeners();
  }

  continueEnquiryOff() {
    isContinueEnquiry = false;
    notifyListeners();
  }

  List<dynamic> salesExecutiveRouteList = [];
  List<String> selectedForStock = [];
  TextEditingController routeController = TextEditingController();
  late SharedPreferences _prefs;

  List<dynamic> newRoutesListForSE = [];

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? getCurrentUserRoute() {
    return _prefs.getString('route');
  }

  Future<Map<String, String?>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? routeList = prefs.getStringList('routeString');
    String? routeString =
        routeList != null && routeList.isNotEmpty ? routeList.first : null;
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route = prefs.getString('route');
    // String routeId =  prefs.getStringList('routeId')??[];
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    String? jobRole = prefs.getString('job_role');

    return {
      'userId': userId,
      'userName': userName,
      'phoneNumber': phoneNumber,
      'route': route,
      // 'routeId': routeId,
      'region': region,
      'regionId': regionId,
      'job_role': jobRole,
    };
  }

  Future<void> addNewCustomerFromEnquiriesList(
      String enquiryId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addNewCustomerFromEnquiriesList',
      customTag: 'enquiry-$enquiryId-cust-$customerId',
    );
    try {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await db.collection("ENQUIRIES").doc(enquiryId).get();
      session.trackRead("ENQUIRIES", enquiryId);
      if (snapshot.exists && snapshot.data() != null) {
        Map<String, dynamic> data = snapshot.data()!;
        DateTime now = DateTime.now();
        data["ADDED_DATE"] = FieldValue.serverTimestamp();
        data["ADDED_BY_DATE_MILLIS"] = now.millisecondsSinceEpoch;
        data["NEW_REGISTERED"] = "FALSE";
        data["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";

        data["LAST_SERVICE_DATE"] = DateTime.now();
        data["LAST_SERVICE_QUANTITY"] = depositQuantity + facilityQuantity;
        data["DSR_BOTTLES"] = depositQuantity + facilityQuantity;
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set(data, SetOptions(merge: true));
        session.trackWrite("CUSTOMERS", customerId);
      } else {
        print("Enquiry with ID $enquiryId does not exist.");
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error adding customer from enquiry: $e");
    } finally {
      session.end();
    }
  }

  addToCustomerOrders(
    String key,
    String customerId,
    String billId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addToCustomerOrders',
      customTag: 'order-$key-bill-$billId',
    );
    try {
      HashMap<String, Object> orderMap = HashMap();
      final now = Timestamp.fromDate(DateTime.now());
      orderMap["COMPLETED_DATE"] = now;
      orderMap["BILL_ID"] = billId;
      orderMap["ORDER_STATUS"] = "COMPLETED";
      orderMap["PAYMENT_TYPE"] =
          salesPaymentType.isEmpty ? ["CASH"] : salesPaymentType;
      await db
          .collection("ORDERS")
          .doc(key)
          .set(orderMap, SetOptions(merge: true));
      session.trackWrite("ORDERS", key);
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("failed to add to orders :$e");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  addEnquiryFromContinue(
      String key, String customerId, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addEnquiryFromContinue',
      customTag: 'key-$key-cust-$customerId',
    );
    try {
      SalesManProvider salesmanPro =
          Provider.of<SalesManProvider>(context, listen: false);
      HashMap<String, Object> enquiryMap = HashMap();
      final prefs = await SharedPreferences.getInstance();
      String? loginUserId = prefs.getString('userId');
      String? loginRegionId = prefs.getString('regionId');
      String? loginUserJobRole = prefs.getString('job_role');
      List<String>? staffRouteId = prefs.getStringList('routeId');
      Map<String, dynamic> productsMap = {};
      Map<String, dynamic> couponMap = {};
      String newCode2 = key.replaceFirst("EN", "");

      String newCode = key.replaceFirst("CCE", "").replaceFirst("EN", "");
      print(newCode);
      print(newCode2);
      print("newCode2123");
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final startOfTomorrow = startOfToday.add(const Duration(days: 1));
      customerId = "CT$newCode";
      enquiryMap["SALE_DATE"] = DateTime.now();
      enquiryMap["SALE_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
      enquiryMap["ENQUIRY_STATUS"] = "SALE";
      enquiryMap["CUSTOMER_STATUS"] = "ACTIVE";
      enquiryMap["NEW_REGISTERED"] = "FALSE";
      enquiryMap["IS_NEW_CUSTOMER_ENQUIRY"] = "TRUE";
      enquiryMap["CALL_TYPE_STATUS"] = "COMPLETED";
      enquiryMap["CALLED_STATUS"] = "Completed";

      enquiryMap["RECENTLY_ADDED"] = "YES";
      enquiryMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";

      enquiryMap["TOTAL_AMOUNT"] = saleGrandTotalAmount;
      enquiryMap["VAT_AMOUNT"] = vatValue;
      enquiryMap["CUSTOMER_TAX_CATEGORY"] = customerVatType;
      // enquiryMap["PAYMENT_TYPE"] = [salesPaymentType.isEmpty ? "CASH" : salesPaymentType];
      enquiryMap["PAYMENT_TYPE"] =
          salesPaymentType.isEmpty ? ["CASH"] : salesPaymentType;
      enquiryMap["DSR_BOTTLES"] = depositQuantity + facilityQuantity;
      double totalFiveGallonPrice = depositQuantity * fiveGallonBottlePrice +
          facilityQuantity * double.parse(enquiryCustomerWaterPriceCt.text);
      enquiryMap["FIVE_GALLON_BOTTLE"] = {
        "DEPOSIT": depositQuantity,
        "FACILITY": facilityQuantity,
        "TOTAL_PRICE": totalFiveGallonPrice,
        "TOTAL_COUNT": facilityQuantity + depositQuantity,
        "DEPOSIT_PRICE": fiveGallonBottlePrice,
        "FACILITY_PRICE": double.parse(enquiryCustomerWaterPriceCt.text),
        "PRODUCT_ID":
            fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
      };

      Map<String, dynamic> petBottlesFocMap = {};
      for (var petBottle in petBottleList
          .where((product) => product.isSelected || (product.focCount > 0))
          .toSet()
          .toList()) {
        final data = {
          'PRODUCT_ID': petBottle.productId,
          'NAME': petBottle.productName,
          'PRICE': petBottle.price,
          'ORIGINAL_PRICE': petBottle.editedPrice, // Save reference price
          'QUANTITY': petBottle.salesCount,
          'FOC': petBottle.focCount,
          'FOC_QUANTITY': petBottle.focCount,
          'FOC_APPROVAL_STATUS': petBottle.focApprovalStatus,
          'PLAN': petBottle.plans,
          'CATEGORY': petBottle.productCategory,
        };
        productsMap[petBottle.productName] = data;

        // Also add to PET_BOTTLE_PRODUCTS map for specialized tracking
        petBottlesFocMap[petBottle.productName] = data;
      }

      for (var accessories in accessoriesList
          .where((product) => product.isSelected)
          .toSet()
          .toList()) {
        productsMap[accessories.productName] = {
          'PRODUCT_ID': accessories.productId,
          'NAME': accessories.productName,
          'PRICE': accessories.price,
          'QUANTITY': accessories.salesCount,
          'PLAN': accessories.plans,
          'CATEGORY': accessories.productCategory,
          'RETURN_PRODUCT_ID': accessories.returnProductId,
        };
      }

      // Add products associated with coupons to the main products map
      for (var coupon in salesmanPro.getSelectedCouponItems()) {
        if (coupon.couponProducts.isNotEmpty) {
          coupon.couponProducts.forEach((productId, productData) {
            final pd = productData as Map<String, dynamic>;
            final String productName = pd['NAME'] ?? "Coupon Product";
            final double itemPrice = coupon.couponPrice > 0 ? coupon.couponPrice.toDouble() : ((pd['PRICE'] as num?)?.toDouble() ?? 0.0);

            productsMap[productName] = {
              'PRODUCT_ID': pd['PRODUCT_ID'] ?? '',
              'NAME': productName,
              'PRICE': itemPrice,
              'QUANTITY': (pd['QUANTITY'] as num?)?.toInt() ?? 1,
              'PLAN': "Sale",
              'CATEGORY': pd['CATEGORY'] ?? '',
              'RETURN_PRODUCT_ID': pd['RETURN_PRODUCT_ID'] ?? '',
              'PRODUCT_STATUS': "COUPON_PRODUCT",
              'COUPON_ID': coupon.couponId,
              'COUPON_PRICE': coupon.couponPrice.toDouble(),
            };
          });
        }
      }
      //coupon map
      for (var coupon in salesmanPro.getSelectedCouponItems()) {
        couponMap[coupon.couponId] = {
          'BOTTLE_COUNT': coupon.numberOfBottles,
          'COUPON_ID': coupon.couponId,
          'COUPON_IMAGE': coupon.couponImage,
          'COUPON_LEAF_CALCULATION_PRICE': coupon.couponOfferPrice,
          'COUPON_PRICE': coupon.couponPrice,
          'DESCRIPTION': coupon.description,
          'LEAF_COUNT': coupon.leafCount,
          'TOTAL_LEAF': coupon.leafCount,
          'CURRENT_STOCK': coupon.leafCount,
          'NAME': coupon.couponName,
          'REGION': coupon.region,
          'REGION_ID': coupon.regionId,
          'SERIAL_NUMBER': coupon.serialNumber,
          'SYMBOL': coupon.symbol,
          'NUMBER_OF_BOTTLES': coupon.numberOfBottles,
          'OFFER': coupon.couponOfferPrice,
          'PRICE': coupon.couponPrice,
          'OFFER_PRICE': coupon.couponOfferPrice,
          'IMAGE_URL': coupon.couponImage,
          'USED_LEAF_COUNT': 0,
        };
      }
      print("trewdfrgthyjujhtgfedfghjj $loginRegionId");

      double couponsTotal = salesmanPro
          .getSelectedCouponItems()
          .map((item) => item.couponPrice)
          .fold(0.0, (total, price) => total + price);
      enquiryMap["COUPON_PURCHASED"] =
          salesmanPro.getSelectedCouponItems().isNotEmpty ? "YES" : "NO";
      enquiryMap["COUPON_AMOUNT"] = salesmanPro.couponsDataList
          .where((item) => item.isSelected)
          .fold<double>(0.0, (total, product) {
        return total + product.couponPrice.toDouble();
      });
      enquiryMap["COUPON_COUNT"] = salesmanPro.getSelectedCouponItems().length;
      // enquiryMap["COUPONS"] = couponMap;
      enquiryMap["PRODUCTS"] = productsMap;
      enquiryMap["PETBOTTLE_TOTAL_AMOUNT"] = petBottleTotalAmount;
      enquiryMap["PET_BOTTLE_PRODUCTS"] = petBottlesFocMap;
      enquiryMap["LAST_SERVICE_DATE"] = DateTime.now();
      enquiryMap["IS_NEW_CUSTOMER_ENQUIRY"] = "FALSE";
      enquiryMap["LAST_SERVICE_QUANTITY"] = depositQuantity + facilityQuantity;

      await db
          .collection("ENQUIRIES")
          .doc(key)
          .set(enquiryMap, SetOptions(merge: true));
      session.trackWrite("ENQUIRIES", key);

      final queryCc = await db.collection("CUSTOMERS").doc(newCode).get();
      session.trackRead("CUSTOMERS", newCode);
      final queryCustKey = await db.collection("CUSTOMERS").doc(key).get();
      session.trackRead("CUSTOMERS", key);
      final queryCustId =
          await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead("CUSTOMERS", customerId);

      final oldData =
          queryCc.data() ?? queryCustKey.data() ?? queryCustId.data();
      final oldAdminType = oldData?["ADDED_ADMIN_TYPE"];
      print(oldAdminType);
      print("oldAdminType");

      String finalCustomerDocId = customerId;
      if (queryCc.exists) {
        finalCustomerDocId = newCode;
      } else if (queryCustKey.exists) {
        finalCustomerDocId = key;
      } else if (queryCustId.exists) {
        finalCustomerDocId = customerId;
      }

      log("Customer ddddddddddddoc id $finalCustomerDocId");
      if (oldAdminType == "Customer Care") {
        print(oldAdminType);
        await db
            .collection("CUSTOMERS")
            .doc(finalCustomerDocId)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMERS", finalCustomerDocId);
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(key)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMER_CARE_LOGS", key);
        await db
            .collection("CUSTOMER_LOGS")
            .doc(key)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMER_LOGS", key);

        for (var entry in couponMap.entries) {
          await db
              .collection("CUSTOMERS")
              .doc(finalCustomerDocId)
              .collection("COUPONS")
              .doc(entry.key)
              .set(entry.value, SetOptions(merge: true));
          session.trackWrite(
              "CUSTOMERS/$finalCustomerDocId/COUPONS", entry.key);
        }
        log("Adding coupons to CUSTOMERS/${finalCustomerDocId}/COUPONS subcollection ${couponMap}");
        for (final c in selectedCoupons.where((c) => c.isCustomerCoupon)) {
          log("Adding coupon if ${c.couponId} to customer $finalCustomerDocId with stock ${c.currentStock - c.redeemedCount} and redeemed count ${c.redeemedCount}");
          db
              .collection("CUSTOMERS")
              .doc(finalCustomerDocId)
              .collection("COUPONS")
              .doc(c.couponId)
              .set({
            'CURRENT_STOCK': c.currentStock - c.redeemedCount,
          }, SetOptions(merge: true));
          session.trackWrite(
              "CUSTOMERS/$finalCustomerDocId/COUPONS", c.couponId);
        }
      } else {
        print(oldAdminType);
        print(newCode);
        print("aqwerty");
        await db
            .collection("CUSTOMERS")
            .doc(finalCustomerDocId)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMERS", finalCustomerDocId);
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(key)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMER_CARE_LOGS", key);
        await db
            .collection("CUSTOMER_LOGS")
            .doc(key)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("CUSTOMER_LOGS", key);

        // Add coupons to COUPONS subcollection
        log("Adding coupons to CUSTOMERS/${finalCustomerDocId}/COUPONS subcollection ${couponMap}");
        for (var entry in couponMap.entries) {
          await db
              .collection("CUSTOMERS")
              .doc(finalCustomerDocId)
              .collection("COUPONS")
              .doc(entry.key)
              .set(entry.value, SetOptions(merge: true));
          session.trackWrite(
              "CUSTOMERS/$finalCustomerDocId/COUPONS", entry.key);
        }
        for (final c in selectedCoupons.where((c) => c.isCustomerCoupon)) {
          log("Adding coupon else ${c.couponId} to customer $finalCustomerDocId with stock ${c.currentStock - c.redeemedCount} and redeemed count ${c.redeemedCount}");
          db
              .collection("CUSTOMERS")
              .doc(finalCustomerDocId)
              .collection("COUPONS")
              .doc(c.couponId)
              .set({
            'CURRENT_STOCK': c.currentStock - c.redeemedCount,
          }, SetOptions(merge: true));
          session.trackWrite(
              "CUSTOMERS/$finalCustomerDocId/COUPONS", c.couponId);
        }
      }

      print(enquiryMap);
      print(customerId);
      print("customerId123444");
      filterEnquiriesList.removeWhere((element) => element.enquiryId == key);

      print("wertyuiuytreweth $loginRegionId");
      salesmanPro.categorySelection("Enquiries");
      print("sssssssssssssssssssssfeegegggg $loginRegionId");
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  addExistingCustomerProducts(
      String key, String customerId, BuildContext context,
      {bool isFromTask = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addExistingCustomerProducts',
      customTag: 'key-$key-cust-$customerId',
    );
    try {
      print("cliked........");
      HashMap<String, Object> enquiryMap = HashMap();
      Map<String, dynamic> productsMap = {};
      String newCode = key
          .replaceFirst("CCE", "")
          .replaceFirst("EN", "")
          .replaceFirst("CT", "");
      customerId = "CT$newCode";
      enquiryMap["SALE_DATE"] = DateTime.now();
      enquiryMap["SALE_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
      enquiryMap["ENQUIRY_STATUS"] = "SALE";
      enquiryMap["TOTAL_AMOUNT"] = 0;
      enquiryMap["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
      enquiryMap["CUSTOMER_NAME"] = enquiryCustomerNameCt.text;
      List<String> phoneNumbers = customerPhoneControllers
          .map((controller) => controller.text.trim())
          .toList();
      enquiryMap["CUSTOMER_PHONE"] =
          phoneNumbers.isNotEmpty ? phoneNumbers.first : '';
      enquiryMap["CUSTOMER_PHONE_NUMBERS"] = phoneNumbers;
      enquiryMap["EMAIL_ID"] = enquiryCustomerEmailCt.text;

      int deposit = int.tryParse(existingDepositCt.text) ?? 0;
      int facility = int.tryParse(existingFacilityCt.text) ?? 0;
      enquiryMap["DSR_BOTTLES"] = deposit + facility;
      double totalFiveGallonPrice = deposit * 20 + facility * 6.5;
      enquiryMap["FIVE_GALLON_BOTTLE"] = {
        "DEPOSIT": deposit,
        "FACILITY": facility,
        "TOTAL_PRICE": totalFiveGallonPrice,
        "TOTAL_COUNT": deposit + facility,
        "DEPOSIT_PRICE": 20,
        "FACILITY_PRICE": 6.5,
        "PRODUCT_ID":
            fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
      };
      for (var accessories in existingAccessoriesList
          .where((product) =>
              product.productSaleQuantity.text.isNotEmpty ||
              product.productSaleQuantity.text != "0")
          .toSet()
          .toList()) {
        int quantity = int.tryParse(accessories.productSaleQuantity.text) ?? 0;
        if (quantity != 0) {
          productsMap[accessories.productName] = {
            'PRODUCT_ID': accessories.productId,
            'NAME': accessories.productName,
            'PRICE': accessories.price,
            'IMAGE_URL': accessories.productImage,
            'QUANTITY': quantity,
            'PLAN': "Sale",
            'CATEGORY': accessories.productCategory,
          };
        }
      }
      for (var accessories in existingAccessoriesList
          .where((product) =>
              product.productFacilityQuantity.text.isNotEmpty ||
              product.productFacilityQuantity.text != "0")
          .toSet()
          .toList()) {
        int quantity =
            int.tryParse(accessories.productFacilityQuantity.text) ?? 0;
        if (quantity != 0) {
          productsMap[accessories.productName] = {
            'PRODUCT_ID': accessories.productId,
            'NAME': accessories.productName,
            'PRICE': accessories.price,
            'IMAGE_URL': accessories.productImage,
            'QUANTITY': quantity,
            'PLAN': "Facility",
            'CATEGORY': accessories.productCategory,
          };
        }
      }

      enquiryMap["PRODUCTS"] = productsMap;
      enquiryMap["LAST_SERVICE_DATE"] = DateTime.now();
      enquiryMap["LAST_SERVICE_QUANTITY"] = deposit + facility;
      // await db.collection("ENQUIRIES").doc(key).set(enquiryMap,SetOptions(merge: true));
      if (roomExists || hasAnyPhoneConflict) {
        enquiryMap["SAME_CUSTOMER_STATUS"] = "REQUESTED";
      }
      await db
          .collection("CUSTOMERS")
          .doc(customerId)
          .set(enquiryMap, SetOptions(merge: true));
      session.trackWrite("CUSTOMERS", customerId);
      await db
          .collection("SERVICE_AGREEMENTS")
          .doc("EX$customerId")
          .set(enquiryMap, SetOptions(merge: true));
      session.trackWrite("SERVICE_AGREEMENTS", "EX$customerId");
      if (roomExists || hasAnyPhoneConflict) {
        await db
            .collection("SAME_CUSTOMERS")
            .doc(key)
            .set(enquiryMap, SetOptions(merge: true));
        session.trackWrite("SAME_CUSTOMERS", key);
      }
      if (!isFromTask && context.mounted) {
        finish(context);
      }
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  Future<void> enquiryToBillsFromContinue(
      String key,
      CustomerDetailsModel customerData,
      String taskId,
      List<SelectedCouponModel> selectedCoupons, // <-- new
      String enquiryId,
      BuildContext context) async {
    print("enquiryToBillsFromContinue called ${selectedCoupons.length}");
    print("enquiryToBillsFromContinue called11111111111");

    final String documentId = key;
    // final userData = await getUserData();
    final prefs = await SharedPreferences.getInstance();
    String? loginUserId = prefs.getString('userId');
    String? loginUserName = prefs.getString('userName');
    String? loginPhoneNumber = prefs.getString('phoneNumber');
    // String? route =  prefs.getString('route');
    // String? routeId =  prefs.getString('routeId');
    // String? region =   prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    String? loginJobRole = prefs.getString('job_role');
    List<String>? staffRouteId = prefs.getStringList('routeId');
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final startOfTomorrow = startOfToday.add(const Duration(days: 1));
    print(loginUserId);
    Map<String, dynamic> salesMap = {};
    Map<String, dynamic> productsMap = {};
    Map<String, dynamic> couponMap = {};

    double totalFiveGallonPrice =
        depositQuantity * fiveGallonBottlePrice + facilityQuantity * waterPrice;

    // Add bottle info
    if (approvedFocBottles > 0) {
      salesMap["FOC_BOTTLES"] = approvedFocBottles;
    }
    if ((approvedMarketingFocBottles ?? 0) > 0) {
      salesMap["APPROVED_MARKETING_FOC_BOTTLES"] = approvedMarketingFocBottles;
      salesMap["M_FOC_BOTTLES"] = approvedMarketingFocBottles;
    }

    salesMap["FILLED_FIVE_GALLON_BOTTLE"] = depositQuantity + facilityQuantity;
    salesMap["FIVE_GALLON_BOTTLE"] = {
      "DEPOSIT": depositQuantity,
      "FACILITY": facilityQuantity,
      "TOTAL_PRICE": totalFiveGallonPrice,
      "TOTAL_COUNT": facilityQuantity + depositQuantity,
      "DEPOSIT_PRICE": fiveGallonBottlePrice,
      "FACILITY_PRICE": double.parse(enquiryCustomerWaterPriceCt.text),
    };
    salesMap["TAX_CATEGORY"] = _customerVatType;
    salesMap["VAT_AMOUNT"] = vatValue;
    salesMap["DEPOSIT_TOTAL"] = depositTotal;
    salesMap["TAXABLE_TOTAL"] = taxableTotal;
    Map<String, dynamic> petBottlesFocMap = {};
    for (var petBottle in petBottleList
        .where((product) => product.isSelected || product.focCount > 0)
        .toList()) {
      final data = {
        'AGREEMENT_TYPE': "NEW",
        'PRODUCT_ID': petBottle.productId,
        'NAME': petBottle.productName,
        'PRICE': petBottle.isSelected
            ? petBottle.price
            : (petBottle.price > 0 ? petBottle.price : petBottle.editedPrice),
        'ORIGINAL_PRICE': petBottle.editedPrice,
        'IMAGE_URL': petBottle.productImage,
        'QUANTITY': petBottle.isSelected ? petBottle.salesCount : 0,
        'FOC': petBottle.focCount,
        'FOC_QUANTITY': petBottle.focCount,
        'FOC_APPROVAL_STATUS': petBottle.focApprovalStatus,
        'PLAN': (petBottle.isSelected && petBottle.plans.isNotEmpty)
            ? petBottle.plans
            : 'One Time',
        'CATEGORY': petBottle.productCategory,
        'RETURN_PRODUCT_ID': petBottle.returnProductId,
        'PRODUCT_VAT_AMOUNT_TOTAL':
            customerData.customerTaxCategory == "INCLUDING"
                ? (petBottle.isSelected
                    ? petBottle.price * petBottle.salesCount
                    : 0.0)
                : (petBottle.isSelected
                    ? petBottle.price * petBottle.salesCount * 1.05
                    : 0.0),
      };
      productsMap[petBottle.productName] = data;
      petBottlesFocMap[petBottle.productName] = data;
    }

    // Add accessories products
    for (var accessories
        in accessoriesList.where((product) => product.isSelected).toList()) {
      final bool isCouponCooler = accessories.productId == "1774249286458" ||
          (accessories.productName.toLowerCase().contains("cooler") &&
              accessories.productName.toLowerCase().contains("coupon"));
      if (isCouponCooler) continue;

      productsMap[accessories.productName] = {
        'AGREEMENT_TYPE': "NEW",
        'PRODUCT_ID': accessories.productId,
        'NAME': accessories.productName,
        'IMAGE_URL': accessories.productImage,
        'PRICE': accessories.price,
        'QUANTITY': accessories.salesCount,
        'PLAN': accessories.plans,
        'CATEGORY': accessories.productCategory,
        'RETURN_PRODUCT_ID': accessories.returnProductId,
        'PRODUCT_VAT_AMOUNT_TOTAL':
            customerData.customerTaxCategory == "INCLUDING"
                ? accessories.price * accessories.salesCount
                : accessories.price * accessories.salesCount * 1.05,
      };
    }

    SalesManProvider salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);

    // Add coupon-associated products to the main products map for new bills
    for (var coupon in salesManProvider.getSelectedCouponItems()) {
      if (coupon.couponProducts.isNotEmpty) {
        coupon.couponProducts.forEach((productId, productData) {
          final pd = productData as Map<String, dynamic>;
          final String productName = pd['NAME'] ?? "Coupon Product";
          final int itemQty = (pd['QUANTITY'] as num?)?.toInt() ?? 1;
          final double itemPrice = coupon.couponPrice > 0 ? coupon.couponPrice.toDouble() : ((pd['PRICE'] as num?)?.toDouble() ?? 0.0);

          productsMap[productName] = {
            'AGREEMENT_TYPE': "NEW",
            'PRODUCT_ID': pd['PRODUCT_ID'] ?? '',
            'NAME': productName,
            'IMAGE_URL': '',
            'PRICE': itemPrice,
            'QUANTITY': itemQty,
            'PLAN': "Sale",
            'CATEGORY': pd['CATEGORY'] ?? '',
            'RETURN_PRODUCT_ID': pd['RETURN_PRODUCT_ID'] ?? '',
            'PRODUCT_STATUS': "COUPON_PRODUCT",
            'COUPON_ID': coupon.couponId,
            'COUPON_PRICE': coupon.couponPrice.toDouble(),
            'PRODUCT_VAT_AMOUNT_TOTAL':
                customerData.customerTaxCategory == "INCLUDING"
                    ? itemPrice * itemQty
                    : itemPrice * itemQty * 1.05,
          };
        });
      }
    }
    // Add manual coupons
    for (var coupon in salesManProvider.getSelectedCouponItems()) {
      final int qty = coupon.selectedQuantity > 0 ? coupon.selectedQuantity : 1;
      couponMap[coupon.couponName] = {
        'COUPON_ID': coupon.couponId,
        'PRODUCT_ID': coupon.couponId,
        'NAME': coupon.couponName,
        'PRICE': coupon.couponPrice,
        'OFFER_PRICE': coupon.couponOfferPrice,
        'IMAGE_URL': coupon.couponImage,
        'REGION': coupon.region,
        'SYMBOL': coupon.symbol,
        'NUMBER_OF_BOTTLES': coupon.numberOfBottles,
        'OFFER': coupon.couponOfferPrice,
        'QUANTITY': qty,
        'COUPON_VAT_AMOUNT_TOTAL':
            customerData.customerTaxCategory == "INCLUDING"
                ? coupon.couponPrice * qty
                : (coupon.couponPrice * qty) * 1.05,
      };
    }

    // Add product and payment defaults
    salesMap["PRODUCTS"] = productsMap;
    salesMap["PET_BOTTLE_PRODUCTS"] = petBottlesFocMap;
    salesMap["COUPON_DATA"] = couponMap;
    salesMap["PET_BOTTLE_CUSTOMER"] = customerData.isPetBottleCustomer;

    // Total coupon units from multi-selection
    int totalCouponUnitsNew = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );

// Coupon discount = Units × Water Price
    double couponDiscount = totalCouponUnitsNew * customerData.customerPrice;
    print(' FIRJFJRF $totalCouponUnitsNew');
    salesMap["COUPON_AMOUNT"] = salesManProvider.couponsDataList
        .where((item) => item.isSelected)
        .fold<double>(0.0, (total, product) {
      return total + product.couponPrice.toDouble();
    });
    salesMap["COUPON"] = couponDiscount;
    salesMap["NUMBER_OF_COUPONS"] = totalCouponUnitsNew; // NEW
    salesMap["COUPON_TOTAL_UNITS"] = totalCouponUnitsNew; // NEW
    salesMap["COUPON_COUNT"] = totalCouponUnitsNew; // NEW
    salesMap["COUPON_TOTAL_AMOUNT"] = couponDiscount; // NEW

    salesMap["CASH"] = 0.0;
    salesMap["CREDIT"] = 0.0;
    salesMap["CARD"] = 0.0;
    salesMap["COUPON"] = 0.0;
    salesMap["STREET"] = customerData.streetName;
    salesMap["DELIVERY_DAY"] = customerData.serviceDay;
    List<String> paymentTypeListNew = [];
    // if(customerData.classification=="Corporate Customer"){
    print("d11111111");
    if (customerData.approvedCreditCustomer == "YES") {
      print("d222222");

      salesMap["CREDIT"] = saleGrandTotalAmount;
      paymentTypeListNew.add("CREDIT");
    } else {
      print("hi111");
      print("d233333333333");

      if (salesPaymentType.isEmpty) {
        // Handle empty salesPaymentType - when FOC is approved but no deposits/facilities/products/accessories
        print("salesPaymentType is empty - defaulting to CASH");
        String selectedType = "CASH";
        for (var type in ["CASH", "CREDIT", "CARD", "COUPON"]) {
          salesMap[type] = (type == selectedType) ? saleGrandTotalAmount : 0;
        }
        paymentTypeListNew.add(selectedType);
      } else if (salesPaymentType.length > 1) {
        print("h2222222");

        for (var paymentType in salesPaymentType) {
          String textValue = salesPaymentControllers[paymentType]?.text ?? '0';
          double parsedValue =
              textValue.trim().isEmpty ? 0.0 : double.parse(textValue);
          if (paymentType.toUpperCase() == "COUPON") {
            paymentTypeListNew.add("COUPON");

            // 1️⃣ Total coupon units from multi-coupon list
            int totalCouponUnits = selectedCoupons.fold(
              0,
              (sum, c) => sum + c.redeemedCount,
            );

            // 2️⃣ Use customer's water price for coupon value
            double couponValue = totalCouponUnits * customerData.customerPrice;

            salesMap["COUPON"] = couponValue;

            // 3️⃣ Add ALL coupon details into list format
            salesMap["COUPON_DETAILS"] = selectedCoupons.map((c) {
              return {
                "coupon_id": c.couponId,
                "coupon_name": c.couponName,
                "redeemed_count": c.redeemedCount,
                "leaf_price": c.leafPrice,
                "total_amount": (c.leafPrice * c.redeemedCount),
              };
            }).toList();

            // 4️⃣ Store totals
            salesMap["COUPON_TOTAL_UNITS"] = totalCouponUnits;
            salesMap["COUPON_COUNT"] = totalCouponUnits;
            salesMap["COUPON_TOTAL_AMOUNT"] = couponValue;
          } else if (paymentType == "Online") {
            // handled separately below
          } else {
            salesMap[paymentType.toUpperCase()] = parsedValue;
          }
          if (parsedValue > 0 &&
              !salesPaymentType.contains(paymentType.toUpperCase())) {
            if (paymentType != "Online") {
              paymentTypeListNew.add(paymentType.toUpperCase());
            }
            //   salesMap["COUPON_TOTAL_AMOUNT"] = couponValue;
            // } else {
            //   salesMap[paymentType.toUpperCase()] = parsedValue;
            // }
            // if (parsedValue > 0 &&
            //     !salesPaymentType.contains(paymentType.toUpperCase())) {
            //   // salesPaymentType.add(paymentType.toUpperCase());
            //   paymentTypeListNew.add(paymentType.toUpperCase());
            // }
          }
        }
      } else if (salesPaymentType.isNotEmpty && salesPaymentType.length == 1) {
        // salesPaymentType.length == 1 - Safe to access first element
        print("333333333");

        // Use index access [0] instead of .first for extra safety (inspired by cashier screen defensive approach)
        // Since we've verified length == 1, index 0 is safe
        String selectedType = salesPaymentType[0].toString().toUpperCase();
        print("d66666666666  $selectedType");

        // Check if COUPON is selected and add coupon fields
        if (selectedType.toUpperCase() == "COUPON") {
          paymentTypeListNew.add("COUPON");

          // 1️⃣ Total units from multi-coupon selection
          int totalUnits = selectedCoupons.fold(
            0,
            (sum, c) => sum + c.redeemedCount,
          );

          // 2️⃣ Coupon value = units * customer's water price
          double couponValue = totalUnits * customerData.customerPrice;

          salesMap["COUPON"] = couponValue;

          // 3️⃣ Save full coupon list
          salesMap["COUPON_DETAILS"] = selectedCoupons.map((c) {
            return {
              "coupon_id": c.couponId,
              "coupon_name": c.couponName,
              "redeemed_count": c.redeemedCount,
              "leaf_price": c.leafPrice,
              "total_amount": (c.leafPrice * c.redeemedCount),
            };
          }).toList();

          // 4️⃣ Store totals
          salesMap["COUPON_TOTAL_UNITS"] = totalUnits;
          salesMap["COUPON_COUNT"] = totalUnits;
          salesMap["COUPON_TOTAL_AMOUNT"] = couponValue;
        } else {
          // For non-coupon payment types
          for (var type in ["CASH", "CREDIT", "CARD", "COUPON"]) {
            salesMap[type] = (type == selectedType) ? saleGrandTotalAmount : 0;
          }
          paymentTypeListNew.add(selectedType);
        }
      } else {
        // Fallback: if somehow we reach here (shouldn't happen, but safety net)
        print(
            "Unexpected state: salesPaymentType has unexpected length - defaulting to CASH");
        String selectedType = "CASH";
        for (var type in ["CASH", "CREDIT", "CARD", "COUPON"]) {
          salesMap[type] = (type == selectedType) ? saleGrandTotalAmount : 0;
        }
        paymentTypeListNew.add(selectedType);
      }
    }

    // paymentTypeListNew = paymentTypeListNew.toSet().toList();
    // salesMap["PAYMENT_TYPE"] = paymentTypeListNew;
    if (salesPaymentType.contains("Online")) {
      // ★ NEW BLOCK
      double bankAmt = salesPaymentType.length == 1
          ? saleGrandTotalAmount
          : (double.tryParse(salesPaymentControllers["Online"]?.text ?? "0") ??
              0.0);
      salesMap["BANK_AMOUNT"] = bankAmt;
      salesMap["BANK_TYPE"] = {"TYPE": bankTransferTypeNew ?? ""};
      if (!paymentTypeListNew.contains("ONLINE")) {
        paymentTypeListNew.add("ONLINE");
      }
    }
    if (salesPaymentType.contains("Card")) {
      salesMap["CARD_TYPE"] = {"TYPE": cardTypeNew ?? ""};
    }
    paymentTypeListNew = paymentTypeListNew.toSet().toList();
    salesMap["PAYMENT_TYPE"] = paymentTypeListNew;
    final int couponCount =
        int.tryParse(salesPaymentControllers["Coupon"]?.text ?? '') ?? 0;

    int totalCouponUnits = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );
    double totalCouponDiscount = selectedCoupons.fold(0.0, (sum, c) {
      return sum + (c.redeemedCount * c.leafPrice);
    });

    print(
        'Total Bottles ${(depositQuantity + facilityQuantity)} With Coupons $totalCouponUnits Coupon Price ${customerData.customerPrice} Amount : $totalCouponDiscount');
    if (couponMap.isNotEmpty) {
      salesMap["COUPON_BOOK"] = "YES";
    } else {
      salesMap["COUPON_BOOK"] = "NO";
    }
    Timestamp getUAETimestamp() {
      final now = DateTime.now().toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
        0,
        0,
      );
      return Timestamp.fromMillisecondsSinceEpoch(
        uaeTime.millisecondsSinceEpoch,
      );
    }

    Timestamp ts = getUAETimestamp();
    DateTime uaeDate = ts.toDate();

    String addedDate = "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2, '0')}-"
        "${uaeDate.day.toString().padLeft(2, '0')} "
        "${uaeDate.hour.toString().padLeft(2, '0')}:"
        "${uaeDate.minute.toString().padLeft(2, '0')}:"
        "${uaeDate.second.toString().padLeft(2, '0')}";
    // Final sales map entries
    int totalCoupons = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );
    salesMap.addAll({
      'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL':
          customerData.customerTaxCategory == "INCLUDING"
              ? (customerData.customerPrice) *
                  ((depositQuantity + facilityQuantity) - (totalCoupons))
              : (customerData.customerPrice) *
                  ((depositQuantity + facilityQuantity) - (totalCoupons)) *
                  1.05,
      "ADDED_TYPE": "NIL",
      "ADDED_BY_ID": loginUserId!,
      "ADDED_BY_NAME": loginUserName!,
      "ADDED_BY_PHONE": loginPhoneNumber,
      "ADDED_ADMIN_TYPE": loginJobRole!.toUpperCase(),
      "ADDED_BY_DESIGNATION": (loginJobRole ?? "n").toUpperCase(),
      "BILL_ID": "${customerData.route}_$documentId",
      "DSR_BOTTLES": depositQuantity + facilityQuantity,
      "LAST_SERVICE_QUANTITY": depositQuantity + facilityQuantity,
      "LAST_SERVICE_DATE": DateTime.now(),
      "RETURN_BOTTLES": 0,
      "NUMBER_OF_COUPONS": totalCouponUnitsNew,
      "TOTAL_FIVE_GALLON_BOTTLE_PRICE":
          customerData.customerPrice * (depositQuantity + facilityQuantity),
      "CUSTOMER_ID": customerData.customerId,
      "CUSTOMER_PHONE": customerData.customerPhone,
      "CUSTOMER_NAME": customerData.customerName,
      "EMAIL_ID": customerData.email,
      "CUSTOMER_CATEGORY": customerData.classification,
      "CUSTOMER_CODE": customerData.customerCode,
      "CUSTOMER_STATUS": customerData.customerStatus,
      "CREDIT_CUSTOMER": customerData.isCreditCustomer,
      "APPROVED_CREDIT_CUSTOMER": customerData.approvedCreditCustomer,
      "PET_BOTTLE_CUSTOMER": customerData.isPetBottleCustomer,
      "ROUTE_NUMBER": customerData.route,
      "SECTION": customerData.section ?? "",
      "BUILDING_NAME": customerData.buildingName,
      "BUILDING_NUMBER": customerData.buildingNumber,
      "BUILDING_ID": customerData.buildingId,
      "BUILDING_LOCATION": customerData.buildingLocation,
      "CUSTOMER_PRICE": customerData.customerPrice,
      "REGION": customerData.region,
      "REGION_ID": customerData.regionId,
      "ROOM_NUMBER": customerData.roomNumber,
      "FLOOR": customerData.floor,
      "ADDED_DATE": FieldValue.serverTimestamp(),
      "ADDED_BY_DATE": addedDate,

      "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
      "GRAND_TOTAL": saleGrandTotalAmount,
      "TOTAL_SALES_AMOUNT": saleGrandTotalAmount,
      "SALES_AMOUNT_TOTAL_ONLY": positiveOnlyGrandTotal,
      // (((depositQuantity + facilityQuantity) - totalCouponUnits) *
      //         customerData.customerPrice) +
      //     totalCouponDiscount,
      "TOTAL_BILL_AMOUNT": saleGrandTotalAmount,
      "TOTAL_PRICE": saleGrandTotalAmount,
      "AGREEMENT_TYPE": "NEW",
      "AGREEMENT_ID": "Nw$documentId",
      'SEARCHABLE_FIELD': generateSearchKeywords(
        customerData.customerName ?? '',
        customerData.customerPhone,
        customerData.customerId,
      ),
      "STATUS": "COMPLETED",
      "BILL_TYPE": "SALE",
      "TAX_CATEGORY": customerData.customerTaxCategory ?? "EXCLUDING",
      "VAT_AMOUNT": vatValue,
      "DEPOSIT_TOTAL": depositTotal,
      "TAXABLE_TOTAL": taxableTotal,
      "COUPON_AMOUNT": salesManProvider.couponsDataList
          .where((item) => item.isSelected)
          .fold<double>(0.0, (total, product) {
        return total + product.couponPrice.toDouble();
      }),
      "COUPON": couponDiscount,
      "NUMBER_OF_COUPONS": totalCouponUnitsNew, // NEW
      "COUPON_TOTAL_UNITS": totalCouponUnitsNew, // NEW
      "COUPON_COUNT": totalCouponUnitsNew, // NEW
      "COUPON_TOTAL_AMOUNT": couponDiscount,
      "PETBOTTLE_TOTAL_AMOUNT": petBottleTotalAmount,
    });
    Map<String, dynamic> serviceAgreementMap =
        Map<String, dynamic>.from(salesMap);
    serviceAgreementMap.remove("STATUS");

    // Add only if value exists and is valid
    if (approvedMarketingFocBottles != null &&
        approvedMarketingFocBottles > 0) {
      serviceAgreementMap["EXTRA_APPROVED_MFOC_COUNT"] =
          approvedMarketingFocBottles;
    }

    // Prepare coupon details list for enquiry
    List<Map<String, dynamic>> couponDetailsList = selectedCoupons.map((c) {
      return {
        "coupon_id": c.couponId,
        "coupon_name": c.couponName,
        "redeemed_count": c.redeemedCount,
        "leaf_price": c.leafPrice,
        "total_amount": (c.leafPrice * c.redeemedCount),
      };
    }).toList();

    ///

    List<String> productCategories = [];
    int petBottleFocCount = 0;

    if (salesMap["PRODUCTS"] != null && salesMap["PRODUCTS"] is Map) {
      final products = Map<String, dynamic>.from(salesMap["PRODUCTS"]);

      for (var entry in products.entries) {
        final productName = entry.key;
        final productData = Map<String, dynamic>.from(entry.value);

        if (productName.trim().isNotEmpty) {
          productCategories.add(productName.trim());
        }

        /// ✅ PET BOTTLE FOC COUNT LOGIC
        if ((productData["CATEGORY"] == "Pet Bottles") &&
            ((productData["FOC"] ?? 0) > 0)) {
          petBottleFocCount += (productData["FOC"] ?? 0) as int;
        }
      }
    }
    if (salesMap["COUPON_DATA"] != null && salesMap["COUPON_DATA"] is Map) {
      final coupons = Map<String, dynamic>.from(salesMap["COUPON_DATA"]);

      for (var entry in coupons.entries) {
        final couponName = entry.key;

        if (couponName.trim().isNotEmpty) {
          productCategories.add(couponName.trim());
        }
      }
    }
    if ((salesMap["FILLED_FIVE_GALLON_BOTTLE"] ?? 0) > 0) {
      productCategories.add("FILLED_FIVE_GALLON_BOTTLE");
    }
    productCategories = productCategories.toSet().toList();
    salesMap["PRODUCT_CATEGORIES"] = productCategories;
    salesMap["PRODUCT_COUNT"] = productCategories.length;
    salesMap["PET_BOTTLE_FOC_COUNT"] = petBottleFocCount;

    print("FINAL PRODUCT_CATEGORIES: $productCategories");

    String customerDocId = customerData.customerId;
    final customerDocCheck =
        await db.collection("CUSTOMERS").doc(customerDocId).get();

    final customerDocData = customerDocCheck.data();

    log("CUSTOMER DOC DATA: $customerDocData");

    String enquiryStatus = "FALSE";

    Map<String, dynamic> customerUpdates = {
      "IS_NEW_CUSTOMER_ENQUIRY": enquiryStatus,
      "LAST_SERVICE_DATE": DateTime.now(),
      "LAST_SERVICE_QUANTITY": depositQuantity + facilityQuantity,
    };

    if ((approvedMarketingFocBottles ?? 0) > 0) {
      customerUpdates.addAll({
        "APPROVED_MARKETING_FOC_BOTTLES": approvedMarketingFocBottles,
        "APPROVED_FOC_BOTTLES": approvedFocBottles,
        "EXTRA_MFOC_REQUESTED": 0,
        "EXTRA_MFOC_REQUEST_STATUS": "NO",
        "EXTRA_APPROVED_FOC_COUNT": 0,
      });
    }

    await db.collection("CUSTOMERS").doc(customerDocId).update(customerUpdates);
    await db
        .collection("BILLS")
        .doc("${customerData.route}_$documentId")
        .set(salesMap);
    await db
        .collection("STOCK_TRANSFER")
        .doc("${customerData.route}_$key")
        .set(salesMap);
    await db
        .collection("SERVICE_AGREEMENTS")
        .doc("Nw$documentId")
        .set(serviceAgreementMap);
    if (enquiryId.isNotEmpty) {
      await db.collection("ENQUIRIES").doc(enquiryId).update({
        "AGREEMENT_ID": "Nw$documentId",
        "COUPON_DETAILS": couponDetailsList,
      });
    }
    if (taskId.isNotEmpty) {
      print(
          "🔍 [DEBUG] enquiryToBillsFromContinue: completing taskId: '$taskId'");
      await addOtherCallCompletedStatus(taskId);
      salesManProvider.removeTaskFromList(taskId);
    } else {
      print("🔍 [DEBUG] enquiryToBillsFromContinue: taskId is empty!");
    }
    if (loginJobRole == "Salesman" || loginJobRole == "Driver") {
      await db
          .collection("STOCKS")
          .doc(staffRouteId!.first)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
    } else {
      print(customerData.route);
      print(loginUserId);
      print("customerData.route for adding executive ");
      await db
          .collection("STOCKS")
          .doc(loginUserId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
    }

    isContinueEnquiry = false;
    notifyListeners();
  }

  Future<void> addOtherCallCompletedStatus(String taskId) async {
    print(
        "🔍 [DEBUG] Entering addOtherCallCompletedStatus for taskId: $taskId");
    try {
      final prefs = await SharedPreferences.getInstance();
      String readSafePref(String key) {
        final raw = prefs.get(key);
        if (raw is String) return raw;
        if (raw is List && raw.isNotEmpty) return raw.first.toString();
        return raw?.toString() ?? '';
      }

      final String? userId = readSafePref('userId');
      final String? userName = readSafePref('userName');
      final String? phoneNumber = readSafePref('phoneNumber');

      print("🔍 [DEBUG] Fetching doc from CUSTOMER_LOGS for taskId: $taskId");
      final docSnapshot =
          await db.collection("CUSTOMER_LOGS").doc(taskId).get();
      final existingData = docSnapshot.exists ? docSnapshot.data() : null;
      print("🔍 [DEBUG] CUSTOMER_LOGS doc exists: ${docSnapshot.exists}");

      final Map<String, dynamic> taskMap = {
        "TASK_COMPLETED_BY": userName ?? "",
        "TASK_COMPLETED_BY_ID": userId ?? "",
        "TASK_COMPLETED_BY_PHONE": phoneNumber ?? "",
        "TASK_COMPLETED_BY_DATE": DateTime.now(),
        "COMPLETED_DATE": DateTime.now(),
        "COMPLETED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
        "COMPLETED_BY_ID": userId ?? "",
        "COMPLETED_BY_NAME": userName ?? "",
        "COMPLETED_BY_PHONE": phoneNumber ?? "",
        "IS__TASK_COMPLETED": true,
        "CALLED_STATUS": "Completed",
        "CALL_TYPE_STATUS": "COMPLETED",
      };

      if (existingData == null ||
          existingData["TASK_COMPLETED_BY"] == null ||
          existingData["TASK_COMPLETED_BY"].toString().isEmpty) {
        taskMap["TASK_COMPLETED_BY"] = userName ?? "";
      } else {
        taskMap["TASK_COMPLETED_BY"] = existingData["TASK_COMPLETED_BY"];
      }

      if (existingData == null ||
          existingData["TASK_COMPLETED_BY_ID"] == null ||
          existingData["TASK_COMPLETED_BY_ID"].toString().isEmpty) {
        taskMap["TASK_COMPLETED_BY_ID"] = userId ?? "";
      } else {
        taskMap["TASK_COMPLETED_BY_ID"] = existingData["TASK_COMPLETED_BY_ID"];
      }

      if (existingData == null ||
          existingData["TASK_COMPLETED_BY_PHONE"] == null ||
          existingData["TASK_COMPLETED_BY_PHONE"].toString().isEmpty) {
        taskMap["TASK_COMPLETED_BY_PHONE"] = phoneNumber ?? "";
      } else {
        taskMap["TASK_COMPLETED_BY_PHONE"] =
            existingData["TASK_COMPLETED_BY_PHONE"];
      }

      if (existingData == null ||
          existingData["TASK_COMPLETED_BY_DATE"] == null) {
        taskMap["TASK_COMPLETED_BY_DATE"] = DateTime.now();
      } else {
        taskMap["TASK_COMPLETED_BY_DATE"] =
            existingData["TASK_COMPLETED_BY_DATE"];
      }

      if (existingData == null || existingData["COMPLETED_DATE"] == null) {
        taskMap["COMPLETED_DATE"] = DateTime.now();
      } else {
        taskMap["COMPLETED_DATE"] = existingData["COMPLETED_DATE"];
      }

      if (existingData == null ||
          existingData["COMPLETED_DATE_MILLI"] == null) {
        taskMap["COMPLETED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
      } else {
        taskMap["COMPLETED_DATE_MILLI"] = existingData["COMPLETED_DATE_MILLI"];
      }

      if (existingData == null ||
          existingData["COMPLETED_BY_ID"] == null ||
          existingData["COMPLETED_BY_ID"].toString().isEmpty) {
        taskMap["COMPLETED_BY_ID"] = userId ?? "";
      } else {
        taskMap["COMPLETED_BY_ID"] = existingData["COMPLETED_BY_ID"];
      }

      if (existingData == null ||
          existingData["COMPLETED_BY_NAME"] == null ||
          existingData["COMPLETED_BY_NAME"].toString().isEmpty) {
        taskMap["COMPLETED_BY_NAME"] = userName ?? "";
      } else {
        taskMap["COMPLETED_BY_NAME"] = existingData["COMPLETED_BY_NAME"];
      }

      if (existingData == null ||
          existingData["COMPLETED_BY_PHONE"] == null ||
          existingData["COMPLETED_BY_PHONE"].toString().isEmpty) {
        taskMap["COMPLETED_BY_PHONE"] = phoneNumber ?? "";
      } else {
        taskMap["COMPLETED_BY_PHONE"] = existingData["COMPLETED_BY_PHONE"];
      }

      print("🔍 [DEBUG] Writing to CUSTOMER_LOGS for taskId: $taskId");
      await db
          .collection("CUSTOMER_LOGS")
          .doc(taskId)
          .set(taskMap, SetOptions(merge: true));
      print("🔍 [DEBUG] Wrote to CUSTOMER_LOGS successfully.");

      final queryCc =
          await db.collection("CUSTOMER_CARE_LOGS").doc(taskId).get();
      print("🔍 [DEBUG] CUSTOMER_CARE_LOGS doc exists: ${queryCc.exists}");
      if (queryCc.exists) {
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(taskId)
            .set(taskMap, SetOptions(merge: true));
        print("🔍 [DEBUG] Wrote to CUSTOMER_CARE_LOGS successfully.");
      }

      final queryCcpt =
          await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(taskId).get();
      print(
          "🔍 [DEBUG] CUSTOMER_CARE_PENDING_TASKS doc exists: ${queryCcpt.exists}");
      if (queryCcpt.exists) {
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(taskId)
            .set(taskMap, SetOptions(merge: true));
        print("🔍 [DEBUG] Wrote to CUSTOMER_CARE_PENDING_TASKS successfully.");
      }

      final queryEnq = await db.collection("ENQUIRIES").doc(taskId).get();
      print("🔍 [DEBUG] ENQUIRIES doc exists: ${queryEnq.exists}");
      if (queryEnq.exists) {
        await db
            .collection("ENQUIRIES")
            .doc(taskId)
            .set(taskMap, SetOptions(merge: true));
        print("🔍 [DEBUG] Wrote to ENQUIRIES successfully.");
      }

      String newCode = taskId.replaceFirst("CCE", "").replaceFirst("EN", "");
      String customerId = "CT$newCode";

      final queryCust = await db.collection("CUSTOMERS").doc(customerId).get();
      print("🔍 [DEBUG] CUSTOMERS (CT) doc exists: ${queryCust.exists}");
      if (queryCust.exists) {
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set(taskMap, SetOptions(merge: true));
        print("🔍 [DEBUG] Wrote to CUSTOMERS (CT) successfully.");
      }

      final queryCcCust = await db.collection("CUSTOMERS").doc(newCode).get();
      print("🔍 [DEBUG] CUSTOMERS (newCode) doc exists: ${queryCcCust.exists}");
      if (queryCcCust.exists) {
        await db
            .collection("CUSTOMERS")
            .doc(newCode)
            .set(taskMap, SetOptions(merge: true));
        print("🔍 [DEBUG] Wrote to CUSTOMERS (newCode) successfully.");
      }

      notifyListeners();
      print("🔍 [DEBUG] addOtherCallCompletedStatus finished successfully!");
    } catch (e, stack) {
      print("❌ [DEBUG ERROR] Exception in addOtherCallCompletedStatus: $e");
      print(stack);
    }
  }

  Future<void> updateFiveGallonStvockOld({
    required String loginUserId,
    required String billId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateFiveGallonStvockOld',
      customTag: 'bill-$billId-user-$loginUserId',
    );
    try {
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final startOfTomorrow = startOfToday.add(const Duration(days: 1));
      final prefs = await SharedPreferences.getInstance();
      List<String>? staffRouteId = prefs.getStringList('routeId');
      String? route = prefs.getString('route');
      String? loginJobRole = prefs.getString('job_role');
      String? regionId = prefs.getString('regionId');

      print("jobrole ................${loginJobRole ?? ""}");

      String docId;
      String billField = 'ADDED_BY_ID';
      String billValue = loginUserId;
      String transferField = 'TRANSFER_TO_EXECUTIVE_ID';
      String? transferValue = loginUserId;
      bool isSalesman = false;

      if (loginJobRole != "Salesman") {
        docId = loginUserId;
      } else {
        if (staffRouteId == null || staffRouteId.isEmpty) {
          print("No route ID available for this staff.");
          return;
        }
        docId = staffRouteId.first;
        billField = 'ROUTE_NUMBER';
        billValue = route!;
        transferField = 'TRANSFER_TO_ROUTE_NUMBER';
        transferValue = route;
        isSalesman = true;
      }

      final stockDoc = await db.collection("STOCKS").doc(docId).get();
      session.trackRead("STOCKS", docId);

      if (!stockDoc.exists) {
        print("Stock document not found for docId: $docId");
        return;
      }

      final stockData = stockDoc.data()!;
      String filledFiveGallonId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";

      if (filledFiveGallonId.isEmpty) {
        print("Error: Filled gallon ID not found in stock document");
        return;
      }

      late QuerySnapshot transferQuery;
      print("jobrole second fetch ................${loginJobRole ?? ""}");
      if (loginJobRole == "Salesman") {
        print("route loded stock fetch ................");
        transferQuery = await db
            .collection('STOCK_TRANSFER')
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .get();
        session.trackRead("STOCK_TRANSFER", "query-loaded-route-$transferValue",
            transferQuery.docs.length);
      } else {
        print("executive loded stock fetch ................");

        transferQuery = await db
            .collection('STOCK_TRANSFER')
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .get();
        session.trackRead("STOCK_TRANSFER", "query-loaded-exec-$transferValue",
            transferQuery.docs.length);
      }

      /// Store all LOADED product stocks Map...............
      Map<String, int> productStockMap = {};
      int totalFilledGallonStock = 0;

      for (var doc in transferQuery.docs) {
        final data = doc.data() as Map<String, dynamic>?;

        if (data != null) {
          totalFilledGallonStock +=
              (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;

          final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
          if (otherProducts != null) {
            for (var productData in otherProducts) {
              final productMap = productData as Map<String, dynamic>;
              String productId = productMap['productId'];
              int quantity = productMap['quantity'] ?? 0;

              productStockMap[productId] =
                  (productStockMap[productId] ?? 0) + quantity;
            }
          }
        }
      }

      late QuerySnapshot unloadedTransferQuery;

      if (loginJobRole == "Salesman") {
        print("route unloded stock fetch ................");
        unloadedTransferQuery = await db
            .collection('STOCK_TRANSFER')
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .get();
        session.trackRead(
            "STOCK_TRANSFER",
            "query-unloaded-route-$transferValue",
            unloadedTransferQuery.docs.length);
      } else {
        print("executive unloded stock fetch ................");
        unloadedTransferQuery = await db
            .collection('STOCK_TRANSFER')
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .get();
        session.trackRead(
            "STOCK_TRANSFER",
            "query-unloaded-exec-$transferValue",
            unloadedTransferQuery.docs.length);
      }

      /// Store all UNLOADED product stocks Map...............
      Map<String, int> unloadedProductStockMap = {};
      int totalUnloadedFilledGallonStock = 0;

      for (var doc in unloadedTransferQuery.docs) {
        final data = doc.data() as Map<String, dynamic>?;

        if (data != null) {
          totalUnloadedFilledGallonStock +=
              (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;

          final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
          if (otherProducts != null) {
            for (var productData in otherProducts) {
              final productMap = productData as Map<String, dynamic>;
              String productId = productMap['productId'];
              int quantity = productMap['quantity'] ?? 0;

              unloadedProductStockMap[productId] =
                  (unloadedProductStockMap[productId] ?? 0) + quantity;
            }
          }
        }
      }

      int actualFilledGallonStock =
          totalFilledGallonStock - totalUnloadedFilledGallonStock;

      var fiveGallonQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionId)
          .where(billField, isEqualTo: billValue)
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_BY_DATE',
              isLessThan: Timestamp.fromDate(startOfTomorrow));
      if (isSalesman) {
        fiveGallonQuery = fiveGallonQuery
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
      }

      final fiveGallonResult = await fiveGallonQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      session.trackRead("BILLS", "aggregate-five-gallon-$billValue");
      int fiveGallonBottleCount =
          fiveGallonResult.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int updatedStock = actualFilledGallonStock - fiveGallonBottleCount;
      print("updatedStock Filled Gallon Stock: $updatedStock");
      print("fiveGallonBottleCountGallon Stock: $fiveGallonBottleCount");
      print("actualFilledGallonStock Stock: $actualFilledGallonStock");

      await db
          .collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(filledFiveGallonId)
          .set({
        "STOCK": updatedStock,
      }, SetOptions(merge: true));
      session.trackWrite("STOCKS/$docId/PRODUCTS", filledFiveGallonId);

      await db.collection("STOCKS").doc(docId).set({
        "FILLED_FIVE_GALLON_BOTTLE_STOCK": updatedStock,
      }, SetOptions(merge: true));
      session.trackWrite("STOCKS", docId);

      Map<String, String> allBillProducts = {};
      int totalSoldQuantity = 0;
      int couponPlusCoolerQuantity = 0;
      var querySnapshot = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionId)
          .where(billField, isEqualTo: billValue)
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_BY_DATE',
              isLessThan: Timestamp.fromDate(startOfTomorrow));

      if (isSalesman) {
        querySnapshot = querySnapshot
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
      }

      final billDocs = await querySnapshot.get();
      session.trackRead(
          "BILLS", "query-products-$billValue", billDocs.docs.length);

      for (var doc in billDocs.docs) {
        final productsMap = doc.data()['PRODUCTS'] as Map<String, dynamic>?;
        final couponsMap = doc.data()['COUPON_DATA'] as Map<String, dynamic>?;
        if (productsMap != null) {
          for (var entry in productsMap.entries) {
            final productData = entry.value as Map<String, dynamic>;
            String productId = productData['PRODUCT_ID'] ?? '';
            if (productId.isNotEmpty) {
              allBillProducts[productId] = "NEW";
            }
          }
        }
        if (couponsMap != null) {
          for (var entry in couponsMap.entries) {
            final couponData = entry.value as Map<String, dynamic>;
            String couponId = couponData['COUPON_ID'] ?? '';
            if (couponId == couponPlusCooler) {
              allBillProducts[freshCoolerProductId] = "NIL";
            }
          }
        }
      }
      for (String productId in allBillProducts.keys) {
        int totalLoadedQuantity = productStockMap[productId] ?? 0;
        int totalUnloadedQuantity = unloadedProductStockMap[productId] ?? 0;
        int actualTransferQuantity =
            totalLoadedQuantity - totalUnloadedQuantity;

        int totalSoldQuantity = 0;
        int couponPlusCoolerQuantity = 0;

        for (var doc in billDocs.docs) {
          final productsMap = doc.data()['PRODUCTS'] as Map<String, dynamic>?;
          final couponsMap = doc.data()['COUPON_DATA'] as Map<String, dynamic>?;

          if (productsMap != null) {
            for (var entry in productsMap.entries) {
              final productData = entry.value as Map<String, dynamic>;
              final currentProductId = productData['PRODUCT_ID'];
              final quantity = productData['QUANTITY'];
              final agreementType = productData['AGREEMENT_TYPE'];
              final safeQuantity = (quantity is int)
                  ? quantity
                  : (quantity as num?)?.toInt() ?? 0;

              if (currentProductId == productId) {
                if (agreementType == "RETURN" || agreementType == "CANCEL") {
                  totalSoldQuantity -= safeQuantity;
                } else if (agreementType == "EXTRA" ||
                    agreementType == "NIL" ||
                    agreementType == "NEW") {
                  totalSoldQuantity += safeQuantity;
                }
              }
            }
          }

          if (couponsMap != null) {
            for (var entry in couponsMap.entries) {
              final couponData = entry.value as Map<String, dynamic>;
              final currentCouponId = couponData['COUPON_ID'];
              final quantity = couponData['QUANTITY'];
              final safeQuantity = (quantity is int)
                  ? quantity
                  : (quantity as num?)?.toInt() ?? 0;

              if (currentCouponId == couponPlusCooler) {
                couponPlusCoolerQuantity += safeQuantity;
              }
            }
          }
        }

        if (productId == freshCoolerProductId) {
          totalSoldQuantity += couponPlusCoolerQuantity;
        }
        int remainingStock = actualTransferQuantity - totalSoldQuantity;

        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({"STOCK": remainingStock}, SetOptions(merge: true));
        session.trackWrite("STOCKS/$docId/PRODUCTS", productId);
      }

      /// new function for update stock to another collection :- yasar
      await lastBillStockUpdate(loginUserId, billId);
    } catch (e) {
      session.trackError(e.toString());
      print("Error while updating five gallon stock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> updateFiveGallonStock({
    required String loginUserId,
    required String billId,
    BuildContext? context,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final List<String>? staffRouteId = prefs.getStringList('routeId');
      final String? route = prefs.getString('route');
      final String? loginJobRole = prefs.getString('job_role');
      final String? regionId = prefs.getString('regionId');

      log("--- DEBUG(API): Role: $loginJobRole | Route: $route | User: $loginUserId ---");
      log("--- DEBUG(dasdasdasdasdaaaaaaaaasasa): Role: $freshCoolerProductId ");

      if (loginJobRole == null || regionId == null) {
        throw Exception("Missing required user data");
      }

      final url = Uri.parse("$backendUrl/api/update-five-gallon-stock-test");

      final requestBody = {
        "loginUserId": loginUserId,
        "billId": billId,
        "routeIdList": staffRouteId ?? [],
        "route": route ?? "",
        "loginJobRole": loginJobRole,
        "regionId": regionId,
        "freshCoolerProductId": freshCoolerProductId,
      };

      log(jsonEncode(requestBody));

      final response = await http
          .post(
            url,
            headers: {
              "Content-Type": "application/json",
              "Accept-Encoding": "gzip"
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 30));

      final responseData = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(responseData["error"] ?? "Stock update failed");
      }

      log("--- STOCK CALCULATION RESPONSE ---");
      log(jsonEncode(responseData["data"]));
      log("----------------------------------");

      // ===============================
      // ✅ DRIVER UI REFRESH (UNCHANGED)
      // ===============================
      if (loginJobRole == "Driver" &&
          context != null &&
          context.mounted &&
          staffRouteId != null &&
          staffRouteId.isNotEmpty) {
        final driverPro = Provider.of<DriverProvider>(context, listen: false);
        await driverPro.fetchDriverStatus(staffRouteId.first);
      }

      // ===============================
      // ✅ SUCCESS SNACKBAR
      // ===============================
      // if (context != null && context.mounted) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(
      //       content: Text("Stock updated successfully"),
      //       backgroundColor: Colors.blue,
      //     ),
      //   );
      // }

      log("--- Stock Update Successfully Completed (Backend) ---");
    } catch (e) {
      log("Error while updating five gallon stock (API): $e");

      // if (context != null && context.mounted) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(
      //       content: Text("Stock update failed: $e"),
      //       backgroundColor: Colors.red,
      //     ),
      //   );
      // }
      rethrow;
    }
  }

  Future<void> updateFiveGallonStockAdmin({
    required String loginUserId,
    required String billId,
    required List<String> routeIdList,
    required String route,
    required String loginJobRole,
    required String regionId,
    BuildContext? context,
  }) async {
    try {
      log("--- DEBUG(API): Role: $loginJobRole | Route: $route | User: $loginUserId ---");

      if (loginJobRole == null || regionId == null) {
        throw Exception("Missing required user data");
      }

      final url = Uri.parse("$backendUrl/api/update-five-gallon-stock-test");

      final requestBody = {
        "loginUserId": loginUserId,
        "billId": billId,
        "routeIdList": routeIdList ?? [],
        "route": route ?? "",
        "loginJobRole": loginJobRole,
        "regionId": regionId,
        "freshCoolerProductId": freshCoolerProductId,
      };

      log(jsonEncode(requestBody));

      final response = await http
          .post(
            url,
            headers: {
              "Content-Type": "application/json",
              "Accept-Encoding": "gzip"
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 30));

      final responseData = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(responseData["error"] ?? "Stock update failed");
      }

      log("--- STOCK CALCULATION RESPONSE ---");
      log(jsonEncode(responseData["data"]));
      log("----------------------------------");

      // ===============================
      // ✅ SUCCESS SNACKBAR
      // ===============================
      // if (context != null && context.mounted) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(
      //       content: Text("Stock updated successfully"),
      //       backgroundColor: Colors.blue,
      //     ),
      //   );
      // }

      log("--- Stock Update Successfully Completed (Backend) ---");
    } catch (e) {
      log("Error while updating five gallon stock (API): $e");

      // if (context != null && context.mounted) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(
      //       content: Text("Stock update failed: $e"),
      //       backgroundColor: Colors.red,
      //     ),
      //   );
      // }
      rethrow;
    }
  }

  Future<void> updateFiveGallonStockm({
    required String loginUserId,
    required String billId,
    BuildContext? context,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateFiveGallonStockm',
      customTag: 'bill-$billId-user-$loginUserId',
    );
    try {
      final now = DateTime.now();
      final String startOfToday =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String startOfTomorrow =
          "${now.add(const Duration(days: 1)).year}-${now.add(const Duration(days: 1)).month.toString().padLeft(2, '0')}-${now.add(const Duration(days: 1)).day.toString().padLeft(2, '0')} 00:00:00";

      // Get preferences once
      final prefs = await SharedPreferences.getInstance();
      final List<String>? staffRouteId = prefs.getStringList('routeId');
      final String? route = prefs.getString('route');
      final String? loginJobRole = prefs.getString('job_role');
      final String? regionId = prefs.getString('regionId');

      print(
          "--- DEBUG: Role: $loginJobRole | Route: $route | User: $loginUserId ---");

      // Determine user type and query parameters
      final String docId;
      final String billField;
      final String addedByType;
      final String billValue;
      final String transferField;
      final String transferValue;

      // UPDATED: Include "Driver" as a salesman-type role to match your doc
      final bool isSalesman =
          loginJobRole == "Salesman" || loginJobRole == "Driver";

      if (!isSalesman) {
        docId = loginUserId;
        billField = 'ADDED_BY_ID';
        billValue = loginUserId;
        addedByType = "Sales Executive";
        transferField = 'TRANSFER_TO_EXECUTIVE_ID';
        transferValue = loginUserId;
      } else {
        if (staffRouteId == null || staffRouteId.isEmpty) {
          print("No route ID available for this staff.");
          return;
        }
        docId = staffRouteId.first;
        billField = 'ROUTE_NUMBER';
        billValue = route!;
        transferField = 'TRANSFER_TO_ROUTE_NUMBER';
        transferValue = route;
        addedByType = "Driver";
      }

      // Build base bill query
      var baseBillQuery = db
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where(billField, isEqualTo: billValue)
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: startOfToday) // Passing String directly
          .where('ADDED_BY_DATE', isLessThan: startOfTomorrow);

      // Ensure we filter by the correct designations found in your docs
      if (isSalesman) {
        baseBillQuery = baseBillQuery
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
      }

      /// damage queries
      var damageFilledQuery = db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: startOfToday) // Passing String directly
          .where('ADDED_BY_DATE', isLessThan: startOfTomorrow);

      if (!isSalesman) {
        damageFilledQuery =
            damageFilledQuery.where('ADDED_BY', isEqualTo: loginUserId);
      } else {
        damageFilledQuery =
            damageFilledQuery.where('ROUTE_NUMBER', arrayContains: route);
      }

      var damageEmptyQuery = db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfToday)
          .where('ADDED_BY_DATE', isLessThan: startOfTomorrow);

      if (!isSalesman) {
        damageEmptyQuery =
            damageEmptyQuery.where('ADDED_BY', isEqualTo: loginUserId);
      } else {
        damageEmptyQuery =
            damageEmptyQuery.where('ROUTE_NUMBER', arrayContains: route);
      }

      // Execute all queries in parallel
      final futures = await Future.wait([
        db.collection("STOCKS").doc(docId).get(), // 0
        db
            .collection('STOCK_TRANSFER') // 1: Loaded
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: startOfToday) // Passing String directly
            .where('ADDED_BY_DATE', isLessThan: startOfTomorrow)
            .get(),
        db
            .collection('STOCK_TRANSFER') // 2: Unloaded
            .where(transferField, isEqualTo: transferValue)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: startOfToday) // Passing String directly
            .where('ADDED_BY_DATE', isLessThan: startOfTomorrow)
            .get(),
        db
            .collection('STOCK_TRANSFER') // 3: Sent
            .where('ADDED_BY', isEqualTo: loginUserId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: startOfToday) // Passing String directly
            .where('ADDED_BY_DATE', isLessThan: startOfTomorrow)
            .get(),
        baseBillQuery.get(), // 4
        baseBillQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(), // 5
        baseBillQuery.aggregate(sum('RETURN_BOTTLES')).get(), // 6
        baseBillQuery.aggregate(sum('FOC_BOTTLES')).get(), // 7
        baseBillQuery.aggregate(sum('M_FOC_BOTTLES')).get(), // 8

        db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO_STAFF_ID', isEqualTo: loginUserId)
            .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .get(),

        db
            .collection('BILLS')
            .where('ADDED_BY_ID', isEqualTo: loginUserId)
            .where('COUPON_BOOK', isEqualTo: 'YES')
            .get(),
      ]);
      session.trackRead("STOCKS", docId);
      session.trackRead("STOCK_TRANSFER", "batch-queries");
      session.trackRead("BILLS", "batch-queries");

      final damageFilledAgg = await damageFilledQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      session.trackRead("MARK_DAMAGE", "damageFilledAgg");
      final damageEmptyAgg = await damageEmptyQuery
          .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
          .get();
      session.trackRead("MARK_DAMAGE", "damageEmptyAgg");

      final stockDoc = futures[0] as DocumentSnapshot;
      final transferQuery = futures[1] as QuerySnapshot;
      final unloadedTransferQuery = futures[2] as QuerySnapshot;
      final sentTransferQuery = futures[3] as QuerySnapshot;
      final billDocs = futures[4] as QuerySnapshot;
      final fiveGallonResult = futures[5] as AggregateQuerySnapshot;
      final emptyGallonResult = futures[6] as AggregateQuerySnapshot;
      final focBottleResult = futures[7] as AggregateQuerySnapshot;
      final mfocBottleResult = futures[8] as AggregateQuerySnapshot;
      final couponTransferDocs = futures[9] as QuerySnapshot;
      final couponBillDocs = futures[10] as QuerySnapshot;
      if (!stockDoc.exists) {
        print("Stock document not found for docId: $docId");
        return;
      }

      final stockData = stockDoc.data()! as Map<String, dynamic>;
      final String filledFiveGallonId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";
      final String emptyFiveGallonId =
          stockData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? "";

      // PROCESS TRANSFERS
      Map<String, int> productStockMap = {};
      int totalFilledGallonStock = 0;
      int totalEmptyGallonStock = 0;

      for (var doc in transferQuery.docs) {
        final data = doc.data() as Map<String, dynamic>;
        totalFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        // ... (existing otherProducts loop)
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            final String productId = productMap['productId'] ?? '';
            final int quantity = productMap['quantity'] ?? 0;
            if (productId.isNotEmpty)
              productStockMap[productId] =
                  (productStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      int totalUnloadedFilledGallonStock = 0;
      int totalUnloadedEmptyGallonStock = 0;
      Map<String, int> unloadedProductStockMap = {};
      for (var doc in unloadedTransferQuery.docs) {
        final data = doc.data() as Map<String, dynamic>;
        totalUnloadedFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalUnloadedEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            final String productId = productMap['productId'] ?? '';
            final int quantity = productMap['quantity'] ?? 0;
            if (productId.isNotEmpty)
              unloadedProductStockMap[productId] =
                  (unloadedProductStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      int totalSentFilledGallonStock = 0;
      int totalSentEmptyGallonStock = 0;
      Map<String, int> sentProductStockMap = {};
      for (var doc in sentTransferQuery.docs) {
        final data = doc.data() as Map<String, dynamic>;
        totalSentFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalSentEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            final String productId = productMap['productId'] ?? '';
            final int quantity = productMap['quantity'] ?? 0;
            if (productId.isNotEmpty)
              sentProductStockMap[productId] =
                  (sentProductStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      // ← NEW: Process Coupon Transfers (Approved Quantity)
      Map<String, int> couponApprovedMap = {};
      for (var doc in couponTransferDocs.docs) {
        final data = doc.data() as Map<String, dynamic>;
        List? coupons = data['COUPONS'] as List?;
        if (coupons != null) {
          for (var coupon in coupons) {
            String couponId = coupon['couponId'] ?? '';
            int quantity = coupon['quantity'] ?? 0;
            if (couponId.isNotEmpty) {
              couponApprovedMap[couponId] =
                  (couponApprovedMap[couponId] ?? 0) + quantity;
            }
          }
        }
      }

      // ← NEW: Process Coupon Bills (Sold Quantity)
      Map<String, int> couponSoldMap = {};
      for (var doc in couponBillDocs.docs) {
        final data = doc.data() as Map<String, dynamic>;

        // Check COUPON_DATA
        final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
        if (couponsMap != null) {
          for (var entry in couponsMap.entries) {
            final couponData = entry.value as Map<String, dynamic>;
            String couponId = couponData['COUPON_ID'] ?? '';
            int quantity = (couponData['QUANTITY'] is int)
                ? couponData['QUANTITY']
                : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;

            if (couponId.isNotEmpty && quantity > 0) {
              couponSoldMap[couponId] =
                  (couponSoldMap[couponId] ?? 0) + quantity;
            }
          }
        }
      }

      // AGGREGATES
      final int damageFilledSum =
          (damageFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0).toInt();
      final int damageEmptySum =
          (damageEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0).toInt();
      final int fiveGallonBottleCount =
          fiveGallonResult.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      final int emptyGallonBottleCount =
          emptyGallonResult.getSum('RETURN_BOTTLES')?.toInt() ?? 0;
      final int focBottleCount =
          focBottleResult.getSum('FOC_BOTTLES')?.toInt() ?? 0;
      final int mfocBottleCount =
          mfocBottleResult.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;

      // FINAL CALCULATIONS
      final int actualFilledGallonStock = totalFilledGallonStock -
          (totalUnloadedFilledGallonStock + totalSentFilledGallonStock);
      final int actualEmptyGallonStock = totalEmptyGallonStock -
          (totalUnloadedEmptyGallonStock + totalSentEmptyGallonStock);

      final int updatedStock = actualFilledGallonStock -
          (fiveGallonBottleCount +
              damageFilledSum +
              focBottleCount +
              mfocBottleCount);
      final int updatedEmptyStock =
          actualEmptyGallonStock + (emptyGallonBottleCount - damageEmptySum);

      // FULL DEBUG LOGS
      print("--- CALCULATION RESULTS ---");
      print(
          "Actual Load Base (Loaded - Unloaded - Sent): $actualFilledGallonStock");
      print("Sales Count Found: $fiveGallonBottleCount");
      print("M_FOC Count Found: $mfocBottleCount");
      print("FOC Count Found: $focBottleCount");
      print("Damage Found: $damageFilledSum");
      print("FINAL STOCK VALUE: $updatedStock");
      print("---------------------------");

      // PROCESS BILLS FOR OTHER PRODUCTS (unchanged)
      Map<String, String> allBillProducts = {};
      Map<String, int> productSalesMap = {};
      int couponPlusCoolerQuantity = 0;

      for (var doc in billDocs.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final productsMap = data['PRODUCTS'] as Map<String, dynamic>?;
        if (productsMap != null) {
          for (var entry in productsMap.entries) {
            final productData = entry.value as Map<String, dynamic>;
            final String productId = productData['PRODUCT_ID'] ?? '';
            final String returnProductId =
                productData['RETURN_PRODUCT_ID'] ?? '';
            final String agreementType = productData['AGREEMENT_TYPE'] ?? '';
            final int quantity = (productData['QUANTITY'] is int)
                ? productData['QUANTITY']
                : (productData['QUANTITY'] as num?)?.toInt() ?? 0;

            if (productId.isNotEmpty && agreementType.isNotEmpty) {
              String targetProductId =
                  (agreementType == "RETURN" || agreementType == "CANCEL") &&
                          returnProductId.isNotEmpty
                      ? returnProductId
                      : productId;
              allBillProducts[targetProductId] = agreementType;
              final int currentSales = productSalesMap[targetProductId] ?? 0;
              if (agreementType == "RETURN" || agreementType == "CANCEL") {
                productSalesMap[targetProductId] = currentSales - quantity;
              } else {
                productSalesMap[targetProductId] = currentSales + quantity;
              }
            }
          }
        }

        final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
        if (couponsMap != null) {
          for (var entry in couponsMap.entries) {
            final couponData = entry.value as Map<String, dynamic>;
            final String name = couponData['NAME'] ?? '';
            final int quantity = (couponData['QUANTITY'] is int)
                ? couponData['QUANTITY']
                : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;
            final String couponId = couponData['COUPON_ID'] ?? '';
            if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                name.toLowerCase().contains('cooler')) {
              allBillProducts[freshCoolerProductId] = "NIL";
              couponPlusCoolerQuantity += quantity;
            }
          }
        }
      }

      if (allBillProducts.containsKey(freshCoolerProductId)) {
        productSalesMap[freshCoolerProductId] =
            (productSalesMap[freshCoolerProductId] ?? 0) +
                couponPlusCoolerQuantity;
      }

      // BATCH UPDATE
      final WriteBatch batch = db.batch();
      final stockRef = db.collection("STOCKS").doc(docId);

      batch.set(stockRef.collection("PRODUCTS").doc(filledFiveGallonId),
          {"STOCK": updatedStock}, SetOptions(merge: true));
      session.trackWrite("STOCKS/$docId/PRODUCTS", filledFiveGallonId);
      batch.set(stockRef, {"FILLED_FIVE_GALLON_BOTTLE_STOCK": updatedStock},
          SetOptions(merge: true));
      session.trackWrite("STOCKS", docId);
      batch.set(stockRef.collection("PRODUCTS").doc(emptyFiveGallonId),
          {"STOCK": updatedEmptyStock}, SetOptions(merge: true));
      session.trackWrite("STOCKS/$docId/PRODUCTS", emptyFiveGallonId);
      batch.set(stockRef, {"EMPTY_FIVE_GALLON_BOTTLE_STOCK": updatedEmptyStock},
          SetOptions(merge: true));
      session.trackWrite("STOCKS", docId);

      for (String productId in allBillProducts.keys) {
        final int actualTransferQuantity = (productStockMap[productId] ?? 0) -
            (unloadedProductStockMap[productId] ?? 0) -
            (sentProductStockMap[productId] ?? 0);
        final int remainingStock =
            actualTransferQuantity - (productSalesMap[productId] ?? 0);
        batch.set(stockRef.collection("PRODUCTS").doc(productId),
            {"STOCK": remainingStock}, SetOptions(merge: true));
        session.trackWrite("STOCKS/$docId/PRODUCTS", productId);
      }
      // ← NEW: Update Coupon Stock
      for (String couponId in couponApprovedMap.keys) {
        final int approvedQty = couponApprovedMap[couponId] ?? 0;
        final int soldQty = couponSoldMap[couponId] ?? 0;
        final int finalCouponStock = approvedQty - soldQty;

        batch.set(
            db
                .collection("STOCKS")
                .doc(loginUserId)
                .collection("PRODUCTS")
                .doc(couponId),
            {"STOCK": finalCouponStock},
            SetOptions(merge: true));
        session.trackWrite("STOCKS/$loginUserId/PRODUCTS", couponId);
        print(
            "Couponfinalstock $couponId: Approved=$approvedQty, Sold=$soldQty, Final=$finalCouponStock");
      }
      await Future.wait(
          [batch.commit(), lastBillStockUpdate(loginUserId, billId)]);
      // --- PROTECTED CONTEXT USAGE ---
      if (loginJobRole == "Driver" && context != null) {
        // 1. Check if the widget is still mounted to prevent "context across async gap" errors
        if (context.mounted) {
          // 2. Use listen: false because we are in a function, not the build method
          final driverPro = Provider.of<DriverProvider>(context, listen: false);
          await driverPro.fetchDriverStatus(staffRouteId!.first);
        } else {
          print("Skipping Driver Status fetch: Context is no longer active.");
        }
      }

      print("--- Stock Update Successfully Completed ---");
    } catch (e) {
      session.trackError(e.toString());
      print("Error while updating five gallon stock: $e");
      rethrow;
    } finally {
      session.end();
    }
  }

  /// Last bill stock update into another collection
  String couponPlusCooler = "";
  couponPlusCoolerInDb() {
    mRoot.child('0').child('COUPON_PLUS_COOLER').onValue.listen((event) {
      if (event.snapshot.exists) {
        print('${event.snapshot.value} DWHJBEDHBDa');
        couponPlusCooler = event.snapshot.value.toString();
        notifyListeners();
      }
    });
  }

  String freshCoolerProductId = "";
  freshCoolerIdInDb() {
    mRoot.child('0').child('FRESH_COOLER_PRODUCT_ID').onValue.listen((event) {
      if (event.snapshot.exists) {
        print('${event.snapshot.value} DWHJBEDHBDa');
        freshCoolerProductId = event.snapshot.value.toString();
        notifyListeners();
      }
    });
  }

  Future<void> lastBillStockUpdate(String loginUserId, String billId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'lastBillStockUpdate',
      customTag: 'bill-$billId-user-$loginUserId',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final staffRouteId = prefs.getStringList('routeId');
      final loginJobRole = prefs.getString('job_role');
      final addedDate = DateTime.now();

      // Decide docId
      String docId;
      if (loginJobRole != "Salesman") {
        docId = loginUserId;
      } else {
        if (staffRouteId == null || staffRouteId.isEmpty) {
          print("No route ID available for this staff.");
          return;
        }
        docId = staffRouteId.first;
      }

      // Fetch stock
      final stockSnapshot =
          await db.collection("STOCKS").doc(docId).collection("PRODUCTS").get();
      session.trackRead("STOCKS/$docId/PRODUCTS", "all");

      if (stockSnapshot.docs.isEmpty) {
        print("Stock document not found for docId: $docId");
        return;
      }

      // Save product stock to LAST_BILL_STOCK
      for (var element in stockSnapshot.docs) {
        final map = element.data();
        await db
            .collection("LAST_BILL_STOCK")
            .doc(billId)
            .collection("PRODUCTS_STOCK")
            .doc(element.id)
            .set(map);
        session.trackWrite(
            "LAST_BILL_STOCK/$billId/PRODUCTS_STOCK", element.id);
      }

      // Save bill metadata
      await db.collection("LAST_BILL_STOCK").doc(billId).set({
        "ADDED_DATE": addedDate,
        "ADDED_DATE_MILLI": addedDate.millisecondsSinceEpoch, // ✅ fixed
        "BILL_ID": billId,
        "ADDED_BY": loginUserId,
        "FROM_WHERE": "NEW",
      });
      session.trackWrite("LAST_BILL_STOCK", billId);
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  ///update follow up history
  DateTime? followUpDate = DateTime.now();
  void followupPickDate(BuildContext context, var initialDate) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
      initialDate: initialDate,
      firstDate: initialDate,
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      followUpDate = pickedDate;
      enquiryFollowUpDate = pickedDate;
      enquiryCustomerFollowUpDateCt.text = outputDateFormat.format(pickedDate);
      notifyListeners();
    }
  }

  clearPickUpControllers() {
    debugPrint("lkkkkkkkkkkkkkkkkkklc");
    enquiryCustomerRemarkCt.clear();
    enquiryCustomerFollowUpDateCt.clear();
    followUpDate = null;
    notifyListeners();
  }

  editFollowUpDate(DateTime followUpDateNew, String remark) {
    followUpDate = followUpDateNew;
    enquiryCustomerRemarkCt.text = remark;
    enquiryCustomerFollowUpDateCt.text =
        outputDateFormat.format(followUpDateNew);
    notifyListeners();
  }

  updateNextFollowUpDate(String enquiryId, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateNextFollowUpDate',
      customTag: 'enquiry-$enquiryId',
    );
    try {
      int dateMillis = DateTime.now().millisecondsSinceEpoch;
      Map<String, dynamic> newFollowUp = {
        "ADDED_DATE_MILLI": dateMillis,
        "ADDED_DATE": DateTime.now(),
        "DATE": followUpDate,
        "DATE_MILLI": followUpDate!.millisecondsSinceEpoch,
        "REMARKS": enquiryCustomerRemarkCt.text,
      };

      await db.collection("ENQUIRIES").doc(enquiryId).update(
        {
          "REMARKS": enquiryCustomerRemarkCt.text,
          "ENQUIRY_STATUS": "FOLLOW_UP",
          "FOLLOWUP_STATUS": "VIEWED",
          "FOLLOWUP_STATUS_DATE": DateTime.now(),
          "FOLLOW_UP_DATE": followUpDate,
          "FOLLOW_UP_DATE_MILLIS": followUpDate!.millisecondsSinceEpoch,
          "FOLLOWUP_HISTORY": FieldValue.arrayUnion([newFollowUp])
        },
      );
      session.trackWrite("ENQUIRIES", enquiryId);
      filterEnquiriesList
          .removeWhere((element) => element.enquiryId == enquiryId);
      int index =
          enquiriesList.indexWhere((element) => element.enquiryId == enquiryId);
      if (index != -1) {
        enquiriesList[index].enquiryStatus = "FOLLOW_UP";
        enquiriesList[index].followUpStatus = "VIEWED";
        enquiriesList[index].followUpDate = followUpDate!;
      }
      followedUpEnquiriesList = enquiriesList
          .where((element) => element.followUpStatus == "VIEWED")
          .toSet()
          .toList();
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Follow-up date added successfully'),
          backgroundColor: green00A82A,
        ),
      );
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  editNextFollowUpDate(String enquiryId, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'editNextFollowUpDate',
      customTag: 'enquiry-$enquiryId',
    );
    try {
      int dateMillis = DateTime.now().millisecondsSinceEpoch;
      Map<String, dynamic> newFollowUp = {
        "ADDED_DATE_MILLI": dateMillis,
        "ADDED_DATE": DateTime.now(),
        "DATE": followUpDate,
        // "DATE_MILLI":followUpDate!.millisecondsSinceEpoch,
        "DATE_MILLI": (followUpDate ?? DateTime.now()).millisecondsSinceEpoch,
        "REMARKS": enquiryCustomerRemarkCt.text,
      };
      // 1. Read the existing FOLLOWUP_HISTORY list
      DocumentSnapshot doc =
          await db.collection("ENQUIRIES").doc(enquiryId).get();
      session.trackRead("ENQUIRIES", enquiryId);
      List<dynamic> history = List.from(doc['FOLLOWUP_HISTORY']);

// 2. Replace the last item
      if (history.isNotEmpty) {
        history[history.length - 1] = newFollowUp; // your edited follow-up map
      }

// 3. Update the document with the new history list and other fields
      await db.collection("ENQUIRIES").doc(enquiryId).update({
        "REMARKS": enquiryCustomerRemarkCt.text,
        "ENQUIRY_STATUS": "FOLLOW_UP",
        "FOLLOWUP_STATUS": "VIEWED",
        "FOLLOWUP_STATUS_DATE": DateTime.now(),
        "FOLLOW_UP_DATE": followUpDate,
        // "FOLLOW_UP_DATE_MILLIS": followUpDate!.millisecondsSinceEpoch,
        "FOLLOW_UP_DATE_MILLIS":
            (followUpDate ?? DateTime.now()).millisecondsSinceEpoch,
        "FOLLOWUP_HISTORY": history
      });
      session.trackWrite("ENQUIRIES", enquiryId);

      await db.collection("ENQUIRIES").doc(enquiryId).update(
        {
          "REMARKS": enquiryCustomerRemarkCt.text,
          "ENQUIRY_STATUS": "FOLLOW_UP",
          "FOLLOWUP_STATUS": "VIEWED",
          "FOLLOWUP_STATUS_DATE": DateTime.now(),
          "FOLLOW_UP_DATE": followUpDate,
          "FOLLOW_UP_DATE_MILLIS":
              (followUpDate ?? DateTime.now()).millisecondsSinceEpoch,
          "FOLLOWUP_HISTORY": FieldValue.arrayUnion([newFollowUp])
        },
      );
      session.trackWrite("ENQUIRIES", enquiryId);
      filterEnquiriesList
          .removeWhere((element) => element.enquiryId == enquiryId);
      int index =
          enquiriesList.indexWhere((element) => element.enquiryId == enquiryId);
      if (index != -1) {
        enquiriesList[index].enquiryStatus = "FOLLOW_UP";
        enquiriesList[index].followUpStatus = "VIEWED";
        enquiriesList[index].followUpDate = followUpDate!;
      }
      followedUpEnquiriesList = enquiriesList
          .where((element) => element.followUpStatus == "VIEWED")
          .toSet()
          .toList();
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
    } finally {
      session.end();
    }
  }

  updateFollowUpHistory(
      CustomerDetailsModel enquiryData, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateFollowUpHistory',
      customTag: 'enquiry-${enquiryData.enquiryId}',
    );
    try {
      bool shouldProceed = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: whiteF4F4,
            content: const Text(
              'Are you sure you want to add this follow-up?',
              style: TextStyle(fontFamily: "Poppins", fontSize: 15),
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SecondaryButton_Widget(
                    width: 100,
                    height: 34,
                    onPressed: () {
                      finish(context);
                    },
                    text: 'Cancel',
                    fontSize: 13,
                  ),
                  PrimaryButton_Widget(
                    width: 100,
                    height: 34,
                    text: 'Save',
                    fontSize: 13,
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                  ),
                ],
              )
            ],
          );
        },
      );

      if (shouldProceed != true) {
        return; // User cancelled the operation
      }
      enquiryData.followUpHistoryList.insert(
          0,
          FollowUpHistoryModel(
            enquiryCustomerRemarkCt.text,
            followUpDate!,
            DateTime.now(),
          ));
      // Proceed with adding the follow-up
      int dateMillis = DateTime.now().millisecondsSinceEpoch;
      Map<String, dynamic> newFollowUp = {
        "ADDED_DATE_MILLI": dateMillis,
        "ADDED_DATE": DateTime.now(),
        "DATE": followUpDate,
        "DATE_MILLI": followUpDate!.millisecondsSinceEpoch,
        "REMARKS": enquiryCustomerRemarkCt.text,
      };
      await db.collection("ENQUIRIES").doc(enquiryData.enquiryId).update({
        "REMARKS": enquiryCustomerRemarkCt.text,
        "FOLLOWUP_STATUS": "VIEWED",
        "ENQUIRY_STATUS": "FOLLOW_UP",
        "FOLLOWUP_STATUS_DATE": DateTime.now(),
        "FOLLOW_UP_DATE": followUpDate,
        "FOLLOW_UP_DATE_MILLIS": followUpDate!.millisecondsSinceEpoch,
        "FOLLOWUP_HISTORY": FieldValue.arrayUnion([newFollowUp])
      });
      session.trackWrite("ENQUIRIES", enquiryData.enquiryId);
      filterEnquiriesList
          .removeWhere((element) => element.enquiryId == enquiryData.enquiryId);
      int index = enquiriesList
          .indexWhere((element) => element.enquiryId == enquiryData.enquiryId);
      if (index != -1) {
        enquiriesList[index].enquiryStatus = "FOLLOW_UP";
        enquiriesList[index].followUpStatus = "VIEWED";
        enquiriesList[index].followUpDate = followUpDate!;
      }
      followedUpEnquiriesList = enquiriesList
          .where((element) => element.followUpStatus == "VIEWED")
          .toSet()
          .toList();
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Follow-up date added successfully'),
          backgroundColor: green00A82A,
        ),
      );
      clearPickUpControllers();
      finish(context);
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error updating follow-up history: $e");
    } finally {
      session.end();
    }
  }

  /// select week
  pickWeek(String week) {
    enquiryCustomerDeliveryDayCt.text = week;
    selectedDeliveryDays =
        week.isNotEmpty ? week.split(', ').map((e) => e.trim()).toList() : [];
    notifyListeners();
  }

  /// select payment mode
  selectPaymentMode(String value) {
    paymentMode = value;
    notifyListeners();
  }

  /// select payment terms
  selectPaymentTerms(String value) {
    paymentTerm = value;
    notifyListeners();
  }

  ///
  /// pick Location lat long
  pickLocationLatAndLong(LatLng location, String address) {
    enquiryBuildingLocationLatitude = location.latitude;
    enquiryBuildingLocationLongitude = location.longitude;
    enquiryCustomerBuildingLocationCt.text = address;
    notifyListeners();
  }

  /// fetch location
  List<LocationModel> locationList = [];
  List<LocationModel> filteredLocationList = [];

  /// old location fucntion
  ///
  // fetchLocation(String route, String region) async {
  //   try {
  //     if (route.isEmpty || region.isEmpty) {
  //       debugPrint("Route or Region is empty");
  //       return;
  //     }
  //     filteredLocationList.clear();
  //     locationList.clear();
  //     debugPrint("Fetching for Route: ${route.trim()} | Region: ${region.trim()}");
  //     final QuerySnapshot querySnapshot = await db
  //         .collection("LOCATIONS")
  //         .where("LOCATION_ROUTE", isEqualTo: route.trim())
  //         .where("LOCATION_REGION", isEqualTo: region.trim())
  //         .get();
  //     if (querySnapshot.docs.isNotEmpty) {
  //       locationList = querySnapshot.docs.map((doc) {
  //         final data = doc.data() as Map<String, dynamic>;
  //         return LocationModel(
  //           data["LOCATION_ID"]?.toString() ?? "",
  //           data["LOCATION_NAME"]?.toString() ?? "",
  //           data["LOCATION_REGION"]?.toString() ?? "",
  //           data["LOCATION_ROUTE"]?.toString() ?? "",
  //         );
  //       }).toList();
  //     } else {
  //       locationList = [];
  //       debugPrint("No locations found");
  //     }
  //     filteredLocationList = locationList;
  //     notifyListeners();
  //   } catch (error) {
  //     debugPrint("Error fetching locations: $error");
  //   }
  // }
  Future<void> fetchLocation(String route, String identifier) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchLocation',
      customTag: 'route-$route-identifier-$identifier',
    );
    final String routeStr = route.trim();
    if (routeStr.isEmpty) {
      locationList.clear();
      filteredLocationList.clear();
      isLocationLoading = false;
      notifyListeners();
      session.end();
      return;
    }
    try {
      if (identifier.isEmpty) {
        debugPrint("Identifier is empty");
        return;
      }
      print(route);
      print("route123");

      isLocationLoading = true;
      hasFetchedLocations = false;
      notifyListeners();
      filteredLocationList.clear();
      locationList.clear();

      // Parse piped identifier (handles both single value and piped ID|Name)
      final parts = identifier.split('|');
      final String targetId = parts[0].trim().toLowerCase();
      final String targetName =
          (parts.length > 1 ? parts[1] : parts[0]).trim().toLowerCase();

      final String routeStr = route.trim();
      print(routeStr);
      print("routeStr");
      if (routeStr.isNotEmpty) {
        debugPrint(
            "Fetching for Route: $routeStr | ID: $targetId | Name: $targetName");

        // Robust Query: Try both String and Integer for route number to handle type inconsistencies
        final int? routeInt = int.tryParse(routeStr);

        final QuerySnapshot querySnapshot = await db
            .collection("LOCATIONS")
            .where("LOCATION_ROUTE", isEqualTo: routeStr)
            .get();
        session.trackRead(
            "LOCATIONS", "route-$routeStr", querySnapshot.docs.length);

        // whereIn: [routeStr, if (routeInt != null) routeInt]).get();

        if (querySnapshot.docs.isNotEmpty) {
          locationList = querySnapshot.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            String locRegion = data["LOCATION_REGION"]?.toString() ?? "";
            String locRegionId = data["LOCATION_REGION_ID"]?.toString() ?? "";

            // Match against EITHER provided ID OR provided Name
            return locRegion.trim().toLowerCase() == targetName ||
                locRegionId.trim().toLowerCase() == targetId ||
                locRegion.trim().toLowerCase() == targetId;
          }).map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return LocationModel(
              data["LOCATION_ID"]?.toString() ?? "",
              data["LOCATION_NAME"]?.toString() ?? "",
              data["LOCATION_REGION"]?.toString() ?? "",
              data["LOCATION_ROUTE"]?.toString() ?? "",
            );
          }).toList();

          for (var location in locationList) {
            print("Location Name: ${location.locationName}");
          }
        } else {
          locationList = [];
          debugPrint("No locations found for route: $route");
        }
      } else {
        debugPrint("Route is empty. Directly querying by Region...");
      }

      // Fallback: If no locations matched the route-based search for this region, fetch based on Region ID/Name
      if (locationList.isEmpty) {
        debugPrint("Location list is empty. Trying to query by Region...");

        // 1. Try querying LOCATIONS by LOCATION_REGION_ID (string)
        QuerySnapshot regionQuerySnapshot = await db
            .collection("LOCATIONS")
            .where("LOCATION_REGION_ID", isEqualTo: targetId)
            .get();
        session.trackRead(
            "LOCATIONS", "regionId-$targetId", regionQuerySnapshot.docs.length);

        // 2. If empty, try as integer
        if (regionQuerySnapshot.docs.isEmpty) {
          final int? targetIdInt = int.tryParse(targetId);
          if (targetIdInt != null) {
            regionQuerySnapshot = await db
                .collection("LOCATIONS")
                .where("LOCATION_REGION_ID", isEqualTo: targetIdInt)
                .get();
            session.trackRead("LOCATIONS", "regionIdInt-$targetIdInt",
                regionQuerySnapshot.docs.length);
          }
        }

        // 3. If empty, try querying by LOCATION_REGION matching case variants
        if (regionQuerySnapshot.docs.isEmpty) {
          final String originalName =
              (parts.length > 1 ? parts[1] : parts[0]).trim();
          regionQuerySnapshot = await db
              .collection("LOCATIONS")
              .where("LOCATION_REGION", whereIn: [
            originalName,
            originalName.toLowerCase(),
            originalName.toUpperCase(),
            originalName
                .split(' ')
                .map((word) => word.isNotEmpty
                    ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
                    : '')
                .join(' ')
          ]).get();
          session.trackRead("LOCATIONS", "regionName-$originalName",
              regionQuerySnapshot.docs.length);
        }

        // 4. Absolute fallback: get all locations and filter on the client side
        if (regionQuerySnapshot.docs.isEmpty) {
          debugPrint(
              "Direct region queries returned empty. Fetching all LOCATIONS as absolute fallback...");
          regionQuerySnapshot = await db.collection("LOCATIONS").get();
          session.trackRead(
              "LOCATIONS", "all", regionQuerySnapshot.docs.length);
        }

        if (regionQuerySnapshot.docs.isNotEmpty) {
          locationList = regionQuerySnapshot.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            String locRegion = data["LOCATION_REGION"]?.toString() ?? "";
            String locRegionId = data["LOCATION_REGION_ID"]?.toString() ?? "";

            return locRegion.trim().toLowerCase() == targetName ||
                locRegionId.trim().toLowerCase() == targetId ||
                locRegion.trim().toLowerCase() == targetId;
          }).map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return LocationModel(
              data["LOCATION_ID"]?.toString() ?? "",
              data["LOCATION_NAME"]?.toString() ?? "",
              data["LOCATION_REGION"]?.toString() ?? "",
              data["LOCATION_ROUTE"]?.toString() ?? "",
            );
          }).toList();

          debugPrint(
              "Fallback by region found ${locationList.length} locations.");
        }
      }

      // ✅ Print count
      debugPrint("Final Location count: ${locationList.length}");

      filteredLocationList = locationList;
      hasFetchedLocations = true;
    } catch (error) {
      session.trackError(error.toString());
      hasFetchedLocations = false;
      debugPrint("Error fetching locations: $error");
    } finally {
      isLocationLoading = false;
      notifyListeners();
      session.end();
    }
  }

  List<BuildingModel> buildingsList = [];
  List<BuildingModel> filteredBuildingsList = [];
  bool isBuildingLoading = false;

  Future<void> fetchBuildings(
    String region,
    String route,
    String location, {
    bool fromLoc = false,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildings',
      customTag: 'region-$region-route-$route',
    );
    final String routeStr = route.trim();
    if (routeStr.isEmpty) {
      buildingsList.clear();
      filteredBuildingsList.clear();
      isBuildingLoading = false;
      notifyListeners();
      session.end();
      return;
    }
    try {
      isBuildingLoading = true;
      hasFetchedBuildings = false;
      notifyListeners();
      filteredBuildingsList.clear();
      buildingsList.clear();

      Query query = db
          .collection("BUILDINGS")
          .where("REGION", isEqualTo: region)
          .where("ROUTE_NUMBER", isEqualTo: route);

      // 🔥 APPLY location filter ONLY when fromLoc == false
      if (!fromLoc) {
        query = query.where("LOCATION", isEqualTo: location);
      }

      final QuerySnapshot querySnapshot = await query.get();
      session.trackRead("BUILDINGS", "query-region-$region-route-$route",
          querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        buildingsList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;

          double latitude = 0.0;
          double longitude = 0.0;

          if (data["LATITUDE"] != null) {
            latitude = data["LATITUDE"] is num
                ? (data["LATITUDE"] as num).toDouble()
                : double.tryParse(data["LATITUDE"].toString()) ?? 0.0;
          }

          if (data["LONGITUDE"] != null) {
            longitude = data["LONGITUDE"] is num
                ? (data["LONGITUDE"] as num).toDouble()
                : double.tryParse(data["LONGITUDE"].toString()) ?? 0.0;
          }

          return BuildingModel(
            data["BUILDING_ID"] ?? "",
            data["BUILDING_NAME"] ?? "",
            data["BUILDING_NUMBER"] ?? "",
            data["ROUTE_NUMBER"] ?? "",
            data["BUILDING_LOCATION"] ?? "",
            data["LOCATION"] ?? "",
            data["DELIVERY_DAY"] is List
                ? List<dynamic>.from(data["DELIVERY_DAY"])
                : data["DELIVERY_DAY"] is String &&
                        (data["DELIVERY_DAY"] as String).isNotEmpty
                    ? [data["DELIVERY_DAY"]]
                    : [],
            data["REGION"] ?? "",
            data["REGION_ID"] ?? "",
            latitude,
            longitude,
            data["SECTION"] ?? "",
          );
        }).toList();

        filteredBuildingsList = List.from(buildingsList);
      }

      hasFetchedBuildings = true;
      isBuildingLoading = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      hasFetchedBuildings = false;
      isBuildingLoading = false;
      notifyListeners();
      debugPrint("Error fetching buildings: $e");
    } finally {
      session.end();
    }
  }

  List<SupplierModel> currentSupplierList = [];
  List<SupplierModel> filteredCurrentSupplierList = [];
  Future<void> fetchSuppliers() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSuppliers',
    );
    try {
      filteredCurrentSupplierList.clear();
      currentSupplierList.clear();

      final QuerySnapshot querySnapshot =
          await db.collection("SUPPLIERS").get();
      session.trackRead("SUPPLIERS", "all", querySnapshot.docs.length);
      if (querySnapshot.docs.isNotEmpty) {
        currentSupplierList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return SupplierModel(
            data["SUPPLIER_ID"] ?? "",
            data["SUPPLIER_NAME"] ?? "",
          );
        }).toList();

        // filter out empty or whitespace-only names
        filteredCurrentSupplierList = currentSupplierList
            .where((supplier) => supplier.supplierName.trim().isNotEmpty)
            .toList();

        notifyListeners();
      }
    } catch (error) {
      session.trackError(error.toString());
      debugPrint("Error fetching : $error");
    } finally {
      session.end();
    }
  }

  addNewLocation(String route, String region, String regionId, String routeId,
      String userId, String userName, String userPhone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addNewLocation',
      customTag: 'route-$route-region-$region',
    );
    try {
      HashMap<String, Object> addMap = HashMap();
      String key = DateTime.now().microsecondsSinceEpoch.toString();
      String inputLocationName = enquiryCustomerLocationCt.text.trim();
      locationList.add(LocationModel(key, inputLocationName, region, route));
      filteredLocationList = List.from(locationList);
      final userData = await getUserData();

      String resolvedRouteId = routeId;
      if (resolvedRouteId.isEmpty) {
        final matchedRoute = addEnquiryRouteDataList.firstWhere(
              (element) => element['ROUTE_NO']?.toString() == route,
              orElse: () => null,
            ) ??
            salesExecutiveRouteDataList.firstWhere(
              (element) => element['ROUTE_NO']?.toString() == route,
              orElse: () => null,
            );
        if (matchedRoute != null) {
          resolvedRouteId = matchedRoute['ROUTE_ID']?.toString() ?? "";
        }
      }

      addMap["LOCATION_ID"] = "L$key";
      addMap["ADDED_BY"] = userName;
      addMap["ADDED_BY_NAME"] = userName;
      addMap["ADDED_BY_PHONE"] = userPhone;
      addMap["ADDED_BY_ID"] = userData["userId"] ?? "";
      addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
      addMap["ADDED_DATE"] = DateTime.now();
      addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
      addMap["LOCATION_NAME"] = inputLocationName;
      addMap["LOCATION_REGION"] = region;
      addMap["LOCATION_REGION_ID"] = regionId;
      addMap["LOCATION_ROUTE"] = route;
      addMap["LOCATION_ROUTE_ID"] = resolvedRouteId;
      await db.collection("LOCATIONS").doc(key).set(addMap);
      session.trackWrite("LOCATIONS", key);
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  addNewBuildingName(String route, String region, String regionId,
      String userId, String userName, String userPhone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addNewBuildingName',
      customTag: 'route-$route-region-$region',
    );
    try {
      HashMap<String, Object> addMap = HashMap();
      String key = DateTime.now().millisecondsSinceEpoch.toString();
      enquiryCustomerBuildingIdCt.text = key;
      buildingsList.add(BuildingModel(
          key,
          enquiryCustomerBuildingNameCt.text,
          enquiryCustomerBuildingNumberCt.text,
          route,
          enquiryCustomerBuildingLocationCt.text,
          enquiryCustomerLocationCt.text,
          selectedDeliveryDays,
          region,
          regionId,
          enquiryBuildingLocationLatitude,
          enquiryBuildingLocationLongitude,
          enquiryCustomerBuildingSectionCt.text));
      filteredBuildingsList = List.from(buildingsList);
      final userData = await getUserData();
      addMap["BUILDING_ID"] = "B$key";
      addMap["ADDED_BY"] = userName;
      addMap["ADDED_BY_NAME"] = userName;
      addMap["ADDED_BY_PHONE"] = userPhone;
      addMap["ADDED_BY_ID"] = userData["userId"] ?? "";
      addMap["ADDED_BY_TYPE"] = userData["job_role"] ?? "";
      addMap["ADDED_DATE"] = DateTime.now();
      addMap["ADDED_DATE_MILLI"] = DateTime.now().microsecondsSinceEpoch;
      addMap["BUILDING_NAME"] = enquiryCustomerBuildingNameCt.text;
      addMap["BUILDING_NUMBER"] = enquiryCustomerBuildingNumberCt.text;
      addMap["BUILDING_ID"] = enquiryCustomerBuildingIdCt.text;
      addMap["SECTION"] = enquiryCustomerBuildingSectionCt.text;
      addMap["LOCATION"] = enquiryCustomerLocationCt.text;
      addMap["REGION"] = region;
      addMap["REGION_ID"] = regionId;
      addMap["ROUTE_NUMBER"] = route;
      addMap["FLOOR"] = enquiryCustomerFloorCt.text.toLowerCase();
      addMap["ROOM_NUMBER"] =
          enquiryCustomerRoomNumberCt.text.trim().toUpperCase();
      addMap["STREET_NAME"] = enquiryCustomerStreetCt.text;
      addMap["LATITUDE"] = enquiryBuildingLocationLatitude;
      addMap["LONGITUDE"] = enquiryBuildingLocationLongitude;
      addMap["BUILDING_LOCATION"] = enquiryCustomerBuildingLocationCt.text;
      addMap["DELIVERY_DAY"] = selectedDeliveryDays;
      addMap["DELIVERY_DAY"] = selectedDeliveryDays;
      await db.collection("BUILDINGS").doc(key).set(addMap);
      session.trackWrite("BUILDINGS", key);
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  /// add new supplier
  ///don't remove
//   addNewCurrentSupplierName(String route,String region,String regionId,String userId,String userName,String userPhone) async {
//     HashMap<String, Object> addMap = HashMap();
//     String key = DateTime.now().millisecondsSinceEpoch.toString();
//     enquiryCustomerCurrentSupplierIdCt.text=key;
//     currentSupplierList.add(SupplierModel(key,enquiryCustomerCurrentSupplierCt.text));
//     filteredCurrentSupplierList = List.from(currentSupplierList);
//     final userData = await getUserData();
//     addMap["ADDED_BY"] =userName;
//     addMap["ADDED_BY_NAME"] =userName;
//     addMap["ADDED_BY_PHONE"] =userPhone;
//     addMap["ADDED_BY_ID"] =userData["userId"] ?? "";
//     addMap["ADDED_BY_TYPE"] =userData["job_role"] ?? "";
//     addMap["ADDED_DATE"] =DateTime.now();
//     addMap["ADDED_DATE_MILLI"] =DateTime.now().microsecondsSinceEpoch;
//     addMap["SUPPLIER_NAME"] =enquiryCustomerCurrentSupplierCt.text;
//     addMap["SUPPLIER_ID"] =enquiryCustomerCurrentSupplierIdCt.text;
//     addMap["REGION"] =region;
//     addMap["REGION_ID"] =regionId;
//     await db.collection("SUPPLIERS").doc("CS$key").set(addMap);
//
//   }

  /// set location
  addNewLocationToList(String location, String route, String region) {
    String key = "L${DateTime.now().microsecondsSinceEpoch}";
    final newLoc = LocationModel(key, location, region, route);
    locationList.add(newLoc);
    filteredLocationList.add(newLoc);
    locallyAddedLocations.add(location.trim().toLowerCase());
    notifyListeners();
  }

  addNewBuildingToList({
    required String buildingName,
    required String buildingNumber,
    required String section,
    required String route,
    required String region,
  }) {
    String key = "B${DateTime.now().millisecondsSinceEpoch}";
    final newBuilding = BuildingModel(
      key,
      buildingName,
      buildingNumber,
      route,
      enquiryCustomerBuildingLocationCt.text,
      enquiryCustomerLocationCt.text,
      selectedDeliveryDays,
      region,
      "",
      enquiryBuildingLocationLatitude,
      enquiryBuildingLocationLongitude,
      section,
    );
    buildingsList.add(newBuilding);
    filteredBuildingsList = List.from(buildingsList);
    locallyAddedBuildings.add({
      'name': buildingName.trim().toLowerCase(),
      'number': buildingNumber.trim().toLowerCase(),
    });

    String currentLocation = enquiryCustomerLocationCt.text.trim();
    if (currentLocation.isNotEmpty) {
      bool containsLocation = locationList.any((loc) =>
          loc.locationName.trim().toLowerCase() ==
          currentLocation.toLowerCase());
      if (!containsLocation) {
        final newLoc = LocationModel(
            "L${DateTime.now().microsecondsSinceEpoch}",
            currentLocation,
            region,
            route);
        locationList.add(newLoc);
        filteredLocationList.add(newLoc);
        locallyAddedLocations.add(currentLocation.toLowerCase());
      }
    }
    notifyListeners();
  }

  setLocation(String location) {
    enquiryCustomerLocationCt.text = location;
    notifyListeners();
  }

  /// set building name
  void setBuildingName(
    String buildingName,
    String buildingId,
    String buildingNo,
    String buildingSection,
  ) {
    enquiryCustomerBuildingNameCt.text = buildingName;
    enquiryCustomerBuildingIdCt.text = buildingId;
    enquiryCustomerBuildingNumberCt.text = buildingNo;
    enquiryCustomerBuildingSectionCt.text = buildingSection;

    // 🔥 Auto fetch LOCATION safely
    if (buildingId.isNotEmpty) {
      final matchedBuilding = buildingsList.firstWhere(
        (b) => b.buildingId == buildingId,
        // orElse: () => null,
      );

      enquiryCustomerLocationCt.text = matchedBuilding.location;
    } else {
      // New building → no existing location
      // enquiryCustomerLocationCt.clear();
    }

    notifyListeners();
  }

  /// set supplier name
  setCurrentSupplier(String value, String supplierId) {
    enquiryCustomerCurrentSupplierCt.text = value;
    enquiryCustomerCurrentSupplierIdCt.text = supplierId;
    notifyListeners();
  }

  setSelectedLocation() {
    debugPrint("dddddddddddddd ${enquiryCustomerLocationCt.text}");
    filteredLocationList = locationList
        .where((location) => location.locationName
            .toLowerCase()
            .contains(enquiryCustomerLocationCt.text.toLowerCase()))
        .toList();
    notifyListeners();
  }

  // void setSelectedBuildingName() {
  //   final query = enquiryCustomerBuildingNameCt.text.toLowerCase();
  //
  //   if (query.isEmpty) {
  //     enquiryCustomerLocationCt.clear();
  //     notifyListeners();
  //     return;
  //   }
  //
  //   final matchedBuilding = buildingsList.firstWhere(
  //         (b) =>
  //     b.buildingName.toLowerCase() == query ||
  //         b.buildingNumber.toLowerCase() == query,
  //   );
  //
  //   if (matchedBuilding != null) {
  //     enquiryCustomerLocationCt.text = matchedBuilding.location;
  //   } else {
  //     enquiryCustomerLocationCt.clear();
  //   }
  //
  //   notifyListeners();
  // }

  // void setSelectedBuildingNameOrNumber({required String from}) {
  //   final nameQuery = enquiryCustomerBuildingNameCt.text.trim().toLowerCase();
  //   final numberQuery =
  //       enquiryCustomerBuildingNumberCt.text.trim().toLowerCase();

  //   BuildingModel? matchedBuilding;

  //   if (from == "NAME") {
  //     // 1️⃣ Try by NAME
  //     if (nameQuery.isNotEmpty) {
  //       matchedBuilding = buildingsList.firstWhere(
  //         (b) => b.buildingName.toLowerCase() == nameQuery,
  //         orElse: () => null,
  //       );
  //     }

  //     // 2️⃣ FALLBACK → use NUMBER
  //     if (matchedBuilding == null && numberQuery.isNotEmpty) {
  //       matchedBuilding = buildingsList.firstWhere(
  //         (b) => b.buildingNumber.toLowerCase() == numberQuery,
  //         orElse: () => null,
  //       );
  //     }
  //   }

  //   if (from == "NUMBER") {
  //     // 1️⃣ Try by NUMBER
  //     if (numberQuery.isNotEmpty) {
  //       matchedBuilding = buildingsList.firstWhere(
  //         (b) => b.buildingNumber.toLowerCase() == numberQuery,
  //         orElse: () => null,
  //       );
  //     }

  //     // 2️⃣ FALLBACK → use NAME
  //     if (matchedBuilding == null && nameQuery.isNotEmpty) {
  //       matchedBuilding = buildingsList.firstWhere(
  //         (b) => b.buildingName.toLowerCase() == nameQuery,
  //         // orElse: () => null,
  //       );
  //     }
  //   }

  //   if (matchedBuilding != null) {
  //     enquiryCustomerBuildingNameCt.text = matchedBuilding.buildingName;
  //     enquiryCustomerBuildingNumberCt.text = matchedBuilding.buildingNumber;
  //     enquiryCustomerLocationCt.text = matchedBuilding.location ?? '';
  //   } else {
  //     print("elsecoming not clear.......................");
  //     // enquiryCustomerLocationCt.clear();
  //   }

  //   notifyListeners();
  // }

  void setSelectedBuildingNameOrNumber({required String from}) {
    final nameQuery = enquiryCustomerBuildingNameCt.text.trim().toLowerCase();
    final numberQuery =
        enquiryCustomerBuildingNumberCt.text.trim().toLowerCase();

    BuildingModel? matchedBuilding;

    if (from == "NAME") {
      if (nameQuery.isNotEmpty) {
        matchedBuilding = buildingsList.firstWhereOrNull(
          (b) => b.buildingName.toLowerCase() == nameQuery,
        );
      }
      if (matchedBuilding == null && numberQuery.isNotEmpty) {
        matchedBuilding = buildingsList.firstWhereOrNull(
          (b) => b.buildingNumber.toLowerCase() == numberQuery,
        );
      }
    }

    if (from == "NUMBER") {
      if (numberQuery.isNotEmpty) {
        matchedBuilding = buildingsList.firstWhereOrNull(
          (b) => b.buildingNumber.toLowerCase() == numberQuery,
        );
      }
      if (matchedBuilding == null && nameQuery.isNotEmpty) {
        matchedBuilding = buildingsList.firstWhereOrNull(
          (b) => b.buildingName.toLowerCase() == nameQuery,
        );
      }
    }

    if (matchedBuilding != null) {
      enquiryCustomerBuildingNameCt.text = matchedBuilding.buildingName;
      enquiryCustomerBuildingNumberCt.text = matchedBuilding.buildingNumber;
      enquiryCustomerLocationCt.text = matchedBuilding.location ?? '';
    } else {
      print("elsecoming not clear.......................");
    }

    notifyListeners();
  }

  setSelectedCurrentSupplier() {
    debugPrint("dddddddddddddd ${enquiryCustomerCurrentSupplierCt.text}");
    filteredCurrentSupplierList = currentSupplierList
        .where((location) => location.supplierName
            .toLowerCase()
            .contains(enquiryCustomerCurrentSupplierCt.text.toLowerCase()))
        .toList();
    notifyListeners();
  }

  setSelectedDeliveryDay() {
    daysOfWeek
        .where((week) => week
            .toLowerCase()
            .contains(enquiryCustomerDeliveryDayCt.text.toLowerCase()))
        .toList();
    notifyListeners();
  }

  final Map<String, int> resetTriggers = {};

  void updateValidatedCount(ProductModel item, int availableStock) {
    item.salesCount = availableStock;
    resetTriggers[item.productId] = (resetTriggers[item.productId] ?? 0) + 1;
    notifyListeners();
  }

  double saleGrandTotalAmount = 0;
  double vatValue = 0.0;
  double depositTotal = 0.0;
  double taxableTotal = 0.0;
  double positiveOnlyGrandTotal = 0.0;
  double petBottleTotalAmount = 0.0;
  Timer? _calculationDebounce;
  void calculateOrderTotalDebounced(BuildContext context) {
    _calculationDebounce?.cancel();
    _calculationDebounce = Timer(const Duration(milliseconds: 500), () {
      calculateOrderTotal(context);
    });
  }

  void calculateOrderTotal(BuildContext context) {
    // Reset totals
    saleGrandTotalAmount = 0;
    vatValue = 0.0;
    depositTotal = 0.0;
    taxableTotal = 0.0;
    positiveOnlyGrandTotal = 0.0;
    petBottleTotalAmount = 0.0;

    // int totalCouponUnits =
    selectedCoupons.fold(0, (sum, c) => sum + c.redeemedCount);
    double waterPrice = double.parse(enquiryCustomerWaterPriceCt.text);
    // double couponDiscount = totalCouponUnits * waterPrice;

    // Total redeemed leaf units
    int totalCouponUnits = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );

// Calculate coupon discount using each coupon's leafPrice
    double couponDiscount = selectedCoupons.fold(
      0.0,
      (sum, c) => sum + (c.redeemedCount * c.leafPrice),
    );

    double fiveGallonTotal = fiveGallonTotalPrize;

    double petBottleTotal = petBottleList
        .where((product) => product.isSelected)
        .fold(0.0, (sum, p) => sum + (p.price * p.salesCount));

    double accessoriesTotal = accessoriesList
        .where((product) => product.isSelected && product.plans != 'Facility')
        .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));

    double petBottleTaxable = petBottleTotal +
        accessoriesList
            .where((product) =>
                product.isSelected &&
                product.plans != 'Facility' &&
                product.plans != 'Deposit')
            .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));

    double petBottleDeposit = accessoriesList
        .where((item) => item.isSelected && item.plans == "Deposit")
        .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));

    bool isExcluding =
        _customerVatType == "EXCLUDING" || _customerVatType.isEmpty;
    print("📋 _customerVatType            : '$_customerVatType'");
    print("📋 isExcluding (VAT applies?)  : $isExcluding");
    petBottleTotalAmount = isExcluding
        ? (petBottleTaxable * 1.05) + petBottleDeposit
        : petBottleTaxable + petBottleDeposit;

    double couponsTotal = manualCouponList
        .where((c) => c.isSelected!)
        .fold(0.0, (sum, c) => sum + c.price);

    double waterTotal = waterPrice * (facilityQuantity + depositQuantity);

    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: false);
    // ✅ NEW: Sum selected coupon grid items (couponsDataList)
    double gridCouponTotal = salesmanPro.couponsDataList
        .where((c) => c.isSelected)
        .fold(
            0.0,
            (sum, c) =>
                sum + ((c.couponPrice as num).toDouble() * c.selectedQuantity));

    saleGrandTotalAmount = fiveGallonTotal +
        petBottleTotal +
        accessoriesTotal +
        couponsTotal +
        waterTotal +
        gridCouponTotal // ✅ Added here
        -
        (waterPrice * totalCouponUnits);

    double fiveGallonDepositAmount = depositQuantity * fiveGallonBottlePrice;

    double accessoriesDepositAmount = accessoriesList
        .where((item) => item.isSelected && item.plans == "Deposit")
        .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));

    depositTotal = fiveGallonDepositAmount + accessoriesDepositAmount;

    taxableTotal = saleGrandTotalAmount - depositTotal;
    if (taxableTotal < 0) taxableTotal = 0;

    // bool isExcluding =
    //     _customerVatType == "EXCLUDING" || _customerVatType.isEmpty;
    if (isExcluding && taxableTotal > 0) {
      vatValue = taxableTotal * 0.05;
    } else {
      vatValue = 0;
    }

    saleGrandTotalAmount = taxableTotal + vatValue + depositTotal;

    print('$couponDiscount JKFKERJFNREF ');
    // ----------------------------------------
// ✅ POSITIVE ONLY GRAND TOTAL
// ----------------------------------------
    List<double> allComponents = [
      fiveGallonTotal, // +
      petBottleTotal, // +
      accessoriesTotal, // +
      couponsTotal, // +
      waterTotal, // +
      gridCouponTotal, // +
      -couponDiscount, // NEGATIVE

      // Deposits
      // fiveGallonDepositAmount, // +
      accessoriesDepositAmount, // +

      // VAT
      vatValue, // May be 0 or positive
    ];
    print("===== COMPONENT BREAKDOWN =====");

    print("Five Gallon Total           : $fiveGallonTotal");
    print("PET Bottle Total            : $petBottleTotal");
    print("Accessories Total           : $accessoriesTotal");
    print("Coupons Total               : $couponsTotal");
    print("Water Total                 : $waterTotal");
    print("Grid Coupon Total           : $gridCouponTotal");
    print("Coupon Discount (NEGATIVE)  : -$couponDiscount");
    print("Accessories Deposit Amount  : $accessoriesDepositAmount");
    print("VAT Value                   : $vatValue");

    positiveOnlyGrandTotal = allComponents
            .where((value) => value > 0)
            .fold(0.0, (sum, value) => sum + value) -
        (waterPrice * totalCouponUnits) +
        (couponDiscount);

    print("PositiveOnlyGrandTotal => $positiveOnlyGrandTotal");

    notifyListeners();
  }

  // Add this method to your provider
  Timer? _priceValidationDebounce;
  List<ProductModel> discountedPetBottleList = [];
  // void validateAndSetPetBottlePrice(BuildContext context, ProductModel item, String value) {
  //   _priceValidationDebounce?.cancel();
  //   _priceValidationDebounce = Timer(const Duration(milliseconds: 1000), () {
  //     double? p = double.tryParse(value);
  //     if (p != null) {
  //       double fetched = item.fetchedPrice ?? item.price;
  //
  //       if (p > fetched) {
  //         WidgetsBinding.instance.addPostFrameCallback((_) {
  //           item.priceController.text = fetched.toStringAsFixed(1);
  //           item.priceController.selection = TextSelection.fromPosition(
  //             TextPosition(offset: item.priceController.text.length),
  //           );
  //         });
  //       } else {
  //         print(item.salesCount);
  //         print("fabhfahjfadhj");
  //         item.price = p;
  //         item.priceController.text = p.toStringAsFixed(1);
  //         double minAllowedPrice = fetched * 0.80;
  //         if (p < minAllowedPrice) {
  //           if (!discountedPetBottleList.any((e) => e.productId == item.productId)) {
  //             discountedPetBottleList.add(item);
  //           } else {
  //             int index = discountedPetBottleList.indexWhere((e) => e.productId == item.productId);
  //             discountedPetBottleList[index] = item;
  //           }
  //         } else {
  //           discountedPetBottleList.removeWhere((e) => e.productId == item.productId);
  //         }
  //         notifyListeners();
  //       }
  //     }
  //   });
  // }

  void _syncDiscountList(ProductModel item) {
    double fetched = item.fetchedPrice ?? item.price;
    double minAllowedPrice = fetched * 0.80;

    if (item.price < minAllowedPrice) {
      int index = discountedPetBottleList
          .indexWhere((e) => e.productId == item.productId);
      if (index == -1) {
        discountedPetBottleList.add(item);
      } else {
        discountedPetBottleList[index] = item;
      }
    } else {
      discountedPetBottleList.removeWhere((e) => e.productId == item.productId);
    }
  }

  void validateAndSetPetBottlePrice(
      BuildContext context, ProductModel item, String value) {
    _priceValidationDebounce?.cancel();
    _priceValidationDebounce = Timer(const Duration(milliseconds: 1000), () {
      double? p = double.tryParse(value);
      if (p != null) {
        // double fetched = item.fetchedPrice ?? item.price;

        // if (p > fetched) {
        //   WidgetsBinding.instance.addPostFrameCallback((_) {
        //     item.priceController.text = fetched.toStringAsFixed(2);
        //     item.priceController.selection = TextSelection.fromPosition(
        //       TextPosition(offset: item.priceController.text.length),
        //     );
        //   });
        // } else {
        item.price = p;
        if (item.priceController.text != value) {
          item.priceController.text = value;
        }
        _syncDiscountList(item);
        calculateOrderTotalDebounced(context);
        notifyListeners();
        // }
      }
    });
  }

  void validateAndSetPetBottleSalesCount(
      BuildContext context, ProductModel item, int count) {
    item.salesCount = count;
    _syncDiscountList(item);
    calculateOrderTotalDebounced(context);
    notifyListeners();
  }

  /// fetch sales executive routes
  int selectedRouteIndex = -1;
  int selectedHomeRouteIndex = -1;
  String selectedRoute = '';
  String selectedRouteId = '';
  List salesExecutiveRouteDataList = [];
  List addEnquiryRouteList = [];
  List addEnquiryRouteDataList = [];
  int enquirySelectedRoute = -1;
  String homeSelectedRoute = '';
  void selectRouteHome(int index) {
    selectedHomeRouteIndex = index;
    enquirySelectedRoute = index;
    homeSelectedRoute = newRoutesListForSE[index];
    selectedRoute = newRoutesListForSE[index];
    print("selected route: $selectedRoute");

    final routeDataIndex = salesExecutiveRouteDataList.indexWhere((element) =>
        element['ROUTE_NO'].toString().trim().toLowerCase() ==
        selectedRoute.toString().trim().toLowerCase());
    if (routeDataIndex != -1) {
      selectedRouteId =
          salesExecutiveRouteDataList[routeDataIndex]['ROUTE_ID'] ?? '';
    } else {
      selectedRouteId = '';
    }

    notifyListeners();
  }

  bool isLoadingSalesmanStaff = false;
  List<Map<String, String>> salesmanStaffList = [];

  Future<void> fetchSalesmanStaff() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesmanStaff',
      customTag: 'route-$selectedRoute',
    );
    try {
      isLoadingSalesmanStaff = true;
      notifyListeners();

      salesmanStaffList.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? driverId = prefs.getString('staffRouteNew');

      final snapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_ROUTE', arrayContains: selectedRoute)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .get();
      session.trackRead(
          'STAFF_DETAILS', 'route-$selectedRoute', snapshot.docs.length);

      for (var doc in snapshot.docs) {
        salesmanStaffList.add({
          'name': doc['STAFF_NAME'] ?? '',
          'section': doc['SECTION'] ?? '',
        });
      }
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      isLoadingSalesmanStaff = false;
      notifyListeners();
      session.end();
    }
  }

  void selectRouteFromAddEnquiry(int index, {bool notify = true}) {
    enquirySelectedRoute = index;
    selectedRoute = newRoutesListForSE[index];

    final routeDataIndex = salesExecutiveRouteDataList.indexWhere((element) =>
        element['ROUTE_NO'].toString().trim().toLowerCase() ==
        selectedRoute.toString().trim().toLowerCase());
    if (routeDataIndex != -1) {
      selectedRouteId =
          salesExecutiveRouteDataList[routeDataIndex]['ROUTE_ID'] ?? '';
    } else {
      selectedRouteId = '';
    }

    print("ddddddddddddddddddd  $selectedRoute, ID: $selectedRouteId");
    if (notify) {
      notifyListeners();
    }
  }

  Future<void> changeRoute(int index, String region) async {
    selectRouteFromAddEnquiry(index, notify: false);
    await fetchLocation(selectedRoute, region);
    await fetchBuildings(region, selectedRoute, '', fromLoc: true);
    notifyListeners();
  }

  setSalesManEnquiryRoute(String routeNumber) {
    selectedRoute = routeNumber;
    notifyListeners();
  }

  bool get hasSelectedRoute => selectedRoute.trim().isNotEmpty;

  bool isNewLocation() {
    if (!hasSelectedRoute) return true;
    if (isLocationLoading || !hasFetchedLocations) return false;
    if (enquiryCustomerLocationCt.text.trim().isEmpty) return false;
    return !isLocationExists();
  }

  bool isNewBuilding() {
    if (!hasSelectedRoute) return true;
    if (isBuildingLoading || !hasFetchedBuildings) return false;
    if (enquiryCustomerBuildingNameCt.text.trim().isEmpty) return false;
    return !isBuildingExists();
  }

  bool isLocationExists() {
    print(selectedRoute);
    print("selectedRoutrrrrrrre");
    for (final location in locationList) {
      print(location.locationName);
    }
    print("locationList");
    print(enquiryCustomerLocationCt.text.trim().toLowerCase() +
        "frim the controller");
    print("enquiryCustomerLocationCt.text.trim().toLowerCase()");
    final location = enquiryCustomerLocationCt.text.trim().toLowerCase();
    return locationList.any((e) =>
        e.locationName.trim().toLowerCase() == location &&
        (selectedRoute.isEmpty ||
            e.locationRoute.trim().toLowerCase() ==
                selectedRoute.trim().toLowerCase()));
  }

  bool isBuildingExists() {
    final buildingName =
        enquiryCustomerBuildingNameCt.text.trim().toLowerCase();
    final buildingNumber =
        enquiryCustomerBuildingNumberCt.text.trim().toLowerCase();
    return buildingsList.any((e) =>
        e.buildingName.trim().toLowerCase() == buildingName &&
        e.buildingNumber.trim().toLowerCase() == buildingNumber &&
        (selectedRoute.isEmpty ||
            e.buildingRoute.trim().toLowerCase() ==
                selectedRoute.trim().toLowerCase()));
  }

  void setHomeRouteForEnquiryRoute() {
    print(homeSelectedRoute);
    print("homeSelectedRoute");
    int index = newRoutesListForSE.indexWhere((e) => e == homeSelectedRoute);
    if (index != -1) {
      enquirySelectedRoute = index;
      selectedRoute = newRoutesListForSE[index];

      final routeDataIndex = salesExecutiveRouteDataList.indexWhere((element) =>
          element['ROUTE_NO'].toString().trim().toLowerCase() ==
          selectedRoute.toString().trim().toLowerCase());
      if (routeDataIndex != -1) {
        selectedRouteId =
            salesExecutiveRouteDataList[routeDataIndex]['ROUTE_ID'] ?? '';
      } else {
        selectedRouteId = '';
      }

      notifyListeners();
    } else if (newRoutesListForSE.isNotEmpty) {
      enquirySelectedRoute = 0;
      selectedRoute = newRoutesListForSE.first;

      final routeDataIndex = salesExecutiveRouteDataList.indexWhere((element) =>
          element['ROUTE_NO'].toString().trim().toLowerCase() ==
          selectedRoute.toString().trim().toLowerCase());
      if (routeDataIndex != -1) {
        selectedRouteId =
            salesExecutiveRouteDataList[routeDataIndex]['ROUTE_ID'] ?? '';
      } else {
        selectedRouteId = '';
      }

      notifyListeners();
    }
  }

  void selectRoute(int index) {
    selectedRouteIndex = index;
    selectedRoute = addEnquiryRouteList[index];
    if (index < addEnquiryRouteDataList.length) {
      selectedRouteId = addEnquiryRouteDataList[index]['ROUTE_ID'] ?? '';
    }
    notifyListeners();
  }

  void addEnquirySelectRoute(int index) {
    selectedRouteIndex = index;
    selectedRoute = newRoutesListForSE[index];

    final routeDataIndex = salesExecutiveRouteDataList.indexWhere((element) =>
        element['ROUTE_NO'].toString().trim().toLowerCase() ==
        selectedRoute.toString().trim().toLowerCase());
    if (routeDataIndex != -1) {
      selectedRouteId =
          salesExecutiveRouteDataList[routeDataIndex]['ROUTE_ID'] ?? '';
    } else {
      selectedRouteId = '';
    }

    notifyListeners();
  }

  fetchSalesExecutiveRoutes(String staffId,
      {String regionName = "", String userJobRole = ""}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutiveRoutes',
      customTag: 'staff-$staffId',
    );
    addEnquiryRouteList.clear();
    addEnquiryRouteDataList.clear();
    salesExecutiveRouteList.clear();
    salesExecutiveRouteDataList.clear();
    debugPrint("ddjsnfnunfun $staffId");

    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where('REGION_ID', isEqualTo: staffId)
          .get();
      session.trackRead(
          "ROUTES", "regionId-$staffId", querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        List routesList = [];
        List routesDataList = [];

        for (var doc in querySnapshot.docs) {
          Map routeData = doc.data() as Map;
          if (routeData.containsKey('ROUTE_NO')) {
            routesList.add(routeData['ROUTE_NO']);
            routesDataList.add(routeData); // Store complete route data
          }
        }

        // Sort both lists together to maintain index correspondence
        List<Map<String, dynamic>> combinedList = [];
        for (int i = 0; i < routesList.length; i++) {
          combinedList.add(
              {'route_no': routesList[i], 'route_data': routesDataList[i]});
        }

        // Sort by route number
        combinedList.sort((a, b) =>
            b['route_no'].toString().compareTo(a['route_no'].toString()));

        // Separate back into individual lists
        salesExecutiveRouteList =
            combinedList.map((item) => item['route_no']).toList();
        salesExecutiveRouteDataList =
            combinedList.map((item) => item['route_data']).toList();

        addEnquiryRouteList = [...salesExecutiveRouteList];
        addEnquiryRouteDataList = [...salesExecutiveRouteDataList];

        String? jobRole = userJobRole.isNotEmpty
            ? userJobRole
            : (await SharedPreferences.getInstance()).getString('job_role');

        debugPrint("DEBUG_ROUTES: userJobRole parameter = '$userJobRole'");
        debugPrint("DEBUG_ROUTES: evaluated jobRole = '$jobRole'");
        debugPrint(
            "DEBUG_ROUTES: newRoutesListForSE before check = $newRoutesListForSE");

        if (jobRole?.trim().toLowerCase() != 'sales executive') {
          newRoutesListForSE = [...salesExecutiveRouteList];
        }

        debugPrint(
            "DEBUG_ROUTES: newRoutesListForSE after check = $newRoutesListForSE");

        if (salesExecutiveRouteList.isNotEmpty) {
          if (selectedRoute.isNotEmpty) {
            int routeIndex = salesExecutiveRouteList.indexWhere((route) =>
                route.toString().trim().toLowerCase() ==
                selectedRoute.toString().trim().toLowerCase());
            if (routeIndex != -1) {
              enquirySelectedRoute = routeIndex;
              selectedRouteId =
                  salesExecutiveRouteDataList[routeIndex]['ROUTE_ID'] ?? '';
            } else {
              selectedRoute = salesExecutiveRouteList.first;
              enquirySelectedRoute = 0;
              selectedRouteId =
                  salesExecutiveRouteDataList.first['ROUTE_ID'] ?? '';
            }
          } else {
            enquirySelectedRoute = -1;
            selectedRouteId = '';
          }
          selectedHomeRouteIndex = 0;

          // Fetch locations and buildings for this selected route
          if (selectedRoute.isNotEmpty) {
            fetchLocation(selectedRoute, staffId);
            if (regionName.isNotEmpty) {
              fetchBuildings(regionName, selectedRoute, '', fromLoc: true);
            }
          } else {
            isLocationLoading = false;
            isBuildingLoading = false;
            notifyListeners();
          }
        } else {
          isLocationLoading = false;
          isBuildingLoading = false;
          notifyListeners();
          debugPrint("No routes found for region id: $staffId");
        }
      } else {
        isLocationLoading = false;
        isBuildingLoading = false;
        notifyListeners();
        debugPrint("No routes found for region id: $staffId");
      }
    } catch (error) {
      session.trackError(error.toString());
      isLocationLoading = false;
      isBuildingLoading = false;
      notifyListeners();
      debugPrint("Error fetching sales executive routes: $error");
    } finally {
      session.end();
    }
  }

  var outputDateFormat = DateFormat('dd-MM-yyyy');
  var outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm aa');

  /// fetch enquiries
  List<EnquiryModel> enquiriesList = [];
  List<EnquiryModel> filterEnquiriesList = [];
  List<EnquiryModel> followedUpEnquiriesList = [];

  int enquiryStatusCount = 0;

  bool isHomeListLoading = false;
  homeListLoaderOn() {
    isHomeListLoading = true;
    notifyListeners();
  }

  homeListLoaderOff() {
    isHomeListLoading = false;
    notifyListeners();
  }

  Future<void> fetchEnquiries(String userId, String enquiryStatus,
      String regionId, String route, var startDate, var endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchEnquiries',
      customTag: 'status-$enquiryStatus-user-$userId',
    );
    print("enquiryStatus: $enquiryStatus");
    print("start date: $startDate");
    print("end  date: $endDate");
    print("user iddd: $userId");

    homeListLoaderOn();
    isHomeListLoading = true;
    searchController.clear();
    followedUpEnquiriesList.clear();
    filterEnquiriesList.clear();
    enquiriesList.clear();
    enquiryStatusCount = 0;
    notifyListeners();
    List<QueryDocumentSnapshot<Map<String, dynamic>>>? querySnapshot = [];

    try {
      switch (enquiryStatus) {
        case "FOLLOW_UP":
          final followUpSnapShot = await db
              .collection("ENQUIRIES")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
              .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
              .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("FOLLOW_UP_DATE", descending: true)
              .get();
          session.trackRead("ENQUIRIES", "followup-user-$userId",
              followUpSnapShot.docs.length);

          QuerySnapshot<Map<String, dynamic>>? followedUpSnapShot;

          try {
            followedUpSnapShot = await db
                .collection("ENQUIRIES")
                .where("ADDED_BY_ID", isEqualTo: userId)
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
                .where("FOLLOWUP_STATUS_DATE",
                    isGreaterThanOrEqualTo: startDate)
                .where("FOLLOWUP_STATUS_DATE", isLessThanOrEqualTo: endDate)
                .orderBy("FOLLOWUP_STATUS_DATE", descending: true)
                .get();
            session.trackRead("ENQUIRIES", "followedup-status-user-$userId",
                followedUpSnapShot.docs.length);
          } catch (e) {
            print("FOLLOWUP_STATUS_DATE query failed: $e");
            followedUpSnapShot = null;
          }

          final allDocs = [
            ...followUpSnapShot.docs,
            ...(followedUpSnapShot?.docs ?? []),
          ];

          final uniqueDocs = allDocs
              .fold<Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>>(
                  {}, (map, doc) {
                map[doc.id] = doc;
                return map;
              })
              .values
              .toList();

          querySnapshot = uniqueDocs;
          break;
        case "SAVED":
          print(
              "FETCH_ENQUIRIES_DEBUG: userId='$userId', regionId='$regionId', route='$route', startDate='$startDate', endDate='$endDate'");
          try {
            final snap = await db
                .collection("ENQUIRIES")
                .where("ADDED_BY_ID", isEqualTo: userId)
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where("ENQUIRY_STATUS",
                    whereIn: ['SAVED', 'FOLLOW_UP', 'CANCELLED'])
                .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
                .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
                .orderBy("ENQUIRY_DATE", descending: true)
                .get();
            session.trackRead(
                "ENQUIRIES", "saved-user-$userId", snap.docs.length);

            print(
                "FETCH_ENQUIRIES_DEBUG: Query succeeded. Found ${snap.docs.length} documents.");
            querySnapshot = snap.docs;
          } catch (e) {
            print("FETCH_ENQUIRIES_DEBUG: Query failed with error: $e");
            rethrow;
          }
          break;

        case "CUSTOMERS":
          final snap = await db
              .collection("CUSTOMERS")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("ENQUIRY_STATUS", isEqualTo: 'SALE')
              .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("ENQUIRY_DATE", descending: true)
              .get();
          session.trackRead("CUSTOMERS", "sale-user-$userId", snap.docs.length);

          querySnapshot = snap.docs;
          break;

        default:
          final snap = await db
              .collection("ENQUIRIES")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("ENQUIRY_STATUS", isEqualTo: "SALE")
              .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("SALE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("SALE_DATE", descending: true)
              .get();
          session.trackRead("ENQUIRIES", "sale-user-$userId", snap.docs.length);

          querySnapshot = snap.docs;
          break;
      }

      if (querySnapshot.isNotEmpty) {
        searchController.clear();
        filterEnquiriesList.clear();
        enquiriesList.clear();
        enquiryStatusCount = 0;
        for (var element in querySnapshot) {
          try {
            log("Enquiry Doc ID: ${element.id}");
            Map<String, dynamic> map = element.data();
            log("DELIVERY_DAY: ${map['DELIVERY_DAY']}");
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
            int bottleCount = 0;
            int dsrBottlesCount = 0;
            double customerPriceValue = 0.0;
            int sortNumberValue = 0;

            int safeInt(dynamic val) {
              if (val == null) return 0;
              if (val is int) return val;
              if (val is double) return val.toInt();
              if (val is String) return int.tryParse(val) ?? 0;
              return 0;
            }

            double safeDouble(dynamic val) {
              if (val == null) return 0.0;
              if (val is double) return val;
              if (val is int) return val.toDouble();
              if (val is String) return double.tryParse(val) ?? 0.0;
              return 0.0;
            }

            sortNumberValue = safeInt(map["SORT_NUMBER"]);
            dsrBottlesCount = safeInt(map["DSR_BOTTLES"]);
            customerPriceValue = safeDouble(map["CUSTOMER_PRICE"]);

            if (enquiryStatus == "CUSTOMERS" || enquiryStatus == "SALE") {
              bottleCount = dsrBottlesCount;
            } else {
              bottleCount = safeInt(map["REQUIRED_BOTTLES"]);
            }
            enquiriesList.add(EnquiryModel(
              element.id,
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BUILDING_ID"] ?? "",
              sortNumberValue,
              map["CUSTOMER_NAME"] ?? "",
              (map["CUSTOMER_PHONE_NUMBERS"] as List?)?.isNotEmpty == true
                  ? (map["CUSTOMER_PHONE_NUMBERS"] as List)[0].toString()
                  : (map["CUSTOMER_PHONE"] ?? "").toString(),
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
              bottleCount,
              dsrBottlesCount,
              customerPriceValue,
              enquiryDate,
              followUpDate,
              followedUpDate,
              map["WHATSAPP_NUMBER"] ?? "",
              map["DELIVERY_DAY"] is List
                  ? List<dynamic>.from(map["DELIVERY_DAY"])
                  : map["DELIVERY_DAY"] is String &&
                          (map["DELIVERY_DAY"] as String).isNotEmpty
                      ? [map["DELIVERY_DAY"]]
                      : [],
              map["EMAIL_ID"] ?? "",
              map["LOCATION"] ?? "",
              map["STREET_NAME"] ?? "",
              map["MAIN_ROAD"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              "",
              double.tryParse(map["LATITUDE"]?.toString() ?? "") ?? 0.0,
              double.tryParse(map["LONGITUDE"]?.toString() ?? "") ?? 0.0,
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
            ));
          } catch (e) {
            log("Error fetching enquiry: $e");
            continue;
          }
        }

        if (enquiryStatus == "FOLLOW_UP") {
          print("Processing FOLLOW_UP enquiries...");

          // 1️⃣ NOT_VIEWED follow-ups and VIEWED outside date range
          filterEnquiriesList = enquiriesList.where((element) {
            if (element.followUpStatus == "NOT_VIEWED") return true;
            if (element.followUpStatus == "VIEWED") {
              return element.followedUpDate.isBefore(startDate) ||
                  element.followedUpDate.isAfter(endDate);
            }
            return false;
          }).toList();

          // 2️⃣ VIEWED within date range
          followedUpEnquiriesList = enquiriesList.where((element) {
            if (element.followUpStatus == "VIEWED") {
              return element.followedUpDate.compareTo(startDate) >= 0 &&
                  element.followedUpDate.compareTo(endDate) <= 0;
            }
            return false;
          }).toList();

          // 3️⃣ Log for debugging
          print(
              "NOT_VIEWED or VIEWED outside range: ${filterEnquiriesList.length}");
          print("VIEWED within range: ${followedUpEnquiriesList.length}");

          // 4️⃣ Remove duplicates across both lists
          final seenIds = <String>{
            ...followedUpEnquiriesList.map((e) => e.enquiryId)
          };
          filterEnquiriesList = filterEnquiriesList.where((item) {
            if (seenIds.contains(item.enquiryId)) return false;
            seenIds.add(item.enquiryId);
            return true;
          }).toList();

          if (filterEnquiriesList.isEmpty && followedUpEnquiriesList.isEmpty) {
            print("No follow-up enquiries found for the given criteria.");
          }
        } else {
          print("dsjfueifieifefiuefu");
          filterEnquiriesList = List<EnquiryModel>.from(enquiriesList);
        }

        print("hbshvbubduyvbdu ${filterEnquiriesList.length}");
        homeListLoaderOff();
        isHomeListLoading = false;
        notifyListeners();
      } else {
        filterEnquiriesList.clear();
        enquiriesList.clear();
        homeListLoaderOff();
        isHomeListLoading = false;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching enquiries: $e");
      homeListLoaderOff();
      isHomeListLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  TextEditingController homeSearchController = TextEditingController();
  searchEnquiriesList(String item, String status) {
    filterEnquiriesList = enquiriesList
        .where((element) =>
            element.buildingName.toLowerCase().contains(item.toLowerCase()) ||
            element.buildingNumber.toLowerCase().contains(item.toLowerCase()) ||
            element.customerName.toLowerCase().contains(item.toLowerCase()) ||
            element.customerPhone.toString().contains(item.toString()) ||
            element.roomNumber.toString().contains(item) ||
            element.floor.toString().contains(item) ||
            element.route.toLowerCase().contains(item.toLowerCase()))
        .toList();
    if (status == 'Follow-Up') {
      filterEnquiriesList = enquiriesList
          .where((element) => element.followUpStatus == "NOT_VIEWED")
          .where((element) =>
              element.buildingName.toLowerCase().contains(item.toLowerCase()) ||
              element.buildingNumber
                  .toLowerCase()
                  .contains(item.toLowerCase()) ||
              element.customerName.toLowerCase().contains(item.toLowerCase()) ||
              element.customerPhone.toString().contains(item.toString()) ||
              element.roomNumber.toString().contains(item) ||
              element.floor.toString().contains(item) ||
              element.route.toLowerCase().contains(item.toLowerCase()))
          .toList();
      if (followedUpEnquiriesList.isNotEmpty) {
        followedUpEnquiriesList = enquiriesList
            .where((element) => element.followUpStatus == "VIEWED")
            .where((element) =>
                element.buildingName
                    .toLowerCase()
                    .contains(item.toLowerCase()) ||
                element.buildingNumber
                    .toLowerCase()
                    .contains(item.toLowerCase()) ||
                element.customerName
                    .toLowerCase()
                    .contains(item.toLowerCase()) ||
                element.customerPhone.toString().contains(item.toString()) ||
                element.roomNumber.toString().contains(item) ||
                element.floor.toString().contains(item) ||
                element.route.toLowerCase().contains(item.toLowerCase()))
            .toList();
      }
    }

    notifyListeners();
  }

  void clearTextField() {
    filterEnquiriesList = enquiriesList;
    homeSearchController.clear();
    notifyListeners();
  }

  TextEditingController datePickerController = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()));
  clearCalenderController() {
    datePickerController.text = DateFormat('dd-MM-yyyy').format(DateTime.now());
    notifyListeners();
  }

  String homeFromDate = "";
  DateTime? homeFromDateTime = DateTime.now();
  setHomeFromDate(DateTime date) {
    homeToDate = "";
    // homeFromDateTime=date;
    homeFromDateTime = DateTime(date.year, date.month, date.day);
    homeFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String homeToDate = "";
  setHomeToDate(DateTime date) {
    homeToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String enquiryStatusName(String statusName) {
    String text;
    switch (statusName) {
      case "Enquiries":
        text = "SAVED";
        break;
      case "Cancelled":
        text = "SAVED";
        break;
      case "Sales":
        text = "SALE";
        break;
      default:
        text = "FOLLOW_UP";
        break;
    }
    return text;
  }

  /// fetch customer details

  Future<CustomerDetailsModel?> getCustomerDetails(String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDetails',
      customTag: enquiryId,
    );
    debugPrint('Customer enquiry $enquiryId');

    try {
      final docSnapshot = await db.collection('CUSTOMERS').doc(enquiryId).get();
      session.trackRead('CUSTOMERS', enquiryId);
      // final docSnapshot = await db.collection('enquiries_test').doc(enquiryId).get();
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $enquiryId exist');
        try {
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);

          // Fetch coupons from COUPONS subcollection
          try {
            final customerId = customerModel.customerId;
            if (customerId.isNotEmpty) {
              final couponSnapshot = await db
                  .collection('CUSTOMERS')
                  .doc(customerId)
                  .collection('COUPONS')
                  .get();
              session.trackRead('CUSTOMERS/$customerId/COUPONS', 'all');

              if (couponSnapshot.docs.isNotEmpty) {
                Map<String, dynamic> couponsMap = {};
                for (var doc in couponSnapshot.docs) {
                  couponsMap[doc.id] = CouponModel.fromJson(doc.data());
                }
                customerModel = customerModel.copyWith(coupons: couponsMap);
                debugPrint(
                    'Fetched ${couponSnapshot.docs.length} coupons from subcollection');
              }
            }
          } catch (e) {
            debugPrint('Error fetching coupons subcollection: $e');
          }

          return customerModel;
        } catch (e) {
          debugPrint("${e}wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $enquiryId does not exist');
        return null;
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
    return null;
  }

  // Add to lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart

  String _customerVatType = 'INCLUDING'; // Default value

  String get customerVatType => _customerVatType;

  void updateCustomerVatType(String type) {
    _customerVatType = type;
    notifyListeners();
  }

  Future<CustomerDetailsModel?> getCustomerDetailsFromEnquiriesDepositPrice(
      String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDetailsFromEnquiriesDepositPrice',
      customTag: enquiryId,
    );
    debugPrint('Customer enquiryid $enquiryId');
    try {
      final docSnapshot = await db.collection('ENQUIRIES').doc(enquiryId).get();
      session.trackRead('ENQUIRIES', enquiryId);
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $enquiryId exist');
        try {
          final data = docSnapshot.data();
          log("Customer Data: ${data?['PRODUCTS']}");
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);
          // customerModel = customerModel.copyWith(products: {});

          // Fetch coupons from COUPONS subcollection
          try {
            final customerId = customerModel.customerId;
            if (customerId.isNotEmpty) {
              final couponSnapshot = await db
                  .collection('CUSTOMERS')
                  .doc(customerId)
                  .collection('COUPONS')
                  .get();
              session.trackRead('CUSTOMERS/$customerId/COUPONS', 'all');

              if (couponSnapshot.docs.isNotEmpty) {
                Map<String, dynamic> couponsMap = {};
                for (var doc in couponSnapshot.docs) {
                  couponsMap[doc.id] = CouponModel.fromJson(doc.data());
                }
                customerModel = customerModel.copyWith(coupons: couponsMap);
                debugPrint(
                    'Fetched ${couponSnapshot.docs.length} coupons from subcollection');
              }
            }
          } catch (e) {
            debugPrint('Error fetching coupons subcollection: $e');
          }

          log("Customer Model: ${customerModel.products.length}");

          return customerModel;
        } catch (e) {
          debugPrint("${e}wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $enquiryId does not exist');
        return null;
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
    return null;
  }

  bool updatePetBottleLoader = false;

  Future<void> updatePendingProductPrices({
    required String custId,
    required String docId,
    required List<DiscountedProductModel> products,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updatePendingProductPrices',
      customTag: 'doc-$docId-cust-$custId',
    );
    try {
      updatePetBottleLoader = true;
      notifyListeners();

      Map<String, Map<String, dynamic>> enquiryProductsMap = {
        for (var petBottle in products)
          petBottle.productName: {
            'PRODUCT_ID': petBottle.productId,
            'NAME': petBottle.productName,
            'PRICE': double.tryParse(petBottle.priceController.text) ??
                petBottle.productPrice,
            'PLAN': petBottle.plan,
            'QUANTITY': petBottle.count,
            'CATEGORY': 'Pet Bottles',
          }
      };

      Map<String, Map<String, dynamic>> productsMap = {
        for (var product in products)
          product.productId: {
            "PRODUCT_ID": product.productId,
            "PRODUCT_NAME": product.productName,
            "ACTUAL_PRICE": product.actualPrice,
            "PRODUCT_PRICE": double.tryParse(product.priceController.text) ??
                product.productPrice,
            "DISCOUNT_AMOUNT": product.actualPrice -
                (double.tryParse(product.priceController.text) ??
                    product.productPrice),
            "DISCOUNT_PERCENTAGE": product.actualPrice > 0
                ? (((product.actualPrice -
                                (double.tryParse(
                                        product.priceController.text) ??
                                    product.productPrice)) /
                            product.actualPrice) *
                        100)
                    .toStringAsFixed(2)
                : "0",
            "COUNT": product.count,
            "TOTAL_EDITED_AMOUNT":
                (double.tryParse(product.priceController.text) ??
                        product.productPrice) *
                    product.count,
            "TOTAL_ACTUAL_AMOUNT": product.actualPrice * product.count,
          }
      };

      await db.collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS").doc(docId).set({
        "PRODUCTS": productsMap,
      }, SetOptions(merge: true));
      session.trackWrite("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);

      await db.collection("ENQUIRIES").doc(docId).set({
        "PRODUCTS": enquiryProductsMap,
      }, SetOptions(merge: true));
      session.trackWrite("ENQUIRIES", docId);

      debugPrint("Updated prices for doc: $docId");

      await fetchPetBottleDiscountByCustomerId(
        custId,
      );
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error updating product prices: $e");
      updatePetBottleLoader = false;
      notifyListeners();
    } finally {
      session.end();
      updatePetBottleLoader = false;
      notifyListeners();
    }
  }

  bool deletePetBottleLoader = false;

  Future<void> deletePendingProduct({
    required String docId,
    required String customerId,
    required String productId,
    required String productName,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'deletePendingProduct',
      customTag: 'doc-$docId',
    );
    try {
      deletePetBottleLoader = true;
      notifyListeners();
      await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .doc(docId)
          .update({
        "PRODUCTS.$productId": FieldValue.delete(),
      });
      session.trackWrite("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);

      await db.collection("ENQUIRIES").doc(docId).update(
        {
          "PRODUCTS.$productName": FieldValue.delete(),
        },
      );
      session.trackWrite("ENQUIRIES", docId);

      fetchPetBottleDiscountByCustomerId(customerId);
      // pendingPetBottleDiscount?.products.removeWhere((e)=>e.productId == productId);
    } catch (e) {
      session.trackError(e.toString());
      deletePetBottleLoader = false;
      notifyListeners();
      debugPrint("Error deleting product: $e");
    } finally {
      session.end();
      deletePetBottleLoader = false;
      notifyListeners();
    }
  }

  Future<void> deleteApprovedProduct({
    required String docId,
    required String customerId,
    required String productId,
    required String productName,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'deleteApprovedProduct',
      customTag: 'doc-$docId',
    );
    try {
      deletePetBottleLoader = true;
      notifyListeners();
      await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .doc(docId)
          .update({
        "PRODUCTS.$productId": FieldValue.delete(),
      });
      session.trackWrite("PETBOTTLE_PRICE_DISCOUNT_APPROVALS", docId);
      await db.collection("ENQUIRIES").doc(docId).update({
        "PRODUCTS.$productName": FieldValue.delete(),
      });
      session.trackWrite("ENQUIRIES", docId);
      fetchPetBottleDiscountByCustomerId(customerId);
      // approvedPetBottleDiscount?.products.removeWhere((e)=>e.productId == productId);
    } catch (e) {
      session.trackError(e.toString());
      deletePetBottleLoader = false;
      notifyListeners();
      debugPrint("Error deleting product: $e");
    } finally {
      session.end();
      deletePetBottleLoader = false;
      notifyListeners();
    }
  }

  Future<CustomerDetailsModel?> getCustomerDetailsFromEnquiries(
      String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDetailsFromEnquiries',
      customTag: enquiryId,
    );
    debugPrint('Customer enquiryid $enquiryId');
    try {
      final docSnapshot = await db.collection('ENQUIRIES').doc(enquiryId).get();
      session.trackRead('ENQUIRIES', enquiryId);
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $enquiryId exist');
        try {
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);

          // Fetch coupons from COUPONS subcollection
          try {
            final customerId = customerModel.customerId;
            if (customerId.isNotEmpty) {
              final couponSnapshot = await db
                  .collection('CUSTOMERS')
                  .doc(customerId)
                  .collection('COUPONS')
                  .get();
              session.trackRead('CUSTOMERS/$customerId/COUPONS', 'all');

              if (couponSnapshot.docs.isNotEmpty) {
                Map<String, dynamic> couponsMap = {};
                for (var doc in couponSnapshot.docs) {
                  couponsMap[doc.id] = CouponModel.fromJson(doc.data());
                }
                customerModel = customerModel.copyWith(coupons: couponsMap);
                debugPrint(
                    'Fetched ${couponSnapshot.docs.length} coupons from subcollection');
              }
            }
          } catch (e) {
            debugPrint('Error fetching coupons subcollection: $e');
          }

          return customerModel;
        } catch (e) {
          debugPrint("${e}wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $enquiryId does not exist');
        return null;
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
    return null;
  }

  Future<CustomerDetailsModel?> getCustomerDetailsFromCustomers(
      String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDetailsFromCustomers',
      customTag: customerId,
    );
    debugPrint('Customer enquiryid $customerId');
    try {
      final docSnapshot =
          await db.collection('CUSTOMERS').doc(customerId).get();
      session.trackRead('CUSTOMERS', customerId);
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $customerId exist');
        try {
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);

          // Fetch coupons from COUPONS subcollection
          try {
            final couponSnapshot = await db
                .collection('CUSTOMERS')
                .doc(customerId)
                .collection('COUPONS')
                .get();
            session.trackRead('CUSTOMERS/$customerId/COUPONS', 'all');

            if (couponSnapshot.docs.isNotEmpty) {
              Map<String, dynamic> couponsMap = {};
              for (var doc in couponSnapshot.docs) {
                couponsMap[doc.id] = CouponModel.fromJson(doc.data());
              }
              customerModel = customerModel.copyWith(coupons: couponsMap);
              debugPrint(
                  'Fetched ${couponSnapshot.docs.length} coupons from subcollection');
            }
          } catch (e) {
            debugPrint('Error fetching coupons subcollection: $e');
          }

          return customerModel;
        } catch (e) {
          debugPrint("${e}wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone $customerId does not exist');
        return null;
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
    return null;
  }

  double customerAverageConsumption = 0.0;

  Future<double> weeklyAverageConsumption(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'weeklyAverageConsumption',
      customTag: customerId,
    );
    print('Fetching weekly average consumption for: $customerId');
    customerAverageConsumption = 0.0;
    try {
      // 1️⃣ Sum up all FILLED_FIVE_GALLON_BOTTLE values for this customer
      final totalAggSnap = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      session.trackRead('BILLS', 'aggregate-sum-$customerId');

      final totalBottles =
          totalAggSnap.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toDouble() ?? 0.0;

      print("Total bottles filled: $totalBottles");
      if (totalBottles == 0.0) {
        print("No bottles found for this customer.");
        return 0.0;
      }

      // 2️⃣ Count how many bills had FILLED_FIVE_GALLON_BOTTLE > 0
      final countAggSnap = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
          .aggregate(count())
          .get();
      session.trackRead('BILLS', 'aggregate-count-$customerId');

      final deliveryCount = countAggSnap.count ?? 0;
      print("Delivery count (non-zero bottles): $deliveryCount");
      if (deliveryCount == 0) {
        print("No valid deliveries found for this customer.");
        return 0.0;
      }

      // 3️⃣ Calculate average
      customerAverageConsumption = totalBottles / deliveryCount;

      print("Average consumption per delivery: $customerAverageConsumption");
    } catch (e, st) {
      session.trackError(e.toString());
      print("Error in weeklyAverageConsumption: $e");
      print(st);
    } finally {
      session.end();
    }

    notifyListeners();
    return customerAverageConsumption;
  }

  int noOfCouponsInBills = 0;
  double cashInBills = 0;
  double cardInBills = 0;
  double bankAmountInBills = 0;
  String bankTypeInBills = '';
  String cardTypeInBills = '';
  Future<void> getCouponWiseSaleDetails(String customerID,
      {String enquiryId = ""}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCouponWiseSaleDetails',
      customTag: customerID,
    );
    try {
      QuerySnapshot query = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerID)
          .get();
      session.trackRead(
          'BILLS', 'query-by-customer-$customerID', query.docs.length);

      if (query.docs.isEmpty) {
        noOfCouponsInBills = 0;
        cashInBills = 0;
        cardInBills = 0;
        bankAmountInBills = 0;
        bankTypeInBills = '';
        cardTypeInBills = '';
        notifyListeners();
        return;
      }

      DocumentSnapshot? targetDoc;
      if (enquiryId.isNotEmpty) {
        for (var doc in query.docs) {
          if (doc.id == enquiryId || doc.id.endsWith("_$enquiryId")) {
            targetDoc = doc;
            break;
          }
        }
      }

      if (targetDoc == null) {
        List<QueryDocumentSnapshot> docs = List.from(query.docs);
        docs.sort((a, b) {
          var aDate = a.get('ADDED_BY_DATE');
          var bDate = b.get('ADDED_BY_DATE');
          if (aDate is Timestamp && bDate is Timestamp) {
            return bDate.compareTo(aDate);
          }
          return 0;
        });
        targetDoc = docs.first;
      }

      int totalCouponsUsed = 0;
      double totalCash = 0;
      double totalCard = 0;
      double totalBank = 0;
      String totalBankType = '';

      final data = targetDoc.data() as Map<String, dynamic>;

      // SAFELY READ CASH
      var cashRaw = data['CASH'];
      totalCash = _safeToDouble(cashRaw);

      // SAFELY READ CARD
      var cardRaw = data['CARD'];
      totalCard = _safeToDouble(cardRaw);

      var bankRaw = data['BANK_AMOUNT'];
      totalBank = _safeToDouble(bankRaw);

      var bankTypeRaw = data['BANK_TYPE'];
      totalBankType =
          (bankTypeRaw is Map) ? (bankTypeRaw['TYPE'] ?? '').toString() : '';

      var cardTypeRaw = data['CARD_TYPE'];
      String totalCardType =
          (cardTypeRaw is Map) ? (cardTypeRaw['TYPE'] ?? '').toString() : '';

      // Coupon details
      final List<dynamic> couponDetails = data["COUPON_DETAILS"] ?? [];
      for (var item in couponDetails) {
        totalCouponsUsed += (item["redeemed_count"] ?? 0) as int;
      }

      noOfCouponsInBills = totalCouponsUsed;
      cashInBills = totalCash;
      cardInBills = totalCard;
      bankAmountInBills = totalBank;
      bankTypeInBills = totalBankType;
      cardTypeInBills = totalCardType;

      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error in getCouponWiseSaleDetails: $e");
      noOfCouponsInBills = 0;
      cashInBills = 0;
      cardInBills = 0;
      bankAmountInBills = 0;
      bankTypeInBills = '';
      cardTypeInBills = '';
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// 🔥 Universal safe converter for Firestore values
  double _safeToDouble(dynamic value) {
    if (value == null) return 0;

    if (value is double) return value;
    if (value is int) return value.toDouble();

    // If string (ex: "12.5", "0", "")
    if (value is String) {
      if (value.trim().isEmpty) return 0;
      return double.tryParse(value.trim()) ?? 0;
    }

    // Any other unexpected type
    return 0;
  }

  /// fetch foc request status
  String focRequestStatus = "";
  int approvedFocBottles = 0;
  int numberOfFocBottles = 0;
  StreamSubscription? focSubscription;

  /// Marketing FOC
  String marketingFocRequestStatus = "";
  int approvedMarketingFocBottles = 0;
  int numberOfMarketingFocBottles = 0;
  StreamSubscription? marketingFocSubscription;

  /// Price Approval
  String priceApprovalStatus = "";
  double rejectedCustomerPrice = 0.0;
  double revertedRegionPrice = 0.0;
  StreamSubscription? priceApprovalSubscription;

  /// Pet Bottle FOC
  String petBottleFocRequestStatus = "";
  Map<String, dynamic>? petBottleFocProducts;
  Map<String, dynamic>? petBottleDiscountProducts;
  StreamSubscription? petBottleFocSubscription;

  // Lists for Recent Requests
  List<Map<String, dynamic>> focRequestsList = [];
  List<Map<String, dynamic>> marketingFocRequestsList = [];
  List<Map<String, dynamic>> priceApprovalRequestsList = [];

  Future<void> fetchFocRequestStatus(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFocRequestStatus',
      customTag: customerId,
    );
    // Cancel previous subscription if exists
    focSubscription?.cancel();
    focRequestsList.clear();
    final completer = Completer<void>();
    focSubscription = db
        .collection("FOC_REQUESTS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .orderBy("ADDED_DATE", descending: true)
        .snapshots()
        .listen((querySnapshot) {
      focRequestsList = querySnapshot.docs.map((doc) => doc.data()).toList();
      if (querySnapshot.docs.isNotEmpty) {
        final Map<String, dynamic> map = querySnapshot.docs.first.data();

        numberOfFocBottles = map["NUMBER_OF_BOTTLES"] ?? 0;
        approvedFocBottles = map["APPROVED_FOC_BOTTLES"] ?? 0;
        focRequestStatus = map["STATUS"] ?? "";
      } else {
        numberOfFocBottles = 0;
        approvedFocBottles = 0;
        focRequestStatus = "";
      }
      print(focRequestsList);
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    }, onError: (e) {
      session.trackError(e.toString());
      print("Error listening to FOC request status: $e");
      focRequestsList = [];
      numberOfFocBottles = 0;
      approvedFocBottles = 0;
      focRequestStatus = "";
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    });
    session.trackRead('FOC_REQUESTS', 'stream-$customerId');
    await completer.future;
    session.end();
  }

  Future<void> fetchMarketingFocRequestStatus(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMarketingFocRequestStatus',
      customTag: customerId,
    );
    // Cancel previous subscription if exists
    marketingFocSubscription?.cancel();
    final completer = Completer<void>();
    marketingFocSubscription = db
        .collection("MARKETING_FOC_REQUESTS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .orderBy("ADDED_DATE", descending: true)
        .snapshots()
        .listen((querySnapshot) {
      marketingFocRequestsList =
          querySnapshot.docs.map((doc) => doc.data()).toList();
      if (querySnapshot.docs.isNotEmpty) {
        final Map<String, dynamic> map = querySnapshot.docs.first.data();

        numberOfMarketingFocBottles = map["NUMBER_OF_BOTTLES"] ?? 0;

        if (map.containsKey("APPROVED_MARKETING_FOC_BOTTLES")) {
          approvedMarketingFocBottles =
              map["APPROVED_MARKETING_FOC_BOTTLES"] ?? 0;
        } else {
          approvedMarketingFocBottles = map["APPROVED_FOC_BOTTLES"] ?? 0;
        }

        marketingFocRequestStatus = map["STATUS"] ?? "";
      } else {
        numberOfMarketingFocBottles = 0;
        approvedMarketingFocBottles = 0;
        marketingFocRequestStatus = "";
      }
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    }, onError: (e) {
      session.trackError(e.toString());
      print("Error listening to Marketing FOC request status: $e");
      marketingFocRequestsList = [];
      numberOfMarketingFocBottles = 0;
      approvedMarketingFocBottles = 0;
      marketingFocRequestStatus = "";
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    });
    session.trackRead('MARKETING_FOC_REQUESTS', 'stream-$customerId');
    await completer.future;
    session.end();
  }

  // Future<void> fetchPetBottleFocStatus(String customerId) async {
  //   print(customerId);
  //   print("customerId");
  //   // Cancel previous subscription if exists
  //   petBottleFocSubscription?.cancel();
  //   final completer = Completer<void>();
  //   petBottleFocSubscription = db
  //       .collection("PETBOTTLE_FOC_REQUESTS")
  //       .where("CUSTOMER_ID", isEqualTo: customerId)
  //       .orderBy("ADDED_DATE", descending: true)
  //       .snapshots()
  //       .listen((querySnapshot) {
  //     if (querySnapshot.docs.isNotEmpty) {
  //       final Map<String, dynamic> map = querySnapshot.docs.first.data();
  //       petBottleFocRequestStatus = map["STATUS"] ?? "";
  //       petBottleFocProducts =
  //           map["PET_BOTTLE_PRODUCTS"] as Map<String, dynamic>?;
  //     } else {
  //       petBottleFocRequestStatus = "";
  //       petBottleFocProducts = null;
  //     }
  //     notifyListeners();
  //     if (!completer.isCompleted) completer.complete();
  //   }, onError: (e) {
  //     print("Error listening to Pet Bottle FOC request status: $e");
  //     petBottleFocRequestStatus = "";
  //     petBottleFocProducts = null;
  //     notifyListeners();
  //     if (!completer.isCompleted) completer.complete();
  //   });
  //   await completer.future;
  // }
  Future<void> fetchPetBottleFocStatus(String customerId,
      {String? enquiryId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottleFocStatus',
      customTag: customerId.isNotEmpty ? customerId : (enquiryId ?? ''),
    );
    petBottleFocSubscription?.cancel();
    final completer = Completer<void>();

    Query query = db.collection("PETBOTTLE_FOC_REQUESTS");
    if (customerId.isNotEmpty) {
      query = query.where("CUSTOMER_ID", isEqualTo: customerId);
    } else if (enquiryId != null && enquiryId.isNotEmpty) {
      query = query.where("ENQUIRY_ID", isEqualTo: enquiryId);
    } else {
      petBottleFocRequestStatus = "";
      petBottleFocProducts = null;
      notifyListeners();
      return;
    }

    petBottleFocSubscription = query.snapshots().listen((querySnapshot) async {
      List<DocumentSnapshot> docs = querySnapshot.docs.toList();

      if (docs.isEmpty &&
          enquiryId != null &&
          enquiryId.isNotEmpty &&
          customerId.isNotEmpty) {
        try {
          final fallbackSnap = await db
              .collection("PETBOTTLE_FOC_REQUESTS")
              .where("ENQUIRY_ID", isEqualTo: enquiryId)
              .get();
          docs = fallbackSnap.docs.toList();
        } catch (e) {
          print("Error in fallback pet bottle FOC query: $e");
        }
      }

      if (docs.isNotEmpty) {
        docs.sort((a, b) {
          final aData = a.data() as Map<String, dynamic>;
          final bData = b.data() as Map<String, dynamic>;
          final aMilli = aData["ADDED_DATE_MILLI"] as num? ?? 0;
          final bMilli = bData["ADDED_DATE_MILLI"] as num? ?? 0;
          return bMilli.compareTo(aMilli);
        });

        final Map<String, dynamic> map =
            docs.first.data() as Map<String, dynamic>;
        petBottleFocRequestStatus = map["STATUS"] ?? "";
        petBottleFocProducts =
            map["PET_BOTTLE_PRODUCTS"] as Map<String, dynamic>?;
      } else {
        petBottleFocRequestStatus = "";
        petBottleFocProducts = null;
      }
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    }, onError: (e) {
      session.trackError(e.toString());
      print("Error listening to Pet Bottle FOC request status: $e");
      petBottleFocRequestStatus = "";
      petBottleFocProducts = null;
      notifyListeners();
      if (!completer.isCompleted) completer.complete();
    });
    session.trackRead('PETBOTTLE_FOC_REQUESTS', 'stream-$customerId');
    await completer.future;
    session.end();
  }

  Future<void> fetchPetBottleDiscountProducts(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottleDiscountProducts',
      customTag: customerId,
    );
    try {
      final snapshot = await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .orderBy("ADDED_BY_DATE_MILLIS", descending: true)
          .limit(1)
          .get();
      session.trackRead('PETBOTTLE_PRICE_DISCOUNT_APPROVALS',
          'query-$customerId', snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        petBottleDiscountProducts = null;
        notifyListeners();
        return;
      }

      final map = snapshot.docs.first.data();
      petBottleDiscountProducts = map["PRODUCTS"] as Map<String, dynamic>?;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      petBottleDiscountProducts = null;
      notifyListeners();
      debugPrint("fetchPetBottleDiscountProducts error: $e");
    } finally {
      session.end();
    }
  }

  void fetchPriceApprovalStatus(String customerId, String enquiryId) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPriceApprovalStatus',
      customTag: customerId,
    );
    print("customer id " + customerId);
    print("customeaaaaaaaaaaaaaaaaaaaaaaaaaar id " + customerId);
    // Cancel previous subscription if exists
    priceApprovalSubscription?.cancel();

    priceApprovalSubscription = db
        .collection("WATER_PRICE_DISCOUNT_APPROVALS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .orderBy("ADDED_DATE", descending: true)
        .snapshots()
        .listen((querySnapshot) {
      priceApprovalRequestsList =
          querySnapshot.docs.map((doc) => doc.data()).toList();
      if (querySnapshot.docs.isNotEmpty) {
        var map = querySnapshot.docs.first.data();

        priceApprovalStatus = map["APPROVAL_STATUS"] ?? "";
        rejectedCustomerPrice =
            (map["REJECTED_CUSTOMER_PRICE"] as num? ?? 0.0).toDouble();
        revertedRegionPrice = (map["CUSTOMER_PRICE"] as num? ?? 0.0).toDouble();

        print("Price Approval Status Updated: $priceApprovalStatus");
      } else {
        priceApprovalStatus = "";
        rejectedCustomerPrice = 0.0;
        revertedRegionPrice = 0.0;
      }
      notifyListeners();
    }, onError: (e) {
      session.trackError(e.toString());
      print("Error listening to Price Approval status: $e");
      priceApprovalRequestsList = [];
      priceApprovalStatus = "";
      notifyListeners();
    });
    session.trackRead('WATER_PRICE_DISCOUNT_APPROVALS', 'stream-$customerId');
    session.end();
  }

// Don't forget to cancel when not needed (like in dispose)

  updateNotRequiredFollowup(CustomerDetailsModel enquiryData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateNotRequiredFollowup',
      customTag: enquiryData.enquiryId,
    );
    try {
      // filterEnquiriesList.removeWhere((element)=>element.enquiryId==enquiryData.enquiryId);
      filterEnquiriesList
          .removeWhere((element) => element.enquiryId == enquiryData.enquiryId);
      followedUpEnquiriesList
          .removeWhere((element) => element.enquiryId == enquiryData.enquiryId);
      print("ssssssssssssssssssss :${enquiryData.enquiryId} ");
      db.collection("ENQUIRIES").doc(enquiryData.enquiryId).set({
        "ENQUIRY_STATUS": "NOT_REQUIRED",
        "NOT_REQUIRED_DATE": DateTime.now(),
        "NOT_REQUIRED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
      }, SetOptions(merge: true));
      session.trackWrite('ENQUIRIES', enquiryData.enquiryId);
      // db.collection("CUSTOMERS").doc(enquiryData.customerId).set({"ENQUIRY_STATUS":"NOT_REQUIRED","NOT_REQUIRED_DATE":DateTime.now(),"NOT_REQUIRED_DATE_MILLI":DateTime.now().millisecondsSinceEpoch,},SetOptions(merge: true));
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  bool isNotFollowUp = false;
  setFollowupNotRequired(bool value) {
    isNotFollowUp = value;
    print("vagagggggdggdgdg : $value");
    notifyListeners();
  }

  List<PetBottleDiscountModel> petBottleDiscountApprovalList = [];
  PetBottleDiscountModel? selectedPetBottleDiscount;
  PetBottleDiscountModel? pendingPetBottleDiscount;
  PetBottleDiscountModel? approvedPetBottleDiscount;
  PetBottleDiscountModel? rejectedPetBottleDiscount;

  Future<void> fetchPetBottleDiscountByCustomerId(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottleDiscountByCustomerId',
      customTag: customerId,
    );
    try {
      selectedPetBottleDiscount = null;
      pendingPetBottleDiscount = null;
      approvedPetBottleDiscount = null;
      rejectedPetBottleDiscount = null;
      notifyListeners();

      final QuerySnapshot snapshot = await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .limit(1)
          .get();
      session.trackRead('PETBOTTLE_PRICE_DISCOUNT_APPROVALS',
          'query-$customerId', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        final data = snapshot.docs.first.data() as Map<String, dynamic>;

        /// Full model with all products (no status filter)
        selectedPetBottleDiscount = PetBottleDiscountModel.fromMap(data, '');

        /// Categorized by status
        final pending = PetBottleDiscountModel.fromMap(data, 'PENDING');
        final approved = PetBottleDiscountModel.fromMap(data, 'APPROVED');
        final rejected = PetBottleDiscountModel.fromMap(data, 'REJECTED');

        if (pending.products.isNotEmpty) pendingPetBottleDiscount = pending;
        if (approved.products.isNotEmpty) approvedPetBottleDiscount = approved;
        if (rejected.products.isNotEmpty) rejectedPetBottleDiscount = rejected;

        debugPrint("Fetched discount for $customerId");
        debugPrint(
            "PENDING products: ${pendingPetBottleDiscount?.products.length ?? 0}");
        debugPrint(
            "APPROVED products: ${approvedPetBottleDiscount?.products.length ?? 0}");
        debugPrint(
            "REJECTED products: ${rejectedPetBottleDiscount?.products.length ?? 0}");
      } else {
        debugPrint("No discount found for $customerId");
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error fetching pet bottle discount: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  /// agreement receipt

  bool isDownloading = false;

  downloadLoaderOn() {
    isDownloading = true;
    notifyListeners();
  }

  downloadLoaderOff() {
    isDownloading = false;
    notifyListeners();
  }

  bool viewAgreement = false;
  isViewAgreement(bool value) {
    viewAgreement = value;
    notifyListeners();
  }

  bool viewInvoice = false;
  isViewInvoice(bool value) {
    viewInvoice = value;
    notifyListeners();
  }

  bool isDownloadinginvoice = false;

  downloadInvoiceLoaderOn() {
    isDownloadinginvoice = true;
    notifyListeners();
  }

  downloadInvoiceLoaderOff() {
    isDownloadinginvoice = false;
    notifyListeners();
  }

  /// fetch customers
  List<EnquiryModel> customersList = [];
  List<EnquiryModel> filterCustomersList = [];
  bool isLoadingCustomers = false;
  loadingCustomersOn() {
    isLoadingCustomers = true;
    notifyListeners();
  }

  loadingCustomersOff() {
    isLoadingCustomers = false;
    notifyListeners();
  }

  Future<void> repairCustomerDatesInBatches() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'repairCustomerDatesInBatches',
    );
    try {
      print("🚀 Starting Batch Cleanup...");

      // 1. Get all documents from the CUSTOMERS collection
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection("CUSTOMERS").get();
      session.trackRead('CUSTOMERS', 'all', snapshot.docs.length);

      WriteBatch batch = FirebaseFirestore.instance.batch();
      int operationCount = 0; // Tracks operations in current batch (Max 500)
      int totalFixed = 0; // Tracks total docs changed
      int totalProcessed = 0; // Tracks progress through the list

      for (var doc in snapshot.docs) {
        totalProcessed++;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        bool needsFix = false;

        // --- LOGIC: Identify if this document needs a fix ---
        if (data.containsKey("INACTIVE_DATE")) {
          var rawValue = data["INACTIVE_DATE"];

          if (rawValue == "") {
            print(
                "Batch Progress: $totalProcessed/${snapshot.docs.length} | ID: ${doc.id} | Action: DELETE EMPTY STRING");
            batch.update(doc.reference, {"INACTIVE_DATE": FieldValue.delete()});
            needsFix = true;
          } else if (rawValue is String) {
            DateTime? parsed = DateTime.tryParse(rawValue);
            if (parsed != null) {
              print(
                  "Batch Progress: $totalProcessed/${snapshot.docs.length} | ID: ${doc.id} | Action: CONVERT STRING TO TIMESTAMP");
              batch.update(
                  doc.reference, {"INACTIVE_DATE": Timestamp.fromDate(parsed)});
              needsFix = true;
            } else {
              // If it's a weird string like "N/A" or "unknown", we delete it to keep data clean
              print(
                  "Batch Progress: $totalProcessed/${snapshot.docs.length} | ID: ${doc.id} | Action: DELETE INVALID STRING ('$rawValue')");
              batch.update(
                  doc.reference, {"INACTIVE_DATE": FieldValue.delete()});
              needsFix = true;
            }
          }
        }

        // --- BATCH MANAGEMENT ---
        if (needsFix) {
          operationCount++;
          totalFixed++;

          // Firestore limit is 500 operations per batch
          if (operationCount >= 490) {
            print("💾 Committing batch of 500 operations...");
            await batch.commit();
            batch = FirebaseFirestore.instance.batch(); // Start a new batch
            operationCount = 0;
          }
        }
      }

      // Commit any remaining operations in the last batch
      if (operationCount > 0) {
        print("💾 Committing final batch...");
        await batch.commit();
      }

      print("✅ Done! Processed $totalProcessed docs. Fixed $totalFixed docs.");
      session.trackWrite('CUSTOMERS', 'batch-fix-$totalFixed');
    } catch (e) {
      session.trackError(e.toString());
      print("❌ Critical Error during batch cleanup: $e");
    } finally {
      session.end();
    }
  }

  fetchCustomers(
    dynamic startDate,
    dynamic endDate,
    String fromWhere,
    String userId,
    String route,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomers',
      customTag: 'route-$route',
    );
    try {
      loadingCustomersOn();
      customersList.clear();
      filterCustomersList.clear();

      QuerySnapshot querySnapshot;

      // --- 1. FIRESTORE QUERY PHASE ---
      switch (fromWhere) {
        case "Referral":
          querySnapshot = await db
              .collection("CUSTOMERS")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("SALE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("SALE_DATE", descending: true)
              .get();
          break;

        case "Inactive":
          // UPDATED: Now filters by INACTIVE_DATE directly in the query
          querySnapshot = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_STATUS", isEqualTo: "INACTIVE")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("INACTIVE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("INACTIVE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("INACTIVE_DATE", descending: true)
              .get();
          break;
        default:
          querySnapshot = await db
              .collection("CUSTOMERS")
              .where("ADDED_BY_ID", isEqualTo: userId)
              .where("ROUTE_NUMBER", isEqualTo: route)
              .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
              .where("SALE_DATE", isLessThanOrEqualTo: endDate)
              .orderBy("SALE_DATE", descending: true)
              .get();
          break;
      }
      session.trackRead(
          'CUSTOMERS', 'query-$fromWhere-$route', querySnapshot.docs.length);

      // --- 2. DATA PROCESSING PHASE ---
      if (querySnapshot.docs.isNotEmpty) {
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          // Helper to convert Timestamps to DateTime safely
          DateTime getDateTime(String key) {
            if (map[key] != null && map[key] is Timestamp) {
              return (map[key] as Timestamp).toDate();
            }
            return DateTime.now();
          }

          customersList.add(EnquiryModel(
            map["ENQUIRY_ID"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["SORT_NUMBER"] ?? 0,
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            element.id,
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
            map["DSR_BOTTLES"] ?? 0,
            map["DSR_BOTTLES"] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            getDateTime('ENQUIRY_DATE'),
            getDateTime('FOLLOW_UP_DATE'),
            getDateTime('FOLLOWUP_STATUS_DATE'),
            map["WHATSAPP_NUMBER"] ?? "",
            map["DELIVERY_DAY"] ?? "",
            map["EMAIL_ID"] ?? "",
            map["LOCATION"] ?? "",
            map["STREET_NAME"] ?? "",
            map["MAIN_ROAD"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            "",
            double.tryParse(map["LATITUDE"]?.toString() ?? "") ?? 0.0,
            double.tryParse(map["LONGITUDE"]?.toString() ?? "") ?? 0.0,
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
          ));
        }
        filterCustomersList = List<EnquiryModel>.from(customersList);
      }

      loadingCustomersOff();
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error: $e");
      loadingCustomersOff();
    } finally {
      session.end();
    }
  }

  String _selectedContainer = "";
  String get selectedContainer => _selectedContainer;
  TextEditingController get searchController => _searchController;
  bool get isSearching => _searchController.text.isNotEmpty;
  searchCustomersList(String item) {
    filterCustomersList = customersList
        .where((element) =>
            element.buildingName.toLowerCase().contains(item.toLowerCase()) ||
            element.buildingNumber.toLowerCase().contains(item.toLowerCase()) ||
            element.customerName.toLowerCase().contains(item.toLowerCase()) ||
            element.customerPhone.toString().contains(item.toString()) ||
            element.roomNumber.toString().contains(item) ||
            element.floor.toString().contains(item) ||
            element.route.toLowerCase().contains(item.toLowerCase()))
        .toList();
    notifyListeners();
  }

  final TextEditingController _searchController = TextEditingController();
  bool isTextFieldIsActivated = false;
  void showSearchFilters() {
    isTextFieldIsActivated = true;
    notifyListeners();
  }

  void clearCustomerSearch() {
    isTextFieldIsActivated = false;
    _selectedContainer = "";
    _searchController.clear();
    searchAllCustomersList.clear();
    filterCustomersList = customersList;
    notifyListeners();
  }

  void clearAllCustomerSearch() {
    _searchController.clear();
    searchAllCustomersList.clear();
    notifyListeners();
  }

  void onContainerSelected(String container) {
    _selectedContainer = container;
    notifyListeners();
  }

  List<EnquiryModel> searchAllCustomersList = [];

//   fetchAllCustomers(String fromWhere, String userId, String regionId, String route, String query) async {
//     loadingCustomersOn();
//     customersList.clear();
//     searchAllCustomersList.clear();
// if(query.isEmpty) {
//   return;
// }
//     List<QueryDocumentSnapshot<Map<String, dynamic>>> combinedResults = [];
//
//     switch (fromWhere) {
//       case "Customer":
//         if (query.isNotEmpty) {
//           // Search with filter
//           final nameSnapshot = await db
//               .collection('CUSTOMERS')
//               .where("REGION_ID", isEqualTo: regionId)
//               .where("ROUTE_NUMBER", isEqualTo: route)
//               .where('NAME_SEARCH', isGreaterThanOrEqualTo: query.toLowerCase().trim())
//               .where('NAME_SEARCH', isLessThanOrEqualTo: '${query.toLowerCase()}\uf8ff'.trim())
//               .get();
//
//           final numberSnapshot = await db
//               .collection('CUSTOMERS')
//               .where("REGION_ID", isEqualTo: regionId)
//               .where("ROUTE_NUMBER", isEqualTo: route)
//               .where('PHONE', isGreaterThanOrEqualTo: query.trim())
//               .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
//               .get();
//
//           combinedResults = [
//             ...nameSnapshot.docs,
//             ...numberSnapshot.docs,
//           ];
//         }
//         break;
//
//       default:
//         if (query.isNotEmpty) {
//           // Search with filter
//           final nameSnapshot = await db
//               .collection('CUSTOMERS')
//               .where('BUILDING_NAME_SEARCH', isGreaterThanOrEqualTo: query.toLowerCase())
//               .where('BUILDING_NAME_SEARCH', isLessThanOrEqualTo: '${query.toLowerCase()}\uf8ff')
//               .get();
//
//           final numberSnapshot = await db
//               .collection('CUSTOMERS')
//               .where('BUILDING_NUMBER', isGreaterThanOrEqualTo: query)
//               .where('BUILDING_NUMBER', isLessThanOrEqualTo: '$query\uf8ff')
//               .get();
//
//           combinedResults = [
//             ...nameSnapshot.docs,
//             ...numberSnapshot.docs,
//           ];
//         }
//         break;
//     }
//
//     // Process results
//     customersList.clear();
//     searchAllCustomersList.clear();
//     if(combinedResults.isNotEmpty){
//       for (var element in combinedResults) {
//         Map<String, dynamic> map = element.data();
//         DateTime enquiryDate = DateTime.now();
//         DateTime followUpDate = DateTime.now();
//         DateTime followedUpDate=DateTime.now();
//
//         if (map['ENQUIRY_DATE'] != null) {
//           Timestamp timestamp = map['ENQUIRY_DATE'];
//           enquiryDate = timestamp.toDate();
//         }
//         if (map['FOLLOW_UP_DATE'] != null) {
//           Timestamp timestamp = map['FOLLOW_UP_DATE'];
//           followUpDate = timestamp.toDate();
//         }
//         if (map['FOLLOWUP_STATUS_DATE'] != null) {
//           Timestamp timestamp = map['FOLLOWUP_STATUS_DATE'];
//           followedUpDate= timestamp.toDate();
//         }
//         searchAllCustomersList.add(EnquiryModel(
//           map["ENQUIRY_ID"] ?? "",
//           map["CUSTOMER_CATEGORY"] ?? "",
//           map["BUILDING_NAME"] ?? "",
//           map["BUILDING_ID"] ?? "",
//           map["SORT_NUMBER"] ?? 0,
//           map["CUSTOMER_NAME"] ?? "",
//           map["CUSTOMER_PHONE"] ?? "",
//           element.id,
//           map["ROUTE_NUMBER"] ?? "",
//           map["BUILDING_NUMBER"] ?? "",
//           map["BUILDING_LOCATION"] ?? "",
//           map["DND_STATUS"] ?? "",
//           map["RECENTLY_ADDED"] ?? "",
//           map["VACATION_STATUS"] ?? "",
//           map["ENQUIRY_STATUS"] ?? '',
//           map["FOLLOWUP_STATUS"] ?? '',
//           map["ROOM_NUMBER"] ?? '',
//           map["FLOOR"] ?? '',
//           map["DSR_BOTTLES"] ?? 0,
//           map["DSR_BOTTLES"] ?? 0,
//           (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
//           enquiryDate,
//           followUpDate,followedUpDate,
//           map["WHATSAPP_NUMBER"]??"",
//           map["DELIVERY_DAY"]??"",
//           map["EMAIL_ID"]??"",
//           map["LOCATION"]??"",
//           map["STREET_NAME"]??"",
//           map["MAIN_ROAD"]??"",
//           map["ADDED_BY_NAME"]??"",
//           "", map["LATITUDE"]??0,
//           map["LONGITUDE"]??0, map["ADDED_ADMIN_TYPE"] ??"",map["REGION"]??"",
//           map["LAND_MARK"]??"", map["ADDED_BY_NAME"]??"",map["REMARKS"]??"",map["SECTION"]??"",
//           map["CREDIT_LIMIT"]??"",
//           map["PAYMENT_MODE"]??"",
//           map["PAYMENT_TERM"]??"",
//         ));
//       }
//
//     }else{
//       customersList.clear();
//       searchAllCustomersList.clear();
//     }
//     loadingCustomersOff();
//     notifyListeners();
//   }

  Timer? _debounceTimer;
  int _searchCounter = 0;
  bool _disposed = false;



  // Use this single method - it handles both debouncing and race conditions
  void searchCustomers(String fromWhere, String userId, String regionId,
      String route, String query) {
    // Cancel any pending search
    _debounceTimer?.cancel();

    // Handle empty query immediately
    if (query.trim().isEmpty) {
      customersList.clear();
      searchAllCustomersList.clear();
      loadingCustomersOff();
      notifyListeners();
      return;
    }

    // Show loading immediately
    loadingCustomersOn();
    notifyListeners();

    // Debounce the actual search
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _performSearchApi(fromWhere, userId, regionId, route, query.trim());
    });
  }
  Future<void> _performSearchApi(String fromWhere, String userId,
      String regionId, String route, String query) async {
    final currentSearchId = ++_searchCounter;

    try {
      final uri = Uri.parse('$backendUrl/api/search-customers');

      final response = await http
          .post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'fromWhere': fromWhere,
          'userId': userId,
          'regionId': regionId,
          'route': route,
          'queryText': query,
        }),
      )
          .timeout(const Duration(seconds: 15));

      // Bail out if the provider was disposed while the request was in flight
      if (_disposed) return;

      // Check if this search is still the latest one
      if (currentSearchId != _searchCounter) {
        return; // Ignore outdated results
      }

      if (response.statusCode != 200) {
        throw Exception('Server error (${response.statusCode}): ${response.body}');
      }

      final Map<String, dynamic> body = jsonDecode(response.body);
      final List<dynamic> rawList = body['customersList'] ?? [];

      customersList.clear();
      searchAllCustomersList = List<EnquiryModel>.from(
        rawList.map(
              (item) => EnquiryModel.fromMap(Map<String, dynamic>.from(item)),
        ),
      );
    } catch (e) {
      print('Error searching customers: $e');
      customersList.clear();
      searchAllCustomersList.clear();
    } finally {
      // Only update UI if this is still the latest search and we're not disposed
      if (!_disposed && currentSearchId == _searchCounter) {
        loadingCustomersOff();
        notifyListeners();
      }
    }
  }
  // Private method to perform the actual search
  Future<void> _performSearch(String fromWhere, String userId, String regionId,
      String route, String query) async {
    final currentSearchId = ++_searchCounter;

    try {
      List<QueryDocumentSnapshot<Map<String, dynamic>>> combinedResults = [];

      switch (fromWhere) {
        case "Customer":
          final results = await Future.wait([
            db
                .collection('CUSTOMERS')
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where('NAME_SEARCH',
                isGreaterThanOrEqualTo: query.toLowerCase())
                .where('NAME_SEARCH',
                isLessThanOrEqualTo: '${query.toLowerCase()}\uf8ff')
            // .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
                .limit(15)
                .get(),
            db
                .collection('CUSTOMERS')
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where('CUSTOMER_PHONE', isGreaterThanOrEqualTo: query)
                .where('CUSTOMER_PHONE', isLessThanOrEqualTo: '$query\uf8ff')
            // .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
                .limit(20)
                .get(),
          ]);

          combinedResults = [...results[0].docs, ...results[1].docs];
          break;

        default:
          final results = await Future.wait([
            db
                .collection('CUSTOMERS')
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where('BUILDING_NAME_SEARCH',
                isGreaterThanOrEqualTo: query.toLowerCase())
                .where('BUILDING_NAME_SEARCH',
                isLessThanOrEqualTo: '${query.toLowerCase()}\uf8ff')
                .limit(15)
                .get(),
            db
                .collection('CUSTOMERS')
                .where("REGION_ID", isEqualTo: regionId)
                .where("ROUTE_NUMBER", isEqualTo: route)
                .where('BUILDING_NUMBER', isGreaterThanOrEqualTo: query)
                .where('BUILDING_NUMBER', isLessThanOrEqualTo: '$query\uf8ff')
                .limit(20)
                .get(),
          ]);

          combinedResults = [...results[0].docs, ...results[1].docs];
          break;
      }

      // Bail out if the provider was disposed while the query was in flight
      if (_disposed) return;

      // Check if this search is still the latest one
      if (currentSearchId != _searchCounter) {
        return; // Ignore outdated results
      }

      // Process results
      customersList.clear();
      searchAllCustomersList.clear();

      if (combinedResults.isNotEmpty) {
        // Remove duplicates based on document ID
        final uniqueResults =
        <String, QueryDocumentSnapshot<Map<String, dynamic>>>{};
        for (var doc in combinedResults) {
          uniqueResults[doc.id] = doc;
        }

        for (var element in uniqueResults.values) {
          Map<String, dynamic> map = element.data();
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

          searchAllCustomersList.add(EnquiryModel(
            map["ENQUIRY_ID"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["SORT_NUMBER"] ?? 0,
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            element.id,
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
            map["DSR_BOTTLES"] ?? 0,
            map["DSR_BOTTLES"] ?? 0,
            (map["CUSTOMER_PRICE"] ?? 0).toDouble(),
            enquiryDate,
            followUpDate,
            followedUpDate,
            map["WHATSAPP_NUMBER"] ?? "",
            map["DELIVERY_DAY"] ?? "",
            map["EMAIL_ID"] ?? "",
            map["LOCATION"] ?? "",
            map["STREET_NAME"] ?? "",
            map["MAIN_ROAD"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            "",
            double.tryParse(map["LATITUDE"]?.toString() ?? "") ?? 0.0,
            double.tryParse(map["LONGITUDE"]?.toString() ?? "") ?? 0.0,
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
          ));
        }
      }
    } catch (e) {
      print('Error searching customers: $e');
      customersList.clear();
      searchAllCustomersList.clear();
    } finally {
      // Only update UI if this is still the latest search and we're not disposed
      if (!_disposed && currentSearchId == _searchCounter) {
        loadingCustomersOff();
        notifyListeners();
      }
    }
  }

  TextEditingController customerToDateCt = TextEditingController();
  TextEditingController customerFromDateCt = TextEditingController();

  DateTime? customerCalenderFromDate = DateTime.now();
  DateTime? customerCalenderToDate = DateTime.now();

  Future<void> customerFilterDateWise(
    BuildContext context,
    String fromWhere,
    String customerType,
    String userId,
    String route,
    String regionId,
    String loginType,
  ) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(primary: blue3F9D)),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return; // If ser cancels, do nothing.
    if (fromWhere == "FROM_DATE") {
      debugPrint("entered to from");
      customerCalenderFromDate = pickedDate;
      customerFromDateCt.text = outputDateFormat.format(pickedDate);
      customerToDateCt.clear();

      customerCalenderToDate = null; // Reset To Date
      notifyListeners();
    } else if (fromWhere == "TO_DATE") {
      if (customerCalenderFromDate == null) {
        showSnackbar(context, 'Please select a From Date first');
        return;
      }
      if (pickedDate.isBefore(customerCalenderFromDate!)) {
        showSnackbar(context, 'To Date must be same as or after From Date');
        return;
      }

      // Valid TO_DATE selection
      DateTime firstDate =
          DateTime(pickedDate.year, pickedDate.month, pickedDate.day);
      customerCalenderToDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      customerToDateCt.text = outputDateFormat.format(pickedDate);
      if (loginType == 'salesMan') {
        fetchEnquiries(userId, customerType, regionId, route,
            customerCalenderFromDate, customerCalenderToDate);
      } else {
        fetchCustomers(customerCalenderFromDate, customerCalenderToDate,
            customerType, userId, route, regionId);
      }

      notifyListeners();
    }
  }

  void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(message),
      ),
    );
  }

  clearCalenderVariables() {
    DateTime selectedDate = DateTime.now();
    DateTime endDate = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    );
    smHomeFromDateTime = endDate;
    customerToDateCt.text = outputDateFormat.format(DateTime.now());
    customerFromDateCt.text = outputDateFormat.format(DateTime.now());
    notifyListeners();
  }

  DateTime? lastPressed;

  double totalSalesAmount = 0;
  double totalSalesByCardAmount = 0;
  int totalCountByCard = 0;
  double totalSalesByCashAmount = 0;
  int totalCountByCash = 0;
  double totalCouponBookSaleAmount = 0;
  int totalCouponBookSaleCount = 0;

  double totalSalesByCorporateAmount = 0;
  int totalCountByCorporate = 0;
  double totalSalesByCouponAmount = 0;
  int totalCountByCouponCount = 0;
  bool isFetchingSalesReport = false;
  double totalCreditCustomerAmount = 0;
  int totalCreditCustomerCount = 0;
  double bottleLossAmount = 0;
  int bottleLostCount = 0;
  double totalPetBottleAmount = 0;
  int totalPetBottleCount = 0;

  double totalSalesByOnlineAmount = 0;
  int totalCountByOnline = 0;
  Future<void> fetchSalesReportForSalesExecutive(
      String userId, var startDate, var endDate) async {
    print("sdfdsfdsfdsfsd");
    // Prevent multiple simultaneous executions
    if (isFetchingSalesReport) {
      return;
    }
    try {
      isFetchingSalesReport = true;
      // Initialize variables
      totalSalesAmount = 0;
      totalCountByCorporate = 0;
      totalSalesByCorporateAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalCouponBookSaleAmount = 0;
      totalCountByCard = 0;
      totalCountByCash = 0;
      totalCouponBookSaleCount = 0;
      totalSalesByCouponAmount = 0;
      totalCountByCouponCount = 0;
      totalCreditCustomerAmount = 0;
      totalCreditCustomerCount = 0;
      bottleLossAmount = 0;
      bottleLostCount = 0;
      totalPetBottleAmount = 0;
      totalPetBottleCount = 0;
      totalPetBottleAmount = 0;
      totalPetBottleCount = 0;
      totalSalesByOnlineAmount = 0; // ★ NEW
      totalCountByOnline = 0; // ★ NEW
      // Use Future.wait to run queries in parallel
      String startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      final billsBaseQuery = db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      final results = await Future.wait([
        // Get total sales amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(),
        // Get total sales by card
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .aggregate(sum('CARD'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        // Get total sales by cash
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .aggregate(sum('CASH'))
            .get(),

        // Get count of cash payments
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .aggregate(sum('COUPON'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        /// Get coupon book sales amount

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .aggregate(sum('CREDIT'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .aggregate(sum('TOTAL_PRICE'))
            .get(),

        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .count()
            .get(),

        billsBaseQuery.aggregate(sum('COUPON_AMOUNT')).get(),
        billsBaseQuery.where("COUPON_AMOUNT", isGreaterThan: 0).count().get(),
        billsBaseQuery.aggregate(sum('PETBOTTLE_TOTAL_AMOUNT')).get(),
        billsBaseQuery
            .where("PETBOTTLE_TOTAL_AMOUNT", isGreaterThan: 0)
            .count()
            .get(),
        billsBaseQuery
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(), // 17
        billsBaseQuery.aggregate(sum('BANK_AMOUNT')).get(),
        billsBaseQuery.where("BANK_AMOUNT", isGreaterThan: 0).count().get(),
      ]);

      // Process results
      // totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCashAmount = results[3].getSum('CASH') ?? 0;
      totalCountByCash = results[4].count ?? 0;
      totalSalesByCorporateAmount = results[5].getSum('GRAND_TOTAL') ?? 0;
      totalCountByCorporate = results[6].count ?? 0;
      totalSalesByCouponAmount = results[7].getSum('COUPON') ?? 0;
      totalCountByCouponCount = results[8].count ?? 0;
      totalCreditCustomerCount = results[9].count ?? 0;
      totalCreditCustomerAmount = results[10].getSum('CREDIT') ?? 0;
      bottleLossAmount = results[11].getSum('TOTAL_PRICE') ?? 0;
      bottleLostCount = results[12].count ?? 0;

      totalCouponBookSaleAmount = results[13].getSum('COUPON_AMOUNT') ?? 0;
      totalCouponBookSaleCount = results[14].count ?? 0;

      totalPetBottleAmount =
          (results[15].getSum('PETBOTTLE_TOTAL_AMOUNT') ?? 0).toDouble();
      totalPetBottleCount = results[16].count ?? 0;
      totalSalesByOnlineAmount =
          (results[18].getSum('BANK_AMOUNT') ?? 0).toDouble();
      totalCountByOnline = results[19].count ?? 0;
      double saleByCouponAmount = 0;

      final couponSaleBills = await billsBaseQuery
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .get();

      for (var doc in couponSaleBills.docs) {
        final data = doc.data();
        if (data["COUPON_DETAILS"] is List) {
          for (var coupon in data["COUPON_DETAILS"]) {
            final redeemed = (coupon["redeemed_count"] ?? 0).toDouble();
            final leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
            if (redeemed > 0) {
              saleByCouponAmount += redeemed * leafPrice;
            }
          }
        }
      }

      final totalBillAmount =
          (results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0).toDouble();
      final approvedCreditSalesAmount =
          (results[17].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0).toDouble();
      // totalSalesAmount = totalBillAmount - saleByCouponAmount;
      totalSalesAmount =
          totalBillAmount - saleByCouponAmount - approvedCreditSalesAmount;
      print(totalCouponBookSaleAmount.toString());
      print(totalCouponBookSaleCount.toString());
      print("totalCouponBookSaleCount.toString()");
      print("totalSalesByCouponAmount.toString() $totalSalesByCouponAmount");

      // totalCouponBookSaleAmount = results[5].getSum('COUPON_AMOUNT') ?? 0;
      // totalCouponBookSaleCount = (results[6].getSum('COUPON_COUNT') ?? 0).toInt();
      print("count$totalCountByCorporate");
      print("amount$totalSalesByCorporateAmount");
      await getShortageExcessAmountsForCashPayable();
      notifyListeners();
    } finally {
      isFetchingSalesReport = false;
    }
  }

  String amountFormat(double totalCollection) {
    return NumberFormat('#,##,###.##').format(totalCollection);
  }

  TextEditingController dateController = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  void resetToToday() {
    dateController = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
    );
    notifyListeners();
  }

  loadSalesReport(bool value) {
    isLoadSalesReport = value;
    notifyListeners();
  }

  searchBySalesCashReport(String query) {
    filterSalesReportListForSe = salesReportListForSe
        .where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  List<SalesReportModelForSe> salesReportListForSe = [];
  List<SalesReportModelForSe> filterSalesReportListForSe = [];
  bool isLoadSalesReport = false;
  fetchSalesReportForSe(String userId, var startDate, var endDate) async {
    loadSalesReport(true);
    filterSalesReportListForSe.clear();
    salesReportListForSe.clear();
    print("userId..................$userId");
    String startStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        filterSalesReportListForSe.clear();
        salesReportListForSe.clear();
        for (var element in value.docs) {
          final billData = element.data();
          salesReportListForSe.add(SalesReportModelForSe.fromMap(billData));
        }
        filterSalesReportListForSe = salesReportListForSe;
        loadSalesReport(false);
        notifyListeners();
      } else {
        loadSalesReport(false);
      }
    });
  }

  void searchByOnlineReport(String query) {
    // ★ NEW
    filterSalesByOnlineList = salesByOnlineList
        .where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  searchSaleReport(
    String query,
  ) {
    filterSalesReportListForSe = salesReportListForSe
        .where((element) =>
            // filterList = originalList.where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  salesReportListExpand(int index, List<SalesReportModelForSe> items) {
    items[index].isExpandedList = !items[index].isExpandedList;
    notifyListeners();
  }

  /// credit customer
  List<SalesReportModelForSe> creditCustomerList = [];
  List<SalesReportModelForSe> filterCreditCustomerList = [];
  bool isLoadCreditReport = false;
  loadCreditCustomerReport(bool value) {
    isLoadCreditReport = value;
    notifyListeners();
  }

  TextEditingController reportDateController = TextEditingController();
  setReportDate(DateTime selectDate) {
    reportDateController.text = outputDateFormat.format(selectDate);
    notifyListeners();
  }

  double creditCustomerTotalAmount = 0;
  int creditCustomerCount = 0;

  Future<void> fetchCreditCustomerReportForSe(
      String userId, DateTime startDate, DateTime endDate) async {
    loadCreditCustomerReport(true);
    creditCustomerTotalAmount = 0;
    creditCustomerCount = 0;
    filterCreditCustomerList.clear();
    creditCustomerList.clear();

    try {
      String startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      // Get count of credit customers
      final queryCount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .count()
          .get();
      creditCustomerCount = queryCount.count ?? 0;

      // Get total credit amount
      final queryAmount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .aggregate(sum('CREDIT'))
          .get();
      creditCustomerTotalAmount = queryAmount.getSum('CREDIT') ?? 0;

      // Fetch report details
      final snapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        filterCreditCustomerList.clear();
        creditCustomerList.clear();

        for (var doc in snapshot.docs) {
          final billData = doc.data();
          creditCustomerList.add(SalesReportModelForSe.fromMap(billData));
        }

        filterCreditCustomerList = List.from(creditCustomerList);
      }

      loadCreditCustomerReport(false);
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching credit customer report: $e");
      loadCreditCustomerReport(false);
    }
  }

  searchCreditCustomerReport(
    String query,
  ) {
    filterCreditCustomerList = creditCustomerList
        .where((element) =>
            // filterList = originalList.where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  double salesByTypeAmount = 0;
  int salesByCardTypeCount = 0;

  List<Map<String, dynamic>> aggregatedProductsList = [];

  fetchSalesByCashOrCard(
      String userId, String fromWhere, var startDate, var endDate) async {
    salesByTypeAmount = 0;
    salesByCardTypeCount = 0;
    aggregatedProductsList.clear();
    loadSalesReport(true);
    filterSalesReportListForSe.clear();
    salesReportListForSe.clear();
    String startStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    final QuerySnapshot snapshot;
    final salesAmount = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .aggregate(sum(fromWhere))
        .get();

    salesByTypeAmount = salesAmount.getSum(fromWhere) ?? 0;

    final salesCount = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .where(fromWhere, isGreaterThan: 0)
        .count()
        .get();

    salesByCardTypeCount = salesCount.count ?? 0;

    snapshot = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .where(fromWhere, isGreaterThan: 0)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get();

    if (snapshot.docs.isNotEmpty) {
      salesReportListForSe.clear();
      filterSalesReportListForSe.clear();
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;
        salesReportListForSe.add(SalesReportModelForSe.fromMap(map));
      }
      filterSalesReportListForSe = salesReportListForSe;
      aggregateProductsFromSalesByCashOrCard();
      loadSalesReport(false);
      notifyListeners();
    } else {
      loadSalesReport(false);
      salesReportListForSe.clear();
      filterSalesReportListForSe.clear();
    }
  }

  final Set<int> expandedReportsItems = {};

  void toggleExpandedReports(int index) {
    if (expandedReportsItems.contains(index)) {
      expandedReportsItems.remove(index);
    } else {
      expandedReportsItems.add(index);
    }
    notifyListeners();
  }

  bool isExpandedReports(int index) {
    return expandedReportsItems.contains(index);
  }

  void clearExpandedReports() {
    expandedReportsItems.clear();
    notifyListeners();
  }

  Map<String, Map<String, dynamic>> aggregateProducts(
      List<SalesReportModelForSe> salesList) {
    Map<String, Map<String, dynamic>> aggregatedProducts = {};

    for (var sale in salesList) {
      for (var product in sale.productsList) {
        String productName = product['productName'] ?? '';

        if (aggregatedProducts.containsKey(productName)) {
          aggregatedProducts[productName]!['qty'] += product['qty'];
        } else {
          aggregatedProducts[productName] = {
            'productName': productName,
            'qty': product['qty'] ?? 0.0,
          };
        }
      }
    }

    return aggregatedProducts;
  }

  void aggregateProductsFromSalesByCashOrCard() {
    aggregatedProductsList.clear();
    notifyListeners();

    final Map<String, Map<String, dynamic>> productMap = {};

    for (var sale in filterSalesReportListForSe) {
      for (var product in sale.productsList) {
        final String name = product['productName'] ?? '';
        if (name.isEmpty) continue;

        final double qty = (product['qty'] ?? 0).toDouble();
        final double price = (product['price'] ?? 0).toDouble();
        final String category = product['category'] ?? '';
        final String agreement = product['agreementType'] ?? '';
        final String plan = product['plan'] ?? '';
        final double productVatTotal =
            (product['productVatTotal'] ?? 0) is double
                ? product['productVatTotal'] ?? 0.0
                : (product['productVatTotal'] ?? 0).toDouble();
        final double fiveGallonVatTotal =
            (product['totalVatAmount'] ?? 0) is double
                ? product['totalVatAmount'] ?? 0.0
                : (product['totalVatAmount'] ?? 0).toDouble();

        // Skip facility accessories
        if (category == "Accessories" && plan == "Facility") continue;
        // For non-water products, apply agreement filter
        if (name != "Water" &&
            !(agreement == "NEW" ||
                agreement == "EXTRA" ||
                agreement == "NIL" ||
                agreement == '')) continue;

        double lineAmount = (category.toLowerCase() == "facility" ||
                plan.toLowerCase() == "facility")
            ? 0
            : (name == "Water" ? fiveGallonVatTotal : productVatTotal);

        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': category,
            'details': [],
          };
        }

        productMap[name]!['count'] += qty;
        productMap[name]!['totalAmount'] += lineAmount;
        productMap[name]!['details'].add({
          'quantity': qty,
          'unitPrice': price,
          'amount': lineAmount,
        });
      }

      // ---- COUPON DATA ----
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final String name = value['NAME'] ?? '';
            if (name.isEmpty) return;

            final double qty = (value['QUANTITY'] ?? 0).toDouble();
            final double price = (value['PRICE'] ?? 0).toDouble();
            final double couponVat =
                (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
            final double amount = couponVat > 0 ? couponVat : qty * price;

            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category': 'Coupon',
                'details': [],
              };
            }

            productMap[name]!['count'] += qty;
            productMap[name]!['totalAmount'] += amount;
            productMap[name]!['details'].add({
              'quantity': qty,
              'unitPrice': price,
              'amount': amount,
            });
          }
        });
      }

      // ---- FOC BOTTLES ----
      if (sale.focBottles > 0) {
        const name = "FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.focBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.focBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- M-FOC BOTTLES ----
      if (sale.mfocBottles > 0) {
        const name = "M-FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'M-FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.mfocBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.mfocBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- FIVE GALLON BOTTLE DEPOSIT ----
      final bottle = sale.fiveGallonBottle;
      if ((sale.agreementType == "NEW" || sale.agreementType == "EXTRA") &&
          bottle.deposit > 0) {
        const name = "Five Gallon Bottle Deposit";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'Five Gallon Deposit',
            'details': [],
          };
        }
        final double depositAmt = bottle.deposit * bottle.depositPrice;
        productMap[name]!['count'] += bottle.deposit;
        productMap[name]!['totalAmount'] += depositAmt;
        productMap[name]!['details'].add({
          'deposit': bottle.deposit,
          'unitPrice': bottle.depositPrice,
          'amount': depositAmt,
        });
      }
    }

    // Aggregate details by unit price
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isNotEmpty) {
        item['details'] = aggregateDetailsByUnitPrice(details);
      }
    });

    // Filter out zeros and build list
    aggregatedProductsList = productMap.values
        .where((item) =>
            (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // Add Total row
    aggregatedProductsList.add({
      'name': 'Total',
      'count':
          aggregatedProductsList.fold(0.0, (a, b) => a + (b['count'] ?? 0.0)),
      'totalAmount': aggregatedProductsList.fold(
          0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'category': 'Total',
      'details': [],
    });

    notifyListeners();
  }

  List<Map<String, dynamic>> aggregateDetailsByUnitPrice(List details) {
    final Map<String, Map<String, dynamic>> grouped = {};

    for (var d in details) {
      final String couponName = (d['couponName'] ?? "").toString();
      final priceKey = "${(d['unitPrice'] ?? 0).toString()}_$couponName";

      if (!grouped.containsKey(priceKey)) {
        grouped[priceKey] = {
          'unitPrice': d['unitPrice'],
          'quantity': 0.0,
          'amount': 0.0,
          'couponName': couponName,
        };
      }

      grouped[priceKey]!['quantity'] +=
          (d['quantity'] ?? d['deposit'] ?? 0).toDouble();
      grouped[priceKey]!['amount'] += (d['amount'] ?? 0).toDouble();
    }

    return grouped.values.toList();
  }

  Map<String, Map<String, dynamic>> aggregateCouponsForCash(
      List<SalesReportModelForSe> salesList) {
    Map<String, Map<String, dynamic>> aggregatedCoupons = {};

    for (var sale in salesList) {
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            String couponName = value['NAME'] ?? '';

            if (aggregatedCoupons.containsKey(couponName)) {
              aggregatedCoupons[couponName]!['qty'] +=
                  (value['QUANTITY'] ?? 0).toDouble();
              aggregatedCoupons[couponName]!['totalAmount'] +=
                  (value['TOTAL_AMOUNT'] ?? 0).toDouble();
            } else {
              aggregatedCoupons[couponName] = {
                'productName': couponName,
                'qty': (value['QUANTITY'] ?? 0).toDouble(),
                'totalAmount': (value['TOTAL_AMOUNT'] ?? 0).toDouble(),
                'price': (value['PRICE'] ?? 0).toDouble(),
                'type': 'coupon',
              };
            }
          }
        });
      }
    }

    return aggregatedCoupons;
  }

  // void aggregateProductsFromSalesByCashOrCard() {
  //   aggregatedProductsList.clear();
  //   notifyListeners();
  //
  //   Map<String, Map<String, dynamic>> aggregatedProducts =
  //       aggregateProducts(filterSalesReportListForSe);
  //
  //   Map<String, Map<String, dynamic>> aggregateCoupons =
  //       aggregateCouponsForCash(filterSalesReportListForSe);
  //
  //   aggregatedProductsList = [
  //     ...aggregatedProducts.values,
  //     ...aggregateCoupons.values,
  //   ];
  //   aggregatedProductsList.sort((a, b) => b['qty'].compareTo(a['qty']));
  //
  //   notifyListeners();
  // }

  bool showSalesByCashOrCardProductList = false;

  void toggleSalesByCashOrCardProductsList() {
    showSalesByCashOrCardProductList = !showSalesByCashOrCardProductList;
    notifyListeners();
  }

  bool isLoadSalesCouponReport = false;

  loadSalesCouponReport(bool value) {
    isLoadSalesCouponReport = value;
    notifyListeners();
  }

  double couponBookAmount = 0;
  double couponBookCount = 0;
  fetchCouponsBookData(String userId, var startDate, var endDate) async {
    loadSalesReport(true);
    couponBookAmount = 0;
    couponBookCount = 0;
    salesReportListForSe.clear();
    filterSalesReportListForSe.clear();
    final QuerySnapshot snapshot;
    final couponsData = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
        .where("SALE_DATE", isLessThanOrEqualTo: endDate)
        .aggregate(sum('COUPON_AMOUNT'))
        .get();
    couponBookAmount = couponsData.getSum('COUPON_AMOUNT') ?? 0;
    final couponsCountData = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
        .where("SALE_DATE", isLessThanOrEqualTo: endDate)
        .aggregate(sum('COUPON_COUNT'))
        .get();
    couponBookCount = couponsCountData.getSum('COUPON_COUNT') ?? 0;

    snapshot = await db
        .collection("ENQUIRIES")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ENQUIRY_STATUS", isEqualTo: "SALE")
        .where("COUPON_PURCHASED", isEqualTo: "YES")
        .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
        .where("SALE_DATE", isLessThanOrEqualTo: endDate)
        .orderBy('SALE_DATE', descending: true)
        .get();

    if (snapshot.docs.isNotEmpty) {
      salesReportListForSe.clear();
      filterSalesReportListForSe.clear();
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;
        salesReportListForSe.add(SalesReportModelForSe.fromMap(map));
      }
      filterSalesReportListForSe = salesReportListForSe;
      loadSalesReport(false);
      notifyListeners();
    } else {
      loadSalesReport(false);
      salesReportListForSe.clear();
      filterSalesReportListForSe.clear();
    }
  }

  searchCoupenSaleReport(String query) {
    filterSalesCouponReportListForSe = salesCouponReportListForSe
        .where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  salesCoupenReportListExpand(int index) {
    filterSalesCouponReportListForSe[index].isExpandedList =
        !filterSalesCouponReportListForSe[index].isExpandedList;
    notifyListeners();
  }

  double salesByCouponAmount = 0;
  int salesByCouponCount = 0;
  List<SalesReportModelForSe> salesCouponReportListForSe = [];
  List<SalesReportModelForSe> filterSalesCouponReportListForSe = [];
  fetchSalesByCoupon(String userId, var startDate, var endDate) async {
    salesByCouponAmount = 0;
    salesByCouponCount = 0;
    aggregatedCouponsList.clear();
    loadSalesReport(true);
    filterSalesReportListForSe.clear();
    filterSalesCouponReportListForSe.clear();
    String startStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    final QuerySnapshot snapshot;
    final salesAmount = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .aggregate(sum("COUPON"))
        .get();

    salesByCouponAmount = salesAmount.getSum("COUPON") ?? 0;

    final salesCount = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .where("COUPON", isGreaterThan: 0)
        .count()
        .get();

    salesByCouponCount = salesCount.count ?? 0;

    snapshot = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
        .where("COUPON", isGreaterThan: 0)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get();

    if (snapshot.docs.isNotEmpty) {
      salesCouponReportListForSe.clear();
      filterSalesCouponReportListForSe.clear();
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;
        salesCouponReportListForSe.add(SalesReportModelForSe.fromMap(map));
      }
      filterSalesCouponReportListForSe = salesCouponReportListForSe;
      aggregateCouponsFromSales();
      loadSalesReport(false);
      notifyListeners();
    } else {
      loadSalesReport(false);
      salesCouponReportListForSe.clear();
      filterSalesCouponReportListForSe.clear();
    }
  }

  // Map<String, Map<String, dynamic>> aggregateCoupons(
  //     List<SalesReportModelForSe> salesList) {
  //   Map<String, Map<String, dynamic>> aggregatedCoupons = {};
  //
  //   for (var sale in salesList) {
  //     for (var detail in sale.couponDetails) {
  //       String couponName = detail['couponName'] ?? '';
  //       int redeemedQty = (detail['redeemedCount'] ?? 0).toInt();
  //       double leafPrice = (detail['leafPrice'] ?? 0).toDouble();
  //       double totalAmount = (detail['totalAmount'] ?? 0).toDouble();
  //       String couponId = detail['couponId'] ?? '';
  //
  //       if (couponName.isEmpty) continue;
  //
  //       if (aggregatedCoupons.containsKey(couponName)) {
  //         aggregatedCoupons[couponName]!['qty'] += redeemedQty;
  //         aggregatedCoupons[couponName]!['totalAmount'] += totalAmount;
  //       } else {
  //         aggregatedCoupons[couponName] = {
  //           'couponId': couponId,
  //           'name': couponName,
  //           'price': leafPrice,
  //           'qty': redeemedQty,
  //           'totalAmount': totalAmount,
  //         };
  //       }
  //     }
  //   }
  //
  //   return aggregatedCoupons;
  // }

  Map<String, Map<String, dynamic>> aggregateCoupons(
      List<SalesReportModelForSe> salesList) {
    Map<String, Map<String, dynamic>> aggregatedCoupons = {};

    for (var sale in salesList) {
      final String customerName = sale.customerName ?? 'Unknown';
      final String customerPhone = sale.phone ?? '';
      final DateTime saleDate = sale.saleDate ?? DateTime.now();

      for (var detail in sale.couponDetails) {
        final String couponName =
            (detail['couponName'] ?? '').toString().trim();
        final int redeemedQty = (detail['redeemedCount'] ?? 0).toInt();
        final double leafPrice = (detail['leafPrice'] ?? 0).toDouble();
        final double totalAmount = (detail['totalAmount'] ?? 0).toDouble();
        final String couponId = detail['couponId'] ?? '';

        if (couponName.isEmpty || redeemedQty == 0) continue;

        final Map<String, dynamic> detailEntry = {
          'customerName': customerName,
          'customerPhone': customerPhone,
          'quantity': redeemedQty,
          'amount': totalAmount,
          'unitPrice': leafPrice,
          'date': saleDate,
        };

        if (aggregatedCoupons.containsKey(couponName)) {
          aggregatedCoupons[couponName]!['qty'] += redeemedQty;
          aggregatedCoupons[couponName]!['totalAmount'] += totalAmount;
          (aggregatedCoupons[couponName]!['details'] as List).add(detailEntry);
        } else {
          aggregatedCoupons[couponName] = {
            'couponId': couponId,
            'name': couponName,
            'price': leafPrice,
            'qty': redeemedQty,
            'totalAmount': totalAmount,
            'details': [detailEntry],
          };
        }
      }
    }

    return aggregatedCoupons;
  }

  final Set<int> expandedCouponItems = {};

  void toggleCouponExpanded(int index) {
    if (expandedCouponItems.contains(index)) {
      expandedCouponItems.remove(index);
    } else {
      expandedCouponItems.add(index);
    }
    notifyListeners();
  }

  bool isCouponExpanded(int index) {
    return expandedCouponItems.contains(index);
  }

  void clearExpandedCouponItems() {
    expandedCouponItems.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> aggregatedCouponsList = [];
  bool showCouponsList = false;

  void aggregateCouponsFromSales() {
    aggregatedCouponsList.clear();
    notifyListeners();

    Map<String, Map<String, dynamic>> aggregated =
        aggregateCoupons(filterSalesCouponReportListForSe);

    aggregatedCouponsList = aggregated.values.toList();

    aggregatedCouponsList.sort((a, b) => b['qty'].compareTo(a['qty']));

    notifyListeners();
  }

  // void aggregateCouponsFromSales() {
  //   Map<String, Map<String, dynamic>> aggregated =
  //       aggregateCoupons(filterSalesCouponReportListForSe);
  //   aggregatedCouponsList = aggregated.values.toList();
  //
  //   aggregatedCouponsList.sort((a, b) => b['qty'].compareTo(a['qty']));
  //
  //   notifyListeners();
  // }

  void toggleCouponsList() {
    showCouponsList = !showCouponsList;
    notifyListeners();
  }

  /// fetch stock transfer
  List<StockTransferModel> stockTransferList = [];
  List<StockTransferModel> filterStockTransferList = [];
  StreamSubscription<QuerySnapshot>? stockTransferSubscription;
  StreamSubscription<QuerySnapshot>? stockTransferSubscription2;

  fetchStockTransfer() async {
    try {
      String docId = DateTime.now().millisecondsSinceEpoch.toString();
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userName = prefs.getString('userName');
      String? regionId = prefs.getString('regionId');

      stockTransferSubscription?.cancel();
      stockTransferSubscription2?.cancel();

      List<StockTransferModel> executiveTransfers = [];
      List<StockTransferModel> routeTransfers = [];

      stockTransferList.clear();
      filterStockTransferList.clear();

      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      void combineLists() {
        stockTransferList.clear();
        stockTransferList.addAll(executiveTransfers);
        stockTransferList.addAll(routeTransfers);
        filterStockTransferList = List.from(stockTransferList);
        notifyListeners();
      }

      stockTransferSubscription = db
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
          .orderBy('ADDED_DATE', descending: true)
          .snapshots()
          .listen((QuerySnapshot querySnapshot) {
        executiveTransfers.clear();

        if (querySnapshot.docs.isNotEmpty) {
          for (var element in querySnapshot.docs) {
            Map<dynamic, dynamic> map = element.data() as Map<dynamic, dynamic>;

            DateTime addedDate = DateTime.now();
            if (map['ADDED_DATE'] != null) {
              if (map['ADDED_DATE'] is String) {
                addedDate =
                    DateTime.tryParse(map['ADDED_DATE']) ?? DateTime.now();
              } else if (map['ADDED_DATE'] is Timestamp) {
                addedDate = (map['ADDED_DATE'] as Timestamp).toDate();
              }
            }

            DateTime approvedDate = DateTime.now();
            if (map['APPROVED_DATE'] != "" && map['APPROVED_DATE'] != null) {
              if (map['APPROVED_DATE'] is String) {
                approvedDate =
                    DateTime.tryParse(map['APPROVED_DATE']) ?? DateTime.now();
              } else if (map['APPROVED_DATE'] is Timestamp) {
                approvedDate = (map['APPROVED_DATE'] as Timestamp).toDate();
              }
            }

            List<OtherProductModel> loadedProducts = [];
            if (map.containsKey('OTHER_PRODUCTS')) {
              List<dynamic> otherProducts = map['OTHER_PRODUCTS'];
              for (var product in otherProducts) {
                loadedProducts.add(OtherProductModel(
                  product['productId'] ?? "",
                  product['productName'] ?? "",
                  product['productCategory'] ?? "",
                  product['quantity'] ?? 0,
                  product['transferId'] ?? "",
                  product['transferType'] ?? "",
                ));
              }
            }

            List<dynamic> routeNumbers = [];
            if (map["ROUTE_NUMBER"] != null) {
              if (map["ROUTE_NUMBER"] is List) {
                routeNumbers = List<String>.from(map["ROUTE_NUMBER"]);
              } else {
                routeNumbers = [map["ROUTE_NUMBER"].toString()];
              }
            }

            List<dynamic> routeId = [];
            if (map["ROUTE_ID"] != null) {
              if (map["ROUTE_ID"] is List) {
                routeId = List<String>.from(map["ROUTE_ID"]);
              } else {
                routeId = [map["ROUTE_ID"].toString()];
              }
            }

            executiveTransfers.add(StockTransferModel(
              element.id,
              map["ADDED_BY"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              map["TRANSFER_ID"] ?? "",
              map["UNIT_NAME"] ?? "",
              map["ADDED_BY_TYPE"] ?? "",
              map["REGION_NAME"] ?? "",
              map["REGION_ID"] ?? "",
              map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
              routeNumbers,
              routeId,
              map["TRANSFER_STATUS"] ?? "",
              map["TRANSFER_TYPE"] ?? "",
              map["TRANSFER_TO"] ?? "",
              map["SALES_EXECUTIVE_NAME"] ?? "",
              map["TRANSFER_TO_EXECUTIVE_ID"] ?? "",
              map["TRANSFER_TO_ROUTE_ID"] ?? "",
              map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
              map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
              map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
              addedDate,
              approvedDate,
              loadedProducts,
            ));
          }
        }

        combineLists();
      });

      stockTransferSubscription2 = db
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"])
          .where('ADDED_BY', isEqualTo: userId)
          .orderBy('ADDED_DATE', descending: true)
          .snapshots()
          .listen((QuerySnapshot querySnapshot) {
            routeTransfers.clear();

            if (querySnapshot.docs.isNotEmpty) {
              for (var element in querySnapshot.docs) {
                Map<dynamic, dynamic> map =
                    element.data() as Map<dynamic, dynamic>;

                DateTime addedDate = DateTime.now();
                if (map['ADDED_DATE'] != null) {
                  if (map['ADDED_DATE'] is String) {
                    addedDate =
                        DateTime.tryParse(map['ADDED_DATE']) ?? DateTime.now();
                  } else if (map['ADDED_DATE'] is Timestamp) {
                    addedDate = (map['ADDED_DATE'] as Timestamp).toDate();
                  }
                }

                DateTime approvedDate = DateTime.now();
                if (map['APPROVED_DATE'] != "" &&
                    map['APPROVED_DATE'] != null) {
                  if (map['APPROVED_DATE'] is String) {
                    approvedDate = DateTime.tryParse(map['APPROVED_DATE']) ??
                        DateTime.now();
                  } else if (map['APPROVED_DATE'] is Timestamp) {
                    approvedDate = (map['APPROVED_DATE'] as Timestamp).toDate();
                  }
                }

                List<OtherProductModel> loadedProducts = [];
                if (map.containsKey('OTHER_PRODUCTS')) {
                  List<dynamic> otherProducts = map['OTHER_PRODUCTS'];
                  for (var product in otherProducts) {
                    loadedProducts.add(OtherProductModel(
                      product['productId'] ?? "",
                      product['productName'] ?? "",
                      product['productCategory'] ?? "",
                      product['quantity'] ?? 0,
                      product['transferId'] ?? "",
                      product['transferType'] ?? "",
                    ));
                  }
                }

                List<dynamic> routeNumbers = [];
                if (map["ROUTE_NUMBER"] != null) {
                  if (map["ROUTE_NUMBER"] is List) {
                    routeNumbers = List<String>.from(map["ROUTE_NUMBER"]);
                  } else {
                    routeNumbers = [map["ROUTE_NUMBER"].toString()];
                  }
                }

                List<dynamic> routeId = [];
                if (map["ROUTE_ID"] != null) {
                  if (map["ROUTE_ID"] is List) {
                    routeId = List<String>.from(map["ROUTE_ID"]);
                  } else {
                    routeId = [map["ROUTE_ID"].toString()];
                  }
                }

                routeTransfers.add(StockTransferModel(
                  element.id,
                  map["ADDED_BY"] ?? "",
                  map["ADDED_BY_NAME"] ?? "",
                  map["TRANSFER_ID"] ?? "",
                  map["UNIT_NAME"] ?? "",
                  map["ADDED_BY_TYPE"] ?? "",
                  map["REGION_NAME"] ?? "",
                  map["REGION_ID"] ?? "",
                  map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
                  routeNumbers,
                  routeId,
                  map["TRANSFER_STATUS"] ?? "",
                  map["TRANSFER_TYPE"] ?? "",
                  map["TRANSFER_TO"] ?? "",
                  map["SALES_EXECUTIVE_NAME"] ?? "",
                  map["TRANSFER_TO_EXECUTIVE_ID"] ?? "",
                  map["TRANSFER_TO_ROUTE_ID"] ?? "",
                  map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
                  map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
                  map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
                  addedDate,
                  approvedDate,
                  loadedProducts,
                ));
              }
            }

            combineLists();
          });
    } catch (e, stackTrace) {
      print("Error in fetchStockTransfer: $e");
      print("Stack trace: $stackTrace");
    }
  }

  String stockTransferDate = "";
  DateTime? stockTransferDateTime = DateTime.now();
  setStockTransferDate(DateTime date) {
    stockTransferDate = "";
    stockTransferDateTime = date;
    stockTransferDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  List<StockTransferModel> approveStockTransferList = [];
  List<StockTransferModel> approveFilterStockTransferList = [];
  Future<void> fetchApproveStockTransfer(
      String inputUserId, DateTime startDate, DateTime endDate) async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? regionId = prefs.getString('regionId');
    print("Debug: UserID: $userId, RegionID: $regionId");
    if (userId == null || regionId == null) {
      print("User ID or Region ID is missing.");
      return;
    }

    approveStockTransferList.clear();
    approveFilterStockTransferList.clear();

    DateTime day = DateTime.now();

    String startTimestamp =
        "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
    String endTimestamp =
        "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

    // Fetch approved by user
    final approvedBySnapshot = await db
        .collection("STOCK_TRANSFER")
        .where("TRANSFER_STATUS", isEqualTo: "Approved")
        .where("REGION_ID", isEqualTo: regionId)
        .where("APPROVED_BY", isEqualTo: userId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startTimestamp)
        .where("ADDED_DATE", isLessThanOrEqualTo: endTimestamp)
        .orderBy("ADDED_DATE", descending: true)
        .get();

    // Fetch added by user
    final addedBySnapshot = await db
        .collection("STOCK_TRANSFER")
        .where("TRANSFER_STATUS", isEqualTo: "Approved")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY", isEqualTo: userId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startTimestamp)
        .where("ADDED_DATE", isLessThanOrEqualTo: endTimestamp)
        .orderBy("ADDED_DATE", descending: true)
        .get();

    // Use a set to avoid duplicates
    final processedIds = <String>{};

    // Helper function to process documents
    void processDocuments(QuerySnapshot snapshot) {
      for (var element in snapshot.docs) {
        print("Processing document ID: ${element.id}");
        if (processedIds.contains(element.id)) continue;
        processedIds.add(element.id);

        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        // DateTime addedDate = (map['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now();
        // DateTime approvedDate = (map['APPROVED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now();
        //
        List<OtherProductModel> loadedProducts = [];
        if (map.containsKey('OTHER_PRODUCTS')) {
          List<dynamic> otherProducts = map['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            loadedProducts.add(OtherProductModel(
              product['productId'] ?? "",
              product['productName'] ?? "",
              product['productCategory'] ?? "",
              product['quantity'] ?? 0,
              product['transferId'] ?? "",
              product['transferType'] ?? "",
            ));
          }
        }

        DateTime addedDate = DateTime.now(); // default value
        DateTime approvedDate = DateTime.now(); // default value

        try {
          if (map['ADDED_DATE'] != null) {
            if (map['ADDED_DATE'] is Timestamp) {
              addedDate = (map['ADDED_DATE'] as Timestamp).toDate();
            } else if (map['ADDED_DATE'] is String &&
                (map['ADDED_DATE'] as String).isNotEmpty) {
              addedDate = DateTime.parse(map['ADDED_DATE'] as String);
            }
          }
        } catch (e) {
          print("Error parsing ADDED_DATE: $e");
          addedDate = DateTime.now();
        }

        try {
          if (map['APPROVED_DATE'] != null) {
            if (map['APPROVED_DATE'] is Timestamp) {
              approvedDate = (map['APPROVED_DATE'] as Timestamp).toDate();
            } else if (map['APPROVED_DATE'] is String &&
                (map['APPROVED_DATE'] as String).isNotEmpty) {
              approvedDate = DateTime.parse(map['APPROVED_DATE'] as String);
            }
          }
        } catch (e) {
          print("Error parsing APPROVED_DATE: $e");
          approvedDate = DateTime.now();
        }

        List<String> routeNumbers = [];
        if (map["ROUTE_NUMBER"] != null) {
          if (map["ROUTE_NUMBER"] is List) {
            routeNumbers = List<String>.from(map["ROUTE_NUMBER"]);
          } else {
            routeNumbers = [map["ROUTE_NUMBER"].toString()];
          }
        }
        List<dynamic> routeId = [];
        if (map["ROUTE_ID"] != null) {
          if (map["ROUTE_ID"] is List) {
            routeId = List<String>.from(map["ROUTE_ID"]);
          } else {
            routeId = [map["ROUTE_ID"].toString()];
          }
        }
        approveStockTransferList.add(StockTransferModel(
          element.id,
          map["ADDED_BY"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["TRANSFER_ID"] ?? "",
          map["UNIT_NAME"] ?? "",
          map["ADDED_BY_TYPE"] ?? "",
          map["REGION_NAME"] ?? "",
          map["REGION_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
          routeNumbers,
          routeId,
          map["TRANSFER_STATUS"] ?? "",
          map["TRANSFER_TYPE"] ?? "",
          map["TRANSFER_TO"] ?? "",
          map["SALES_EXECUTIVE_NAME"] ?? "",
          map["TRANSFER_TO_EXECUTIVE_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
          map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
          addedDate,
          approvedDate,
          loadedProducts,
        ));
      }
    }

    processDocuments(approvedBySnapshot);
    processDocuments(addedBySnapshot);

    approveFilterStockTransferList = [...approveStockTransferList];
    notifyListeners();
  }

  List<StockTransferModel> rejectedStockTransferList = [];
  List<StockTransferModel> rejectedFilterStockTransferList = [];

  Future<void> fetchRejectedStockTransfer(
      DateTime startDate, DateTime endDate) async {
    print(' FJNRJKNRJKNRF ');
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? regionId = prefs.getString('regionId');

    if (userId == null || regionId == null) {
      print("User ID or Region ID is missing.");
      return;
    }
    print("Region ID issss . $regionId");
    rejectedStockTransferList.clear();
    rejectedFilterStockTransferList.clear();

    DateTime day = DateTime.now();

    String startTimestamp =
        "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
    String endTimestamp =
        "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

    // Fetch rejected by user
    final rejectedBySnapshot = await db
        .collection("STOCK_TRANSFER")
        .where("TRANSFER_STATUS", isEqualTo: "Rejected")
        .where("REGION_ID", isEqualTo: regionId)
        .where("REJECTED_BY_ID", isEqualTo: userId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startTimestamp)
        .where("ADDED_DATE", isLessThanOrEqualTo: endTimestamp)
        .orderBy("ADDED_DATE", descending: true)
        .get();

    // Fetch added by user (but rejected later)
    final addedBySnapshot = await db
        .collection("STOCK_TRANSFER")
        .where("TRANSFER_STATUS", isEqualTo: "Rejected")
        .where("REGION_ID", isEqualTo: regionId)
        .where("REJECTED_BY_ID", isEqualTo: userId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startTimestamp)
        .where("ADDED_DATE", isLessThanOrEqualTo: endTimestamp)
        .orderBy("ADDED_DATE", descending: true)
        .get();

    final processedIds = <String>{};

    void processDocuments(QuerySnapshot snapshot) {
      for (var element in snapshot.docs) {
        if (processedIds.contains(element.id)) continue;
        processedIds.add(element.id);

        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        // OTHER_PRODUCTS
        List<OtherProductModel> loadedProducts = [];
        if (map.containsKey('OTHER_PRODUCTS')) {
          for (var product in map['OTHER_PRODUCTS']) {
            loadedProducts.add(OtherProductModel(
              product['productId'] ?? "",
              product['productName'] ?? "",
              product['productCategory'] ?? "",
              product['quantity'] ?? 0,
              product['transferId'] ?? "",
              product['transferType'] ?? "",
            ));
          }
        }

        // ADDED_DATE
        DateTime addedDate = DateTime.now();
        try {
          if (map['ADDED_DATE'] is Timestamp) {
            addedDate = (map['ADDED_DATE'] as Timestamp).toDate();
          } else if (map['ADDED_DATE'] is String &&
              map['ADDED_DATE'].isNotEmpty) {
            addedDate = DateTime.parse(map['ADDED_DATE']);
          }
        } catch (_) {}

        // REJECTED_DATE
        DateTime rejectedDate = DateTime.now();
        try {
          if (map['REJECTED_DATE'] is Timestamp) {
            rejectedDate = (map['REJECTED_DATE'] as Timestamp).toDate();
          } else if (map['REJECTED_DATE'] is String &&
              map['REJECTED_DATE'].isNotEmpty) {
            rejectedDate = DateTime.parse(map['REJECTED_DATE']);
          }
        } catch (_) {}

        // ROUTE_NUMBER
        List<String> routeNumbers = [];
        if (map["ROUTE_NUMBER"] != null) {
          if (map["ROUTE_NUMBER"] is List) {
            routeNumbers = List<String>.from(map["ROUTE_NUMBER"]);
          } else {
            routeNumbers = [map["ROUTE_NUMBER"].toString()];
          }
        }

        // ROUTE_ID
        List<dynamic> routeId = [];
        if (map["ROUTE_ID"] != null) {
          if (map["ROUTE_ID"] is List) {
            routeId = List<String>.from(map["ROUTE_ID"]);
          } else {
            routeId = [map["ROUTE_ID"].toString()];
          }
        }

        rejectedStockTransferList.add(StockTransferModel(
          element.id,
          map["ADDED_BY"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["TRANSFER_ID"] ?? "",
          map["UNIT_NAME"] ?? "",
          map["ADDED_BY_TYPE"] ?? "",
          map["REGION_NAME"] ?? "",
          map["REGION_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
          routeNumbers,
          routeId,
          map["TRANSFER_STATUS"] ?? "",
          map["TRANSFER_TYPE"] ?? "",
          map["TRANSFER_TO"] ?? "",
          map["SALES_EXECUTIVE_NAME"] ?? "",
          map["TRANSFER_TO_EXECUTIVE_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_ID"] ?? "",
          map["TRANSFER_TO_ROUTE_NUMBER"] ?? "",
          map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
          addedDate,
          rejectedDate,
          loadedProducts,
        ));
      }
    }

    processDocuments(rejectedBySnapshot);
    processDocuments(addedBySnapshot);

    rejectedFilterStockTransferList = [...rejectedStockTransferList];
    notifyListeners();
  }

  void filterPendingStockList(String fromWhere) {
    Set<String> allowedTypes;

    switch (fromWhere) {
      case "Warehouse":
        allowedTypes = {"Store Operator", "Store Manager"};
        break;
      case "Route":
        allowedTypes = {"Sales Executive", "Driver"};
        break;
      case "All":
      default:
        allowedTypes = {};
        break;
    }

    filterStockTransferList = allowedTypes.isEmpty
        ? List.from(stockTransferList)
        : stockTransferList
            .where((e) => allowedTypes.contains(e.addedByType))
            .toList();

    notifyListeners();
  }

  void filterApproveStockList(String fromWhere) {
    Set<String> allowedTypes;
    switch (fromWhere) {
      case "Warehouse":
        allowedTypes = {"Store Operator", "Store Manager"};
        break;
      case "Route":
        allowedTypes = {"Sales Executive", "Driver"};
        break;
      case "All":
      default:
        allowedTypes = {};
        break;
    }
    // approveFilterStockTransferList = allowedTypes.isEmpty
    //     ? List.from(stockTransferList)
    //     : approveStockTransferList.where((e) => allowedTypes.contains(e.addedByType)).toList();

    approveFilterStockTransferList = allowedTypes.isEmpty
        ? List.from(approveStockTransferList)
        : approveStockTransferList
            .where((e) => allowedTypes.contains(e.addedByType))
            .toList();
    notifyListeners();
  }

  // stockTransferApprove(String transferDocId) async {
  //   final userData = await getUserData();
  //   await db.collection("STOCK_TRANSFER").doc(transferDocId).set({
  //     "APPROVED_BY":userData["userId"] ?? "",
  //     "APPROVED_BY_NAME":userData["userName"] ?? "",
  //     "APPROVED_BY_PHONE":userData["phoneNumber"] ?? "",
  //     "APPROVED_USER_TYPE": userData["job_role"] ?? "",
  //     "APPROVED_DATE":DateTime.now(),
  //     "APPROVED_DATE_MILLI":DateTime.now().millisecondsSinceEpoch,
  //     "TRANSFER_STATUS":"Approved",
  //   },SetOptions(merge: true));
  //   await updateStockOnApproval(transferDocId);
  //   filterStockTransferList[filterStockTransferList.indexWhere((e)=>e.docId==transferDocId)].transferStatus="Approved";
  //   filterStockTransferList.removeWhere((e)=>e.docId==transferDocId);
  //   notifyListeners();
  // }
  Future<void> stockTransferApprove(
      String actualDocId, String executiveId, String receiverRouteId,
      {String? senderExecutiveId})
  async {
    print(
        "Starting stockTransferApprove for docId: $actualDocId, executiveId: $executiveId, receiverRouteId: $receiverRouteId");
    // isApprovingDriverToExecutive = true;
    // notifyListeners();

    try {
      final userData = await getUserData();
      print("DEBUG: Fetched user data: $userData");

      final updateData = {
        "APPROVED_BY": userData["userId"] ?? "",
        "APPROVED_BY_NAME": userData["userName"] ?? "",
        "APPROVED_BY_PHONE": userData["phoneNumber"] ?? "",
        "APPROVED_USER_TYPE": userData["job_role"] ?? "",
        "APPROVED_DATE": DateTime.now(),
        "APPROVED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
        "TRANSFER_STATUS": "Approved",
      };

      await db.collection("STOCK_TRANSFER").doc(actualDocId).update(updateData);
      print("DEBUG: Updated main STOCK_TRANSFER document ID: $actualDocId");

      final docSnapshot =
          await db.collection("STOCK_TRANSFER").doc(actualDocId).get();
      if (!docSnapshot.exists) {
        print("ERROR: Document not found");
        // isApprovingDriverToExecutive = false;
        // notifyListeners();
        return;
      }

      final transferDocId = docSnapshot.data()?['TRANSFER_ID'] ?? '';
      if (transferDocId.isEmpty) {
        print("ERROR: TRANSFER_ID not found in document");
        // isApprovingDriverToExecutive = false;
        // notifyListeners();
        return;
      }
      print("DEBUG: TRANSFER_ID: $transferDocId");

      final stockDocExec = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: executiveId)
          .get();

      if (stockDocExec.docs.isNotEmpty) {
        final stockDocId = stockDocExec.docs.first.id;
        print("DEBUG: Executive stock doc ID: $stockDocId");

        final subTransferQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: transferDocId)
            .get();

        print(
            "DEBUG: Found ${subTransferQuery.docs.length} executive subcollection docs");

        for (var doc in subTransferQuery.docs) {
          await doc.reference.set(updateData, SetOptions(merge: true));
          print("DEBUG: Updated executive subcollection doc: ${doc.id}");
        }
      }

      if (senderExecutiveId != null && senderExecutiveId.isNotEmpty) {
        print("DEBUG: Updating sender executive: $senderExecutiveId");

        final senderStockDoc = await FirebaseFirestore.instance
            .collection('STOCKS')
            .where('TYPE_ID', isEqualTo: senderExecutiveId)
            .get();

        if (senderStockDoc.docs.isNotEmpty) {
          final senderStockDocId = senderStockDoc.docs.first.id;
          print("DEBUG: Sender executive stock doc ID: $senderStockDocId");

          final senderSubTransferQuery = await FirebaseFirestore.instance
              .collection('STOCKS')
              .doc(senderStockDocId)
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_ID', isEqualTo: transferDocId)
              .get();

          print(
              "DEBUG: Found ${senderSubTransferQuery.docs.length} sender executive subcollection docs");

          for (var doc in senderSubTransferQuery.docs) {
            await doc.reference.set(updateData, SetOptions(merge: true));
            print("DEBUG: Updated sender subcollection doc: ${doc.id}");
          }
        }
      }

      if (receiverRouteId.isNotEmpty) {
        final stockDocReceiver = await FirebaseFirestore.instance
            .collection('STOCKS')
            .where('TYPE_ID', isEqualTo: receiverRouteId)
            .get();

        if (stockDocReceiver.docs.isNotEmpty) {
          final stockDocId = stockDocReceiver.docs.first.id;
          print("DEBUG: Receiver stock doc ID: $stockDocId");

          final subTransferQuery = await FirebaseFirestore.instance
              .collection('STOCKS')
              .doc(stockDocId)
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_ID', isEqualTo: transferDocId)
              .get();

          print(
              "DEBUG: Found ${subTransferQuery.docs.length} receiver subcollection docs");

          for (var doc in subTransferQuery.docs) {
            await doc.reference.set(updateData, SetOptions(merge: true));
            print("DEBUG: Updated receiver subcollection doc: ${doc.id}");
          }
        }
      }

      int index =
          filterStockTransferList.indexWhere((e) => e.docId == actualDocId);
      if (index != -1) {
        filterStockTransferList[index].transferStatus = "Approved";
        filterStockTransferList.removeAt(index);
        print("DEBUG: Item removed from list at index: $index");
      }

      // isApprovingDriverToExecutive = false;
      // notifyListeners();
      print("DEBUG: Stock transfer approval completed successfully");
    } catch (e) {
      print("Error in stockTransferApprove: $e");
      // isApprovingDriverToExecutive = false;
      // notifyListeners();
      rethrow;
    }
  }
  void applyApprovedLocalStateExecutive(StockTransferModel item) {
    item.transferStatus = "Approved";
    filterStockTransferList.removeWhere(
          (e) => e.docId == item.docId || e.transferId == item.transferId,
    );
    notifyListeners();
  }
  Future<void> revertTransferToPending(String actualDocId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'revertTransferToPending',
      customTag: 'doc-$actualDocId',
    );
    try {
      final revertData = {
        "TRANSFER_STATUS": "Pending",
      };

      await db.collection("STOCK_TRANSFER").doc(actualDocId).update(revertData);
      session.trackWrite("STOCK_TRANSFER", actualDocId);
      print("DEBUG: Reverted STOCK_TRANSFER doc to Pending: $actualDocId");

      final docSnapshot =
          await db.collection("STOCK_TRANSFER").doc(actualDocId).get();
      session.trackRead("STOCK_TRANSFER", actualDocId);
      final transferDocId = docSnapshot.data()?['TRANSFER_ID'] ?? '';

      if (transferDocId.isNotEmpty) {
        final allStocksWithThisTransfer = await FirebaseFirestore.instance
            .collectionGroup('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: transferDocId)
            .get();
        session.trackRead('STOCK_TRANSFER', 'collectionGroup-$transferDocId',
            allStocksWithThisTransfer.docs.length);

        for (var doc in allStocksWithThisTransfer.docs) {
          await doc.reference.set(revertData, SetOptions(merge: true));
          session.trackWrite('STOCK_TRANSFER', doc.id);
        }
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error in revertTransferToPending: $e");
    } finally {
      session.end();
    }
  }

  bool isRejected = false;
  Future rejectTransfer(StockTransferModel item, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'rejectTransfer',
      customTag: 'doc-${item.docId}',
    );
    try {
      isRejected = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userName = prefs.getString('userName');

      print('${item.routeId} is RouteID , ${item.docId} ID $userId $userName');

      await db.collection("STOCK_TRANSFER").doc(item.docId).set({
        'REJECTED_BY_ID': userId,
        'REJECTED_BY_NAME': userName,
        'REJECTED_DATE': DateTime.now(),
        'REJECTED_USER_TYPE': 'Sales Executive',
        'TRANSFER_STATUS': "Rejected"
      }, SetOptions(merge: true));
      session.trackWrite("STOCK_TRANSFER", item.docId);

      await db
          .collection("STOCKS")
          .doc(item.transferToExecutiveId)
          .collection("STOCK_TRANSFER")
          .doc(item.docId)
          .set({
        'REJECTED_BY_ID': userId,
        'REJECTED_BY_NAME': userName,
        'REJECTED_DATE': DateTime.now(),
        'REJECTED_USER_TYPE': 'Sales Executive',
        'TRANSFER_STATUS': "Rejected"
      }, SetOptions(merge: true));
      session.trackWrite(
          "STOCKS/${item.transferToExecutiveId}/STOCK_TRANSFER", item.docId);

      int index =
          filterStockTransferList.indexWhere((e) => e.docId == item.docId);
      if (index != -1) {
        filterStockTransferList.removeAt(index);
      }

      item.transferStatus = "Rejected";
      isRejected = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(child: Text("Rejected Successfully")),
          backgroundColor: Colors.red,
        ),
      );
      Navigator.pop(context);

      await fetchStockTransfer();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  void searchStockList(String item, String status) {
    final lowerItem = item.toLowerCase();
    List<String> searchRoles = [];

    if (lowerItem.contains("w")) {
      searchRoles = ["Store Operator", "Store Manager"];
    }

    bool matches(String route, String addedByType) {
      final routeMatch = route.toLowerCase().contains(lowerItem);
      final roleMatch = searchRoles.isEmpty
          ? false
          : searchRoles.contains(addedByType.toLowerCase());
      return routeMatch || roleMatch;
    }

    if (status == "Pending") {
      filterStockTransferList = stockTransferList
          .where(
              (element) => matches(element.transferRoute, element.addedByType))
          .toList();
    } else {
      approveFilterStockTransferList = approveStockTransferList
          .where(
              (element) => matches(element.transferRoute, element.addedByType))
          .toList();
    }

    notifyListeners();
  }

  // add Stock transfer ......
  String _staffType = 'Route';

  String get staffType => _staffType;

  void selectStaffType(String value) {
    _staffType = value;
    selectedRoute = '';
    selectedRouteId = '';

    selectedExecutiveForSt = '';
    selectedExecutiveId = '';
    notifyListeners();
  }

  List<StaffModelForStock> salesExecutivesList = [];
  List<String> executiveNames = [];
  String selectedExecutiveForSt = '';
  String selectedExecutiveId = '';
  String selectedExecutiveRegionId = '';
  bool isLoadingExecutives = false;

  Future<void> fetchSalesExecutives() async {
    try {
      isLoadingExecutives = true;
      notifyListeners();
      Map<String, String?> userData = await getUserData();
      String? userRegionId = userData['regionId'];

      print("Fetching Sales Executives for Region ID: $userRegionId");

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('ACTIVE_CUSTOMER', isEqualTo: 'YES')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STAFF_REGION_ID', isEqualTo: userRegionId)
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();

      salesExecutivesList.clear();
      executiveNames.clear();

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          StaffModelForStock staff = StaffModelForStock.fromFirestore(data);
          salesExecutivesList.add(staff);
          executiveNames.add(staff.staffName);
        }

        print("Total Sales Executives Found: ${salesExecutivesList.length}");
        for (var staff in salesExecutivesList) {
          print("Name: ${staff.staffName}, ID: ${staff.staffId}");
        }
      } else {
        print("No Sales Executives found for this region");
      }

      isLoadingExecutives = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching Sales Executives: $e");
      isLoadingExecutives = false;
      notifyListeners();
    }
  }

  void selectExecutive(String executiveName) {
    selectedExecutiveForSt = executiveName;

    if (executiveName.isNotEmpty) {
      StaffModelForStock? selectedStaff = salesExecutivesList.firstWhere(
        (staff) => staff.staffName == executiveName,
        orElse: () =>
            StaffModelForStock(staffName: '', staffId: '', staffRegionId: ''),
      );

      if (selectedStaff.staffId.isNotEmpty) {
        selectedExecutiveId = selectedStaff.staffId;
        selectedExecutiveRegionId = selectedStaff.staffRegionId;
      }
    } else {
      selectedExecutiveId = '';
      selectedExecutiveRegionId = '';
    }

    notifyListeners();
  }

  bool isLoadingStock = false;
  Future<void> addStockTransferExecutive() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addStockTransferExecutive',
    );
    Map<String, String?> userData = await getUserData();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = userData['userId'];
    String? userName = userData['userName'];
    String? userPhone = userData['phoneNumber'];
    List<String>? routeList = prefs.getStringList('routeString');
    String? userRoute =
        routeList != null && routeList.isNotEmpty ? routeList.first : null;
    String? userRegion = userData['region'];
    String? userRegionId = userData['regionId'];
    String? userJobRole = userData['job_role'];
    print("Selected Target Route: $selectedRoute");
    print(" Validation passed! Adding stock transfer...");
    print("Selected Route: $selectedRoute");
    print("Selected Executive: $selectedExecutiveForSt");
    print(">>> asdasdasdasdasdasdasd = '$staffType'");
    try {
      isLoadingStock = true;
      notifyListeners();

      String targetRoute = selectedRoute;
      String LdocumentId = DateTime.now()
          .add(const Duration(milliseconds: 5))
          .millisecondsSinceEpoch
          .toString();
      String UdocumentId = DateTime.now()
          .add(const Duration(milliseconds: 6))
          .millisecondsSinceEpoch
          .toString();
      String loadedTransferId = DateTime.now()
          .add(const Duration(milliseconds: 1))
          .millisecondsSinceEpoch
          .toString();
      String unloadedTransferId = DateTime.now()
          .add(const Duration(milliseconds: 2))
          .millisecondsSinceEpoch
          .toString();
      String commonId = DateTime.now()
          .add(const Duration(milliseconds: 3))
          .millisecondsSinceEpoch
          .toString();

      List<Map<String, dynamic>> loadedProducts = [];
      List<Map<String, dynamic>> unloadedProducts = [];

      if (stockTransferData.otherProducts != null) {
        Map<String, dynamic> otherProducts =
            stockTransferData.otherProducts as Map<String, dynamic>;

        if (otherProducts.containsKey('LOADED')) {
          List<dynamic> loadedOthersFromUI =
              otherProducts['LOADED'] as List<dynamic>;
          for (var product in loadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              loadedProducts.add({
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'LOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              });
            }
          }
        }

        if (otherProducts.containsKey('UNLOADED')) {
          List<dynamic> unloadedOthersFromUI =
              otherProducts['UNLOADED'] as List<dynamic>;
          for (var product in unloadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              unloadedProducts.add({
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'UNLOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              });
            }
          }
        }
      }

      List<LoadedClass> loadedProductsWithQuantity =
          loadingList.where((product) {
        try {
          int qty = int.tryParse(product.controller.text) ?? 0;

          bool isFiveGallon = product.productId ==
                  (fiveGallonList.isNotEmpty
                      ? fiveGallonList.first.productId
                      : null) ||
              product.productId ==
                  (emptyFiveGallonList.isNotEmpty
                      ? emptyFiveGallonList.first.productId
                      : null) ||
              (product.productName
                      .toLowerCase()
                      .contains("Filled Five Gallon Bottle") ??
                  false) ||
              (product.productName
                      .toLowerCase()
                      .contains("Empty Five Gallon Bottle") ??
                  false);

          return qty > 0 && !isFiveGallon;
        } catch (e) {
          return false;
        }
      }).toList();

      List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
          .where((product) =>
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0 &&
              !(product.productCategory.toLowerCase() == "others" ||
                  product.subCategoryName.toLowerCase() == "others" ||
                  (product.productCategory.toLowerCase() == "accessories" &&
                      product.subCategoryName.toLowerCase() == "others")))
          .toList();

      for (var product in loadedProductsWithQuantity) {
        var productData = {
          'productName': product.productName,
          'productCategory': product.productCategory ?? '',
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId': '',
          'ITEM_CODE': product.itemCode,
        };
        loadedProducts.add(productData);
      }

      for (var product in unloadedProductsWithQuantity) {
        var productData = {
          'productName': product.productName,
          'productCategory': product.productCategory ?? '',
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'UNLOADED',
          'transferId': '',
          'ITEM_CODE': product.itemCode,
        };
        unloadedProducts.add(productData);
      }

      bool hasFiveGallonLoaded = (loadingFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(loadingFiveGallonBottleController.text) != null &&
              int.parse(loadingFiveGallonBottleController.text) > 0) ||
          (loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(loadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(loadedEmptyFiveGallonBottleController.text) > 0);

      bool hasFiveGallonUnloaded = (unloadedFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(unloadedFiveGallonBottleController.text) != null &&
              int.parse(unloadedFiveGallonBottleController.text) > 0) ||
          (unloadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(unloadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(unloadedEmptyFiveGallonBottleController.text) > 0);

      bool hasLoadedItems = loadedProducts.isNotEmpty || hasFiveGallonLoaded;
      bool hasUnloadedItems =
          unloadedProducts.isNotEmpty || hasFiveGallonUnloaded;

      String transferId = (hasLoadedItems && hasUnloadedItems)
          ? commonId
          : (hasLoadedItems ? loadedTransferId : unloadedTransferId);

      for (var product in loadedProducts) {
        product['transferId'] = transferId;
      }
      for (var product in unloadedProducts) {
        product['transferId'] = transferId;
      }

      WriteBatch batch = db.batch();
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      if (hasLoadedItems) {
        DocumentReference loadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(LdocumentId);
        String stocksDocumentId = (staffType == 'Sales Executive')
            ? selectedExecutiveId
            : selectedRouteId;
        String executiveId = userId ?? '';
        var loadedData = {
          "ROUTE_NUMBER": userRoute,
          "REGION_NAME": userRegion,
          "REGION_ID": userRegionId,
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": LdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
              int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": userId,
          "ADDED_BY_NAME": userName,
          "ADDED_BY_TYPE": userJobRole,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        };

        if (staffType == 'Sales Executive') {
          loadedData["SALES_EXECUTIVE_NAME"] = selectedExecutiveForSt;
          loadedData["TRANSFER_TO_EXECUTIVE_ID"] = selectedExecutiveId;
        } else {
          loadedData["TRANSFER_TO_ROUTE_NUMBER"] = selectedRoute;
          loadedData["TRANSFER_TO_ROUTE_ID"] = selectedRouteId;
        }
        batch.set(loadedTransferRef, loadedData);
        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
        }
        if (executiveId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(executiveId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
        }
      }
      String savedStaffType = staffType;
      String savedExeId = selectedExecutiveId;
      String savedExeName = selectedExecutiveForSt;
      String savedRoute = selectedRoute;
      String savedRouteId = selectedRouteId;

      print(">>> staffTypsaaae = '$savedStaffType'");
      try {
        await batch.commit();

        print(">>> staffType = '$savedStaffType'");

        if (savedStaffType == 'Sales Executive') {
          print(">>> EXECUTIVE branch");
          await pendingStatusAdd(
            exeId: savedExeId,
            exeName: savedExeName,
          );
        } else {
          print(">>> ROUTE branch");
          await pendingStatusAdd(
            routeNumber: savedRoute,
            routeId: savedRouteId,
          );
        }
        clearControllers();
        isLoadingStock = false;
        notifyListeners();

        print("Driver-to-Driver stock transfer successfully initiated");
      } catch (e) {
        print("Batch write error: $e");
        isLoadingStock = false;
        notifyListeners();
      }
    } catch (e) {
      print("Driver-to-Driver stock transfer unexpected error: $e");
      isLoadingStock = false;
      notifyListeners();
    }
  }

  Future<void> pendingStatusAdd({
    String? exeId,
    String? exeName,
    String? routeNumber,
    String? routeId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? loginUserId = prefs.getString('userId');
      String? loginUserName = prefs.getString('userName');
      String? loginPhoneNumber = prefs.getString('phoneNumber');
      String? route = prefs.getString('route');
      String? region = prefs.getString('region');
      String? regionId = prefs.getString('regionId');
      String? loginJobRole = prefs.getString('job_role');
      List<String>? staffRouteId = prefs.getStringList('routeId');
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
            uaeTime.millisecondsSinceEpoch);
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();
      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      print("ssssssssssssssssssss");
      // ── Executive selected ──
      if (exeId != null) {
        QuerySnapshot existing = await db
            .collection("DAILY_CLOSING")
            .where("ADDED_EXECUTIVE_ID", isEqualTo: exeId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .get();

        if (existing.docs.isNotEmpty) {
          print("Already exists for executive $exeId. Skipping...");
          return;
        }

        await db.collection("DAILY_CLOSING").doc(id).set({
          "ID": id,
          "ADDED_BY_REGION_ID": regionId,
          "ADDED_BY_REGION": region,
          "ADDED_BY_ID": loginUserId,
          // "ADDED_BY_PHONE": operatorPhone,
          "ADDED_BY_NAME": loginUserName,
          "ADDED_DATE": addedDate,
          "ADDED_EXECUTIVE_ID": exeId,
          "ADDED_EXECUTIVE_NAME": exeName,
          "STATUS": "Pending",
          "TYPE": "Executive",
        }, SetOptions(merge: true));

        print("Daily closing added for executive: $exeId");
      }

      // ── Route selected ──
      else if (routeNumber != null) {
        QuerySnapshot existing = await db
            .collection("DAILY_CLOSING")
            .where("ADDED_ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .get();

        if (existing.docs.isNotEmpty) {
          print("Already exists for route $routeNumber. Skipping...");
          return;
        }

        await db.collection("DAILY_CLOSING").doc(id).set({
          "ID": id,
          "ADDED_BY_REGION_ID": regionId,
          "ADDED_BY_REGION": region,
          "ADDED_BY_ID": loginUserId,
          // "ADDED_BY_PHONE": operatorPhone,
          "ADDED_BY_NAME": loginUserName,
          "ADDED_DATE": addedDate,
          "ADDED_ROUTE_NUMBER": routeNumber,
          "ADDED_ROUTE_ID": routeId,
          "STATUS": "Pending",
          "TYPE": "Route",
        }, SetOptions(merge: true));

        print("Daily closing added for route: $routeNumber");
      }
    } catch (e) {
      print("Error adding pending status: $e");
    }
  }

  String dailyClosingStatus = "No Status";

  Future<void> fetchDailyClosingStatus({
    required String regionID,
    required String id,
    required DateTime startOfDay,
    required DateTime endOfDay,
  }) async {
    try {
      String startStr =
          "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
      String endStr =
          "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
      Query query = db
          .collection('DAILY_CLOSING')
          // .where('CLOSED_BY_REGION_ID', isEqualTo: regionID)
          .where('ADDED_EXECUTIVE_ID', isEqualTo: id)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endStr);

      final querySnapshot = await query.get();

      print("Documents found: ${querySnapshot.docs.length}");

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        final status = doc['STATUS'];
        dailyClosingStatus = status;
        notifyListeners();
        print('Status: $status');
      } else {
        dailyClosingStatus = 'N/A';
        notifyListeners();
        print('No matching daily closing record found');
      }
    } catch (e) {
      print('Error fetching daily closing status: $e');
    }
  }

  Future<String> cashSettledOrNot(
      String staffId, DateTime startDate, DateTime endDate) async {
    final snapshot = await db
        .collection('CASHIER_SETTLEMENT')
        .where('STAFF_ID', isEqualTo: staffId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();

    final isClosed = snapshot.docs.any(
      (doc) => doc.data().containsKey('STATUS') && doc['STATUS'] == 'Closed',
    );
    return isClosed ? "Closed" : "Not Closed";
  }

  String accountStatus = "";
  void checkAccountStatus(
      String staffId, DateTime startDate, DateTime endDate) async {
    accountStatus = await cashSettledOrNot(staffId, startDate, endDate);
    notifyListeners();
  }

  Future<Map<String, List<StockTransferClass>>>
      getVehicleStatusExecutive() async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    try {
      Map<String, String?> userData = await getUserData();

      String? userId = userData['userId'];
      String? userName = userData['userName'];
      String? userPhone = userData['phoneNumber'];
      String? userRoute = userData['route'];
      String? userRegion = userData['region'];
      String? userRegionId = userData['regionId'];
      String? userJobRole = userData['job_role'];

      String currentRoute = userRoute.toString() ?? "";

      String routesString = userRoute.toString() ?? "";

      routesString = routesString.replaceAll('[', '').replaceAll(']', '');
      List<String> routes = routesString.split(', ');

      routes = routes.map((route) => route.trim()).toList();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("REGION_ID", whereIn: routes)
          .where("TYPE_ID", isEqualTo: userId)
          .get();

      print(
          "Found ${stockSnapshot.docs.length} executive stocks for routes $routes");

      if (stockSnapshot.docs.isEmpty) {
        return {
          'loadedOnly': loadedOnlyList,
          'unloadedOnly': unloadedOnlyList,
          'loadedAndUnloaded': loadedAndUnloadedList,
        };
      }

      // Create maps to group loaded and unloaded transfers by their transferId
      Map<String, StockTransferClass> loadedTransfers = {};
      Map<String, StockTransferClass> unloadedTransfers = {};

      for (var doc in stockSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Get PRODUCTS subcollection for this stock document
        QuerySnapshot productsSnapshot = await db
            .collection("STOCKS")
            .doc(doc.id)
            .collection("PRODUCTS")
            .get();

        // Process other products from PRODUCTS subcollection
        Map<String, List<Map<String, dynamic>>> processedOtherProducts = {
          "PET_BOTTLES": [],
          "ACCESSORIES": [],
        };

        for (var productDoc in productsSnapshot.docs) {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;
          String category = productData["productCategory"] ?? "";

          if (category.contains("Pet Bottles") || category.contains("Bottle")) {
            processedOtherProducts["PET_BOTTLES"]!
                .add(Map<String, dynamic>.from(productData));
          } else {
            processedOtherProducts["ACCESSORIES"]!
                .add(Map<String, dynamic>.from(productData));
          }
        }

        // Create transfer object with data from STOCKS and its PRODUCTS subcollection
        StockTransferClass transfer = StockTransferClass(
          executiveName: data["TYPE_NAME"] ?? "",
          dailyClosingStatus:
              "Pending", // Default value as it might not exist in STOCKS
          routeNumber: data["REGION_ID"] ?? "",
          regionName: data["REGION_NAME"] ?? "",
          regionId: data["REGION_ID"] ?? "",
          transferType: "LOADED", // Default value for demonstration
          transferId: doc.id,
          id: doc.id,
          fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE_STOCK58"] ?? 0,
          emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE_STOCK58"] ?? 0,
          otherProducts: processedOtherProducts,
          addedBy: data["TYPE_NAME"] ?? "",
          addedByType: data["TYPE"] ?? "",
          addedDate: data["LAST_UPDATED"] ?? DateTime.now().toString(),
          transferTo: "",
          transferStatus: "Approved", // Default value for demonstration
          approvedDate: null,
          approvedBy: "",
          approvedUserType: "",
        );

        // For demonstration, we're adding all records as loadedTransfers
        // You may need to adjust this logic based on your actual requirements
        loadedTransfers[doc.id] = transfer;
      }

      // Since we're only fetching from STOCKS collection now, we'll only have loadedOnly list
      for (var transferId in loadedTransfers.keys) {
        loadedOnlyList.add(loadedTransfers[transferId]!);
      }

      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } catch (e) {
      print("Error fetching stock data: $e");
      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    }
  }

  Map<String, dynamic> calculateNetInventory(
      List<StockTransferClass> transfersList) {
    int netFilledBottles = 0;
    int netEmptyBottles = 0;

    Map<String, int> petBottlesMap = {};
    Map<String, int> accessoriesMap = {};

    for (var transfer in transfersList) {
      if (transfer.transferType == "LOADED") {
        netFilledBottles += transfer.fiveGallonBottle ?? 0;
        netEmptyBottles += transfer.emptyFiveGallonBottle ?? 0;

        if (transfer.otherProducts != null) {
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) + quantity;
          }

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

        if (transfer.otherProducts != null) {
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) - quantity;
          }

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
        int loadedFilled = transfer.fiveGallonBottle ?? 0;
        int loadedEmpty = transfer.emptyFiveGallonBottle ?? 0;
        int unloadedFilled = transfer.unloadedFiveGallonBottle ?? 0;
        int unloadedEmpty = transfer.unloadedEmptyFiveGallonBottle ?? 0;

        netFilledBottles += (loadedFilled - unloadedFilled);
        netEmptyBottles += (loadedEmpty - unloadedEmpty);

        if (transfer.otherProducts != null) {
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

  Future<void> verifyStockConsistency() async {
    try {
      WriteBatch consistencyBatch = db.batch();

      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isEmpty) {
        print("No inventory document found!");
        return;
      }

      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> inventoryProducts =
          inventoryDoc.get("OTHER_PRODUCTS") ?? [];

      QuerySnapshot warehouseQuery = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print("No warehouse document found!");
        return;
      }

      String warehouseDocId = warehouseQuery.docs.first.id;

      for (var invProduct in inventoryProducts) {
        String productId = invProduct['productId'];
        int invQuantity = invProduct['quantity'] ?? 0;

        DocumentSnapshot warehouseProductDoc = await db
            .collection("STOCKS")
            .doc(warehouseDocId)
            .collection("PRODUCTS")
            .doc(productId)
            .get();

        if (warehouseProductDoc.exists) {
          int warehouseQuantity = warehouseProductDoc.get("STOCK") ?? 0;

          if (invQuantity != warehouseQuantity) {
            consistencyBatch.update(
                db
                    .collection("STOCKS")
                    .doc(warehouseDocId)
                    .collection("PRODUCTS")
                    .doc(productId),
                {
                  "STOCK": invQuantity,
                  "LAST_UPDATE":
                      DateTime.now().millisecondsSinceEpoch.toString()
                });

            print(
                "  Added to batch: Warehouse to be updated to match inventory ($invQuantity)");
          } else {
            print(
                "✓ Product ${invProduct['productName']} consistent: $invQuantity");
          }
        } else {
          print(
              "WARNING: Product ${invProduct['productName']} exists in inventory but not in warehouse!");
        }
      }

      // Execute the consistency batch
      await consistencyBatch.commit();
      print("VERIFICATION COMPLETE");
    } catch (e) {
      print("Error verifying stock consistency: $e");
    }
  }

  void clearControllers() {
    for (var product in loadingList) {
      product.controller.clear();
    }
    for (var product in unloadedList) {
      product.controller.clear();
    }
    routeController.clear();
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
    selectedExecutiveForSt = '';
    selectedExecutiveId = '';
    selectedRoute = '';
    selectedRouteId = '';
    _staffType = 'Route';
    _stockTransferData = StockTransferClass(
      fiveGallonBottle: 0,
      emptyFiveGallonBottle: 0,
      unloadedFiveGallonBottle: 0,
      unloadedEmptyFiveGallonBottle: 0,
      otherProducts: {'LOADED': [], 'UNLOADED': []},
    );
    notifyListeners();
  }

  Map<String, dynamic> calculateRemainingInventory(
    dynamic stockDetails,
    List<Map<String, dynamic>> loadedPetBottles,
    List<Map<String, dynamic>> unloadedPetBottles,
    List<Map<String, dynamic>> loadedAccessories,
    List<Map<String, dynamic>> unloadedAccessories,
    List<Map<String, dynamic>> loadedOthers,
    List<Map<String, dynamic>> unloadedOthers,
  ) {
    int filledBottlesRemaining = (stockDetails.fiveGallonBottle ?? 0) -
        (stockDetails.unloadedFiveGallonBottle ?? 0);

    int emptyBottlesRemaining = (stockDetails.emptyFiveGallonBottle ?? 0) -
        (stockDetails.unloadedEmptyFiveGallonBottle ?? 0);

    List<Map<String, dynamic>> remainingPetBottles =
        calculateProductRemaining(loadedPetBottles, unloadedPetBottles);

    List<Map<String, dynamic>> remainingOthers =
        calculateProductRemaining(loadedOthers, unloadedOthers);

    List<Map<String, dynamic>> remainingAccessories =
        calculateProductRemaining(loadedAccessories, unloadedAccessories);

    return {
      'filledBottlesRemaining': filledBottlesRemaining,
      'emptyBottlesRemaining': emptyBottlesRemaining,
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories,
      'remainingOthers': remainingOthers,
    };
  }

  List<Map<String, dynamic>> calculateProductRemaining(
      List<Map<String, dynamic>> loadedProducts,
      List<Map<String, dynamic>> unloadedProducts) {
    Map<String, Map<String, dynamic>> productMap = {};

    for (var product in loadedProducts) {
      String productName = product['productName'] ?? 'Unknown';
      int quantity = product['quantity'] ?? 0;
      String category = product['productCategory'] ?? '';

      productMap[productName] = {
        'productName': productName,
        'quantity': quantity,
        'productCategory': category,
      };
    }

    for (var product in unloadedProducts) {
      String productName = product['productName'] ?? 'Unknown';
      int unloadedQty = product['quantity'] ?? 0;

      if (productMap.containsKey(productName)) {
        int currentQty = productMap[productName]!['quantity'] ?? 0;
        productMap[productName]!['quantity'] = currentQty - unloadedQty;
      } else {
        productMap[productName] = {
          'productName': productName,
          'quantity': -unloadedQty,
          'productCategory': product['productCategory'] ?? '',
        };
      }
    }

    productMap.removeWhere((key, value) => (value['quantity'] ?? 0) <= 0);

    List<Map<String, dynamic>> result = productMap.values.toList();

    result.sort(
        (a, b) => (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }

  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;

  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];
  List<LoadedClass> returnAccessoriesListForSe = [];
  List<LoadedClass> returnPetBottlesListForSe = [];
  List<ProductClass> returnFiveGallonListForSe = [];
  List<ProductClass> returnEmptyFiveGallonListForSe = [];
  Future<void> fetchFiveGallonBottles() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFiveGallonBottles',
    );
    returnFiveGallonListForSe.clear();
    returnEmptyFiveGallonListForSe.clear();
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('PRODUCTS').get();
      session.trackRead('PRODUCTS', 'all', snapshot.docs.length);

      final allProducts = snapshot.docs.map((doc) {
        return ProductClass.fromFirestore(doc.data());
      }).toList();

      fiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("filled") &&
              product.productCategoryName.toLowerCase().contains("five gallon"))
          .toList();
      returnFiveGallonListForSe = fiveGallonList;

      emptyFiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("empty") &&
              product.productCategoryName.toLowerCase().contains("five gallon"))
          .toList();
      returnEmptyFiveGallonListForSe = emptyFiveGallonList;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching bottles: $e");
    } finally {
      session.end();
    }
  }

  TextEditingController providedFilledFiveGallonCt = TextEditingController();
  TextEditingController providedEmptyFiveGallonCt = TextEditingController();
  TextEditingController returnedFilledFiveGallonCt = TextEditingController();
  TextEditingController returnedEmptyFiveGallonCt = TextEditingController();

  addProductDistribution() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addProductDistribution',
    );
    try {
      List<Map<String, dynamic>> providedList = [];
      List<Map<String, dynamic>> returnedList = [];
      String docId = DateTime.now().millisecondsSinceEpoch.toString();
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userName = prefs.getString('userName');
      String? region = prefs.getString('region');
      String? phoneNumber = prefs.getString('phoneNumber');
      String? regionId = prefs.getString('regionId');
      HashMap<String, Object> map = HashMap();
      num filledReturnBottle =
          num.tryParse(returnedFilledFiveGallonCt.text) ?? 0;
      if (filledReturnBottle > 0) {
        returnedList.add({
          'productName': 'FILLED FIVE GALLON BOTTLE',
          'productCategory': 'FIVE GALLON BOTTLE',
          'productId': "1747818474929",
          'quantity': filledReturnBottle,
        });
      }
      num emptyReturnBottle = num.tryParse(returnedEmptyFiveGallonCt.text) ?? 0;
      if (emptyReturnBottle > 0) {
        returnedList.add({
          'productName': 'EMPTY FIVE GALLON BOTTLE',
          'productCategory': 'FIVE GALLON BOTTLE',
          'productId': "1747818651623",
          'quantity': emptyReturnBottle,
        });
      }

      for (var petBottle in returnPetBottlesListForSe) {
        num quantity = num.tryParse(petBottle.controller.text) ?? 0;
        if (quantity > 0) {
          returnedList.add({
            'productId': petBottle.productId,
            'productName': petBottle.productName,
            'productCategory': petBottle.productCategory,
            'quantity': quantity,
          });
        }
      }
      for (var petBottle in returnAccessoriesListForSe) {
        num quantity = num.tryParse(petBottle.controller.text) ?? 0;
        if (quantity > 0) {
          returnedList.add({
            'productId': petBottle.productId,
            'productName': petBottle.productName,
            'productCategory': petBottle.productCategory,
            'quantity': quantity,
          });
        }
      }
      map["DATE"] = DateTime.now();
      map["REGION_ID"] = regionId!;
      map["REGION"] = region!;
      map["ADDED_BY_NAME"] = userName!;
      map["ADDED_BY_ID"] = userId!;
      map["ADDED_BY_PHONE"] = phoneNumber!;
      if (selectedExecutive != null) {
        map["SALES_EXECUTIVE_NAME"] = selectedExecutive!.staffName;
        map["SALES_EXECUTIVE_ID"] = selectedExecutive!.staffId;
        map["SALES_EXECUTIVE_PHONE"] = selectedExecutive!.staffPhone;
      }
      num filledFiveGallonBottle =
          num.tryParse(providedFilledFiveGallonCt.text) ?? 0;
      if (filledFiveGallonBottle > 0) {
        providedList.add({
          'productName': 'FILLED FIVE GALLON BOTTLE',
          'productCategory': 'FIVE GALLON BOTTLE',
          'productId': "1747818474929",
          'quantity': filledFiveGallonBottle,
        });
      }

      num emptyFiveGallonBottle =
          num.tryParse(providedEmptyFiveGallonCt.text) ?? 0;
      if (emptyFiveGallonBottle > 0) {
        providedList.add({
          'productName': 'EMPTY FIVE GALLON BOTTLE',
          'productCategory': 'FIVE GALLON BOTTLE',
          'productId': "1747818651623",
          'quantity': emptyFiveGallonBottle,
        });
      }

      for (var petBottle in loadingList
          .where((item) => item.productCategory == "Pet Bottles")
          .toList()) {
        num quantity = num.tryParse(petBottle.controller.text) ?? 0;
        if (quantity > 0) {
          providedList.add({
            'productId': petBottle.productId,
            'productName': petBottle.productName,
            'productCategory': petBottle.productCategory,
            'quantity': quantity,
          });
        }
      }

      for (var petBottle in loadingList
          .where((item) =>
              item.productCategory == "Accessories" ||
              item.productCategory == "Others")
          .toList()) {
        num quantity = num.tryParse(petBottle.controller.text) ?? 0;
        if (quantity > 0) {
          providedList.add({
            'productName': petBottle.productName,
            'productId': petBottle.productId,
            'productCategory': petBottle.productCategory,
            'quantity': quantity,
          });
        }
      }
      map["provided"] = providedList;
      map["returned"] = returnedList;
      await db.collection("PRODUCT_DISTRIBUTION").doc(docId).set(map);
      session.trackWrite("PRODUCT_DISTRIBUTION", docId);
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  bool isAnyItemSelected() {
    num total = 0;

    total += num.tryParse(providedFilledFiveGallonCt.text) ?? 0;
    total += num.tryParse(providedEmptyFiveGallonCt.text) ?? 0;
    total += num.tryParse(returnedFilledFiveGallonCt.text) ?? 0;
    total += num.tryParse(returnedEmptyFiveGallonCt.text) ?? 0;

    for (var item in loadingList) {
      total += num.tryParse(item.controller.text) ?? 0;
    }

    for (var item in returnPetBottlesListForSe) {
      total += num.tryParse(item.controller.text) ?? 0;
    }

    for (var item in returnAccessoriesListForSe) {
      total += num.tryParse(item.controller.text) ?? 0;
    }

    return total > 0;
  }

  clearDistributionControllers() {
    selectedExecutive = null;
    providedFilledFiveGallonCt.clear();
    providedEmptyFiveGallonCt.clear();
    returnedFilledFiveGallonCt.clear();
    returnedEmptyFiveGallonCt.clear();

    for (var item in loadingList) {
      item.controller.clear();
    }
    for (var item in returnPetBottlesListForSe) {
      item.controller.clear();
    }

    for (var item in returnAccessoriesListForSe) {
      item.controller.clear();
    }
    notifyListeners();
  }

// for route ..
  String _selected = '';
  String get selected => _selected;

  void selectType(String value) {
    _selected = value;
    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  List<String> assignedRoutes = [];
  Future<void> loadRoutesForRegion(String regionName) async {
    assignedRoutes = await getRouteNumbersByRegion(regionName);

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  StockTransferClass _stockTransferData = StockTransferClass();

  StockTransferClass get stockTransferData => _stockTransferData;

  void updateStockTransferData(StockTransferClass data) {
    _stockTransferData = data;

    notifyListeners();
  }

  List<ProductClass> accessoriesListForRoute = [];
  List<ProductClass> petBottlesListForRoute = [];
  List<ProductClass> fiveGallonListForRoute = [];

  List<LoadedClass> loadingList = [];
  List<UnloadedClass> unloadedList = [];

  void calculateAndUpdateRemainingStock() {
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];

    if (stockTransferData.otherProducts != null) {
      Map<String, dynamic> otherProducts =
          stockTransferData.otherProducts as Map<String, dynamic>;

      if (otherProducts.containsKey('LOADED')) {
        List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;
        for (var product in loadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              loadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              loadedAccessories.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }

      if (otherProducts.containsKey('UNLOADED')) {
        List<dynamic> unloadedProducts =
            otherProducts['UNLOADED'] as List<dynamic>;
        for (var product in unloadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              unloadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              unloadedAccessories.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }
    }

    for (var item in loadingList) {
      item.controller.text = '0';
    }

    for (var item in unloadedList) {
      item.controller.text = '0';
    }

    for (var bottle in loadedPetBottles) {
      var matchingItem = loadingList.firstWhere(
        (item) =>
            item.productName == bottle['productName'] &&
            item.productCategory == 'Pet Bottles',
        orElse: () => loadingList.first,
      );
      matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
    }

    for (var accessory in loadedAccessories) {
      var matchingItem = loadingList.firstWhere(
        (item) =>
            item.productName == accessory['productName'] &&
            item.productCategory == 'Accessories',
        orElse: () => loadingList.first,
      );
      matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
    }

    for (var bottle in unloadedPetBottles) {
      var matchingItem = unloadedList.firstWhere(
        (item) =>
            item.productName == bottle['productName'] &&
            item.productCategory == 'Pet Bottles',
        orElse: () => unloadedList.first,
      );
      matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
    }

    for (var accessory in unloadedAccessories) {
      var matchingItem = unloadedList.firstWhere(
        (item) =>
            item.productName == accessory['productName'] &&
            item.productCategory == 'Accessories',
        orElse: () => unloadedList.first,
      );
      matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
    }

    notifyListeners();
  }

  Map<String, RegionPrice> _extractRegionalPrices(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCT_PRICE"] ?? {};
    Map<String, RegionPrice> regionalPrices = {};

    for (String regionName in regionsMap.keys) {
      var regionData = regionsMap[regionName];
      if (regionData is Map) {
        regionalPrices[regionName] = RegionPrice(
          price: _extractDouble(regionData, "PRICE"),
          offerPrice: _extractDouble(regionData, "OFFER_PRICE"),
          offPrice: _extractDouble(regionData, "OFF_PRICE"),
        );
      }
    }
    return regionalPrices;
  }

  double _extractDouble(Map<dynamic, dynamic> data, String key) {
    var value = data[key];
    if (value is double) {
      return value;
    } else if (value is num) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  Future<void> getAllProducts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProducts',
    );
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      fiveGallonList.clear();
      returnAccessoriesListForSe.clear();
      returnPetBottlesListForSe.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead("PRODUCTS", "all", productData.docs.length);

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();

          Map<String, RegionPrice>? regionalPrices =
              _extractRegionalPrices(productMap);

          LoadedClass loadedProduct = LoadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            itemCode: productMap['ITEM_CODE'] ?? '',
            // regionalPrices: regionalPrices,
          );

          UnloadedClass unloadedProduct = UnloadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            itemCode: productMap['ITEM_CODE'] ?? '',
            // regionalPrices: regionalPrices,
          );

          switch (productMap['PRODUCT_CATEGORY_NAME']) {
            case 'Accessories':
            case 'Others':
              ProductClass accessoryProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
                productMap['ITEM_CODE'] ?? '',
              );
              accessoriesListForRoute.add(accessoryProduct);
              loadingList.add(loadedProduct);
              returnAccessoriesListForSe.add(loadedProduct);
              unloadedList.add(unloadedProduct);
              productList.add(loadedProduct);
              break;

            case 'Pet Bottles':
              ProductClass petBottleProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
                productMap['ITEM_CODE'] ?? '',
              );
              petBottlesListForRoute.add(petBottleProduct);
              returnPetBottlesListForSe.add(loadedProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
              productList.add(loadedProduct);
              break;

            case 'Five Gallon Bottle':
              ProductClass fiveGallonProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
                productMap['ITEM_CODE'] ?? '',
              );
              fiveGallonList.add(fiveGallonProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
              break;
            case 'Five Gallon Filled Damage Bottle':
            case 'Empty Gallon Damage Bottle':
              unloadedList.add(unloadedProduct);
              break;
          }
        }
        fetchFiveGallonBottles();
        notifyListeners();
      }
    } catch (error) {
      session.trackError(error.toString());
      print("Error fetching products: $error");
    } finally {
      session.end();
    }
  }

// controllers ........
  TextEditingController loadingFiveGallonBottleController =
      TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController =
      TextEditingController();

// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController =
      TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController =
      TextEditingController();

  List<NotificationModelForSe> notificationsList = [];
  bool isLoadingNotification = false;

  loadingNotification(bool value) {
    isLoadingNotification = value;
    notifyListeners();
  }

  /// Trim-aware match for NOTIFICATION_ROUTES vs active route string.
  bool notificationRoutesMatchRaw(dynamic rawRoutes, String route) {
    final want = route.trim();
    if (want.isEmpty) return false;
    if (rawRoutes is List) {
      for (final x in rawRoutes) {
        if (x.toString().trim() == want) return true;
      }
    } else if (rawRoutes != null && rawRoutes.toString().trim().isNotEmpty) {
      if (rawRoutes.toString().trim() == want) return true;
    }
    return false;
  }

  /// Trim-aware match for NOTIFICATION_REGION_ID vs staff region id.
  bool notificationRegionIdsMatchRaw(dynamic rawIds, String regionId) {
    final want = regionId.trim();
    if (want.isEmpty) return false;
    if (rawIds is List) {
      for (final x in rawIds) {
        if (x.toString().trim() == want) return true;
      }
    } else if (rawIds != null && rawIds.toString().trim().isNotEmpty) {
      if (rawIds.toString().trim() == want) return true;
    }
    return false;
  }

  fetchNotificationForSalesExecutive(String regionId, String route) async {
    loadingNotification(true);
    notificationsList.clear();

    final snapshot = await db
        .collection("NOTIFICATIONS")
        .where("NOTIFICATION_REGION_ID", arrayContains: regionId)
        .orderBy("NOTIFICATION_ADDED_TIME", descending: true)
        .get();

    if (snapshot.docs.isNotEmpty) {
      for (var doc in snapshot.docs) {
        final map = doc.data();

        if (!notificationRoutesMatchRaw(map["NOTIFICATION_ROUTES"], route)) {
          continue;
        }

        final List<String> routes =
            List<String>.from(map["NOTIFICATION_ROUTES"] ?? []);
        final List<String> regions =
            List<String>.from(map["NOTIFICATION_REGION"] ?? []);
        final List<String> regionIds =
            List<String>.from(map["NOTIFICATION_REGION_ID"] ?? []);
        final List<String> viewedBy = List<String>.from(map["VIEWED_BY"] ?? []);

        final Timestamp? timestamp = map['NOTIFICATION_ADDED_TIME'];
        final DateTime addedDate = timestamp?.toDate() ?? DateTime.now();

        notificationsList.add(NotificationModelForSe(
          doc.id,
          map["NOTIFICATION_TITLE"] ?? "",
          map["NOTIFICATION_DESCRIPTION"] ?? "",
          regions,
          regionIds,
          routes,
          viewedBy,
          map["NOTIFICATION_ADDED_BY"] ?? "",
          addedDate,
        ));
      }
    }

    loadingNotification(false);
    notifyListeners();
  }

  fetchNotificationForSalesMan(String regionId, String route) async {
    loadingNotification(true);
    notificationsList.clear();
    notifyListeners();

    try {
      final snapshot = await db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_JOB_ROLE", arrayContains: "Salesman")
          .get();

      for (var element in snapshot.docs) {
        final Map<dynamic, dynamic> map = element.data() as Map;

        if (!notificationRoutesMatchRaw(map["NOTIFICATION_ROUTES"], route)) {
          continue;
        }

        if (!notificationRegionIdsMatchRaw(
            map["NOTIFICATION_REGION_ID"], regionId)) {
          continue;
        }

        List<dynamic> regions = [];
        if (map["NOTIFICATION_REGION"] is List) {
          regions = List<String>.from(map["NOTIFICATION_REGION"]);
        } else if (map["NOTIFICATION_REGION"] != null) {
          regions = [map["NOTIFICATION_REGION"].toString()];
        }

        List<dynamic> regionIds = [];
        if (map["NOTIFICATION_REGION_ID"] is List) {
          regionIds = List<String>.from(map["NOTIFICATION_REGION_ID"]);
        } else if (map["NOTIFICATION_REGION_ID"] != null) {
          regionIds = [map["NOTIFICATION_REGION_ID"].toString()];
        }

        List<dynamic> routes = [];
        if (map["NOTIFICATION_ROUTES"] is List) {
          routes = List<String>.from(map["NOTIFICATION_ROUTES"]);
        } else if (map["NOTIFICATION_ROUTES"] != null) {
          routes = [map["NOTIFICATION_ROUTES"].toString()];
        }

        List<dynamic> viewedBy = [];
        if (map["VIEWED_BY"] is List) {
          viewedBy = List<String>.from(map["VIEWED_BY"]);
        } else if (map["VIEWED_BY"] != null) {
          viewedBy = [map["VIEWED_BY"].toString()];
        }

        DateTime addedDate = DateTime.now();

        if (map['NOTIFICATION_ADDED_TIME'] != null &&
            map['NOTIFICATION_ADDED_TIME'] is Timestamp) {
          addedDate = (map['NOTIFICATION_ADDED_TIME'] as Timestamp).toDate();
        }

        notificationsList.add(NotificationModelForSe(
          element.id,
          map["NOTIFICATION_TITLE"] ?? "",
          map["NOTIFICATION_DESCRIPTION"] ?? "",
          regions,
          regionIds,
          routes,
          viewedBy,
          map["NOTIFICATION_ADDED_BY"] ?? "",
          addedDate,
        ));
      }
    } finally {
      loadingNotification(false);
      notifyListeners();
    }
  }

  /// Unread count for **Salesman** (matches [fetchNotificationForSalesMan] rules).
  Stream<int> getUnreadNotificationsCountForSalesMan(
    String regionId,
    String route,
    String currentUserId,
  ) {
    return db
        .collection("NOTIFICATIONS")
        .where("NOTIFICATION_JOB_ROLE", arrayContains: "Salesman")
        .snapshots()
        .map((snapshot) {
      int count = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

        if (!notificationRegionIdsMatchRaw(
            data["NOTIFICATION_REGION_ID"], regionId)) {
          continue;
        }
        if (!notificationRoutesMatchRaw(data["NOTIFICATION_ROUTES"], route)) {
          continue;
        }

        List<String> viewedBy = [];
        if (data["VIEWED_BY"] is List) {
          viewedBy = List<String>.from(data["VIEWED_BY"]);
        } else if (data["VIEWED_BY"] != null) {
          viewedBy = [data["VIEWED_BY"].toString()];
        }

        if (!viewedBy.contains(currentUserId)) {
          count++;
        }
      }

      return count;
    });
  }

  /// Unread count for **Sales Executive** (matches [fetchNotificationForSalesExecutive] rules).
  Stream<int> getUnreadNotificationsCountForSalesExecutive(
    String regionId,
    String route,
    String currentUserId,
  ) {
    if (regionId.trim().isEmpty) {
      return Stream.value(0);
    }

    return db
        .collection("NOTIFICATIONS")
        .where("NOTIFICATION_REGION_ID", arrayContains: regionId)
        .snapshots()
        .map((snapshot) {
      int count = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

        if (route.trim().isNotEmpty &&
            !notificationRoutesMatchRaw(data["NOTIFICATION_ROUTES"], route)) {
          continue;
        }

        List<String> viewedBy = [];
        if (data["VIEWED_BY"] is List) {
          viewedBy = List<String>.from(data["VIEWED_BY"]);
        } else if (data["VIEWED_BY"] != null) {
          viewedBy = [data["VIEWED_BY"].toString()];
        }

        if (!viewedBy.contains(currentUserId)) {
          count++;
        }
      }

      return count;
    });
  }

  Future<void> markNotificationsAsViewed(String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markNotificationsAsViewed',
      customTag: userId,
    );
    try {
      WriteBatch batch = FirebaseFirestore.instance.batch();
      for (var order in notificationsList) {
        DocumentReference orderRef =
            db.collection("NOTIFICATIONS").doc(order.notificationID);
        batch.update(orderRef, {
          "VIEWED_BY": FieldValue.arrayUnion([userId])
        });
      }
      await batch.commit();
      session.trackWrite(
          "NOTIFICATIONS", "batch-mark-viewed", notificationsList.length);
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  List<TextEditingController> customerPhoneControllers = [
    TextEditingController()
  ];

  void addNewPhoneField() {
    if (customerPhoneControllers.length < 4) {
      customerPhoneControllers.add(TextEditingController());
    }
    notifyListeners();
  }

  void removePhoneField(int index) {
    customerPhoneControllers.removeAt(index);
    notifyListeners();
  }

  TextEditingController dsrClearanceRemarkForSeCt = TextEditingController();

  addDSRClearanceRequest(CustomerDetailsModel customerData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDSRClearanceRequest',
      customTag: customerData.customerId,
    );
    try {
      HashMap<String, Object> dsrMap = HashMap();
      final prefs = await SharedPreferences.getInstance();
      String? staffName = prefs.getString("userName");
      String key = "${DateTime.now().millisecondsSinceEpoch}";
      dsrMap["ADDED_DATE"] = DateTime.now();
      dsrMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
      dsrMap["CUSTOMER_ID"] = customerData.customerId;
      dsrMap["CUSTOMER_NAME"] = customerData.customerName;
      dsrMap["CUSTOMER_PHONE"] = customerData.customerPhone;
      dsrMap["CUSTOMER_PRICE"] = customerData.customerPrice;
      dsrMap["CUSTOMER_PHONE_NUMBERS"] = customerData.customerPhoneNumbers;
      dsrMap["EMAIL_ID"] = customerData.email;
      dsrMap["BACHELOR"] = customerData.isBachelor;
      dsrMap["EXISTING_CUSTOMER"] = customerData.isExistingCustomer;
      dsrMap["CREDIT_CUSTOMER"] = customerData.isCreditCustomer;
      dsrMap["WHATSAPP_NUMBER"] = customerData.whatsappNumber;
      dsrMap["REGION"] = customerData.region;
      dsrMap["REGION_ID"] = customerData.regionId;
      dsrMap["ROUTE_NUMBER"] = customerData.route;
      dsrMap["STREET_NAME"] = customerData.streetName;
      dsrMap["MAIN_ROAD"] = customerData.mainRoad;
      dsrMap["LAND_MARK"] = customerData.landMark;
      dsrMap["BUILDING_NAME"] = customerData.buildingName;
      dsrMap["BUILDING_NUMBER"] = customerData.buildingNumber;
      dsrMap["BUILDING_ID"] = customerData.buildingId;
      dsrMap["REQUIRED_BOTTLES"] = customerData.requiredBottles;
      dsrMap["FLOOR"] = customerData.floor;
      dsrMap["ROOM_NUMBER"] = customerData.roomNumber;
      dsrMap["DND_STATUS"] = customerData.dndStatus;
      dsrMap["DELIVERY_DAY"] = customerData.serviceDay;
      dsrMap["LOCATION"] = customerData.location;
      dsrMap["LATITUDE"] = customerData.latitude;
      dsrMap["LONGITUDE"] = customerData.longitude;
      dsrMap["BUILDING_LOCATION"] = customerData.buildingLocation;
      dsrMap["CUSTOMER_CATEGORY"] = customerData.classification;
      dsrMap["SALES_EXECUTIVE_REMARK"] = dsrClearanceRemarkForSeCt.text;
      dsrMap["SALES_EXECUTIVE_NAME"] = staffName ?? '';
      dsrMap["SE_REMARK_ADDED_DATE"] = DateTime.now();
      dsrMap["STATUS"] = "PENDING";
      dsrMap["MANAGER_REMARK_ADDED_STATUS"] = "NO";

      db
          .collection("CUSTOMERS")
          .doc(customerData.customerId)
          .set({"DSR_CLEARANCE_REQUEST_SENT": "YES"}, SetOptions(merge: true));
      session.trackWrite("CUSTOMERS", customerData.customerId);

      QuerySnapshot snapshot = await db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerData.customerId)
          .where("STATUS", isEqualTo: "CANCELLED")
          .limit(1)
          .get();
      session.trackRead("BILLS", "query-cancelled-${customerData.customerId}",
          snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        db.collection("BILLS").doc(snapshot.docs.first.id).set(
            {"SALES_EXECUTIVE_REMARK": dsrClearanceRemarkForSeCt.text},
            SetOptions(merge: true));
        session.trackWrite("BILLS", snapshot.docs.first.id);
      }
      db.collection("DSR_CLEARANCE_REQUESTS").doc(key).set(dsrMap);
      session.trackWrite("DSR_CLEARANCE_REQUESTS", key);
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<bool> checkDsrClearanceRequestSent(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkDsrClearanceRequestSent',
      customTag: customerId,
    );
    try {
      final snapshot = await db
          .collection('DSR_CLEARANCE_REQUESTS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();
      session.trackRead(
          'DSR_CLEARANCE_REQUESTS', 'query-$customerId', snapshot.docs.length);
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  /// Delivery day function....
  List<DeliveryModel> deliveryDayList = [];

  Future<void> fetchDeliveryDays() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDeliveryDays',
    );
    try {
      final doc = await FirebaseFirestore.instance
          .collection("DEFAULTS")
          .doc("DELIVERY_DAYS")
          .get();
      session.trackRead("DEFAULTS", "DELIVERY_DAYS");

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
      session.trackError(e.toString());
      print("Error fetching DELIVERY_DAYS: $e");
    } finally {
      session.end();
    }
  }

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

  bool isLoadingInvoice = false;
  invoiceLoader(bool value) {
    isLoadingInvoice = value;
    notifyListeners();
  }

  bool isLoadingAgreement = false;
  agreementLoader(bool value) {
    isLoadingAgreement = value;
    notifyListeners();
  }

  /// Qr code and generate serialNumber code .......
  int _currentQRIndex = 0;
  final List<ProductModel> _selectedProductsForQR = [];
  bool _isShowingQRDialog = false;
  TextEditingController serialNumberController = TextEditingController();
  final List<SerialNumberModel> _localSerialNumbers = [];
  List<SerialNumberModel> get localSerialNumbers => _localSerialNumbers;
  int get currentQRIndex => _currentQRIndex;
  List<ProductModel> get selectedProductsForQR => _selectedProductsForQR;
  bool get isShowingQRDialog => _isShowingQRDialog;
  ProductModel? get currentProductForQR => _selectedProductsForQR.isNotEmpty &&
          _currentQRIndex < _selectedProductsForQR.length
      ? _selectedProductsForQR[_currentQRIndex]
      : null;
  int get totalSelectedProductsCount => _selectedProductsForQR.length;
  int get remainingQRCount => _selectedProductsForQR.length - _currentQRIndex;

  set isShowingQRDialog(bool val) {
    _isShowingQRDialog = val;
    notifyListeners();
  }

  set currentQRIndex(int val) {
    _currentQRIndex = val;
    notifyListeners();
  }

  clearQrControllers() {
    serialNumberController.clear();
    localSerialNumbers.clear();
    _selectedProductsForQR.clear();
    _localSerialNumbers.clear();
    _currentQRIndex = 0;
    _isShowingQRDialog = false;
    notifyListeners();
  }

  void decrementProductQuantity(ProductModel product) {
    if (product.salesCount > 0) {
      product.salesCount = product.salesCount - 1;
      print(
          "Decremented: ${product.productName}, new salesCount: ${product.salesCount}");
      notifyListeners();
    } else {
      print("Already at 0, cannot decrement: ${product.productName}");
    }
  }

  void startQRScanningProcess(List<ProductModel> productsList) {
    if (_isShowingQRDialog) return;
    _selectedProductsForQR.clear();

    List<String> qrRequiredProducts = [
      "Used Hot & Cool Dispenser",
      "Fresh Hot & Cool Dispenser"
    ];

    for (var product in productsList) {
      if (product.isSelected &&
          qrRequiredProducts.contains(product.productName)) {
        int purchasedQty = product.salesCount ?? 1;

        // Count how many times already scanned
        int scannedQty = _localSerialNumbers
            .where((serial) => serial.productName == product.productName)
            .length;

        int remainingToScan = purchasedQty - scannedQty;
        print("🔍 productscanerrrrrrrrrrrrrrrrr: ${product.productName}");
        print("🔢 purchasedQty: $purchasedQty");
        print("✅ scannedQty: $scannedQty");
        print("⏳ remainingToScan: $remainingToScan");
        print("📋 localSerialNumbers count: ${_localSerialNumbers.length}");
        if (remainingToScan > 0) {
          for (int i = 0; i < remainingToScan; i++) {
            _selectedProductsForQR.add(product);
            print(
                "Added to QR list: ${product.productName} (Unit ${scannedQty + i + 1})");
          }
        } else {
          print("Skipped (all already scanned): ${product.productName}");
        }
      }
    }

    print("Total products for QR: ${_selectedProductsForQR.length}");
    for (var p in _selectedProductsForQR) {
      print("- ${p.productName}");
    }

    _currentQRIndex = 0;
    if (_selectedProductsForQR.isNotEmpty) {
      _isShowingQRDialog = true;
      notifyListeners();
    }
  }

  void finishQRProcess({BuildContext? context}) {
    _isShowingQRDialog = false;
    _currentQRIndex = 0;
    _selectedProductsForQR.clear();
    serialNumberController.clear();
    notifyListeners();
  }

  void cancelQRProcess() {
    for (var product in _selectedProductsForQR) {
      int index = accessoriesList
          .indexWhere((element) => element.productId == product.productId);

      if (index != -1) {
        accessoriesList[index].isSelected = false;
        accessoriesList[index].plans = 'Sale';
        accessoriesList[index].salesCount = 0;
        print("Unselected product: ${product.productName}");
      }
    }

    for (var product in _selectedProductsForQR) {
      _localSerialNumbers
          .removeWhere((serial) => serial.productId == product.productId);
      print("Removed serial numbers for: ${product.productName}");
    }

    _isShowingQRDialog = false;
    _currentQRIndex = 0;
    _selectedProductsForQR.clear();
    serialNumberController.clear();

    notifyListeners();
  }

  bool checkForQRRequiredProducts(List<ProductModel> productsList) {
    List<String> qrRequiredProducts = [
      "Used Hot & Cool Dispenser",
      "Fresh Hot & Cool Dispenser"
    ];
    for (var product in productsList) {
      if (product.isSelected &&
          qrRequiredProducts.contains(product.productName)) {
        return true;
      }
    }
    return false;
  }

  bool checkForQRRequiredCoupons(
    List<CouponDetailsModel> productsList,
  ) {
    for (var product in productsList) {
      if (product.isSelected && product.couponId == couponPlusCooler) {
        return true;
      }
    }
    return false;
  }

  bool checkForQRRequiredCouponsNew(List<CouponDetailsModel> productsList) {
    for (var product in productsList) {
      if (product.isSelected && checkCouponHasQRProduct(product)) {
        return true;
      }
    }
    return false;
  }

  void checkAndTriggerQRProcess(List<ProductModel> productsList) {
    if (checkForQRRequiredProducts(productsList)) {
      startQRScanningProcess(productsList);
    }
  }

  Future<void> showQRDialog(
      BuildContext context, List<ProductModel> productsList) async {
    if (_isShowingQRDialog && currentProductForQR != null) {
      showQRScannerDialog(context, productsList);
    } else {
      if (_isShowingQRDialog && currentProductForQR == null) {
        finishQRProcess(context: context);
      }
    }
  }

  /// for add product clik time full clear .....
  void clearAllSelection() {
    for (var item in petBottleList) {
      item.isSelected = false;
    }

    for (var item in accessoriesList) {
      item.isSelected = false;
    }
    _localSerialNumbers.clear();
    notifyListeners();
  }

  int getTotalLocalSerialCount() {
    return _localSerialNumbers.length;
  }

  int getSerialCountForProduct(String productId) {
    return _localSerialNumbers
        .where((serial) => serial.productId == productId)
        .length;
  }

  Future<void> addSerialNumbertoLocalList(
      String serialNumber, ProductModel product) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      String? userName = prefs.getString('userName');
      String? region = prefs.getString('region');
      String? phoneNumber = prefs.getString('phoneNumber');
      String? route = prefs.getString('route');

      SerialNumberModel serialData = SerialNumberModel(
          serialNumber: serialNumber,
          returnProductId: product.returnProductId ?? "",
          productId: product.productId,
          productName: product.productName,
          productPrice: product.price,
          productImage: product.productImage,
          productCategory: product.productCategory,
          addedTime: DateTime.now(),
          addedByName: userName ?? '',
          addedByRegion: region ?? '',
          phoneNumber: phoneNumber,
          route: route,
          saleType: product.plans);

      _localSerialNumbers.add(serialData);
    } catch (error) {
      print('Error adding serial number to local storage: $error');
    }
  }

  Future<void> allSerialNumbersAdd({
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? route,
    String? routeId,
    String? region,
    String? regionId,
    String? saleDate,
    int? saleDateMilli,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userRegionId = prefs.getString('regionId');
      String? jobRole = prefs.getString('job_role');

      if (_localSerialNumbers.isEmpty) {
        print('No serial numbers to upload');
        return;
      }
      print(
          "📋 localSerialNumbers before upload: ${_localSerialNumbers.length}");
      for (var s in _localSerialNumbers) {
        print("   - ${s.productName} | ${s.serialNumber}");
      }
      for (SerialNumberModel serialData in _localSerialNumbers) {
        String docId = DateTime.now().millisecondsSinceEpoch.toString();
        print('kgfkgf kgf  ${serialData.saleType} ');
        for (final item in accessoriesList) {
          if (item.isSelected && serialData.productId == item.productId) {
            serialData.saleType = item.plans;
          }
        }

        print('After update: ${serialData.saleType}');

        Map<String, dynamic> firebaseData = serialData.toFirebaseMap(
            userId ?? '', userRegionId ?? '', jobRole ?? '');

        if (customerId != null) firebaseData['CUSTOMER_ID'] = customerId;
        if (customerName != null) firebaseData['CUSTOMER_NAME'] = customerName;
        if (customerPhone != null)
          firebaseData['CUSTOMER_PHONE'] = customerPhone;

        if (route != null) firebaseData['CUSTOMER_ROUTE_NUMBER'] = route;
        if (routeId != null) firebaseData['CUSTOMER_ROUTE_ID'] = routeId;

        if (region != null) firebaseData['CUSTOMER_REGION'] = region;
        if (regionId != null) firebaseData['CUSTOMER_REGION_ID'] = regionId;

        if (saleDate != null) firebaseData['SALE_DATE'] = saleDate;
        if (saleDateMilli != null)
          firebaseData['SALE_DATE_MILLI'] = saleDateMilli;
        firebaseData['STATUS'] = 'ACTIVE';

        await db.collection('SERIAL_NUMBER').doc(docId).set(firebaseData);
        print(
            'Uploaded: ${serialData.productName} - ${serialData.serialNumber}');
      }

      _localSerialNumbers.clear();
      print('All serial numbers uploaded successfully!');
    } catch (error) {
      print('Error uploading serial numbers to Firebase: $error');
    }
  }

  Future<void> addScannedCouponToDb({
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? route,
    String? routeId,
    String? region,
    String? regionId,
    String? saleDate,
    int? saleDateMilli,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userRegionId = prefs.getString('regionId');
      String? jobRole = prefs.getString('job_role');
      print("sdfffffffffffffffff");
      if (_multiQRSerialData.isEmpty) {
        print('No serial numbers to upload');
        return;
      }
      print(
          "📋 multipleaddScannedCouponToDb data count: ${_multiQRSerialData.length}");
      for (var s in _multiQRSerialData) {
        print("   - ${s.productName} | ${s.serialNumber}");
      }
      // String docId = DateTime.now().millisecondsSinceEpoch.toString();
      //
      // Map<String, dynamic> firebaseData = _multiQRSerialData.first
      //     .toFirebaseMap(userId ?? '', userRegionId ?? '', jobRole ?? '');
      //
      // if (customerId != null) firebaseData['CUSTOMER_ID'] = customerId;
      // if (customerName != null) firebaseData['CUSTOMER_NAME'] = customerName;
      // if (customerPhone != null) firebaseData['CUSTOMER_PHONE'] = customerPhone;
      //
      // if (route != null) firebaseData['CUSTOMER_ROUTE_NUMBER'] = route;
      // if (routeId != null) firebaseData['CUSTOMER_ROUTE_ID'] = routeId;
      //
      // if (region != null) firebaseData['CUSTOMER_REGION'] = region;
      // if (regionId != null) firebaseData['CUSTOMER_REGION_ID'] = regionId;
      //
      // if (saleDate != null) firebaseData['SALE_DATE'] = saleDate;
      // if (saleDateMilli != null)
      //   firebaseData['SALE_DATE_MILLI'] = saleDateMilli;
      //
      // await db.collection('SERIAL_NUMBER').doc(docId).set(firebaseData);

      for (var serialData in _multiQRSerialData) {
        String docId = DateTime.now().millisecondsSinceEpoch.toString();

        Map<String, dynamic> firebaseData = serialData.toFirebaseMap(
            userId ?? '', userRegionId ?? '', jobRole ?? '');

        if (customerId != null) firebaseData['CUSTOMER_ID'] = customerId;
        if (customerName != null) firebaseData['CUSTOMER_NAME'] = customerName;
        if (customerPhone != null)
          firebaseData['CUSTOMER_PHONE'] = customerPhone;
        if (route != null) firebaseData['CUSTOMER_ROUTE_NUMBER'] = route;
        if (routeId != null) firebaseData['CUSTOMER_ROUTE_ID'] = routeId;
        if (region != null) firebaseData['CUSTOMER_REGION'] = region;
        if (regionId != null) firebaseData['CUSTOMER_REGION_ID'] = regionId;
        if (saleDate != null) firebaseData['SALE_DATE'] = saleDate;
        if (saleDateMilli != null)
          firebaseData['SALE_DATE_MILLI'] = saleDateMilli;
        firebaseData['STATUS'] = 'ACTIVE';

        await db.collection('SERIAL_NUMBER').doc(docId).set(firebaseData);
        print(
            'Uploaded: ${serialData.productName} - ${serialData.serialNumber}');
      }
      _selectedCouponForQR.clear();
      _localSerialNumbers
          .removeWhere((serial) => serial.productCategory == "COUPON");
      // print('All coupon serial numbers uploaded successfully! $docId');
      // print('All coupon serial numbers uploaded successfully! $docId');
    } catch (error) {
      print('Error uploading serial numbers to Firebase: $error');
    }
  }

  void showQRScannerDialog(
      BuildContext context, List<ProductModel> productsList) {
    final currentProduct = currentProductForQR;
    serialNumberController.clear();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: MediaQuery.of(context).size.width * 0.9,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Info Header
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.grey,
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Image.network(
                            currentProduct?.productImage ?? '',
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image,
                                  color: Colors.grey);
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            currentProduct?.productName ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Title
                  const Text(
                    'Scan QR Code',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),
                  Text(
                    'Product ${_currentQRIndex + 1} of ${_selectedProductsForQR.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: _selectedProductsForQR.isNotEmpty
                        ? (_currentQRIndex + 1) / _selectedProductsForQR.length
                        : 0.0,
                    backgroundColor: Colors.grey.shade300,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),

                  const SizedBox(height: 15),
                  SizedBox(
                    height: 180,
                    width: 180,
                    child: QRScannerWidget(
                      onQRScanned: (scannedData) {
                        serialNumberController.text = scannedData;
                      },
                    ),
                  ),

                  const SizedBox(height: 15),
                  const Text(
                    'Serial Number',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextFormField(
                      controller: serialNumberController,
                      decoration: const InputDecoration(
                        hintText: 'Enter or scan serial number',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            _showCancelConfirmationDialog(
                                context, productsList);
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(color: blue3F9D),
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              color: blue3F9D,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      ///commented on 18/2/2026 dont need
                      // if (_currentQRIndex < _selectedProductsForQR.length - 1)
                      //   Expanded(
                      //     child: GestureDetector(
                      //       onTap: () {
                      //         _skipCurrentProduct(context, productsList);
                      //       },
                      //       onLongPressStart: (details) {
                      //         _showSkipTooltip(context, details.globalPosition);
                      //       },
                      //       onLongPressEnd: (details) {
                      //         _hideSkipTooltip();
                      //       },
                      //       child: Container(
                      //         padding: const EdgeInsets.symmetric(vertical: 12),
                      //         decoration: BoxDecoration(
                      //           borderRadius: BorderRadius.circular(8),
                      //           border: Border.all(color: Colors.red),
                      //           color: Colors.transparent,
                      //         ),
                      //         child: const Center(
                      //           child: Text(
                      //             'Skip',
                      //             style: TextStyle(
                      //               fontSize: 14,
                      //               color: Colors.red,
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //   ),

                      const SizedBox(width: 12),

                      // OK Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            print(
                                "OK clicked with serial: ${serialNumberController.text}");
                            if (serialNumberController.text.isNotEmpty) {
                              await addSerialNumbertoLocalList(
                                  serialNumberController.text,
                                  currentProductForQR!);
                              _currentQRIndex++;
                              print("Current QR Index: $_currentQRIndex");
                              print(
                                  "Total QR Products: ${_selectedProductsForQR.length}");

                              bool hasMoreProducts = _currentQRIndex <
                                  _selectedProductsForQR.length;

                              if (context.mounted) {
                                Navigator.of(context).pop();
                              }

                              if (hasMoreProducts) {
                                notifyListeners();

                                if (context.mounted) {
                                  showQRScannerDialog(context, productsList);
                                } else {}
                              } else {
                                finishQRProcess(context: context);
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please enter serial number'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'OK',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showCancelConfirmationDialog(
      BuildContext context, List<ProductModel> productsList) {
    int processedCount = _currentQRIndex;
    int remainingCount = _selectedProductsForQR.length - _currentQRIndex;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Cancel QR Process',
            style: GoogleFonts.poppins(
                textStyle: TextStyle(
                    color: Colors.black, fontSize: 16, fontWeight: wt500)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Processed Products: $processedCount',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: wt400))),
              Text('Remaining Products: $remainingCount',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: wt400))),
              const SizedBox(height: 10),
              Text('What would you like to do?',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: wt500))),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      _cancelAllQRProcess(productsList);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Cancel All',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.blue, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            color: Colors.blue,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            //     TextButton(
            //       onPressed: () {
            //         Navigator.of(context).pop();
            //         Navigator.of(context).pop();
            //         cancelQRProcess();
            //       },
            //       child:  Text(
            //         'Cancel Remaining',
            // style: GoogleFonts.poppins(
            // textStyle: TextStyle(
            // color:Colors.orange,
            // fontSize: 13,
            // fontWeight: wt500))
            //
            //       ),
            //     ),
          ],
        );
      },
    );
  }

  void _cancelAllQRProcess(List<ProductModel> productsList) {
    for (var product in _selectedProductsForQR) {
      // int index = productsList.indexWhere((element) =>
      // element.productId == product.productId);

      product.isSelected = false;
      product.plans = 'Sale';
      product.salesCount = 0;
      print("Unselected product: ${product.productName}");
    }

    for (var product in productsList) {
      product.isSelected = false;
      product.plans = 'Sale';
      product.salesCount = 0;
    }
    for (var product in _selectedProductsForQR) {
      _localSerialNumbers
          .removeWhere((serial) => serial.productId == product.productId);
      print("Removed all serial numbers for: ${product.productName}");
    }

    _isShowingQRDialog = false;
    _currentQRIndex = 0;
    _selectedProductsForQR.clear();
    serialNumberController.clear();

    notifyListeners();
  }

  void cancelAllQRProcessForCoupon() {
    _localSerialNumbers
        .removeWhere((serial) => serial.productCategory == "COUPON");
    _singleQRSerialData
        .removeWhere((serial) => serial.productCategory == "COUPON");
    _singleQRSerials.clear();
    _selectedCouponForQR.clear();
    _isShowingQRDialog = false;
    _isShowingSingleQRDialog = false;
    _currentQRIndex = 0;
    _singleQRIndex = 0;
    serialNumberController.clear();
    notifyListeners();
  }

  void _skipCurrentProduct(
      BuildContext context, List<ProductModel> productsList) {
    if (currentProductForQR != null) {
      int index = productsList.indexWhere(
          (element) => element.productId == currentProductForQR!.productId);

      if (index != -1) {
        productsList[index].isSelected = false;
        productsList[index].plans = 'Sale';
        productsList[index].salesCount = 0;
      }

      _selectedProductsForQR.removeAt(_currentQRIndex);
    }
    bool hasMoreProducts = _currentQRIndex < _selectedProductsForQR.length;

    if (context.mounted) {
      Navigator.of(context).pop();
    }

    if (hasMoreProducts) {
      notifyListeners();
      if (context.mounted) {
        showQRScannerDialog(context, productsList);
      }
    } else {
      finishQRProcess(context: context);
    }
  }

  /// coupon scan

  CouponDetailsModel? _singleQRProduct;
  int _singleQRQuantity = 0;
  int _singleQRIndex = 0;
  final List<String> _singleQRSerials = [];
  final List<SerialNumberModel> _singleQRSerialData = [];
  bool _isShowingSingleQRDialog = false;

  // Variables for multi-coupon scanning
  final List<CouponDetailsModel> _selectedCouponForQR = [];
  final List<SerialNumberModel> _multiQRSerialData = [];

  // Getters
  CouponDetailsModel? get singleQRProduct => _singleQRProduct;
  int get singleQRScannedCount => _singleQRIndex;
  int get singleQRRemainingCount => _singleQRQuantity - _singleQRIndex;
  List<SerialNumberModel> get singleQRSerialData => _singleQRSerialData;
  List<SerialNumberModel> get multiQRSerialData => _multiQRSerialData;
  List<CouponDetailsModel> get selectedCouponForQR => _selectedCouponForQR;

  void clearCouponQRVariables() {
    _selectedProductsForQR.clear();
    _currentQRIndex = 0;
    _isShowingQRDialog = false;
    _singleQRProduct = null;
    _singleQRQuantity = 0;
    _singleQRIndex = 0;
    _singleQRSerials.clear();
    _singleQRSerialData.clear();
    _isShowingSingleQRDialog = false;
    _selectedCouponForQR.clear();
    _multiQRSerialData.clear();
    _localSerialNumbers.clear();
    serialNumberController.clear();
    notifyListeners();
  }

  Future<void> startQRScanningProcessForCoupon(
      {required List<CouponDetailsModel> productsList,
      required BuildContext context,
      CustomerDetailsModel? customerData}) async {
    _selectedCouponForQR.clear();
    _multiQRSerialData.clear(); // Clear previous multi-product data
    final prefs = await SharedPreferences.getInstance();

    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');

    // Check for null region or regionId
    if (region == null || regionId == null) {
      print('Error: Region or RegionId is missing in SharedPreferences');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: Region or RegionId not set'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    for (var product in productsList) {
      if (product.isSelected && product.couponId == couponPlusCooler) {
        bool alreadyScanned = _multiQRSerialData.any(
          (serial) => serial.productName == product.couponName,
        );

        if (!alreadyScanned) {
          _selectedCouponForQR.add(CouponDetailsModel(
              product.couponId,
              product.couponImage,
              product.couponName,
              '', // Replace with correct field name
              region,
              regionId,
              '',
              true,
              product.couponPrice,
              product.couponOfferPrice,
              product.numberOfBottles,
              product.leafCount,
              product.stock,
              product.couponLeafCalculationPrice,
              product.serialNumber));
        }
      }
    }

    _currentQRIndex = 0;
    if (_selectedCouponForQR.isNotEmpty) {
      _isShowingQRDialog = true;
      notifyListeners();
      // Start scanning for the first coupon
      startSingleProductQRScanning(
          product: _selectedCouponForQR.first,
          quantity: 1, // Adjust as needed
          context: context,
          productsList: productsList,
          customerData: customerData);
    } else {
      print('No eligible coupons selected for QR scanning');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No eligible coupons selected'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void startSingleProductQRScanning(
      {required CouponDetailsModel product,
      required int quantity,
      required BuildContext context,
      required List<CouponDetailsModel> productsList,
      CustomerDetailsModel? customerData}) {
    _singleQRProduct = product;
    _singleQRQuantity = quantity;
    _singleQRIndex = 0;
    _singleQRSerials.clear();
    _isShowingSingleQRDialog = true;

    showQRScannerDialogForSingleProduct(context, productsList, customerData);
  }

// Modified dialog for single product
  showQRScannerDialogForSingleProduct(
      BuildContext context,
      List<CouponDetailsModel> productsList,
      CustomerDetailsModel? customerData) {
    final currentProduct = _singleQRProduct;
    serialNumberController.clear();

    // Check if currentProduct is null
    if (currentProduct == null) {
      print('Error: _singleQRProduct is null');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: No product selected for QR scanning'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context45) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: MediaQuery.of(context).size.width * 0.9,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Info Header
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.grey,
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Image.network(
                            currentProduct.couponImage ?? '',
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image,
                                  color: Colors.grey);
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            currentProduct.couponName ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Title
                  const Text(
                    'Scan QR Code',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),
                  Text(
                    'Item ${_singleQRIndex + 1} of $_singleQRQuantity',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: _singleQRQuantity > 0
                        ? (_singleQRIndex + 1) / _singleQRQuantity
                        : 0.0,
                    backgroundColor: Colors.grey.shade300,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),

                  const SizedBox(height: 15),
                  SizedBox(
                    height: 180,
                    width: 180,
                    child: QRScannerWidget(
                      onQRScanned: (scannedData) {
                        serialNumberController.text = scannedData;
                      },
                    ),
                  ),

                  const SizedBox(height: 15),
                  const Text(
                    'Serial Number',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextFormField(
                      controller: serialNumberController,
                      decoration: const InputDecoration(
                        hintText: 'Enter or scan serial number',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            _showCancelConfirmationDialogForSingleProduct(
                                context, productsList, customerData);
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: const BorderSide(color: Colors.blue),
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Skip button (only show if more items to scan)
                      if (_singleQRIndex < _singleQRQuantity - 1)
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _skipCurrentItemForSingleProduct(
                                  context, productsList, customerData);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.red),
                                color: Colors.transparent,
                              ),
                              child: const Center(
                                child: Text(
                                  'Skip',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(width: 12),

                      // OK Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            if (serialNumberController.text.isNotEmpty) {
                              // Add serial to single product list
                              await addSerialNumberToSingleProduct(
                                serialNumberController.text,
                                currentProduct, // No need for ! since we checked null above
                              );

                              _singleQRIndex++;
                              print("Single Product QR Index: $_singleQRIndex");
                              print("Single Product Total: $_singleQRQuantity");

                              bool hasMoreItems =
                                  _singleQRIndex < _singleQRQuantity;

                              if (context.mounted) {
                                Navigator.of(context).pop();
                              }

                              if (hasMoreItems) {
                                notifyListeners();
                                if (context.mounted) {
                                  showQRScannerDialogForSingleProduct(
                                      context, productsList, customerData);
                                }
                              } else {
                                finishSingleProductQRProcess(context: context);
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please enter serial number'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'OK',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

// Cancel confirmation dialog for single product
  void _showCancelConfirmationDialogForSingleProduct(
      BuildContext context,
      List<CouponDetailsModel> productsList,
      CustomerDetailsModel? customerData) {
    int scannedCount = _singleQRIndex;
    int remainingCount = _singleQRQuantity - _singleQRIndex;

    showDialog(
      context: context,
      builder: (BuildContext context5) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Cancel QR Process',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Product: ${_singleQRProduct?.couponName ?? ""}',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                'Scanned Items: $scannedCount',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Text(
                'Remaining Items: $remainingCount',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'What would you like to do?',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Consumer<SalesManProvider>(
                      builder: (context32, salesmanPro, child) {
                    return ElevatedButton(
                      onPressed: () {
                        for (var coupon in salesmanPro.couponsDataList) {
                          coupon.isSelected = false;
                        }
                        calculateOrderTotal(context);
                        if (customerData != null) {
                          salesmanPro.salesDetailsGrandTotalSum(customerData);
                        }

                        Navigator.of(context).pop();
                        Navigator.of(context).pop();
                        _cancelAllSingleProductQRProcess(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Cancel ',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.blue, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            color: Colors.blue,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

// Skip current item for single product
  void _skipCurrentItemForSingleProduct(
      BuildContext context,
      List<CouponDetailsModel> productsList,
      CustomerDetailsModel? customerData) {
    // Add empty/null serial for skipped item
    _singleQRSerials.add("SKIPPED_$_singleQRIndex");
    _singleQRIndex++;

    bool hasMoreItems = _singleQRIndex < _singleQRQuantity;

    if (context.mounted) {
      Navigator.of(context).pop();
    }

    if (hasMoreItems) {
      notifyListeners();
      if (context.mounted) {
        showQRScannerDialogForSingleProduct(
            context, productsList, customerData);
      }
    } else {
      finishSingleProductQRProcess(context: context);
    }
  }

// Cancel all for single product
  void _cancelAllSingleProductQRProcess(BuildContext context) {
    // Reset single product variables
    _singleQRProduct = null;
    _singleQRQuantity = 0;
    _singleQRIndex = 0;
    _singleQRSerials.clear();
    _isShowingSingleQRDialog = false;
    serialNumberController.clear();

    notifyListeners();
  }

// Add serial number to single product
  Future<void> addSerialNumberToSingleProduct(
      String serialNumber, CouponDetailsModel product) async {
    print("💾 saving serial: $serialNumber for ${product.couponName}");
    _singleQRSerials.add(serialNumber);
    print(
        "💾 localSerialNumbers count after save: ${_localSerialNumbers.length}");
    // You can also add to your existing local list if needed
    await addSerialNumberToLocalListForCoupon(serialNumber, product);

    print("Added serial to single product: $serialNumber");
  }

  Future<void> addSerialNumberToLocalListForCoupon(
      String serialNumber, CouponDetailsModel product) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String userName = prefs.getString('userName') ?? '';
      String region = prefs.getString('region') ?? '';
      String phoneNumber = prefs.getString('phoneNumber') ?? '';
      String route = prefs.getString('route') ?? '';

      SerialNumberModel serialData = SerialNumberModel(
          serialNumber: serialNumber,
          productId: product.couponId,
          returnProductId: "",
          productName: product.couponName,
          productPrice: product.couponPrice.toDouble(),
          productImage: product.couponImage,
          productCategory: "COUPON",
          addedTime: DateTime.now(),
          addedByName: userName,
          addedByRegion: region,
          phoneNumber: phoneNumber,
          route: route,
          saleType: 'Sale');

      // if (_isShowingSingleQRDialog) {
      //   _singleQRSerialData.add(serialData);
      //   _singleQRSerials.add(serialNumber);
      // } else if (_isShowingQRDialog) {
      //   _multiQRSerialData.add(serialData);
      // }
      if (_isShowingSingleQRDialog) {
        _singleQRSerialData.add(serialData);
        _singleQRSerials.add(serialNumber);
        _localSerialNumbers.add(serialData);
      } else if (_isShowingQRDialog) {
        _multiQRSerialData.add(serialData);
        _localSerialNumbers.add(serialData);
      }
      print('Added serial number to local storage: $serialNumber');
    } catch (error) {
      print('Error adding serial number to local storage: $error');
    }
  }

  Future<void> finishSingleProductQRProcess(
      {required BuildContext context,
      CustomerDetailsModel? customerData}) async {
    print("Single product QR process completed!");
    print("Total serials collected: ${_singleQRSerialData.length}");
    print(
        "Serials: ${_singleQRSerialData.map((e) => e.serialNumber).toList()}");

    // Move serials to multi-product list
    _multiQRSerialData.addAll(_singleQRSerialData);

    // Process the collected serials
    _processSingleProductSerials();

    // Reset single-product variables
    _cancelAllSingleProductQRProcess(context);

    // Move to the next coupon if available
    _currentQRIndex++;
    if (_currentQRIndex < _selectedCouponForQR.length) {
      startSingleProductQRScanning(
          product: _selectedCouponForQR[_currentQRIndex],
          quantity: 1, // Adjust as needed
          context: context,
          productsList: _selectedCouponForQR,
          customerData: customerData);
    } else {
      // All coupons scanned
      _isShowingQRDialog = false;
      _selectedCouponForQR.clear();
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Successfully scanned '),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

// Process collected serials for single product
  void _processSingleProductSerials() {
    if (_singleQRProduct != null) {
      // Update product quantity based on successfully scanned items
      int validSerials = _singleQRSerials
          .where((serial) => !serial.startsWith("SKIPPED_"))
          .length;

      // Update your product model
      // _singleQRProduct!.salesCount = validSerials;

      print(
          "Processing ${_singleQRSerials.length} serials for ${_singleQRProduct!.couponName}");
    }
  }

// Usage example - call this when user wants to scan QR for a specific quantity
  void startQRScanningForQuantity({
    required CouponDetailsModel product,
    required int quantity,
    required BuildContext context,
    required List<CouponDetailsModel> productsList,
  }) {
    print(
        "Starting QR scanning for ${product.couponName} - Quantity: $quantity");

    startSingleProductQRScanning(
      product: product,
      quantity: quantity,
      context: context,
      productsList: productsList,
    );
  }

  void _hideSkipTooltip() {
    _skipTooltipOverlay?.remove();
    _skipTooltipOverlay = null;
  }

  OverlayEntry? _skipTooltipOverlay;

  void _showSkipTooltip(BuildContext context, Offset position) {
    _hideSkipTooltip();

    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox?;

    if (renderBox != null) {
      _skipTooltipOverlay = OverlayEntry(
        builder: (context) => Positioned(
          left: position.dx - 100,
          top: position.dy - 80,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              constraints: const BoxConstraints(maxWidth: 200),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Skip Current Product',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '• Product will be unselected\n• Skip QR scanning for this item',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      overlay.insert(_skipTooltipOverlay!);
    }
  }

  Future<bool> checkExtraAgreementStockAndShowAlert(
      BuildContext context) async {
    SalesManProvider salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);
    // extraAgreementAccessoriesList.add(
    //   ProductModel(
    //     '1747818474929',
    //     '',
    //     'Filled Five Gallon Bottle',
    //     20.0,
    //     salesManProvider.extraFiveGallonFacilityQty+salesManProvider.extraFiveGallonDepositQty,
    //     true,
    //     '',
    //     '',
    //     0,
    //     0,
    //     '',
    //   ),
    // );
    List<String> insufficientMessages = [];
    print("Product stock list length: ${productStockListForSe.length}");

    // Get products with sales count > 0, removing duplicates properly
    List<ProductModel> productsToCheck =
        extraAgreementAccessoriesList.where((e) => e.salesCount > 0).toList();

    // Remove duplicates by productId if needed
    Map<String, ProductModel> uniqueProducts = {};
    for (var product in productsToCheck) {
      uniqueProducts[product.productId] = product;
    }

    for (var product in uniqueProducts.values) {
      final stock = productStockListForSe.firstWhere(
        (s) => s.productId == product.productId,
        orElse: () => ProductStockModel("", "", "", "", 0),
      );

      int remainingStock = stock.stockCount - product.salesCount;
      print(
          "Product: ${product.productName}, Remaining stock: $remainingStock");

      if (remainingStock < 0) {
        insufficientMessages.add(
          "${product.productName} - Available: ${stock.stockCount}, Required: ${product.salesCount}",
        );
      }
    }

    print("Insufficient messages count: ${insufficientMessages.length}");

    if (insufficientMessages.isNotEmpty) {
      return false;
    }

    return true;
  }

  DriverStock? driverCurrentStatus;
  bool currentStatusLoader = false;
  fetchVehicleStatus(String executiveId) async {
    currentStatusLoader = true;
    notifyListeners();
    final result = await getExecutiveStock(executiveId);
    if (result != null) {
      driverCurrentStatus = result;
    }
    currentStatusLoader = false;
    notifyListeners();
  }

  Future<DriverStock?> getExecutiveStock(String executiveId) async {
    print("user id .... $executiveId");

    try {
      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("TYPE_ID", isEqualTo: executiveId)
          // .where("ROUTE", arrayContains: routeNumber)
          .get();

      if (stockSnapshot.docs.isEmpty) {
        // print("No driver stock found for staffId: $staffId");

        return null;
      }

      var driverDoc = stockSnapshot.docs.first;
      Map<String, dynamic> driverData =
          driverDoc.data() as Map<String, dynamic>;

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
          .doc(driverDoc.id)
          .collection("PRODUCTS")
          .get();

      List<StockItem> petBottles = [];
      List<StockItem> accessories = [];
      List<StockItem> others = [];
      List<CouponItem> coupons = [];
      List<StockItem> serviceCoolers = [];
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
          case "Service":
            serviceCoolers.add(item);
            break;
          default:
            // others.add(item);
            break;
        }
      }
      notifyListeners();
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
        serviceCoolers: serviceCoolers,
        lastUpdated: lastUpdated,
      );
    } catch (e, stackTrace) {
      print("Error fetching driver stock: $e");
      print("StackTrace: $stackTrace");
      return null;
    }
  }

  int totalDamagedCount = 0;
  Future<void> getDamageData() async {
    try {
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;
      totalDamagedCount = 0;
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          // .where("ROUTE_NUMBER", arrayContains: currentStaffDetails?.staffRoute)
          //     .where("ROUTE_NUMBER", isEqualTo: route)
          .where("ROUTE_NUMBER", arrayContainsAny: salesExecutiveRouteList)
          .get();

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

      totalDamagedCount = totalDamagedBottles;

      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
    }
  }

  /// slesExecutive stock functions
  List<ProductStockModel> productStockListForSe = [];
  // Future<void> checkStockAvailable(String staffId,String regionId,String fromWhere) async {
  //   productStockList.clear();
  //   print("entered to checkStockAvailable    .. ");
  //
  //   try {
  //     final query = await db
  //         .collection("STAFF_DETAILS")
  //         .where("STATUS", isEqualTo: "ACTIVE")
  //         .where("STAFF_ID", isEqualTo:staffId)
  //         .where("STAFF_REGION_ID", isEqualTo: regionId)
  //         .get();
  //
  //     if (query.docs.isNotEmpty) {
  //       productStockList.clear();
  //       final driverDoc = query.docs.first;
  //       final driverId = driverDoc.id;
  //       print("Driver ID: $driverId");
  //
  //       final subCollectionQuery = await db
  //           .collection("STOCKS")
  //           .doc(driverId)
  //           .collection("PRODUCTS")
  //           .get();
  //
  //       if (subCollectionQuery.docs.isNotEmpty) {
  //         for (var doc in subCollectionQuery.docs) {
  //           final productMap = doc.data();
  //
  //           productStockList.add(ProductStockModel(
  //             productMap["PRODUCT_ID"] ?? "",
  //             productMap["NAME"] ?? "",
  //             productMap["PRODUCT_CATEGORY_ID"] ?? "",
  //             productMap["PRODUCT_CATEGORY_NAME"] ?? "",
  //             (productMap["STOCK"] ?? 0) as int,
  //           ));
  //         }
  //
  //         notifyListeners();
  //       } else {
  //         print("No products found for driver.");
  //       }
  //     } else {
  //       print("No active driver found for this route.");
  //     }
  //   } catch (e) {
  //     print("Error checking stock availability: $e");
  //   }
  // }

  Future<void> checkStockAvailable(String routeId) async {
    productStockListForSe.clear();
    print("entered to checkStockAvailable    .. $routeId");
    try {
      final subCollectionQuery = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("PRODUCTS")
          .get();
      if (subCollectionQuery.docs.isNotEmpty) {
        for (var doc in subCollectionQuery.docs) {
          final productMap = doc.data();

          productStockListForSe.add(ProductStockModel(
            productMap["PRODUCT_ID"] ?? "",
            productMap["NAME"] ?? "",
            productMap["PRODUCT_CATEGORY_ID"] ?? "",
            productMap["PRODUCT_CATEGORY_NAME"] ?? "",
            (productMap["STOCK"] ?? 0) as int,
          ));
        }

        notifyListeners();
      } else {
        print("No products found for driver.");
      }
    } catch (e) {
      print("Error checking stock availability: $e");
    }
  }

  Future<bool> checkStockAndShowAlert(BuildContext context) async {
    // Get selected products from both lists, handling duplicates properly
    Map<String, ProductModel> selectedProductMap = {};

    // Add selected pet bottles
    for (var product in petBottleList.where((e) => e.isSelected)) {
      selectedProductMap[product.productId] = product;
    }

    // Add selected accessories
    for (var product in accessoriesList.where((e) => e.isSelected)) {
      selectedProductMap[product.productId] = product;
    }

    // Always add the Five Gallon Bottle (will overwrite if already exists)
    // selectedProductMap['1747818474929'] = ProductModel(
    //   '1747818474929',
    //   '',
    //   'Filled Five Gallon Bottle',
    //   20.0,
    //   depositQuantity + facilityQuantity,
    //   true,
    //   '',
    //   '',
    //   0,
    //   0,
    //   '',
    // );

    List<String> insufficientMessages = [];

    // Check stock only for products with salesCount > 0
    for (var product
        in selectedProductMap.values.where((e) => e.salesCount > 0)) {
      final stock = productStockListForSe.firstWhere(
        (s) => s.productId == product.productId,
        orElse: () => ProductStockModel("", "", "", "", 0),
      );

      int remainingStock = stock.stockCount - product.salesCount;

      if (remainingStock < 0) {
        insufficientMessages.add(
          "${product.productName} - Available: ${stock.stockCount}, Required: ${product.salesCount}",
        );
      }
    }

    if (insufficientMessages.isNotEmpty) {
      return false;
    }

    return true;
  }

  /// Increment and decrement funcitons STOCKS............

  Map<String, bool> approvingItems = {};
  bool isItemBeingApproved(String itemId) {
    return approvingItems[itemId] == true;
  }

  final Map<String, bool> _itemLoadingStatus = {};
  bool isItemLoading(String itemId) {
    return _itemLoadingStatus[itemId] ?? false;
  }

  void setItemLoading(String itemId, bool isLoading) {
    _itemLoadingStatus[itemId] = isLoading;
    notifyListeners();
  }

  /// Executive to executive , executive to driver , executive to operator .....
  bool isApprovingDriverToExecutive = false;
  bool isCancellingDriverToExecutive = false;
  Future<bool> checkBackendConnection() async {
    try {
      final url = Uri.parse("$backendUrl/api/health");
      final response = await http.get(url).timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (e) {
      log("Backend unreachable: $e");
      return false;
    }
  }

  Future<void> incrementInStockExecutive({
    String? transferToExecutiveId,
    String? executiveId,
    String? regionId,
    String? routeId,
    String? driverId,
    String? routeNumber,
    String? from,
    String? transferDocId,
    String? approveDocId,
    String? approveExecutiveId,
    String? approveReceiverRouteId,
    String? approveSenderExecutiveId,
    String? approvedByUserId,
    String? approvedByUserName,
    String? approvedByPhone,
    String? approvedByJobRole,
  })
  async {
    final prefs = await SharedPreferences.getInstance();
    final String? userId = prefs.getString('userId');

    // final url = Uri.parse("$backendUrl/api/increment-in-stock-executive");
    final url = Uri.parse("$backendUrl/api/increment-in-stock-executive-test");

    log("🔵 incrementInStockExecutive: calling $url");
    log("🔵 params -> transferToExecutiveId:$transferToExecutiveId, executiveId:$executiveId, "
        "regionId:$regionId, routeId:$routeId, driverId:$driverId, routeNumber:$routeNumber, "
        "from:$from, transferDocId:$transferDocId, userId:$userId");

    try {
      final response = await http
          .post(
            url,
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "transferToExecutiveId": transferToExecutiveId,
              "executiveId": executiveId,
              "regionId": regionId,
              "routeId": routeId,
              "driverId": driverId,
              "routeNumber": routeNumber,
              "from": from,
              "transferDocId": transferDocId,
              "userId": userId,
              "approveDocId": approveDocId,
              "approveExecutiveId": approveExecutiveId,
              "approveReceiverRouteId": approveReceiverRouteId,
              "approveSenderExecutiveId": approveSenderExecutiveId,
              "approvedByUserId": approvedByUserId,
              "approvedByUserName": approvedByUserName,
              "approvedByPhone": approvedByPhone,
              "approvedByJobRole": approvedByJobRole,
            }),
          )
          .timeout(const Duration(seconds: 30));

      log("🔵 incrementInStockExecutive: response ${response.statusCode} -> ${response.body}");

      if (response.statusCode != 200) {
        String message = "Stock update failed";
        try {
          final decoded = jsonDecode(response.body);
          message = decoded['message'] ?? message;
        } catch (_) {}
        throw Exception(message);
      }

      log("🟢 incrementInStockExecutive: success");
    } on TimeoutException catch (e) {
      log("🔴 incrementInStockExecutive TIMEOUT: $e");
      throw Exception("TIMEOUT_UNKNOWN_STATE");
    } catch (e) {
      log("🔴 incrementInStockExecutive Error: $e");
      rethrow;
    }
  }

  // Future<void> incrementInStockExecutive(
  //     {String? transferToExecutiveId,
  //     String? executiveId,
  //     String? regionId,
  //     String? routeId,
  //     String? driverId,
  //     String? routeNumber,
  //     String? from,
  //     String? transferDocId})
  // async {
  //   try {
  //     isApprovingDriverToExecutive = true;
  //     notifyListeners();
  //     final prefs = await SharedPreferences.getInstance();
  //     final String? userId = prefs.getString('userId');
  //
  //     print("stock transfer ......................");
  //     print(" User ID: $userId");
  //
  //     final now = DateTime.now();
  //     final String startDate =
  //         "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
  //     final String endDate =
  //         "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
  //     final stockDoc = await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .where('TYPE_ID', isEqualTo: userId)
  //         .get();
  //
  //     if (stockDoc.docs.isEmpty) {
  //       print("No STOCK document found for executive $userId");
  //       return;
  //     }
  //     final stockDocId = stockDoc.docs.first.id;
  //
  //     final Map<String, int> loadedStock = {};
  //     final Map<String, int> unloadedStock = {};
  //     final Map<String, int> sentStock = {};
  //     final Map<String, int> damageStock = {};
  //
  //     String? filledBottleId;
  //     String? emptyBottleId;
  //
  //     // PARALLEL FIRESTORE QUERIES
  //     final List<Future<QuerySnapshot>> futures = [
  //       // LOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // UNLOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
  //           .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // SENT stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('ADDED_BY', isEqualTo: userId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // DAMAGE stock query
  //       FirebaseFirestore.instance
  //           .collection('MARK_DAMAGE')
  //           .where('ADDED_BY', isEqualTo: userId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // SALES data query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('ADDED_BY_ID', isEqualTo: userId)
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //     ];
  //
  //     // All queries parallel execution
  //     final results = await Future.wait(futures);
  //
  //     final loadedSnapshot = results[0];
  //     final unloadedSnapshot = results[1];
  //     final sentSnapshot = results[2];
  //     final damageSnapshot = results[3];
  //     final salesSnapshot = results[4];
  //
  //     print("LOADED QUERY RESULT:");
  //     for (final d in loadedSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //       print(
  //           "   TRANSFER_TO_EXECUTIVE_ID: ${data['TRANSFER_TO_EXECUTIVE_ID']}");
  //       print("   TRANSFER_STATUS: ${data['TRANSFER_STATUS']}");
  //       print("   ADDED_DATE: ${data['ADDED_DATE']}");
  //       print(
  //           "   FILLED_FIVE_GALLON_BOTTLE: ${data['FILLED_FIVE_GALLON_BOTTLE']}");
  //       print(
  //           "   OTHER_PRODUCTS length: ${(data['OTHER_PRODUCTS'] as List?)?.length ?? 0}");
  //     }
  //
  //     // LOADED stock processing
  //     for (final d in loadedSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         loadedStock[currentFilledBottleId] =
  //             (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         filledBottleId ??= currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         loadedStock[currentEmptyBottleId] =
  //             (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         emptyBottleId ??= currentEmptyBottleId;
  //       }
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           if (pid.isNotEmpty) {
  //             loadedStock[pid] = (loadedStock[pid] ?? 0) + qty;
  //           }
  //         }
  //       }
  //     }
  //
  //     for (final d in unloadedSnapshot.docs) {
  //       print("Unloaded documentddddddddddd: ${d.id}, Data: ${d.data()}");
  //       final data = d.data() as Map<String, dynamic>;
  //       final transferId = data['TRANSFER_ID'];
  //       final transferStatus = (data['TRANSFER_STATUS'] ?? '') as String;
  //       print("Transfer Statussssssssssssssssssssssss: $transferStatus");
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         unloadedStock[currentFilledBottleId] =
  //             (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         filledBottleId ??= currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         unloadedStock[currentEmptyBottleId] =
  //             (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         emptyBottleId ??= currentEmptyBottleId;
  //       }
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         bool hasDamageInThisUnload = false;
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           final productCategory = (m['productCategory'] ?? '') as String;
  //           if (pid.isNotEmpty) {
  //             unloadedStock[pid] = (unloadedStock[pid] ?? 0) + qty;
  //           }
  //           if (productCategory.contains('Damage')) {
  //             hasDamageInThisUnload = true;
  //           }
  //         }
  //
  //         if (hasDamageInThisUnload && transferId.isNotEmpty) {
  //           print("Marking damage as UNLOADED for TRANSFER_ID: $transferId");
  //
  //           for (final damageDoc in damageSnapshot.docs) {
  //             final damageData = damageDoc.data() as Map<String, dynamic>;
  //             final damageTransferId =
  //                 (damageData['TRANSFER_ID'] ?? '') as String;
  //
  //             if (damageTransferId == transferId &&
  //                 damageTransferId.isNotEmpty) {
  //               print("Updating damage doc ${damageDoc.id} to UNLOADED: YES");
  //               await damageDoc.reference.set(
  //                 {'UNLOADED': 'YES'},
  //                 SetOptions(merge: true),
  //               );
  //             } else {
  //               print(
  //                   "Skipping damage doc ${damageDoc.id} - TRANSFER_ID doesn't match");
  //             }
  //           }
  //         }
  //       }
  //     }
  //
  //     // SENT stock processing
  //     for (final d in sentSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         sentStock[currentFilledBottleId] =
  //             (sentStock[currentFilledBottleId] ?? 0) + filledQty;
  //         filledBottleId ??= currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         sentStock[currentEmptyBottleId] =
  //             (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         emptyBottleId ??= currentEmptyBottleId;
  //       }
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           if (pid.isNotEmpty) {
  //             sentStock[pid] = (sentStock[pid] ?? 0) + qty;
  //           }
  //         }
  //       }
  //     }
  //
  //     // DAMAGE stock processing
  //     int totalDamagedFilled = 0;
  //     int totalDamagedEmpty = 0;
  //
  //     for (final damageDoc in damageSnapshot.docs) {
  //       final damageData = damageDoc.data() as Map<String, dynamic>;
  //
  //       print("Processing damage document: ${damageDoc.id}");
  //
  //       final damagedFilledQty =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedFilled += damagedFilledQty;
  //
  //       final damagedEmptyQty =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedEmpty += damagedEmptyQty;
  //
  //       print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");
  //
  //       final filledBottleId =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       final emptyBottleId =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (filledBottleId.isNotEmpty && damagedFilledQty > 0) {
  //         damageStock[filledBottleId] =
  //             (damageStock[filledBottleId] ?? 0) + damagedFilledQty;
  //       }
  //
  //       if (emptyBottleId.isNotEmpty && damagedEmptyQty > 0) {
  //         damageStock[emptyBottleId] =
  //             (damageStock[emptyBottleId] ?? 0) + damagedEmptyQty;
  //       }
  //     }
  //     print(
  //         "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");
  //
  //     /// STOCK CALCULATION: LOADED - (UNLOADED + SENT + DAMAGE)
  //     final Map<String, int> finalStock = {};
  //     final Set<String> allIds = {
  //       ...loadedStock.keys,
  //       ...unloadedStock.keys,
  //       ...sentStock.keys,
  //       ...damageStock.keys,
  //     };
  //
  //     for (final productId in allIds) {
  //       final loaded = loadedStock[productId] ?? 0;
  //       final unloaded = unloadedStock[productId] ?? 0;
  //       final sent = sentStock[productId] ?? 0;
  //       final damaged = damageStock[productId] ?? 0;
  //       finalStock[productId] = loaded - (unloaded + sent + damaged);
  //     }
  //
  //     for (final entry in finalStock.entries) {
  //       print("   Product ${entry.key}: ${entry.value}");
  //     }
  //     print(
  //         "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");
  //
  //     ///SALES DATA INTEGRATION =====
  //     print("Fetching sales data for stock calculation...");
  //     int salesFilledBottles = 0;
  //     int salesReturnBottles = 0;
  //     int focBottles = 0;
  //     final Map<String, int> salesProducts = {};
  //
  //     for (final salesDoc in salesSnapshot.docs) {
  //       final salesData = salesDoc.data() as Map<String, dynamic>;
  //
  //       print("Processing sales document: ${salesDoc.id}");
  //
  //       /// FILLED bottles -decrement
  //       final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       salesFilledBottles += filledQty;
  //       print("Sales filled bottles: $filledQty");
  //
  //       final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
  //       // focBottles += focQty;
  //       final marketingFocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
  //       focBottles += (focQty + marketingFocQty);
  //
  //       /// RETURN bottles - increment
  //       final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
  //       salesReturnBottles += returnQty;
  //       print("Sales return bottles: $returnQty");
  //
  //       /// PRODUCTS - AGREEMENT_TYPE  calculation
  //       final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
  //       if (products != null) {
  //         print("Found ${products.length} product types in sales");
  //         for (final productEntry in products.entries) {
  //           final productName = productEntry.key;
  //           final productData = productEntry.value as Map<String, dynamic>;
  //           final productId = (productData['PRODUCT_ID'] ?? '') as String;
  //           final quantity = (productData['QUANTITY'] ?? 0) as int;
  //           final focCount = (productData['FOC'] ?? 0) as int;
  //           final totalQty = quantity + focCount;
  //           final agreementType =
  //               (productData['AGREEMENT_TYPE'] ?? '') as String;
  //           final returnProductId =
  //               (productData['RETURN_PRODUCT_ID'] ?? '') as String;
  //
  //           if (productId.isNotEmpty) {
  //             String targetProductId = productId;
  //             print(
  //                 "Product: $productName, ID: $productId, Qty: $quantity, Agreement: $agreementType");
  //
  //             if ((agreementType.toUpperCase() == 'RETURN' ||
  //                     agreementType.toUpperCase() == 'CANCEL') &&
  //                 returnProductId.isNotEmpty) {
  //               targetProductId = returnProductId;
  //             }
  //             switch (agreementType.toUpperCase()) {
  //               case 'NEW':
  //               case 'NIL':
  //               case 'EXTRA':
  //                 // decrement
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) - totalQty;
  //                 print(
  //                     "$agreementType - Decremented $quantity for $targetProductId");
  //                 break;
  //
  //               case 'CANCEL':
  //               case 'RETURN':
  //                 // increment (return/cancel adds back to stock)
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) + totalQty;
  //                 print(
  //                     "$agreementType - Incremented $quantity for $targetProductId");
  //                 break;
  //             }
  //           }
  //         }
  //       }
  //       final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;
  //
  //       if (couponData != null) {
  //         for (final couponEntry in couponData.entries) {
  //           final couponName = couponEntry.key;
  //           final couponInfo = couponEntry.value as Map<String, dynamic>;
  //           final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;
  //
  //           if (couponName.contains('J Coupon- 28+Cooler') ||
  //               couponName.contains('U Coupon Cooler - 11')) {
  //             const targetProductId = "1747819277742";
  //             salesProducts[targetProductId] =
  //                 (salesProducts[targetProductId] ?? 0) - couponQuantity;
  //
  //             print("COUPON SALE - $couponName matched");
  //             print(
  //                 "Reduced $couponQuantity from stock of ProductID: $targetProductId");
  //           }
  //         }
  //       }
  //     }
  //
  //     ///FINAL STOCK CALCULATION:  STOCK + SALES ADJUSTMENTS
  //
  //     // FILLED bottles: decrement
  //     if (filledBottleId != null) {
  //       finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) -
  //           (salesFilledBottles + focBottles);
  //       print(
  //           "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} (after deducting $salesFilledBottles sales)");
  //     }
  //
  //     // EMPTY bottles: increment
  //     if (emptyBottleId != null) {
  //       finalStock[emptyBottleId] =
  //           (finalStock[emptyBottleId] ?? 0) + salesReturnBottles;
  //       print(
  //           "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} (after adding $salesReturnBottles returns)");
  //     }
  //
  //     // PRODUCTS: AGREEMENT_TYPE based
  //     for (final entry in salesProducts.entries) {
  //       final productId = entry.key;
  //       final calculatedQuantity = entry.value;
  //
  //       finalStock[productId] =
  //           (finalStock[productId] ?? 0) + calculatedQuantity;
  //       print(
  //           "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
  //     }
  //     print(
  //         "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");
  //
  //     // BATCH WRITE OPERATIONS
  //     final batch = FirebaseFirestore.instance.batch();
  //     final mainDocUpdate = <String, dynamic>{};
  //
  //     if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
  //       mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[filledBottleId];
  //     }
  //     if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
  //       mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[emptyBottleId];
  //     }
  //
  //     if (mainDocUpdate.isNotEmpty) {
  //       batch.update(
  //           FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
  //           mainDocUpdate);
  //     }
  //
  //     // PARALLEL PRODUCT QUERIES
  //     final productIds = finalStock.keys.toList();
  //     final productQueries = <Future<QuerySnapshot>>[];
  //
  //     for (final productId in productIds) {
  //       productQueries.add(FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('PRODUCTS')
  //           .where('PRODUCT_ID', isEqualTo: productId)
  //           .get());
  //     }
  //
  //     if (productQueries.isNotEmpty) {
  //       final productResults = await Future.wait(productQueries);
  //
  //       for (int i = 0; i < productResults.length; i++) {
  //         final productQuery = productResults[i];
  //         final productId = productIds[i];
  //         final stockValue = finalStock[productId]!;
  //
  //         // if (productQuery.docs.isNotEmpty) {
  //         //   batch.update(productQuery.docs.first.reference, {
  //         //     'STOCK': stockValue,
  //         //     'LAST_UPDATE': Timestamp.now(),
  //         //   });
  //         // }
  //         if (productQuery.docs.isNotEmpty) {
  //           batch.update(productQuery.docs.first.reference, {
  //             'STOCK': stockValue,
  //             'LAST_UPDATE': Timestamp.now(),
  //           });
  //           print("✅ STOCK updated for productId: $productId → $stockValue");
  //         } else {
  //           print(
  //               "❌ NO DOC FOUND in PRODUCTS subcollection for productId: $productId");
  //
  //           await FirebaseFirestore.instance
  //               .collection('STOCK_NOT_UPDATING')
  //               .doc(transferDocId)
  //               .set({
  //             'TRANSFER_DOC_ID': transferDocId,
  //             'PRODUCT_ID': productId,
  //             'EXPECTED_STOCK': stockValue,
  //             'STOCK_DOC_ID': stockDocId,
  //             'USER_ID': userId,
  //             'ADDED_DATE': DateTime.now().toIso8601String(),
  //             'ADDED_DATE_INDIA': DateTime.now(),
  //             'REASON': 'PRODUCT doc not found in STOCKS subcollection',
  //           }, SetOptions(merge: true));
  //         }
  //       }
  //     }
  //
  //     await batch.commit();
  //     if (from == "executive") {
  //       await decrementSenderStockExecutive(
  //         executiveId ?? '',
  //       );
  //     } else if (from == "driver") {
  //       await decrementSenderStockDriver(
  //           routeId ?? "", driverId ?? '', routeNumber ?? "", regionId ?? '');
  //     } else if (from == "region") {
  //       await decrementSenderStockRegionExe(regionId ?? '');
  //     }
  //
  //     isApprovingDriverToExecutive = false;
  //     notifyListeners();
  //     print(
  //         "Stock updated successfully: LOADED - (UNLOADED + SENT) + SALES_ADJUSTMENTS");
  //   } catch (e) {
  //     print("Error in incrementReceiverStockExecutive: $e");
  //     isApprovingDriverToExecutive = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> decrementSenderStockExecutive(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'decrementSenderStockExecutive',
      customTag: executiveId,
    );
    try {
      print("decrementSenderStock called with sender Exe: $executiveId");

      final now = DateTime.now();
      final String startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: executiveId)
          .get();
      session.trackRead(
          'STOCKS', 'query-exe-$executiveId', stockDoc.docs.length);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for executive $executiveId");
        return;
      }

      final stockDocId = stockDoc.docs.first.id;
      final Map<String, int> loadedStock = {};
      final Map<String, int> unloadedStock = {};
      final Map<String, int> sentStock = {};
      final Map<String, int> damageStock = {};

      String? filledBottleId;
      String? emptyBottleId;

      // PARALLEL FIRESTORE QUERIES
      final List<Future<QuerySnapshot>> futures = [
        // LOADED stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // UNLOADED stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // SENT stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_BY', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // DAMAGE stock query
        FirebaseFirestore.instance
            .collection('MARK_DAMAGE')
            .where('ADDED_BY', isEqualTo: executiveId)
            .where('UNLOADED', isEqualTo: 'NO')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // SALES data query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('ADDED_BY_ID', isEqualTo: executiveId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ];

      // Execute all queries in parallel
      final results = await Future.wait(futures);

      final loadedSnapshot = results[0];
      final unloadedSnapshot = results[1];
      final sentSnapshot = results[2];
      final damageSnapshot = results[3];
      final salesSnapshot = results[4];

      // LOADED stock processing
      for (final d in loadedSnapshot.docs) {
        final data = d.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          loadedStock[currentFilledBottleId] =
              (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          loadedStock[currentEmptyBottleId] =
              (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (other != null) {
          for (final p in other) {
            final m = p as Map<String, dynamic>;
            final pid = (m['productId'] ?? '') as String;
            final qty = (m['quantity'] ?? 0) as int;
            if (pid.isNotEmpty) {
              loadedStock[pid] = (loadedStock[pid] ?? 0) + qty;
            }
          }
        }
      }

      // UNLOADED stock processing
      for (final d in unloadedSnapshot.docs) {
        final data = d.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          unloadedStock[currentFilledBottleId] =
              (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          unloadedStock[currentEmptyBottleId] =
              (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (other != null) {
          for (final p in other) {
            final m = p as Map<String, dynamic>;
            final pid = (m['productId'] ?? '') as String;
            final qty = (m['quantity'] ?? 0) as int;
            if (pid.isNotEmpty) {
              unloadedStock[pid] = (unloadedStock[pid] ?? 0) + qty;
            }
          }
        }
      }

      // SENT stock processing
      for (final d in sentSnapshot.docs) {
        final data = d.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          sentStock[currentFilledBottleId] =
              (sentStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          sentStock[currentEmptyBottleId] =
              (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (other != null) {
          for (final p in other) {
            final m = p as Map<String, dynamic>;
            final pid = (m['productId'] ?? '') as String;
            final qty = (m['quantity'] ?? 0) as int;
            if (pid.isNotEmpty) {
              sentStock[pid] = (sentStock[pid] ?? 0) + qty;
            }
          }
        }
      }

      // DAMAGE stock processing
      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;
      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        print("Processing damage document: ${damageDoc.id}");

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;

        print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");

        final filledBottleId =
            (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        final emptyBottleId =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;

        if (filledBottleId.isNotEmpty && damagedFilledQty > 0) {
          damageStock[filledBottleId] =
              (damageStock[filledBottleId] ?? 0) + damagedFilledQty;
        }

        if (emptyBottleId.isNotEmpty && damagedEmptyQty > 0) {
          damageStock[emptyBottleId] =
              (damageStock[emptyBottleId] ?? 0) + damagedEmptyQty;
        }
      }
      print(
          "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");

      // BASIC FINAL STOCK CALCULATION
      final Map<String, int> finalStock = {};
      final Set<String> allIds = {
        ...loadedStock.keys,
        ...unloadedStock.keys,
        ...sentStock.keys,
        ...damageStock.keys,
      };

      for (final productId in allIds) {
        final loaded = loadedStock[productId] ?? 0;
        final unloaded = unloadedStock[productId] ?? 0;
        final sent = sentStock[productId] ?? 0;
        final damaged = damageStock[productId] ?? 0;
        finalStock[productId] = loaded - (unloaded + sent + damaged);
      }

      print(
          "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");

      // SALES DATA INTEGRATION
      print("Fetching sales data for stock calculation...");
      int salesFilledBottles = 0;
      int salesReturnBottles = 0;
      int focBottles = 0;
      final Map<String, int> salesProducts = {};

      for (final salesDoc in salesSnapshot.docs) {
        final salesData = salesDoc.data() as Map<String, dynamic>;

        print("Processing sales document: ${salesDoc.id}");

        // FILLED bottles - decrement
        final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        salesFilledBottles += filledQty;
        print("Sales filled bottles: $filledQty");
        final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
        final marketingFocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
        focBottles += (focQty + marketingFocQty);

        // RETURN bottles - increment
        final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
        salesReturnBottles += returnQty;
        print("Sales return bottles: $returnQty");

        // PRODUCTS - AGREEMENT_TYPE calculation
        final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
        if (products != null) {
          print("Found ${products.length} product types in sales");
          for (final productEntry in products.entries) {
            final productName = productEntry.key;
            final productData = productEntry.value as Map<String, dynamic>;
            final productId = (productData['PRODUCT_ID'] ?? '') as String;
            final quantity = (productData['QUANTITY'] ?? 0) as int;
            final focCount = (productData['FOC'] ?? 0) as int;
            final totalQty = quantity + focCount;
            final agreementType =
                (productData['AGREEMENT_TYPE'] ?? '') as String;
            final returnProductId =
                (productData['RETURN_PRODUCT_ID'] ?? '') as String;

            if (productId.isNotEmpty) {
              String targetProductId = productId;
              print(
                  "Product: $productName, ID: $productId, Qty: $quantity, Agreement: $agreementType");

              if ((agreementType.toUpperCase() == 'RETURN' ||
                      agreementType.toUpperCase() == 'CANCEL') &&
                  returnProductId.isNotEmpty) {
                targetProductId = returnProductId;
              }
              switch (agreementType.toUpperCase()) {
                case 'NEW':
                case 'NIL':
                case 'EXTRA':
                  // decrement
                  salesProducts[targetProductId] =
                      (salesProducts[targetProductId] ?? 0) - totalQty;
                  print(
                      "$agreementType - Decremented $quantity for $targetProductId");
                  break;

                case 'CANCEL':
                case 'RETURN':
                  // increment (return/cancel adds back to stock)
                  salesProducts[targetProductId] =
                      (salesProducts[targetProductId] ?? 0) + totalQty;
                  print(
                      "$agreementType - Incremented $quantity for $targetProductId");
                  break;

                // switch (agreementType.toUpperCase()) {
                //   case 'NEW':
                //   // decrement
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("NEW - Decremented $quantity for $productId");
                //     break;
                //   case 'CANCEL':
                //   // Cancel increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) + quantity;
                //     print("CANCEL - Incremented $quantity for $productId");
                //     break;
                //   case 'EXTRA':
                //   // Extra increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("EXTRA - Incremented $quantity for $productId");
                //     break;
                //   case 'RETURN':
                //   // Return- increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) + quantity;
                //     print("RETURN - Incremented $quantity for $productId");
                //     break;
                //   case 'NIL':
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("NIL/OTHER - Incremented $quantity for $productId");
                //     break;
              }
            }
          }
        }
        final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;

        if (couponData != null) {
          for (final couponEntry in couponData.entries) {
            final couponName = couponEntry.key;
            final couponInfo = couponEntry.value as Map<String, dynamic>;
            final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;

            final String couponId = couponInfo['COUPON_ID'] ?? '';
            if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                couponName.toLowerCase().contains('cooler')) {
              const targetProductId = "1747819277742";
              salesProducts[targetProductId] =
                  (salesProducts[targetProductId] ?? 0) - couponQuantity;
              print("COUPON SALE - $couponName matched");
              print(
                  "Reduced $couponQuantity from stock of ProductID: $targetProductId");
            }
          }
        }
      }

      // FINAL STOCK CALCULATION: STOCK + SALES ADJUSTMENTS
      if (filledBottleId != null) {
        finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) -
            (salesFilledBottles + focBottles);
        print(
            "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} (after deducting $salesFilledBottles sales)");
      }

      if (emptyBottleId != null) {
        finalStock[emptyBottleId] =
            (finalStock[emptyBottleId] ?? 0) + salesReturnBottles;
        print(
            "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} (after adding $salesReturnBottles returns)");
      }

      for (final entry in salesProducts.entries) {
        final productId = entry.key;
        final calculatedQuantity = entry.value;
        finalStock[productId] =
            (finalStock[productId] ?? 0) + calculatedQuantity;
        print(
            "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
      }
      print(
          "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");

      // BATCH WRITE OPERATIONS
      final batch = FirebaseFirestore.instance.batch();
      final mainDocUpdate = <String, dynamic>{};

      if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
        mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
            finalStock[filledBottleId];
      }
      if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
        mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
            finalStock[emptyBottleId];
      }

      if (mainDocUpdate.isNotEmpty) {
        batch.update(
            FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
            mainDocUpdate);
      }

      // PARALLEL PRODUCT QUERIES
      final productIds = finalStock.keys.toList();
      final productQueries = <Future<QuerySnapshot>>[];

      for (final productId in productIds) {
        productQueries.add(FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: productId)
            .get());
      }

      if (productQueries.isNotEmpty) {
        final productResults = await Future.wait(productQueries);

        for (int i = 0; i < productResults.length; i++) {
          final productQuery = productResults[i];
          final productId = productIds[i];
          final stockValue = finalStock[productId]!;

          if (productQuery.docs.isNotEmpty) {
            batch.update(productQuery.docs.first.reference, {
              'STOCK': stockValue,
              'LAST_UPDATE': Timestamp.now(),
            });
          }
        }
      }

      await batch.commit();
      session.trackWrite(
          'STOCKS', 'batch-commit-exe-$executiveId', finalStock.length);
      print("Sender stock calculated and updated successfully.");
    } catch (e) {
      session.trackError(e.toString());
      print("Error in decrementSenderStock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> decrementSenderStockDriver(String routeId, String driverId,
      String routeNumber, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'decrementSenderStockDriver',
      customTag: 'route-$routeId',
    );
    try {
      print(
          "decrementSenderStock called with routeId: $routeId, addedby driver Id $driverId, routeNumber $routeNumber");

      final now = DateTime.now();
      final String startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final String endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: routeId)
          .get();
      session.trackRead('STOCKS', 'query-route-$routeId', stockDoc.docs.length);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for route $routeId");
        return;
      }
      final stockDocId = stockDoc.docs.first.id;

      final Map<String, int> loadedStock = {};
      final Map<String, int> unloadedStock = {};
      final Map<String, int> sentStock = {};
      final Map<String, int> damageStock = {};

      String? filledBottleId;
      String? emptyBottleId;

      // PARALLEL FIRESTORE QUERIES
      final List<Future<QuerySnapshot>> futures = [
        // LOADED stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // UNLOADED stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // SENT stock query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('ADDED_BY', isEqualTo: driverId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // DAMAGE stock query
        FirebaseFirestore.instance
            .collection('MARK_DAMAGE')
            .where('ROUTE_ID', arrayContains: routeId)
            .where('ADDED_BY_TYPE', isEqualTo: "Driver")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // SALES data query
        FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('STOCK_TRANSFER')
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ];

      // Execute all queries in parallel
      final results = await Future.wait(futures);

      final loadedSnapshot = results[0];
      final unloadedSnapshot = results[1];
      final sentSnapshot = results[2];
      final damageSnapshot = results[3];
      final salesSnapshot = results[4];

      // LOADED stock processing
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          loadedStock[currentFilledBottleId] =
              (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          loadedStock[currentEmptyBottleId] =
              (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (final product in otherProducts) {
            final productMap = product as Map<String, dynamic>;
            final productId = (productMap['productId'] ?? '') as String;
            final quantity = (productMap['quantity'] ?? 0) as int;
            if (productId.isNotEmpty) {
              loadedStock[productId] = (loadedStock[productId] ?? 0) + quantity;
            }
          }
        }
      }

      // UNLOADED stock processing
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          unloadedStock[currentFilledBottleId] =
              (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          unloadedStock[currentEmptyBottleId] =
              (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (final product in otherProducts) {
            final productMap = product as Map<String, dynamic>;
            final productId = (productMap['productId'] ?? '') as String;
            final quantity = (productMap['quantity'] ?? 0) as int;
            if (productId.isNotEmpty) {
              unloadedStock[productId] =
                  (unloadedStock[productId] ?? 0) + quantity;
            }
          }
        }
      }

      // SENT stock processing
      for (final doc in sentSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentFilledBottleId =
            (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentFilledBottleId.isNotEmpty) {
          sentStock[currentFilledBottleId] =
              (sentStock[currentFilledBottleId] ?? 0) + filledQty;
          filledBottleId ??= currentFilledBottleId;
        }
        final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final currentEmptyBottleId =
            (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        if (currentEmptyBottleId.isNotEmpty) {
          sentStock[currentEmptyBottleId] =
              (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
          emptyBottleId ??= currentEmptyBottleId;
        }
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (final product in otherProducts) {
            final productMap = product as Map<String, dynamic>;
            final productId = (productMap['productId'] ?? '') as String;
            final quantity = (productMap['quantity'] ?? 0) as int;
            if (productId.isNotEmpty) {
              sentStock[productId] = (sentStock[productId] ?? 0) + quantity;
            }
          }
        }
      }

      // DAMAGE stock processing
      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;
      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        print("Processing damage document: ${damageDoc.id}");

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;

        print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");

        final filledBottleId =
            (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
        final emptyBottleId =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;

        if (filledBottleId.isNotEmpty && damagedFilledQty > 0) {
          damageStock[filledBottleId] =
              (damageStock[filledBottleId] ?? 0) + damagedFilledQty;
        }

        if (emptyBottleId.isNotEmpty && damagedEmptyQty > 0) {
          damageStock[emptyBottleId] =
              (damageStock[emptyBottleId] ?? 0) + damagedEmptyQty;
        }
      }
      print(
          "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");

      // BASIC FINAL STOCK CALCULATION
      final Map<String, int> finalStock = {};
      final Set<String> allIds = {
        ...loadedStock.keys,
        ...unloadedStock.keys,
        ...sentStock.keys,
        ...damageStock.keys,
      };

      for (final productId in allIds) {
        final loaded = loadedStock[productId] ?? 0;
        final unloaded = unloadedStock[productId] ?? 0;
        final sent = sentStock[productId] ?? 0;
        final damaged = damageStock[productId] ?? 0;
        finalStock[productId] = loaded - (unloaded + sent + damaged);
      }

      print(
          "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");

      // SALES DATA INTEGRATION
      print("Fetching sales data for stock calculation...");
      int salesFilledBottles = 0;
      int salesReturnBottles = 0;
      int focBottles = 0;
      int mfocBottles = 0;
      final Map<String, int> salesProducts = {};

      for (final salesDoc in salesSnapshot.docs) {
        final salesData = salesDoc.data() as Map<String, dynamic>;

        print("Processing sales document: ${salesDoc.id}");

        // FILLED bottles - decrement
        final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        salesFilledBottles += filledQty;
        print("Sales filled bottles: $filledQty");
        final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
        final mfocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
        focBottles += focQty;
        mfocBottles += mfocQty;

        // RETURN bottles - increment
        final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
        salesReturnBottles += returnQty;
        print("Sales return bottles: $returnQty");

        // PRODUCTS - AGREEMENT_TYPE calculation
        final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
        if (products != null) {
          print("Found ${products.length} product types in sales");
          for (final productEntry in products.entries) {
            final productName = productEntry.key;
            final productData = productEntry.value as Map<String, dynamic>;
            final productId = (productData['PRODUCT_ID'] ?? '') as String;
            final quantity = (productData['QUANTITY'] ?? 0) as int;
            final focCount = (productData['FOC'] ?? 0) as int;
            final totalQty = quantity + focCount;
            final agreementType =
                (productData['AGREEMENT_TYPE'] ?? '') as String;
            final returnProductId =
                (productData['RETURN_PRODUCT_ID'] ?? '') as String;

            if (productId.isNotEmpty) {
              String targetProductId = productId;
              print(
                  "Product: $productName, ID: $productId, Qty: $quantity, Agreement: $agreementType");

              if ((agreementType.toUpperCase() == 'RETURN' ||
                      agreementType.toUpperCase() == 'CANCEL') &&
                  returnProductId.isNotEmpty) {
                targetProductId = returnProductId;
              }
              switch (agreementType.toUpperCase()) {
                case 'NEW':
                case 'NIL':
                case 'EXTRA':
                  // decrement
                  salesProducts[targetProductId] =
                      (salesProducts[targetProductId] ?? 0) - totalQty;
                  print(
                      "$agreementType - Decremented $quantity for $targetProductId");
                  break;

                case 'CANCEL':
                case 'RETURN':
                  // increment (return/cancel adds back to stock)
                  salesProducts[targetProductId] =
                      (salesProducts[targetProductId] ?? 0) + totalQty;
                  print(
                      "$agreementType - Incremented $quantity for $targetProductId");
                  break;

                // switch (agreementType.toUpperCase()) {
                //   case 'NEW':
                //   // decrement
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("NEW - Decremented $quantity for $productId");
                //     break;
                //   case 'CANCEL':
                //   // Cancel increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) + quantity;
                //     print("CANCEL - Incremented $quantity for $productId");
                //     break;
                //   case 'EXTRA':
                //   // Extra increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("EXTRA - Incremented $quantity for $productId");
                //     break;
                //   case 'RETURN':
                //   // Return- increment
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) + quantity;
                //     print("RETURN - Incremented $quantity for $productId");
                //     break;
                //   case 'NIL':
                //     salesProducts[productId] = (salesProducts[productId] ?? 0) - quantity;
                //     print("NIL/OTHER - Incremented $quantity for $productId");
                //     break;
              }
            }
          }
        }
        final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;

        if (couponData != null) {
          for (final couponEntry in couponData.entries) {
            final couponName = couponEntry.key;
            final couponInfo = couponEntry.value as Map<String, dynamic>;
            final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;

            final String couponId = couponInfo['COUPON_ID'] ?? '';
            if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                couponName.toLowerCase().contains('cooler')) {
              const targetProductId = "1747819277742";
              salesProducts[targetProductId] =
                  (salesProducts[targetProductId] ?? 0) - couponQuantity;
              print("COUPON SALE - $couponName matched");
              print(
                  "Reduced $couponQuantity from stock of ProductID: $targetProductId");
            }
          }
        }
      }

      // FINAL STOCK CALCULATION: STOCK + SALES ADJUSTMENTS
      if (filledBottleId != null) {
        finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) -
            (salesFilledBottles + focBottles + mfocBottles);
        print(
            "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} (after deducting $salesFilledBottles sales)");
      }

      if (emptyBottleId != null) {
        finalStock[emptyBottleId] =
            (finalStock[emptyBottleId] ?? 0) + salesReturnBottles;
        print(
            "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} (after adding $salesReturnBottles returns)");
      }

      for (final entry in salesProducts.entries) {
        final productId = entry.key;
        final calculatedQuantity = entry.value;
        finalStock[productId] =
            (finalStock[productId] ?? 0) + calculatedQuantity;
        print(
            "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
      }
      print(
          "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");

      // BATCH WRITE OPERATIONS
      final batch = FirebaseFirestore.instance.batch();
      final mainDocUpdate = <String, dynamic>{};

      if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
        mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
            finalStock[filledBottleId];
      }
      if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
        mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
            finalStock[emptyBottleId];
      }

      if (mainDocUpdate.isNotEmpty) {
        batch.update(
            FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
            mainDocUpdate);
      }

      // PARALLEL PRODUCT QUERIES
      final productIds = finalStock.keys.toList();
      final productQueries = <Future<QuerySnapshot>>[];

      for (final productId in productIds) {
        productQueries.add(FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: productId)
            .get());
      }

      if (productQueries.isNotEmpty) {
        final productResults = await Future.wait(productQueries);

        for (int i = 0; i < productResults.length; i++) {
          final productQuery = productResults[i];
          final productId = productIds[i];
          final stockValue = finalStock[productId]!;

          if (productQuery.docs.isNotEmpty) {
            batch.update(productQuery.docs.first.reference, {
              'STOCK': stockValue,
              'LAST_UPDATE': Timestamp.now(),
            });
          }
        }
      }

      await batch.commit();
      session.trackWrite(
          'STOCKS', 'batch-commit-driver-$routeId', finalStock.length);
      print("Sender stock calculated and updated successfully.");
    } catch (e) {
      session.trackError(e.toString());
      print("Error in decrementSenderStock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> decrementSenderStockRegionExe(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'decrementSenderStockRegionExe',
      customTag: 'region-$regionId',
    );
    try {
      print("calculateRegionStock called with regionId: $regionId");
      final now = DateTime.now();
      final startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      // Stock Maps
      final Map<String, int> inventoryInStock = {};
      final Map<String, int> inventoryOutStock = {};
      final Map<String, int> sentStock = {};
      final Map<String, int> receivedStock = {};
      final Map<String, int> loadedStock = {};
      final Map<String, int> unloadedStock = {};

      String? filledBottleId;
      String? emptyBottleId;

      // ------------------- FIRESTORE QUERIES PARALLEL -------------------
      final futures = await Future.wait([
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('INVENTORY_STATUS', isEqualTo: "Inventory In")
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('INVENTORY_STATUS', isEqualTo: 'OUT')
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TYPE', isEqualTo: 'wareHouse')
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO_ID', isEqualTo: regionId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TYPE', isEqualTo: 'wareHouse')
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_TYPE', whereIn: [
          "Store Operator",
          "Store Manager"
        ]).where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"]).get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_TYPE', whereIn: [
          "Store Operator",
          "Store Manager"
        ]).where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"]).get(),
      ]);

      final inventoryInSnapshot = futures[0];
      final inventoryOutSnapshot = futures[1];
      final sentSnapshot = futures[2];
      final receivedSnapshot = futures[3];
      final loadedSnapshot = futures[4];
      final unloadedSnapshot = futures[5];

      // ------------------- COMMON PROCESSOR -------------------
      void processStock(QuerySnapshot snapshot, Map<String, int> stockMap) {
        for (final doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;

          // Filled
          final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
          final filledId =
              (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
          if (filledId.isNotEmpty) {
            stockMap[filledId] = (stockMap[filledId] ?? 0) + filledQty;
            filledBottleId ??= filledId;
          }

          // Empty
          final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
          final emptyId = (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
          if (emptyId.isNotEmpty) {
            stockMap[emptyId] = (stockMap[emptyId] ?? 0) + emptyQty;
            emptyBottleId ??= emptyId;
          }

          // Other Products
          final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
          if (otherProducts != null) {
            for (final product in otherProducts) {
              final p = product as Map<String, dynamic>;
              final productId = (p['productId'] ?? '') as String;
              final qty = (p['quantity'] ?? 0) as int;
              if (productId.isNotEmpty) {
                stockMap[productId] = (stockMap[productId] ?? 0) + qty;
              }
            }
          }
        }
      }

      // Process all
      processStock(inventoryInSnapshot, inventoryInStock);
      processStock(inventoryOutSnapshot, inventoryOutStock);
      processStock(sentSnapshot, sentStock);
      processStock(receivedSnapshot, receivedStock);
      processStock(loadedSnapshot, loadedStock);
      processStock(unloadedSnapshot, unloadedStock);

      // ------------------- MAIN REGION STOCK DOC -------------------
      final mainRegionStockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: regionId)
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .get();

      if (mainRegionStockDoc.docs.isEmpty) {
        print("No main STOCK document found for region $regionId");
        return;
      }

      final mainRegionStockDocId = mainRegionStockDoc.docs.first.id;
      final batch = FirebaseFirestore.instance.batch();
      final mainDocUpdate = <String, dynamic>{};

      // ------------------- FINAL CALCULATION FILLED -------------------
      if (filledBottleId != null) {
        final invIn = inventoryInStock[filledBottleId] ?? 0;
        final invOut = inventoryOutStock[filledBottleId] ?? 0;
        final received = receivedStock[filledBottleId] ?? 0;
        final sent = sentStock[filledBottleId] ?? 0;
        final loaded = loadedStock[filledBottleId] ?? 0;
        final unloaded = unloadedStock[filledBottleId] ?? 0;

        final newFilled =
            invIn + received + unloaded - (invOut + sent + loaded);
        mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] = newFilled;

        print("Filled Stock Final: $newFilled");
      }

      // ------------------- FINAL CALCULATION EMPTY -------------------
      if (emptyBottleId != null) {
        final invIn = inventoryInStock[emptyBottleId] ?? 0;
        final invOut = inventoryOutStock[emptyBottleId] ?? 0;
        final received = receivedStock[emptyBottleId] ?? 0;
        final sent = sentStock[emptyBottleId] ?? 0;
        final loaded = loadedStock[emptyBottleId] ?? 0;
        final unloaded = unloadedStock[emptyBottleId] ?? 0;

        final newEmpty = invIn + received + unloaded - (invOut + sent + loaded);
        mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] = newEmpty;

        print("Empty Stock Final: $newEmpty");
      }

      mainDocUpdate['LAST_UPDATED'] = Timestamp.now();

      if (mainDocUpdate.isNotEmpty) {
        batch.update(
            FirebaseFirestore.instance
                .collection('STOCKS')
                .doc(mainRegionStockDocId),
            mainDocUpdate);
      }

      // ------------------- UPDATE OTHER PRODUCTS -------------------
      final productIds = <String>{
        ...inventoryInStock.keys,
        ...inventoryOutStock.keys,
        ...receivedStock.keys,
        ...sentStock.keys,
        ...loadedStock.keys,
        ...unloadedStock.keys,
      };

      for (final productId in productIds) {
        final productQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(mainRegionStockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: productId)
            .get();

        if (productQuery.docs.isNotEmpty) {
          final invIn = inventoryInStock[productId] ?? 0;
          final invOut = inventoryOutStock[productId] ?? 0;
          final received = receivedStock[productId] ?? 0;
          final sent = sentStock[productId] ?? 0;
          final loaded = loadedStock[productId] ?? 0;
          final unloaded = unloadedStock[productId] ?? 0;

          final newStock =
              invIn + received + unloaded - (invOut + sent + loaded);

          batch.update(productQuery.docs.first.reference, {
            'STOCK': newStock,
            'LAST_UPDATE': Timestamp.now(),
          });

          print("Product $productId Final Stock: $newStock");
        }
      }

      await batch.commit();
      session.trackWrite(
          'STOCKS', 'batch-commit-region-$regionId', productIds.length);
      print("Region stock calculated and updated successfully.");
    } catch (e, s) {
      session.trackError(e.toString());
      print("Error in calculateRegionStock: $e");
      print(s);
    } finally {
      session.end();
    }
  }

  Future<void> updateDriverToExecutiveApproval(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateDriverToExecutiveApproval',
      customTag: transferId,
    );
    try {
      isApprovingDriverToExecutive = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
      session.trackRead(
          "STOCK_TRANSFER", "query-$transferId", transferDocs.docs.length);

      List<Future> operations = [];

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String transferTo = data["TRANSFER_TO"] ?? "";
        String addedByType = data["ADDED_BY_TYPE"] ?? "";

        if (transferTo == "Sales Executive" && addedByType == "Driver") {
          print("starting...........................");
          operations.add(updateSenderDriverStockForExecutive(data));
          operations.add(updateReceiverExecutiveStock(data));
        }
      }

      await Future.wait(operations);

      isApprovingDriverToExecutive = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Driver to Executive Approval error: $e");
      isApprovingDriverToExecutive = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> updateSenderDriverStockForExecutive(
      Map<String, dynamic> transferData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateSenderDriverStockForExecutive',
    );
    try {
      print('route starting.');
      String senderRegionId = transferData["REGION_ID"] ?? "";
      List<dynamic> routeArray = transferData["ROUTE_NUMBER"] ?? [];
      String routeNumber =
          routeArray.isNotEmpty ? routeArray[0].toString() : "";

      QuerySnapshot senderDriverStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("REGION_ID", isEqualTo: senderRegionId)
          .where("TYPE_NAME", isEqualTo: routeNumber)
          .get();
      session.trackRead(
          "STOCKS", "query-route-$routeNumber", senderDriverStock.docs.length);

      if (senderDriverStock.docs.isNotEmpty) {
        String stockDocId = senderDriverStock.docs.first.id;

        WriteBatch batch = FirebaseFirestore.instance.batch();

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          DocumentReference mainStockRef =
              FirebaseFirestore.instance.collection("STOCKS").doc(stockDocId);

          batch.update(mainStockRef, {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          });

          print(
              "Sender Driver - Filled: -$filledBottles, Empty: -$emptyBottles");
        }

        QuerySnapshot allProducts = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .get();

        Map<String, DocumentSnapshot> productMap = {};
        for (var doc in allProducts.docs) {
          var data = doc.data() as Map<String, dynamic>;
          String productId = data["PRODUCT_ID"] ?? "";
          if (productId.isNotEmpty) {
            productMap[productId] = doc;
          }
        }

        // Update filled bottles product
        if (filledBottles > 0) {
          String? filledProductId = await getProductId(
              stockDocId,
              ProductConstants.FILLED_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY);

          if (filledProductId != null &&
              productMap.containsKey(filledProductId)) {
            batch.update(productMap[filledProductId]!.reference, {
              "STOCK": FieldValue.increment(-filledBottles),
              "LAST_UPDATE": Timestamp.now()
            });
            print(
                "Sender Driver - Filled bottles subcollection decremented by $filledBottles");
          }
        }

        // Update empty bottles product
        if (emptyBottles > 0) {
          String? emptyProductId = await getProductId(
              stockDocId,
              ProductConstants.EMPTY_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY);

          if (emptyProductId != null &&
              productMap.containsKey(emptyProductId)) {
            batch.update(productMap[emptyProductId]!.reference, {
              "STOCK": FieldValue.increment(-emptyBottles),
              "LAST_UPDATE": Timestamp.now()
            });
          }
        }

        // Update other products
        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"] ?? "";
          int quantity = product["quantity"] ?? 0;

          if (productId.isNotEmpty && productMap.containsKey(productId)) {
            batch.update(productMap[productId]!.reference, {
              "STOCK": FieldValue.increment(-quantity),
              "LAST_UPDATE": Timestamp.now()
            });
          }
        }

        await batch.commit();
        session.trackWrite("STOCKS", stockDocId);
      } else {
        print("Sender driver stock document not found");
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error updating sender driver stock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> updateReceiverExecutiveStock(
      Map<String, dynamic> transferData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateReceiverExecutiveStock',
    );
    try {
      String receiverExecutiveName = transferData["SALES_EXECUTIVE_NAME"] ?? "";
      String regionId = transferData["REGION_ID"] ?? "";

      if (regionId.isEmpty || receiverExecutiveName.isEmpty) {
        print("Region ID or Executive name is empty");
        return;
      }

      QuerySnapshot receiverExecutiveStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_NAME", isEqualTo: receiverExecutiveName)
          .get();
      session.trackRead("STOCKS", "query-exe-$receiverExecutiveName",
          receiverExecutiveStock.docs.length);

      if (receiverExecutiveStock.docs.isEmpty) {
        print("Receiver executive stock document not found");
        return;
      }

      String stockDocId = receiverExecutiveStock.docs.first.id;
      WriteBatch batch = FirebaseFirestore.instance.batch();

      int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
      int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

      if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
        DocumentReference mainStockRef =
            FirebaseFirestore.instance.collection("STOCKS").doc(stockDocId);

        batch.update(mainStockRef, {
          "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(filledBottles),
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(emptyBottles),
          "LAST_UPDATED": Timestamp.now()
        });
      }

      QuerySnapshot allProducts = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      // Create product map for fast lookup
      Map<String, DocumentSnapshot> productMap = {};
      for (var doc in allProducts.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String productId = data["PRODUCT_ID"] ?? "";
        if (productId.isNotEmpty) {
          productMap[productId] = doc;
        }
      }

      // Update filled bottles product
      if (filledBottles > 0) {
        String? filledProductId = await getProductId(
            stockDocId,
            ProductConstants.FILLED_FIVE_GALLON_NAME,
            ProductConstants.FIVE_GALLON_CATEGORY);

        if (filledProductId != null &&
            productMap.containsKey(filledProductId)) {
          batch.update(productMap[filledProductId]!.reference, {
            "STOCK": FieldValue.increment(filledBottles),
            "LAST_UPDATE": Timestamp.now()
          });
          print("Executive filled bottles subcollection updated");
        }
      }

      // Update empty bottles product
      if (emptyBottles > 0) {
        String? emptyProductId = await getProductId(
            stockDocId,
            ProductConstants.EMPTY_FIVE_GALLON_NAME,
            ProductConstants.FIVE_GALLON_CATEGORY);

        if (emptyProductId != null && productMap.containsKey(emptyProductId)) {
          batch.update(productMap[emptyProductId]!.reference, {
            "STOCK": FieldValue.increment(emptyBottles),
            "LAST_UPDATE": Timestamp.now()
          });
        }
      }

      // Update other products
      // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
      for (var product in otherProducts) {
        String productId = product["productId"] ?? "";
        int quantity = product["quantity"] ?? 0;

        if (productId.isNotEmpty && productMap.containsKey(productId)) {
          batch.update(productMap[productId]!.reference, {
            "STOCK": FieldValue.increment(quantity),
            "LAST_UPDATE": Timestamp.now()
          });
        }
      }

      await batch.commit();
      session.trackWrite("STOCKS", stockDocId);
    } catch (e) {
      session.trackError(e.toString());
      print("ERROR in updateReceiverExecutiveStock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> cancelDriverToExecutiveTransfer(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'cancelDriverToExecutiveTransfer',
      customTag: transferId,
    );
    try {
      isCancellingDriverToExecutive = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
      session.trackRead(
          "STOCK_TRANSFER", "query-$transferId", transferDocs.docs.length);

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (var doc in transferDocs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
      session.trackDelete("STOCK_TRANSFER", "batch-delete-$transferId",
          transferDocs.docs.length);

      isCancellingDriverToExecutive = false;
      notifyListeners();

      // print("Driver to Executive transfer successfully cancelled");
    } catch (e) {
      session.trackError(e.toString());
      print("Cancel driver to executive transfer error: $e");
      isCancellingDriverToExecutive = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// executive to executive.....
  bool isApprovingExecutiveToExecutive = false;
  bool isCancellingExecutiveToExecutive = false;
  Future<void> updateExecutiveToExecutiveApproval(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateExecutiveToExecutiveApproval',
      customTag: transferId,
    );
    try {
      isApprovingExecutiveToExecutive = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
      session.trackRead(
          "STOCK_TRANSFER", "query-$transferId", transferDocs.docs.length);

      List<Future> operations = [];

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String transferTo = data["TRANSFER_TO"] ?? "";
        String addedByType = data["ADDED_BY_TYPE"] ?? "";

        if (transferTo == "Sales Executive" &&
            addedByType == "Sales Executive") {
          print(
              "Executive to Executive transfer starting...........................");
          operations.add(updateSenderExecutiveStock(data));
          operations.add(updateReceiverExecutiveStock(data));
        }
      }

      await Future.wait(operations);

      isApprovingExecutiveToExecutive = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Executive to Executive Approval error: $e");
      isApprovingExecutiveToExecutive = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> updateSenderExecutiveStock(
      Map<String, dynamic> transferData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateSenderExecutiveStock',
    );
    try {
      print('Sender Executive stock update starting.');
      String senderRegionId = transferData["REGION_ID"] ?? "";
      String senderExecutiveId = transferData["ADDED_BY"] ?? "";

      // Get sender executive stock document
      QuerySnapshot senderExecutiveStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: senderRegionId)
          .where("TYPE_ID", isEqualTo: senderExecutiveId)
          .get();
      session.trackRead("STOCKS", "query-exe-$senderExecutiveId",
          senderExecutiveStock.docs.length);

      if (senderExecutiveStock.docs.isNotEmpty) {
        String stockDocId = senderExecutiveStock.docs.first.id;

        WriteBatch batch = FirebaseFirestore.instance.batch();

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          DocumentReference mainStockRef =
              FirebaseFirestore.instance.collection("STOCKS").doc(stockDocId);

          batch.update(mainStockRef, {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          });

          print(
              "Sender Executive - Filled: -$filledBottles, Empty: -$emptyBottles");
        }

        QuerySnapshot allProducts = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .get();

        Map<String, DocumentSnapshot> productMap = {};
        for (var doc in allProducts.docs) {
          var data = doc.data() as Map<String, dynamic>;
          String productId = data["PRODUCT_ID"] ?? "";
          if (productId.isNotEmpty) {
            productMap[productId] = doc;
          }
        }

        // Update filled bottles product
        if (filledBottles > 0) {
          String? filledProductId = await getProductId(
              stockDocId,
              ProductConstants.FILLED_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY);

          if (filledProductId != null &&
              productMap.containsKey(filledProductId)) {
            batch.update(productMap[filledProductId]!.reference, {
              "STOCK": FieldValue.increment(-filledBottles),
              "LAST_UPDATE": Timestamp.now()
            });
            print(
                "Sender Executive - Filled bottles subcollection decremented by $filledBottles");
          }
        }

        // Update empty bottles product
        if (emptyBottles > 0) {
          String? emptyProductId = await getProductId(
              stockDocId,
              ProductConstants.EMPTY_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY);

          if (emptyProductId != null &&
              productMap.containsKey(emptyProductId)) {
            batch.update(productMap[emptyProductId]!.reference, {
              "STOCK": FieldValue.increment(-emptyBottles),
              "LAST_UPDATE": Timestamp.now()
            });
          }
        }

        // Update other products
        for (var product in otherProducts) {
          String productId = product["productId"] ?? "";
          int quantity = product["quantity"] ?? 0;

          if (productId.isNotEmpty && productMap.containsKey(productId)) {
            batch.update(productMap[productId]!.reference, {
              "STOCK": FieldValue.increment(-quantity),
              "LAST_UPDATE": Timestamp.now()
            });
          }
        }

        await batch.commit();
        session.trackWrite("STOCKS", stockDocId);
      } else {
        print("Sender executive stock document not found");
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error updating sender executive stock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> cancelExecutiveToExecutiveTransfer(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'cancelExecutiveToExecutiveTransfer',
      customTag: transferId,
    );
    try {
      isCancellingExecutiveToExecutive = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
      session.trackRead(
          "STOCK_TRANSFER", "query-$transferId", transferDocs.docs.length);

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (var doc in transferDocs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
      session.trackDelete("STOCK_TRANSFER", "batch-delete-$transferId",
          transferDocs.docs.length);

      isCancellingExecutiveToExecutive = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Cancel executive to executive transfer error: $e");
      isCancellingExecutiveToExecutive = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

//   Future<void> updateDriverToExecutiveApproval(String transferId) async {
//     try {
//       isApprovingDriverToExecutive = true;
//       notifyListeners();
//
//       QuerySnapshot transferDocs = await FirebaseFirestore.instance
//           .collection("STOCK_TRANSFER")
//           .where("TRANSFER_ID", isEqualTo: transferId)
//           .get();
//
//       for (var doc in transferDocs.docs) {
//         var data = doc.data() as Map<String, dynamic>;
//
//         String transferTo = data["TRANSFER_TO"] ?? "";
//         String addedByType = data["ADDED_BY_TYPE"] ?? "";
//
//         if (transferTo == "Sales Executive" && addedByType == "Driver") {
// print("starting...........................");
//           await updateSenderDriverStockForExecutive(data);
//           await updateReceiverExecutiveStock(data);
//
//
//           // await getStockTransferPending();
//         }
//       }
//
//       isApprovingDriverToExecutive = false;
//       notifyListeners();
//     } catch (e) {
//       print("Driver to Executive Approval error: $e");
//       isApprovingDriverToExecutive = false;
//       notifyListeners();
//     }
//   }
//
// // Sender Driver Stock Update decrement..............
//   Future<void> updateSenderDriverStockForExecutive(Map<String, dynamic> transferData) async {
//     try {
// print('route starting.');
//       String senderRegionId = transferData["REGION_ID"] ?? "";
//       List<dynamic> routeArray = transferData["ROUTE_NUMBER"] ?? [];
//       String routeNumber = routeArray.isNotEmpty ? routeArray[0].toString() : "";
//
//
//       QuerySnapshot senderDriverStock = await FirebaseFirestore.instance
//           .collection("STOCKS")
//           .where("TYPE", isEqualTo: "Route")
//           .where("REGION_ID", isEqualTo: senderRegionId)
//           .where("TYPE_NAME", isEqualTo: routeNumber)
//           .get();
//
//       if (senderDriverStock.docs.isNotEmpty) {
//         String stockDocId = senderDriverStock.docs.first.id;
//
//         int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
//         int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
//
//         if (filledBottles > 0 || emptyBottles > 0) {
//           await FirebaseFirestore.instance
//               .collection("STOCKS")
//               .doc(stockDocId)
//               .update({
//             "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-filledBottles),
//             "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-emptyBottles),
//             "LAST_UPDATED": Timestamp.now()
//           });
//
//           print("Sender Driver - Filled: -$filledBottles, Empty: -$emptyBottles");
//         }
//
//         if (filledBottles > 0) {
//           String? filledProductId = await getProductId(
//               stockDocId,
//               ProductConstants.FILLED_FIVE_GALLON_NAME,
//               ProductConstants.FIVE_GALLON_CATEGORY
//           );
//
//           if (filledProductId != null) {
//             QuerySnapshot filledProductQuery = await FirebaseFirestore.instance
//                 .collection("STOCKS")
//                 .doc(stockDocId)
//                 .collection("PRODUCTS")
//                 .where("PRODUCT_ID", isEqualTo: filledProductId)
//                 .get();
//
//             if (filledProductQuery.docs.isNotEmpty) {
//               await filledProductQuery.docs.first.reference.update({
//                 "STOCK": FieldValue.increment(-filledBottles),
//                 "LAST_UPDATE": Timestamp.now()
//               });
//               print("Sender Driver - Filled bottles subcollection decremented by $filledBottles");
//             }
//           }
//         }
//
//
//         if (emptyBottles > 0) {
//           String? emptyProductId = await getProductId(
//               stockDocId,
//               ProductConstants.EMPTY_FIVE_GALLON_NAME,
//               ProductConstants.FIVE_GALLON_CATEGORY
//           );
//
//           if (emptyProductId != null) {
//             QuerySnapshot emptyProductQuery = await FirebaseFirestore.instance
//                 .collection("STOCKS")
//                 .doc(stockDocId)
//                 .collection("PRODUCTS")
//                 .where("PRODUCT_ID", isEqualTo: emptyProductId)
//                 .get();
//
//             if (emptyProductQuery.docs.isNotEmpty) {
//               await emptyProductQuery.docs.first.reference.update({
//                 "STOCK": FieldValue.increment(-emptyBottles),
//                 "LAST_UPDATE": Timestamp.now()
//               });
//               // print("Sender Driver - Empty bottles subcollection decremented by $emptyBottles");
//             }
//           }
//         }
//
//         List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
//         for (var product in otherProducts) {
//           String productId = product["productId"] ?? "";
//           int quantity = product["quantity"] ?? 0;
//
//           if (productId.isNotEmpty && quantity > 0) {
//             QuerySnapshot productQuery = await FirebaseFirestore.instance
//                 .collection("STOCKS")
//                 .doc(stockDocId)
//                 .collection("PRODUCTS")
//                 .where("PRODUCT_ID", isEqualTo: productId)
//                 .get();
//
//             if (productQuery.docs.isNotEmpty) {
//               await productQuery.docs.first.reference.update({
//                 "STOCK": FieldValue.increment(-quantity),
//                 "LAST_UPDATE": Timestamp.now()
//               });
//               // print("Sender Driver - Product $productId decremented by $quantity");
//             } else {
//               // print("Product $productId not found in sender driver stock");
//             }
//           }
//         }
//       } else {
//         print("Sender driver stock document not found");
//       }
//     } catch (e) {
//       print("Error updating sender driver stock: $e");
//     }
//   }
//
// // Receiver Executive Stock Update increment ................
//   Future<void> updateReceiverExecutiveStock(Map<String, dynamic> transferData) async {
//     // print(" === EXECUTIVE STOCK INCREMENT STARTED ===");
//
//     try {
//       String receiverExecutiveName = transferData["SALES_EXECUTIVE_NAME"] ?? "";
//       String regionId = transferData["REGION_ID"] ?? "";
//
//       // print("Executive search parameters:");
//       // print("   - SALES_EXECUTIVE_NAME: $receiverExecutiveName");
//       // print("   - REGION_ID: $regionId");
//       // print("   - TYPE: Sales Executive");
//
//       if (regionId.isEmpty) {
//         print(" Region ID is empty");
//         return;
//       }
//
//       if (receiverExecutiveName.isEmpty) {
//         print("Executive name is empty");
//         return;
//       }
//
//       QuerySnapshot receiverExecutiveStock = await FirebaseFirestore.instance
//           .collection("STOCKS")
//           .where("TYPE", isEqualTo: "Sales Executive")
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("TYPE_NAME", isEqualTo: receiverExecutiveName)
//           .get();
//
//       // print("Found ${receiverExecutiveStock.docs.length} executive stock documents");
//
//       if (receiverExecutiveStock.docs.isEmpty) {
//         // print(" Receiver executive stock document not found");
//         // print("   Search criteria: TYPE='Sales Executive', REGION_ID='$regionId', TYPE_NAME='$receiverExecutiveName'");
//         return;
//       }
//
//       String stockDocId = receiverExecutiveStock.docs.first.id;
//       // print("Executive stock document found: $stockDocId");
//
//       // Get current stock before update
//       var currentStockData = receiverExecutiveStock.docs.first.data() as Map<String, dynamic>;
//       int currentFilled = currentStockData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
//       int currentEmpty = currentStockData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
//       //
//       // print("Current executive stock:");
//       // print("   - FILLED_FIVE_GALLON_BOTTLE_STOCK: $currentFilled");
//       // print("   - EMPTY_FIVE_GALLON_BOTTLE_STOCK: $currentEmpty");
//
//       int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
//       int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
//
//       // print(" Transfer quantities:");
//       // print("   - FILLED bottles to receive: $filledBottles");
//       // print("   - EMPTY bottles to receive: $emptyBottles");
//
//       // Update main stock fields
//       if (filledBottles > 0 || emptyBottles > 0) {
//         // print(" Updating main executive stock fields...");
//
//         await FirebaseFirestore.instance
//             .collection("STOCKS")
//             .doc(stockDocId)
//             .update({
//           "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(filledBottles),
//           "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(emptyBottles),
//           "LAST_UPDATED": Timestamp.now()
//         });
//
//         // print("Executive main stock updated:");
//         // print("   - FILLED: $currentFilled + $filledBottles = ${currentFilled + filledBottles}");
//         // print("   - EMPTY: $currentEmpty + $emptyBottles = ${currentEmpty + emptyBottles}");
//       }
//
//       if (filledBottles > 0) {
//         // print(" Updating filled bottles in products subcollection...");
//
//         String? filledProductId = await getProductId(
//             stockDocId,
//             ProductConstants.FILLED_FIVE_GALLON_NAME,
//             ProductConstants.FIVE_GALLON_CATEGORY
//         );
//
//         // print(" Filled product ID: $filledProductId");
//
//         if (filledProductId != null) {
//           QuerySnapshot filledProductQuery = await FirebaseFirestore.instance
//               .collection("STOCKS")
//               .doc(stockDocId)
//               .collection("PRODUCTS")
//               .where("PRODUCT_ID", isEqualTo: filledProductId)
//               .get();
//
//           // print("Found ${filledProductQuery.docs.length} filled product documents");
//
//           if (filledProductQuery.docs.isNotEmpty) {
//             var currentProductData = filledProductQuery.docs.first.data() as Map<String, dynamic>;
//             int currentProductStock = currentProductData["STOCK"] ?? 0;
//
//             await filledProductQuery.docs.first.reference.update({
//               "STOCK": FieldValue.increment(filledBottles),
//               "LAST_UPDATE": Timestamp.now()
//             });
//
//             print(" Executive filled bottles subcollection updated:");
//             print("   - Previous: $currentProductStock");
//             print("   - Incremented by: $filledBottles");
//             print("   - New: ${currentProductStock + filledBottles}");
//           } else {
//             // print(" Filled bottle product not found in executive subcollection - needs to be created");
//           }
//         } else {
//           // print("Filled bottle product ID not found for executive");
//         }
//       }
//
//       if (emptyBottles > 0) {
//         // print("Updating empty bottles in products subcollection...");
//
//         String? emptyProductId = await getProductId(
//             stockDocId,
//             ProductConstants.EMPTY_FIVE_GALLON_NAME,
//             ProductConstants.FIVE_GALLON_CATEGORY
//         );
//
//         // print("Empty product ID: $emptyProductId");
//
//         if (emptyProductId != null) {
//           QuerySnapshot emptyProductQuery = await FirebaseFirestore.instance
//               .collection("STOCKS")
//               .doc(stockDocId)
//               .collection("PRODUCTS")
//               .where("PRODUCT_ID", isEqualTo: emptyProductId)
//               .get();
//
//           // print("Found ${emptyProductQuery.docs.length} empty product documents");
//
//           if (emptyProductQuery.docs.isNotEmpty) {
//             var currentProductData = emptyProductQuery.docs.first.data() as Map<String, dynamic>;
//             int currentProductStock = currentProductData["STOCK"] ?? 0;
//
//             await emptyProductQuery.docs.first.reference.update({
//               "STOCK": FieldValue.increment(emptyBottles),
//               "LAST_UPDATE": Timestamp.now()
//             });
//
//             // print(" Executive empty bottles subcollection updated:");
//             // print("   - Previous: $currentProductStock");
//             // print("   - Incremented by: $emptyBottles");
//             // print("   - New: ${currentProductStock + emptyBottles}");
//           } else {
//             // print("Empty bottle product not found in executive subcollection - needs to be created");
//           }
//         } else {
//           // print("Empty bottle product ID not found for executive");
//         }
//       }
//
//       // Update other products
//       List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
//       // print("Processing ${otherProducts.length} other products...");
//
//       for (int i = 0; i < otherProducts.length; i++) {
//         var product = otherProducts[i];
//         String productId = product["productId"] ?? "";
//         int quantity = product["quantity"] ?? 0;
//         String productName = product["productName"] ?? "";
//
//         // print("Processing product ${i + 1}:");
//         // print("   - Product ID: $productId");
//         // print("   - Product Name: $productName");
//         // print("   - Quantity: $quantity");
//
//         if (productId.isNotEmpty && quantity > 0) {
//           QuerySnapshot productQuery = await FirebaseFirestore.instance
//               .collection("STOCKS")
//               .doc(stockDocId)
//               .collection("PRODUCTS")
//               .where("PRODUCT_ID", isEqualTo: productId)
//               .get();
//
//           // print(" Found ${productQuery.docs.length} matching product documents");
//
//           if (productQuery.docs.isNotEmpty) {
//             var currentProductData = productQuery.docs.first.data() as Map<String, dynamic>;
//             int currentProductStock = currentProductData["STOCK"] ?? 0;
//
//             await productQuery.docs.first.reference.update({
//               "STOCK": FieldValue.increment(quantity),
//               "LAST_UPDATE": Timestamp.now()
//             });
//
//             // print(" Executive product $productName incremented:");
//             // print("   - Previous: $currentProductStock");
//             // print("   - Incremented by: $quantity");
//             // print("   - New: ${currentProductStock + quantity}");
//           } else {
//             // print(" Product $productName not found in executive stock - needs to be created");
//           }
//         } else {
//           print("Invalid product data - skipping");
//         }
//       }
//
//     } catch (e) {
//       print(" ERROR in updateReceiverExecutiveStock: $e");
//       print("Error stack trace: ${StackTrace.current}");
//     }
//
//     // print(" === EXECUTIVE STOCK INCREMENT COMPLETED ===\n");
//   }

  Future<String?> getProductId(
      String warehouseId, String productName, String categoryName) async {
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: categoryName)
          .where("NAME", isEqualTo: productName)
          .get();

      if (productQuery.docs.isNotEmpty) {
        return productQuery.docs.first.get("PRODUCT_ID");
      }
      return null;
    } catch (e) {
      print("Error fetching product ID: $e");
      return null;
    }
  }

  /// stock transfer report
  List<StockTransferClass> transfersReportList = [];
  List<StockTransferClass> filterTransfersReportList = [];

  void setStockTransferFromDate(DateTime date) {
    stockTransferFromDate = DateFormat('dd/MM/yyyy').format(date);
    stockTransferFromDateTime = date;
    notifyListeners();
  }

  void setStockTransferToDate(DateTime date) {
    stockTransferToDate = DateFormat('dd/MM/yyyy').format(date);
    stockTransferToDateTime = date;
    notifyListeners();
  }

  // void setSelectedFilter(String filter) {
  //   selectedFilter = filter;
  //   filterTransfers();
  //   notifyListeners();
  // }

  void routeSelection(String route) {
    selectedRouteInStockTransfer = route;
    filterTransfers();
    notifyListeners();
  }

  DateTime? stockTransferToDateTime;
  void updateProductSelection(
      AllProductDetailsModel product, String userId, String regionId) {
    selectedProduct = product;
    if (stockTransferToDateTime != null) {
      fetchStockTransferReport(
        regionId,
        userId,
        stockTransferFromDateTime,
        stockTransferToDateTime!,
        selectedProduct,
      );
    }
    notifyListeners();
  }

  void filterTransfers() {
    filterTransfersReportList = transfersReportList.where((transfer) {
      if (selectedFilter == 'Route') {
        // If a route is selected, filter by it
        if (selectedRouteInStockTransfer.isNotEmpty) {
          return (transfer.transferToRouteNumber ==
                  selectedRouteInStockTransfer) ||
              (transfer.routeNumber == selectedRouteInStockTransfer);
        } else {
          // If no route is selected, include all
          return true;
        }
      } else if (selectedFilter == 'Warehouse') {
        // Filter by warehouse
        return transfer.addedByType == 'Store Operator';
      }

      // Default: Include all
      return true;
    }).toList();

    notifyListeners();
  }

  bool isLoading = false;
  Future<void> fetchStockTransferReport(
    String regionId,
    String userId,
    DateTime startDate,
    DateTime endDate,
    AllProductDetailsModel? selectedProduct,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStockTransferReport',
      customTag: 'region-$regionId-user-$userId',
    );
    if (regionId.isEmpty || userId.isEmpty) {
      print("Region ID or User ID is empty. Aborting.");
      session.end();
      return;
    }

    isLoading = true;
    notifyListeners();

    transfersReportList.clear();
    filterTransfersReportList.clear();
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    List<String> addedTypeList = [];
    if (selectedFilter == "All") {
      addedTypeList = ["Store Manager", "Driver", "Store Operator"];
    } else if (selectedFilter == "Route") {
      addedTypeList = ["Driver"];
    } else {
      addedTypeList = ["Store Operator", "Store Manager"];
    }

    final seenIds = <String>{};
    final transfers = <StockTransferClass>[];

    try {
      final baseQuery = db
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr);

      final List<Query<Map<String, dynamic>>> queries = [];

      // If product is selected
      if (selectedProduct != null) {
        if (selectedProduct.productName == 'Filled Five Gallon Bottle') {
          if (selectedFilter == "Route") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('TRANSFER_TO', isEqualTo: 'Route')
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          } else if (selectedFilter == "All") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          } else {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList)
                  .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          }
        } else if (selectedProduct.productName == 'Empty Five Gallon Bottle') {
          if (selectedFilter == "Route") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('TRANSFER_TO', isEqualTo: 'Route')
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          } else if (selectedFilter == "All") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          } else {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('EMPTY_FIVE_GALLON_BOTTLE', isGreaterThan: 0),
            ]);
          }
        } else {
          if (selectedFilter == "Route") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList)
                  .where('TRANSFER_TO', isEqualTo: 'Route'),
            ]);
          } else if (selectedFilter == "All") {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery.where('ADDED_BY', isEqualTo: userId)
            ]);
          } else {
            queries.addAll([
              baseQuery
                  .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList),
              baseQuery
                  .where('ADDED_BY', isEqualTo: userId)
                  .where('ADDED_BY_TYPE', whereIn: addedTypeList)
            ]);
          }
        }
      } else {
        // If no product selected
        queries.addAll([
          baseQuery
              .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
              .where('ADDED_BY_TYPE', whereIn: addedTypeList),
          baseQuery.where('ADDED_BY', isEqualTo: userId),
        ]);
      }

      final snapshots = await Future.wait(queries.map((q) => q.get()));
      final totalFetched =
          snapshots.fold<int>(0, (sum, snap) => sum + snap.docs.length);
      session.trackRead(
          'STOCK_TRANSFER', 'query-report-count-$totalFetched', totalFetched);

      for (var snapshot in snapshots) {
        for (var doc in snapshot.docs) {
          if (seenIds.add(doc.id)) {
            final data = doc.data();

            bool shouldInclude = true;

            if (selectedProduct != null &&
                selectedProduct.productName != 'Filled Five Gallon Bottle' &&
                selectedProduct.productName != 'Empty Five Gallon Bottle') {
              final otherProducts =
                  (data['OTHER_PRODUCTS'] ?? []) as List<dynamic>;

              shouldInclude = otherProducts.any((product) {
                return product is Map &&
                    product['productId'] == selectedProduct.productId;
              });
            }

            if (shouldInclude) {
              final transfer = createStockTransferFromData(data);
              transfers.add(transfer);
            }
          }
        }
      }

      // Sort by date descending
      transfers.sort((a, b) {
        final dateA = DateTime.tryParse(a.addedDate ?? '') ?? DateTime(1970);
        final dateB = DateTime.tryParse(b.addedDate ?? '') ?? DateTime(1970);
        return dateB.compareTo(dateA);
      });

      transfersReportList.addAll(transfers);
      filterTransfersReportList = transfersReportList;

      debugPrint("✅ Final fetched: ${filterTransfersReportList.length}");
    } catch (e, stack) {
      session.trackError(e.toString());
      debugPrint("❌ Error: $e\n$stack");
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
      session.end();
    }
  }

  StockTransferClass createStockTransferFromData(Map<String, dynamic> data) {
    return StockTransferClass(
      transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
      executiveName: data['SALES_EXECUTIVE_NAME'],
      // routeNumber: data['ROUTE_NUMBER']?.toString() ?? '',
      routeNumber:
          (data['ROUTE_NUMBER'] is List && data['ROUTE_NUMBER'].isNotEmpty)
              ? data['ROUTE_NUMBER'].first.toString()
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

  List<dynamic> underSalesExecutiveIdList = [];

  List<SalesExecutiveDetailModel> underSalesExecutivesList = [];

  SalesExecutiveDetailModel? selectedExecutive;
  setSelectedExecutive(SalesExecutiveDetailModel value) {
    selectedExecutive = value;
    notifyListeners();
  }

  Future<void> fetchUnderExecutives() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchUnderExecutives',
    );
    if (underSalesExecutiveIdList.isEmpty) {
      session.end();
      return;
    }
    underSalesExecutivesList.clear();
    try {
      final snapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_ID", whereIn: underSalesExecutiveIdList)
          .get();
      session.trackRead(
          "STAFF_DETAILS", "query-under-executives", snapshot.docs.length);
      underSalesExecutivesList.clear();
      for (var doc in snapshot.docs) {
        Map<dynamic, dynamic> map = doc.data();
        underSalesExecutivesList.add(SalesExecutiveDetailModel(
          map["STAFF_ID"] ?? "",
          map["STAFF_NAME"] ?? "",
          map["STAFF_PHONE_NUMBER"] ?? "",
        ));
      }
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  List<DistributionReportModel> distributionReportList = [];
  List<DistributionReportModel> filterDistributionReportList = [];
  fetchProductDistributionReport(
      String userId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductDistributionReport',
      customTag: userId,
    );
    try {
      distributionReportList.clear();
      filterDistributionReportList.clear();
      final querySnapShot = await db
          .collection("PRODUCT_DISTRIBUTION")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where('DATE', isGreaterThanOrEqualTo: startDate)
          .where('DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead("PRODUCT_DISTRIBUTION", "query-user-$userId",
          querySnapShot.docs.length);
      if (querySnapShot.docs.isNotEmpty) {
        distributionReportList.clear();
        filterDistributionReportList.clear();
        for (var element in querySnapShot.docs) {
          Map<dynamic, dynamic> map = element.data();
          DateTime addedDate = DateTime.now();
          if (map['ADDED_DATE'] != null && map['ADDED_DATE'] is String) {
            addedDate = DateTime.tryParse(map['ADDED_DATE']) ?? DateTime.now();
          }
          List<DistributionProductModel> providedProductList = [];
          List<DistributionProductModel> returnedProductList = [];
          if (map.containsKey('provided') && map['provided'] != null) {
            final List<dynamic> providedList = map['provided'];

            for (var item in providedList) {
              final productId = item['productId'] ?? '';
              final productName = item['productName'] ?? '';
              final quantity = item['quantity'] ?? 0;
              final productCategory = item['productCategory'] ?? '';
              // final productId = productName.toString().toLowerCase().replaceAll(' ', '_');
              providedProductList.add(DistributionProductModel(
                productCategory: productCategory,
                productName: productName,
                quantity: quantity,
                productId: productId,
              ));
            }
          }
          if (map.containsKey('returned') && map['returned'] != null) {
            final List<dynamic> returnedList = map['returned'];

            for (var item in returnedList) {
              final productId = item['productId'] ?? '';
              final productName = item['productName'] ?? '';
              final quantity = item['quantity'] ?? 0;
              final productCategory = item['productCategory'] ?? '';
              // final productId = productName.toString().toLowerCase().replaceAll(' ', '_');
              returnedProductList.add(DistributionProductModel(
                productId: productId,
                productCategory: productCategory,
                productName: productName,
                quantity: quantity,
              ));
            }
          }
          distributionReportList.add(DistributionReportModel(
              element.id,
              outputDateTimeFormat.format(addedDate),
              map["SALES_EXECUTIVE_NAME"] ?? "",
              map["SALES_EXECUTIVE_ID"] ?? "",
              map["SALES_EXECUTIVE_PHONE"] ?? "",
              providedProductList,
              returnedProductList));
        }

        filterDistributionReportList = distributionReportList;
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  /// stock transfer report for se

  String stockTransferFromDate = "";
  DateTime stockTransferFromDateTime = DateTime.now();
  // setStockTransferFromDate(DateTime date){
  //   stockTransferToDate="";
  //   stockTransferFromDateTime=date;
  //   stockTransferFromDate=DateFormat('dd-MM-yyyy').format(date);
  //   notifyListeners();
  // }
  String stockTransferToDate = "";
  // setStockTransferToDate(DateTime date){
  //   stockTransferToDate=DateFormat('dd-MM-yyyy').format(date);
  //   notifyListeners();
  // }

  String selectedFilter = 'All';

  // String get selectedFilter => _selectedFilter;

  void setSelectedFilter(String filter) {
    selectedRouteInStockTransfer = "";
    selectedFilter = filter;

    // switch (filter) {
    //   case "All":
    //     filterTransfersReportList = transfersReportList;
    //     break;
    //   case "Route":
    //     filterTransfersReportList =
    //         transfersReportList.where((e) => e.addedByType == "Driver"||e.transferTo=="Route").toList();
    //     break;
    //   case "Warehouse":
    //     filterTransfersReportList =
    //         transfersReportList.where((e) => e.addedByType == "Store Manager"||e.addedByType=="Store Operator").toList();
    //     break;
    //   default:
    //     filterTransfersReportList = transfersReportList; // fallback
    // }

    notifyListeners();
  }

  String selectedRouteInStockTransfer = "";
  // routeSelection(String routeNumber){
  //   selectedRouteInStockTransfer=routeNumber;
  //   notifyListeners();
  // }

  setStockTransferDatesDefault() {
    DateTime date = DateTime.now();
    DateTime firstDate = DateTime(date.year, date.month, date.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    stockTransferFromDateTime = firstDate;
    stockTransferToDateTime = endDate;
    stockTransferToDate = DateFormat('dd-MM-yyyy').format(date);
    stockTransferFromDate = DateFormat('dd-MM-yyyy').format(date);
    selectedProduct = AllProductDetailsModel('Filled Five Gallon Bottle',
        '1747818474929', '1739006942247', 'Five Gallon Bottle', '', '');
    notifyListeners();
  }

  List<AllProductDetailsModel> allProductDetailsList = [];
  AllProductDetailsModel? selectedProduct;
  // updateProductSelection(AllProductDetailsModel items){
  //   selectedProduct=items;
  //   notifyListeners();
  // }

  Future<void> fetchAllProductForFilter() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllProductForFilter',
    );
    try {
      allProductDetailsList.clear();

      final querySnapshot = await db.collection("PRODUCTS").get();
      session.trackRead("PRODUCTS", "all", querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        final Map<String, dynamic> map = doc.data();

        allProductDetailsList.add(AllProductDetailsModel(
          map["PRODUCT_NAME"] ?? "",
          map["PRODUCT_ID"] ?? "",
          map["PRODUCT_CATEGORY_NAME"] ?? "",
          map["PRODUCT_CATEGORY_ID"] ?? "",
          map["SUB_CATEGORY_ID"] ?? "",
          map["SUB_CATEGORY_NAME"] ?? "",
        ));
      }

      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching products: $e");
    } finally {
      session.end();
    }
  }

  /// product distribution report

  String distributionFromDate = "";
  DateTime distributionFromDateTime = DateTime.now();
  setDistributionFromDate(DateTime date) {
    distributionToDate = "";
    distributionFromDateTime = date;
    distributionFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String distributionToDate = "";
  setDistributionToDate(DateTime date) {
    distributionToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setDistributionDatesDefault() {
    DateTime date = DateTime.now();
    selectedProductStatus = "All";
    distributionFromDateTime = date;
    distributionFromDate = DateFormat('dd-MM-yyyy').format(date);
    distributionToDate = DateFormat('dd-MM-yyyy').format(date);
    filterDistributionReportList = distributionReportList;
    selectedProduct = AllProductDetailsModel('Filled Five Gallon Bottle',
        '1747818474929', '1739006942247', 'Five Gallon Bottle', '', '');
    notifyListeners();
  }

  /// product distribution report
  String selectedProductStatus = 'All';
  void setSelectedSalesFilter(String filter) {
    selectedExecutive = null;
    selectedProductStatus = filter;
    filterStatusWise(filter);
    notifyListeners();
  }

  void filterStatusWise(String type) {
    if (type != "All") {
      filterDistributionReportList = distributionReportList.where((report) {
        if (type == 'Provide') {
          return report.providedProductList.isNotEmpty;
        } else if (type == 'Return') {
          return report.returnedProductList.isNotEmpty;
        }
        return false;
      }).toList();
    } else {
      filterDistributionReportList = List.from(distributionReportList);
    }
    notifyListeners();
  }

  void filterExecutivesWise(String executiveId) {
    filterDistributionReportList = distributionReportList
        .where((e) => e.salesExecutiveId == executiveId)
        .toSet()
        .toList();
    notifyListeners();
  }

  bool isCheckingRoom = false;
  String? roomErrorMessage;
  Map<int, bool> phoneAvailable = {};
  Map<int, bool> phoneAlertShown = {};
  Map<int, String?> phoneErrorMessage = {};
  Map<int, bool> isCheckingPhone = {};
  bool roomExists = false;
  final Map<int, bool> phoneExistsMap = {};
  bool get hasAnyPhoneConflict {
    return phoneExistsMap.values.any((v) => v == true);
  }

  Future<void> validateRoomAndPhones({int? changedPhoneIndex}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateRoomAndPhones',
    );
    try {
      final room = enquiryCustomerRoomNumberCt.text.trim();
      final location = enquiryCustomerLocationCt.text.trim();
      final route = selectedRoute;
      final building = enquiryCustomerBuildingNameCt.text.trim();
      final floor = enquiryCustomerFloorCt.text.trim();

      final phones = getAllEnteredPhoneNumbers();

      /// 🧾 PRINT BASIC DETAILS
      print("🧱 Room Validation Started");
      print("📍 Location : $location");
      print("🛣 Route     : $route");
      print("🏢 Building  : $building");
      print("🪜 Floor     : $floor");
      print("🚪 Room      : $room");
      print("📞 Phones    : $phones");

      roomErrorMessage = null;
      roomExists = false;

      if (room.isEmpty && phones.isEmpty) {
        print("⚠️ Room & Phone both empty – skipping validation");
        notifyListeners();
        return;
      }

      isCheckingRoom = true;
      notifyListeners();

      /// 🔥 PHONE CHECK (for ROOM + PHONE combo only)
      bool phoneExistsForRoom = false;
      for (final p in phones) {
        final exists = await checkPhoneExistsAnywhere(p);
        print("📞 Checking phone $p → Exists: $exists");

        if (exists) {
          phoneExistsForRoom = true;
          break;
        }
      }

      /// 🔥 ROOM CHECK
      bool roomExistsInDb = false;
      if (room.isNotEmpty) {
        print("🔍 Checking room in Firestore...");

        final q = await FirebaseFirestore.instance
            .collection('ENQUIRIES')
            .where('LOCATION', isEqualTo: location)
            .where('ROUTE_NUMBER', isEqualTo: route)
            .where('BUILDING_NAME', isEqualTo: building)
            .where('FLOOR', isEqualTo: floor)
            .where('ROOM_NUMBER', isEqualTo: room)
            .get();
        session.trackRead('ENQUIRIES', 'query-room-validation', q.docs.length);

        if (q.docs.isNotEmpty) {
          if (currentEnquiryId != null && currentEnquiryId!.isNotEmpty) {
            roomExistsInDb = q.docs.any((doc) {
              final data = doc.data() as Map<String, dynamic>?;
              final docEnquiryId = data?['ENQUIRY_ID'] ?? doc.id;
              return docEnquiryId != currentEnquiryId;
            });
          } else {
            roomExistsInDb = true;
          }
        }
        print("🚪 Room exists in DB: $roomExistsInDb");
      }

      /// 🧠 DECISION MATRIX (UNCHANGED)
      if (roomExistsInDb && phoneExistsForRoom) {
        roomErrorMessage =
            "This room already exists with the same mobile number";
        roomExists = true;
      } else if (roomExistsInDb) {
        roomErrorMessage = "This room already has a customer";
        roomExists = true;
      } else {
        roomErrorMessage = null;
        roomExists = false;
      }

      print("❌ Room Exists Flag: $roomExists");
      print("💬 Error Message  : $roomErrorMessage");

      /// 🔥 PHONE FIELD ERROR (ONLY CHANGED FIELD)
      if (changedPhoneIndex != null) {
        String phone = '';

        if (changedPhoneIndex == 999) {
          phone = enquiryCustomerWhatsappCt.text.trim();
        } else if (changedPhoneIndex == 3) {
          phone = enquiryCustomerStaffPhoneCt.text.trim();
        } else if (changedPhoneIndex >= 0 &&
            changedPhoneIndex < customerPhoneControllers.length) {
          phone = customerPhoneControllers[changedPhoneIndex].text.trim();
        }

        if (phone.isEmpty) {
          phoneExistsMap[changedPhoneIndex] = false;
        } else {
          phoneExistsMap[changedPhoneIndex] =
              await checkPhoneExistsAnywhere(phone);
        }

        print(
            "📱 Phone[$changedPhoneIndex] $phone → Exists: ${phoneExistsMap[changedPhoneIndex]}");
      }

      isCheckingRoom = false;
      notifyListeners();

      print("✅ Room Validation Finished");
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  List<String> getAllEnteredPhoneNumbers() {
    final Set<String> phones = {};

    String normalize(String v) =>
        v.replaceAll(RegExp(r'\D'), ''); // 🔥 accept ALL lengths

    // Primary + alternate numbers
    for (final controller in customerPhoneControllers) {
      final value = controller.text.trim();
      if (value.isNotEmpty) {
        final phone = normalize(value);
        if (phone.isNotEmpty) phones.add(phone);
      }
    }

    // WhatsApp
    final whatsapp = enquiryCustomerWhatsappCt.text.trim();
    if (whatsapp.isNotEmpty) {
      final phone = normalize(whatsapp);
      if (phone.isNotEmpty) phones.add(phone);
    }

    // Staff phone
    final staff = enquiryCustomerStaffPhoneCt.text.trim();
    if (staff.isNotEmpty) {
      final phone = normalize(staff);
      if (phone.isNotEmpty) phones.add(phone);
    }

    return phones.toList();
  }

  Future<DocumentSnapshot?> getExistingRoom(String location, String route,
      String building, String floor, String room) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExistingRoom',
    );
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .where('LOCATION', isEqualTo: location)
          .where('ROUTE_NUMBER', isEqualTo: route)
          .where('BUILDING_NAME', isEqualTo: building)
          .where('FLOOR', isEqualTo: floor)
          .where('ROOM_NUMBER', isEqualTo: room)
          .limit(1)
          .get();
      session.trackRead(
          'ENQUIRIES', 'query-existing-room', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first;
      }
      return null;
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  Future<bool> checkPhoneExistsAnywhere(String phone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkPhoneExistsAnywhere',
      customTag: phone,
    );
    try {
      final firestore = FirebaseFirestore.instance;
      final normalizedPhone = normalizePhone(phone);

      /// 🔹 String fields
      final stringFields = [
        'WHATSAPP_NUMBER',
        'CUSTOMER_PHONE',
        'STAFF_PHONE',
      ];

      // 1️⃣ Check STRING fields
      for (final field in stringFields) {
        final q = await firestore
            .collection('ENQUIRIES')
            .where(field, isEqualTo: normalizedPhone)
            .get();
        session.trackRead(
            'ENQUIRIES', 'query-$field-$normalizedPhone', q.docs.length);

        if (q.docs.isNotEmpty) {
          if (currentEnquiryId != null && currentEnquiryId!.isNotEmpty) {
            final existsElsewhere = q.docs.any((doc) {
              final data = doc.data() as Map<String, dynamic>?;
              final docEnquiryId = data?['ENQUIRY_ID'] ?? doc.id;
              return docEnquiryId != currentEnquiryId;
            });
            if (existsElsewhere) {
              return true; // 🔥 FOUND on another document
            }
          } else {
            return true; // 🔥 FOUND
          }
        }
      }

      // 2️⃣ Check ARRAY field
      final arrayQuery = await firestore
          .collection('ENQUIRIES')
          .where(
            'CUSTOMER_PHONE_NUMBERS',
            arrayContains: normalizedPhone,
          )
          .get();
      session.trackRead(
          'ENQUIRIES', 'query-array-$normalizedPhone', arrayQuery.docs.length);

      if (arrayQuery.docs.isNotEmpty) {
        if (currentEnquiryId != null && currentEnquiryId!.isNotEmpty) {
          final existsElsewhere = arrayQuery.docs.any((doc) {
            final data = doc.data() as Map<String, dynamic>?;
            final docEnquiryId = data?['ENQUIRY_ID'] ?? doc.id;
            return docEnquiryId != currentEnquiryId;
          });
          if (existsElsewhere) {
            return true; // 🔥 FOUND on another document
          }
        } else {
          return true; // 🔥 FOUND
        }
      }

      return false; // ❌ NOT FOUND
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  /// shortage and excess, mark damage...............

  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  List<LoadedClass> productList = [];
  bool isLoadingSpecialOrders = false;
  bool isLoadingExcessShortage = false;
  String _selectedExcessShortageTab = "Shortage";

  String get selectedExcessShortageTab => _selectedExcessShortageTab;

  void setExcessShortageTab(String tab) {
    _selectedExcessShortageTab = tab;
    notifyListeners();
  }

  bool isShortageLoading = false;
  String? currentRemark;
  Future<void> addExcessOrShortageExe() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addExcessOrShortageExe',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> routeNumbers =
          prefs.getStringList('routeString') ?? [];
      final List<String> routeIds = prefs.getStringList('routeId') ?? [];
      final String? staffId = prefs.getString('userId');
      final String? staffName = prefs.getString('userName');
      final String? staffJob = prefs.getString('job_role');
      final String? staffRegion = prefs.getString('region');
      final String? staffRegionId = prefs.getString('regionId');
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      String transferId = DateTime.now().millisecondsSinceEpoch.toString();

      List<LoadedClass> petBottlesWithQuantity = productList
          .where((product) =>
              product.productCategory == "Pet Bottles" &&
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0)
          .toList();

      List<LoadedClass> accessoriesWithQuantity = productList
          .where((product) =>
              product.productCategory == "Accessories" &&
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0)
          .toList();

      List<LoadedClass> othersWithQuantity = productList
          .where((product) =>
              product.productCategory == "Others" &&
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0)
          .toList();

      List<Map<String, dynamic>> loadedProducts = [];
      double extractDouble(Map<dynamic, dynamic> data, String key) {
        var value = data[key];
        print("Extracting $key: $value (Type: ${value.runtimeType})");

        if (value is double) {
          return value;
        } else if (value is int) {
          return value.toDouble();
        } else if (value is num) {
          return value.toDouble();
        } else if (value is String) {
          double? parsed = double.tryParse(value);
          return parsed ?? 0.0;
        }
        return 0.0;
      }

      Future<Map<String, dynamic>> extractPriceFromDoc(
          DocumentSnapshot doc, String productName) async {
        try {
          Map<String, dynamic> productData = doc.data() as Map<String, dynamic>;
          Map<String, dynamic> regionsPriceMap =
              productData["PRODUCT_PRICE"] ?? {};
          if (regionsPriceMap.containsKey(staffRegion)) {
            var regionData = regionsPriceMap[staffRegion];
            print("Region data: $regionData");

            if (regionData is Map) {
              var priceResult = {
                'PRICE': extractDouble(regionData, 'PRICE'),
                'OFFER_PRICE': extractDouble(regionData, 'OFFER_PRICE'),
                'OFF_PRICE': extractDouble(regionData, 'OFF_PRICE'),
              };
              return priceResult;
            }
          } else {
            // print("Available regions: ${regionsPriceMap.keys.join(', ')}");
          }
        } catch (e) {
          print("Error extracting price from document: $e");
        }

        return {
          'PRICE': 0.0,
          'OFFER_PRICE': 0.0,
          'OFF_PRICE': 0.0,
        };
      }

      Future<Map<String, dynamic>> getCurrentRegionPrice(
          String productId, String productName) async {
        try {
          DocumentSnapshot productDoc =
              await db.collection("PRODUCTS").doc(productId).get();
          if (productDoc.exists) {
            return await extractPriceFromDoc(productDoc, productName);
          }
          QuerySnapshot nameSearch = await db
              .collection("PRODUCTS")
              .where("PRODUCT_NAME", isEqualTo: productName.trim())
              .limit(1)
              .get();

          if (nameSearch.docs.isNotEmpty) {
            DocumentSnapshot foundDoc = nameSearch.docs.first;
            return await extractPriceFromDoc(foundDoc, productName);
          }

          QuerySnapshot allProducts = await db.collection("PRODUCTS").get();

          for (DocumentSnapshot doc in allProducts.docs) {
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            String dbProductName = data['PRODUCT_NAME'] ?? '';
            if (dbProductName.toLowerCase().trim() ==
                productName.toLowerCase().trim()) {
              return await extractPriceFromDoc(doc, productName);
            }
          }
          for (DocumentSnapshot doc in allProducts.docs) {
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            String dbProductName = data['PRODUCT_NAME'] ?? '';
            if (dbProductName
                    .toLowerCase()
                    .contains(productName.toLowerCase()) ||
                productName
                    .toLowerCase()
                    .contains(dbProductName.toLowerCase())) {
              return await extractPriceFromDoc(doc, productName);
            }
          }
        } catch (e) {
          print("Error fetching price for $productName: $e");
        }

        return {
          'PRICE': 0.0,
          'OFFER_PRICE': 0.0,
          'OFF_PRICE': 0.0,
        };
      }

      for (var product in petBottlesWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);
        Map<String, dynamic> priceData =
            await getCurrentRegionPrice(product.productId, product.productName);

        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferId': transferId,
          'PRICE': priceData['PRICE'],
          'OFFER_PRICE': priceData['OFFER_PRICE'],
          'OFF_PRICE': priceData['OFF_PRICE'],
        });
      }

      for (var product in accessoriesWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);
        Map<String, dynamic> priceData =
            await getCurrentRegionPrice(product.productId, product.productName);

        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferId': transferId,
          'PRICE': priceData['PRICE'],
          'OFFER_PRICE': priceData['OFFER_PRICE'],
          'OFF_PRICE': priceData['OFF_PRICE'],
        });
      }

      for (var product in othersWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);
        Map<String, dynamic> priceData =
            await getCurrentRegionPrice(product.productId, product.productName);

        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferId': transferId,
          'PRICE': priceData['PRICE'],
          'OFFER_PRICE': priceData['OFFER_PRICE'],
          'OFF_PRICE': priceData['OFF_PRICE'],
        });
      }

      int filledBottleQuantity =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      if (filledBottleQuantity > 0) {
        Map<String, dynamic> filledBottlePrice = {
          'PRICE': 0.0,
          'OFFER_PRICE': 0.0,
          'OFF_PRICE': 0.0
        };

        if (fiveGallonList.isNotEmpty) {
          String filledBottleId = fiveGallonList.first.productId;
          filledBottlePrice = await getCurrentRegionPrice(
              filledBottleId, fiveGallonList.first.productName);
        }

        loadedProducts.add({
          'productName': fiveGallonList.isNotEmpty
              ? fiveGallonList.first.productName
              : 'Filled Five Gallon Bottle',
          'productCategory': 'Five Gallon Bottle',
          'productId':
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          'quantity': filledBottleQuantity,
          'transferId': transferId,
          'PRICE': filledBottlePrice['PRICE'],
          'OFFER_PRICE': filledBottlePrice['OFFER_PRICE'],
          'OFF_PRICE': filledBottlePrice['OFF_PRICE'],
        });
      }

      int emptyBottleQuantity =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
      if (emptyBottleQuantity > 0) {
        Map<String, dynamic> emptyBottlePrice = {
          'PRICE': 0.0,
          'OFFER_PRICE': 0.0,
          'OFF_PRICE': 0.0
        };

        if (emptyFiveGallonList.isNotEmpty) {
          String emptyBottleId = emptyFiveGallonList.first.productId;
          emptyBottlePrice = await getCurrentRegionPrice(
              emptyBottleId, emptyFiveGallonList.first.productName);
        }

        loadedProducts.add({
          'productName': emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productName
              : 'Empty Five Gallon Bottle',
          'productCategory': 'Five Gallon Bottle',
          'productId': emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          'quantity': emptyBottleQuantity,
          'transferId': transferId,
          'PRICE': emptyBottlePrice['PRICE'],
          'OFFER_PRICE': emptyBottlePrice['OFFER_PRICE'],
          'OFF_PRICE': emptyBottlePrice['OFF_PRICE'],
        });
      }

      if (loadedProducts.isNotEmpty || filledBottleQuantity > 0) {
        DateTime now = DateTime.now();
        Map<String, dynamic> orderData = {
          "ID": id,
          "ROUTE_NUMBER": routeNumbers,
          "ROUTE_ID": routeIds,
          "REGION_NAME": staffRegion,
          "REGION_ID": staffRegionId,
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": staffId,
          "ADDED_BY_NAME": staffName,
          "ADDED_BY_TYPE": staffJob,
          "ADDED_DATE": now,
          "ORDER_STATUS": 'PENDING',
          "APPROVAL_STATUS": 'PENDING',
          "TYPE": _selectedExcessShortageTab,
          "FILLED_FIVE_GALLON_BOTTLE": filledBottleQuantity,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyBottleQuantity,
          "REMARK": currentRemark ?? "",
        };

        await db.collection("SHORTAGE_OR_EXCESS").doc(id).set(orderData);
        session.trackWrite("SHORTAGE_OR_EXCESS", id);
        shortageItems = [];

        if (filledBottleQuantity > 0) {
          shortageItems.add({
            'label': 'Filled Five Gallon Bottle',
            'count': filledBottleQuantity
          });
        }

        if (emptyBottleQuantity > 0) {
          shortageItems.add({
            'label': 'Empty Five Gallon Bottle',
            'count': emptyBottleQuantity
          });
        }

        for (var product in loadedProducts) {
          if (product['productCategory'] != 'Five Gallon Bottle') {
            shortageItems.add({
              'label': product['productName'],
              'count': product['quantity']
            });
          }
        }

        loadingFiveGallonBottleController.clear();
        loadedEmptyFiveGallonBottleController.clear();

        for (var product in loadingList) {
          product.controller.clear();
        }

        for (var product in productList) {
          product.controller.clear();
        }

        await getExcessShortageDataForSalesReport();
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  List<String> shortageRemarks = [];
  List<String> excessRemarks = [];
  Future<void> getExcessShortageData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageData',
    );
    final prefs = await SharedPreferences.getInstance();
    final String? staffId = prefs.getString('userId');
    try {
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems.clear();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY", isEqualTo: staffId)
          .get();
      session.trackRead("SHORTAGE_OR_EXCESS", "query-user-$staffId",
          querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          Map<String, dynamic> item = {
            'name': 'Filled Five Gallon',
            'count': filledBottles,
            'type': data['TYPE'] ?? "EXCESS"
          };

          shortageItems.add(item);
        }
        int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        if (emptyBottles > 0) {
          Map<String, dynamic> item = {
            'name': 'Empty Five Gallon ',
            'count': emptyBottles,
            'type': data['TYPE'] ?? "EXCESS"
          };
          shortageItems.add(item);
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          Map<String, dynamic> item = {
            'name': product['productName'],
            'count': product['quantity'],
            'type': data['TYPE'] ?? "EXCESS"
          };

          shortageItems.add(item);
        }
      }

      isLoadingExcessShortage = false;
      notifyListeners();
    } catch (error) {
      session.trackError(error.toString());
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> addDamageExe() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDamageExe',
    );
    try {
      print("Adding damage entry...");
      final prefs = await SharedPreferences.getInstance();
      final List<String> routeNumbers =
          prefs.getStringList('routeString') ?? [];
      final List<String> routeIds = prefs.getStringList('routeId') ?? [];
      final String? staffId = prefs.getString('userId');
      final String? staffName = prefs.getString('userName');
      final String? staffJob = prefs.getString('job_role');
      final String? staffRegion = prefs.getString('region');
      final String? staffRegionId = prefs.getString('regionId');
      String id = DateTime.now().millisecondsSinceEpoch.toString();

      int filledFiveGallonCount =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int emptyFiveGallonCount =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      if (filledFiveGallonCount > 0 || emptyFiveGallonCount > 0) {
        DateTime now = DateTime.now();
        List<Map<String, dynamic>> damageItems = [];

        for (var item in unloadedList) {
          int quantity = int.tryParse(item.controller.text) ?? 0;
          if (quantity > 0) {
            damageItems.add({
              "productCategory": item.productCategory,
              "productId": item.productId,
              "productName": item.productName,
              "quantity": quantity,
            });
          }
        }

        Map<String, dynamic> damageData = {
          "ID": id,
          "ROUTE_NUMBER": routeNumbers,
          "ROUTE_ID": routeIds,
          "REGION_NAME": staffRegion,
          "REGION_ID": staffRegionId,
          "ADDED_BY": staffId,
          "ADDED_BY_NAME": staffName,
          "ADDED_BY_TYPE": staffJob,
          "ADDED_DATE": now,
          "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "DAMAGE_ITEMS": damageItems,
          "APPROVED": 'NO',
        };

        await db.collection("MARK_DAMAGE").doc(id).set(damageData);
        session.trackWrite("MARK_DAMAGE", id);

        await calculateCurrentStock();
        await getDamageExe();
        await fetchVehicleStatus(staffId!);
        loadingFiveGallonBottleController.clear();
        loadedEmptyFiveGallonBottleController.clear();

        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<void> calculateCurrentStock() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateCurrentStock',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      print("Calculating stock for executive: $userId");
      DateTime now = DateTime.now();
      String startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      print("Fetching damage, loaded, unloaded, sent and sales data...");

      var damageFilledQuery = db
          .collection('MARK_DAMAGE')
          .where('ADDED_BY', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThan: endDate);

      var loadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var unloadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var sentQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_BY', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var salesQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_ID', isEqualTo: userId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);

      final results = await Future.wait([
        damageFilledQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        damageFilledQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        loadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        loadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        unloadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        unloadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        sentQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        sentQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        salesQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        salesQuery.aggregate(sum('RETURN_BOTTLES')).get(),
        salesQuery.aggregate(sum('FOC_BOTTLES')).get(),
        salesQuery.aggregate(sum('M_FOC_BOTTLES')).get(),
      ]);
      session.trackRead('STOCKS', 'aggregate-current-stock');

      int totalDamagedFilled =
          results[0].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalDamagedEmpty =
          results[1].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalLoadedFilled =
          results[2].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalLoadedEmpty =
          results[3].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalUnloadedFilled =
          results[4].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalUnloadedEmpty =
          results[5].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalSentFilled =
          results[6].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalSentEmpty =
          results[7].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalSoldFilled =
          results[8].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalReturnedEmpty =
          results[9].getSum('RETURN_BOTTLES')?.toInt() ?? 0;
      int totalFOCFilled = results[10].getSum('FOC_BOTTLES')?.toInt() ?? 0;
      int totalmFOCFilled = results[11].getSum('M_FOC_BOTTLES')?.toInt() ?? 0;

      int finalFilledStock = totalLoadedFilled -
          totalUnloadedFilled -
          totalSoldFilled -
          totalDamagedFilled -
          totalSentFilled -
          totalFOCFilled -
          totalmFOCFilled;
      int finalEmptyStock = totalLoadedEmpty -
          totalUnloadedEmpty +
          totalReturnedEmpty -
          totalDamagedEmpty -
          totalSentEmpty;

      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: userId)
          .get();
      session.trackRead('STOCKS', 'query-user-$userId', stockDoc.docs.length);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for route $userId");
        return;
      }

      final stockDocId = stockDoc.docs.first.id;
      final stockData = stockDoc.docs.first.data();
      final batch = FirebaseFirestore.instance.batch();

      final mainDocUpdate = <String, dynamic>{
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': finalFilledStock,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': finalEmptyStock,
        'LAST_UPDATED': Timestamp.now(),
      };

      batch.update(
          FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
          mainDocUpdate);
      String? filledBottleId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString();
      String? emptyBottleId =
          stockData['EMPTY_FIVE_GALLON_BOTTLE_ID']?.toString();

      print(
          "Updating products - FilledID: $filledBottleId, EmptyID: $emptyBottleId");

      if (filledBottleId != null && filledBottleId.isNotEmpty) {
        final filledProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: filledBottleId)
            .get();
        session.trackRead('STOCKS', 'query-filled-$filledBottleId',
            filledProductQuery.docs.length);

        if (filledProductQuery.docs.isNotEmpty) {
          batch.update(filledProductQuery.docs.first.reference, {
            'STOCK': finalFilledStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          print("Filled product batch update added");
        } else {
          print("Filled product document not found in PRODUCTS subcollection");
        }
      }

      if (emptyBottleId != null && emptyBottleId.isNotEmpty) {
        final emptyProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: emptyBottleId)
            .get();
        session.trackRead('STOCKS', 'query-empty-$emptyBottleId',
            emptyProductQuery.docs.length);

        if (emptyProductQuery.docs.isNotEmpty) {
          batch.update(emptyProductQuery.docs.first.reference, {
            'STOCK': finalEmptyStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          print("Empty product batch update added");
        } else {
          print("Empty product document not found in PRODUCTS subcollection");
        }
      }

      await batch.commit();
      session.trackWrite('STOCKS', stockDocId);
      print("STOCKS and PRODUCTS updated successfully");
    } catch (e) {
      session.trackError(e.toString());
      print("Error calculating stock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> calculateCurrentStockReplace(String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateCurrentStockReplace',
      customTag: userId,
    );
    try {
      DateTime now = DateTime.now();
      String startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      print("Fetching damage, loaded, unloaded, sent and sales data...");

      var damageFilledQuery = db
          .collection('MARK_DAMAGE')
          .where('ADDED_BY', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThan: endDate);

      var loadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var unloadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var sentQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_BY', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      var salesQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_ID', isEqualTo: userId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);

      final results = await Future.wait([
        damageFilledQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        damageFilledQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        loadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        loadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        unloadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        unloadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        sentQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        sentQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get(),
        salesQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get(),
        salesQuery.aggregate(sum('RETURN_BOTTLES')).get(),
        salesQuery.aggregate(sum('FOC_BOTTLES')).get(),
        salesQuery.aggregate(sum('M_FOC_BOTTLES')).get(),
      ]);
      session.trackRead('STOCKS', 'aggregate-replace-current-stock');

      int totalDamagedFilled =
          results[0].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalDamagedEmpty =
          results[1].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalLoadedFilled =
          results[2].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalLoadedEmpty =
          results[3].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalUnloadedFilled =
          results[4].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalUnloadedEmpty =
          results[5].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalSentFilled =
          results[6].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalSentEmpty =
          results[7].getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      int totalSoldFilled =
          results[8].getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalReturnedEmpty =
          results[9].getSum('RETURN_BOTTLES')?.toInt() ?? 0;
      int totalFOCFilled = results[10].getSum('FOC_BOTTLES')?.toInt() ?? 0;
      int totalmFOCFilled = results[11].getSum('M_FOC_BOTTLES')?.toInt() ?? 0;

      int finalFilledStock = totalLoadedFilled -
          totalUnloadedFilled -
          totalSoldFilled -
          totalDamagedFilled -
          totalSentFilled -
          totalFOCFilled -
          totalmFOCFilled;
      int finalEmptyStock = totalLoadedEmpty -
          totalUnloadedEmpty +
          totalReturnedEmpty -
          totalDamagedEmpty -
          totalSentEmpty;

      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: userId)
          .get();
      session.trackRead('STOCKS', 'query-user-$userId', stockDoc.docs.length);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for route $userId");
        return;
      }

      final stockDocId = stockDoc.docs.first.id;
      final stockData = stockDoc.docs.first.data();
      final batch = FirebaseFirestore.instance.batch();

      final mainDocUpdate = <String, dynamic>{
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': finalFilledStock,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': finalEmptyStock,
        'LAST_UPDATED': Timestamp.now(),
      };

      batch.update(
          FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
          mainDocUpdate);
      String? filledBottleId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString();
      String? emptyBottleId =
          stockData['EMPTY_FIVE_GALLON_BOTTLE_ID']?.toString();

      print(
          "Updating products - FilledID: $filledBottleId, EmptyID: $emptyBottleId");

      if (filledBottleId != null && filledBottleId.isNotEmpty) {
        final filledProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: filledBottleId)
            .get();
        session.trackRead('STOCKS', 'query-filled-$filledBottleId',
            filledProductQuery.docs.length);

        if (filledProductQuery.docs.isNotEmpty) {
          batch.update(filledProductQuery.docs.first.reference, {
            'STOCK': finalFilledStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          print("Filled product batch update added");
        } else {
          print("Filled product document not found in PRODUCTS subcollection");
        }
      }

      if (emptyBottleId != null && emptyBottleId.isNotEmpty) {
        final emptyProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: emptyBottleId)
            .get();
        session.trackRead('STOCKS', 'query-empty-$emptyBottleId',
            emptyProductQuery.docs.length);

        if (emptyProductQuery.docs.isNotEmpty) {
          batch.update(emptyProductQuery.docs.first.reference, {
            'STOCK': finalEmptyStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          print("Empty product batch update added");
        } else {
          print("Empty product document not found in PRODUCTS subcollection");
        }
      }

      await batch.commit();
      session.trackWrite('STOCKS', stockDocId);
      print("STOCKS and PRODUCTS updated successfully");
    } catch (e) {
      session.trackError(e.toString());
      print("Error calculating stock: $e");
    } finally {
      session.end();
    }
  }

  Future<DamageModel?> fetchTodayDamage() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDamage',
    );
    try {
      final now = DateTime.now();
      final String startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final String endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      final snapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_BY', isEqualTo: userId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead(
          "MARK_DAMAGE", "query-user-$userId", snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        return DamageModel.fromMap(snapshot.docs.first.data());
      }
      return null;
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<void> updateDamage(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateDamage',
      customTag: docId,
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      int filledFiveGallonCount =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int emptyFiveGallonCount =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      await db.collection("MARK_DAMAGE").doc(docId).update({
        "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
        "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
        "ADDED_DATE": DateTime.now(),
      });
      session.trackWrite("MARK_DAMAGE", docId);

      await calculateCurrentStock();
      await getDamageExe();
      await fetchVehicleStatus(userId!);

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  bool hasTodayDamageData = false;
  bool hasTodayClosingData = false;
  String damageButtonText = "Mark Damage";
  Future<void> checkTodayDamageData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkTodayDamageData',
    );
    print("Checking for today's damage data...");
    try {
      DateTime today = DateTime.now();
      String todayDateString =
          "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where("ADDED_BY", isEqualTo: userId)
          .get();
      session.trackRead(
          "MARK_DAMAGE", "query-user-$userId", querySnapshot.docs.length);
      if (querySnapshot.docs.isEmpty) {
        print("No damage data found for today.");
        return;
      }
      bool foundTodayData = false;

      for (var doc in querySnapshot.docs) {
        print("Checking document ID: ${doc.id}");
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['ADDED_DATE'] != null) {
          DateTime addedDate;

          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else if (data['ADDED_DATE'] is DateTime) {
            addedDate = data['ADDED_DATE'];
          } else {
            continue;
          }

          String addedDateString =
              "${addedDate.year}-${addedDate.month.toString().padLeft(2, '0')}-${addedDate.day.toString().padLeft(2, '0')}";

          if (addedDateString == todayDateString) {
            foundTodayData = true;
            break;
          }
        }
      }

      hasTodayDamageData = foundTodayData;
      damageButtonText = hasTodayDamageData ? "Edit Damage" : "Mark Damage";

      notifyListeners();

      print("Today damage data exists: $hasTodayDamageData");
      print("Button text: $damageButtonText");
    } catch (e) {
      session.trackError(e.toString());
      print("Error checking today damage data: $e");
      hasTodayDamageData = false;
      damageButtonText = "Mark Damage";
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> checkTodayClosingData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkTodayClosingData',
    );
    print("executive provider called");
    try {
      DateTime today = DateTime.now();
      String todayDateString =
          "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      QuerySnapshot querySnapshot = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_EXECUTIVE_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "Closed")
          .get();
      session.trackRead(
          "DAILY_CLOSING", "query-user-$userId", querySnapshot.docs.length);
      if (querySnapshot.docs.isEmpty) {
        print("No damage data found for today.");
        return;
      }
      bool foundTodayData = false;

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['CLOSED_BY_DATE'] != null) {
          DateTime closedDate;

          if (data['CLOSED_BY_DATE'] is Timestamp) {
            closedDate = (data['CLOSED_BY_DATE'] as Timestamp).toDate();
          } else if (data['CLOSED_BY_DATE'] is DateTime) {
            closedDate = data['CLOSED_BY_DATE'];
          } else {
            continue;
          }

          String closedDateString =
              "${closedDate.year}-${closedDate.month.toString().padLeft(2, '0')}-${closedDate.day.toString().padLeft(2, '0')}";

          if (closedDateString == todayDateString) {
            foundTodayData = true;
            break;
          }
        }
      }

      hasTodayClosingData = foundTodayData;
      notifyListeners();

      print("Today closing data exists: $hasTodayClosingData");
      print("Button text: $damageButtonText");
    } catch (e) {
      print("Error checking today closing data: $e");
      hasTodayClosingData = false;
      notifyListeners();
    }
  }

  int _totalDamagedCountHome = 0;
  int _stockTransferDamageSum = 0;
  int _finalDamagedCount = 0;
  int get stockTransferDamageSum => _stockTransferDamageSum;
  int get finalDamagedCount => _finalDamagedCount;

  int get totalDamagedCountHome => _totalDamagedCountHome;
  bool istockLoading = false;
  Future<void> getDamageExe() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDamageExe',
    );
    if (istockLoading) {
      print("Already loading... prevent double call");
      session.end();
      return;
    }
    try {
      istockLoading = true;
      notifyListeners();
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      final prefs = await SharedPreferences.getInstance();
      final String? staffId = prefs.getString('userId');

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('ADDED_BY', isEqualTo: staffId)
          // .where("UNLOADED", isEqualTo: "NO")
          .get();
      session.trackRead(
          "MARK_DAMAGE", "query-user-$staffId", querySnapshot.docs.length);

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
      await getStockTransferDamageSum();
      istockLoading = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching damage data $e");
    } finally {
      session.end();
    }
  }

  Future<void> getDamageExeReplace(String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDamageExeReplace',
      customTag: userId,
    );
    if (istockLoading) {
      print("Already loading... prevent double call");
      session.end();
      return;
    }
    try {
      istockLoading = true;
      notifyListeners();
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      // final prefs = await SharedPreferences.getInstance();
      // final String? staffId     = prefs.getString('userId');

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('ADDED_BY', isEqualTo: userId)
          // .where("UNLOADED", isEqualTo: "NO")
          .get();
      session.trackRead(
          "MARK_DAMAGE", "query-user-$userId", querySnapshot.docs.length);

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
      await getStockTransferDamageSum();
      istockLoading = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching damage data $e");
    } finally {
      session.end();
    }
  }

  Future<void> getStockTransferDamageSum() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferDamageSum',
    );
    try {
      _stockTransferDamageSum = 0;

      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: userId)
          .get();
      session.trackRead("STOCK_TRANSFER", "query-damage-sum-$userId",
          querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              Map<String, dynamic> productData =
                  product as Map<String, dynamic>;

              if (productData['productCategory'] ==
                      "Five Gallon Filled Damage Bottle" ||
                  productData['productCategory'] ==
                      "Empty Gallon Damage Bottle") {
                if (productData['quantity'] != null) {
                  _stockTransferDamageSum +=
                      (productData['quantity'] as num).toInt();
                }
              }
            }
          }
        }
        _finalDamagedCount = _totalDamagedCountHome - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCountHome;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCountHome");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCountHome");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCountHome;
    } finally {
      session.end();
    }
  }

  Future<Map<String, dynamic>?> fetchTodayDamageNew() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDamageNew',
    );
    final prefs = await SharedPreferences.getInstance();
    final String? staffId = prefs.getString('userId');

    if (staffId == null) {
      session.end();
      return null;
    }

    try {
      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where("ADDED_BY", isEqualTo: staffId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();
      session.trackRead(
          "MARK_DAMAGE", "query-user-$staffId", querySnapshot.docs.length);

      if (querySnapshot.docs.isEmpty) return null;

      Map<String, dynamic> mergedData = {
        'FILLED_FIVE_GALLON_BOTTLE': 0,
        'EMPTY_FIVE_GALLON_BOTTLE': 0,
        'DAMAGE_ITEMS': [],
      };

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        mergedData['FILLED_FIVE_GALLON_BOTTLE'] +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;

        mergedData['EMPTY_FIVE_GALLON_BOTTLE'] +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;

        List<dynamic> damageItems = data['DAMAGE_ITEMS'] ?? [];
        (mergedData['DAMAGE_ITEMS'] as List<dynamic>).addAll(damageItems);

        if (!mergedData.containsKey('documentId')) {
          mergedData['documentId'] = doc.id;
        }
      }

      return mergedData;
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching today damage: $e");
      return null;
    } finally {
      session.end();
    }
  }

  Future<void> loadTodayDamageData() async {
    final damageData = await fetchTodayDamageNew();

    if (damageData != null) {
      hasTodayDamageData = true;

      loadingFiveGallonBottleController.text =
          (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
      loadedEmptyFiveGallonBottleController.text =
          (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0).toString();

      List<dynamic> damageItems = damageData['DAMAGE_ITEMS'] ?? [];

      for (var damageItem in damageItems) {
        try {
          var matchingProduct = unloadedList.firstWhere(
            (item) => item.productId == damageItem['productId'],
          );

          matchingProduct.controller.text =
              (damageItem['quantity'] ?? 0).toString();
        } catch (e) {
          print("Product not found: ${damageItem['productId']}");
        }
      }

      notifyListeners();
    } else {
      hasTodayDamageData = false;
    }
  }

  Future<void> submitDamageSeparately({
    required int totalFilledCount,
    required int totalEmptyCount,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'submitDamageSeparately',
    );
    print("Adding damage entry submitDamageSeparately...");
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> routeNumbers =
          prefs.getStringList('routeString') ?? [];
      final List<String> routeIds = prefs.getStringList('routeId') ?? [];
      final String? staffId = prefs.getString('userId');
      final String? staffName = prefs.getString('userName');
      final String? staffJob = prefs.getString('job_role');
      final String? staffRegion = prefs.getString('region');
      final String? staffRegionId = prefs.getString('regionId');

      DateTime now = DateTime.now();
      String startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      String endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      if (totalFilledCount > 0) {
        List<Map<String, dynamic>> filledItems = [];
        for (var item in unloadedList) {
          if (item.productCategory == "Five Gallon Filled Damage Bottle") {
            int qty = int.tryParse(item.controller.text) ?? 0;
            if (qty > 0) {
              filledItems.add({
                "productCategory": item.productCategory,
                "productId": item.productId,
                "productName": item.productName,
                "quantity": qty,
              });
            }
          }
        }

        QuerySnapshot filledDocs = await db
            .collection("MARK_DAMAGE")
            .where("ADDED_BY", isEqualTo: staffId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .where("FILLED_FIVE_GALLON_BOTTLE", isGreaterThan: 0)
            .get();
        session.trackRead(
            "MARK_DAMAGE", "query-filled-$staffId", filledDocs.docs.length);

        Map<String, dynamic> filledData = {
          "ROUTE_NUMBER": routeNumbers,
          "ROUTE_ID": routeIds,
          "REGION_NAME": staffRegion,
          "REGION_ID": staffRegionId,
          "ADDED_BY": staffId,
          "ADDED_BY_NAME": staffName,
          "ADDED_BY_TYPE": staffJob,
          "ADDED_DATE": addedDate,
          "UNLOADED": "NO",
          "FILLED_FIVE_GALLON_BOTTLE": totalFilledCount,
          "EMPTY_FIVE_GALLON_BOTTLE": 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "DAMAGE_ITEMS": filledItems,
        };

        // if (filledDocs.docs.isNotEmpty) {
        //   await db.collection("MARK_DAMAGE").doc(filledDocs.docs.first.id).update(filledData);
        // } else {
        //   String docId = DateTime.now().millisecondsSinceEpoch.toString();
        //   filledData["ID"] = docId;
        //   await db.collection("MARK_DAMAGE").doc(docId).set(filledData);
        // }
        String docId = DateTime.now().millisecondsSinceEpoch.toString();
        filledData["ID"] = docId;

        await db.collection("MARK_DAMAGE").doc(docId).set(filledData);
        session.trackWrite("MARK_DAMAGE", docId);
      }

      if (totalEmptyCount > 0) {
        List<Map<String, dynamic>> emptyItems = [];
        for (var item in unloadedList) {
          if (item.productCategory == "Empty Gallon Damage Bottle") {
            int qty = int.tryParse(item.controller.text) ?? 0;
            if (qty > 0) {
              emptyItems.add({
                "productCategory": item.productCategory,
                "productId": item.productId,
                "productName": item.productName,
                "quantity": qty,
              });
            }
          }
        }

        QuerySnapshot emptyDocs = await db
            .collection("MARK_DAMAGE")
            .where("ADDED_BY", isEqualTo: staffId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .where("EMPTY_FIVE_GALLON_BOTTLE", isGreaterThan: 0)
            .get();
        session.trackRead(
            "MARK_DAMAGE", "query-empty-$staffId", emptyDocs.docs.length);

        Map<String, dynamic> emptyData = {
          "ROUTE_NUMBER": routeNumbers,
          "ROUTE_ID": routeIds,
          "REGION_NAME": staffRegion,
          "REGION_ID": staffRegionId,
          "ADDED_BY": staffId,
          "ADDED_BY_NAME": staffName,
          "ADDED_BY_TYPE": staffJob,
          "UNLOADED": "NO",
          "ADDED_DATE": addedDate,
          "FILLED_FIVE_GALLON_BOTTLE": 0,
          "EMPTY_FIVE_GALLON_BOTTLE": totalEmptyCount,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "DAMAGE_ITEMS": emptyItems,
        };

        // if (emptyDocs.docs.isNotEmpty) {
        //   await db.collection("MARK_DAMAGE").doc(emptyDocs.docs.first.id).update(emptyData);
        // } else {
        //   String docId = DateTime.now().millisecondsSinceEpoch.toString();
        //   emptyData["ID"] = docId;
        //   await db.collection("MARK_DAMAGE").doc(docId).set(emptyData);
        // }
        String docId = DateTime.now().millisecondsSinceEpoch.toString();
        emptyData["ID"] = docId;
        await db.collection("MARK_DAMAGE").doc(docId).set(emptyData);
        session.trackWrite("MARK_DAMAGE", docId);
      }

      await calculateCurrentStock();
      await getDamageExe();
      await fetchVehicleStatus(staffId!);

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error submitting damage: $e");
    } finally {
      session.end();
    }
  }

  void clearShortageAndExcessValue() {
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
  }

  /// for salesReport...
  List<Map<String, dynamic>> shortageItemsForReport = [];
  List<Map<String, dynamic>> excessItemsForReport = [];
  String shortageStatus = 'not Approved yet';
  Future<void> getExcessShortageDataForSalesReport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageDataForSalesReport',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      print("Fetching excess/shortage data for sales report...");
      String? loginUserId = prefs.getString('userId');
      print("Login User ID: $loginUserId");
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItemsForReport.clear();
      excessItemsForReport.clear();
      shortageRemarks.clear();
      excessRemarks.clear();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY", isEqualTo: loginUserId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead("SHORTAGE_OR_EXCESS", "query-sales-report-$loginUserId",
          querySnapshot.docs.length);
      String? shortageApprovalStatus;
      if (querySnapshot.docs.isNotEmpty) {
        shortageItemsForReport.clear();
        excessItemsForReport.clear();
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          String recordType = data['TYPE'] ?? 'EXCESS';
          String? remark = data['REMARK'];

          // if (recordType.toLowerCase() == "shortage") {
          //   shortageApprovalStatus = data['APPROVAL_STATUS'] ?? 'not Approved yet';
          //   print("Shortage document found with status: $shortageApprovalStatus");
          // }

          if (recordType.toLowerCase() == "shortage") {
            shortageApprovalStatus =
                data['APPROVAL_STATUS'] ?? 'not Approved yet';
            if (remark != null && remark.isNotEmpty) {
              shortageRemarks.add(remark);
            }
            print(
                "Shortage document found with status: $shortageApprovalStatus");
          } else if (recordType.toLowerCase() == "excess") {
            if (remark != null && remark.isNotEmpty) {
              excessRemarks.add(remark);
            }
          }

          for (var product in otherProducts) {
            Map<String, dynamic> item = {
              'name': product['productName'],
              'count': product['quantity'],
              'price': product['PRICE'] ?? 0.0,
              'type': data['TYPE'] ?? "EXCESS",
            };

            if (item['type'] == "Shortage") {
              shortageItemsForReport.add(item);
            } else if (item['type'] == "Excess") {
              excessItemsForReport.add(item);
            }
          }
        }
        print("Shortage items for UI: ${shortageItemsForReport.length}");
        print("Excess items for UI: ${excessItemsForReport.length}");
        shortageStatus = shortageApprovalStatus ?? 'not Approved yet';
        print("Final shortageStatus: $shortageStatus");
        isLoadingExcessShortage = false;
        notifyListeners();
      } else {
        shortageItemsForReport.clear();
        excessItemsForReport.clear();
        isLoadingExcessShortage = false;
        notifyListeners();
      }
    } catch (error) {
      session.trackError(error.toString());
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// shortage and excess calculation (total payable).......
  List<ShortageExcessAmountModel> shortageAmountItems = [];
  double totalShortageAmount = 0.0;
  double totalExcessAmount = 0.0;
  double adjustedPayableAmount = 0.0;
  bool isLoadingAmounts = false;

  Future<void> getShortageExcessAmountsForCashPayable() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getShortageExcessAmountsForCashPayable',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      String? loginUserId = prefs.getString('userId');
      isLoadingAmounts = true;
      notifyListeners();
      adjustedPayableAmount = 0.0;
      shortageAmountItems.clear();
      totalShortageAmount = 0.0;
      totalExcessAmount = 0.0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY", isEqualTo: loginUserId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead("SHORTAGE_OR_EXCESS", "query-amounts-$loginUserId",
          querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String type = data['TYPE'] ?? "EXCESS";
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];

        for (var product in otherProducts) {
          ShortageExcessAmountModel item =
              ShortageExcessAmountModel.fromMap(product, type);
          shortageAmountItems.add(item);

          if (type == "Shortage") {
            totalShortageAmount += item.totalAmount;
          } else if (type == "Excess") {
            totalExcessAmount += item.totalAmount;
          }
        }
      }

      // adjustedPayableAmount = totalSalesByCashAmount + totalShortageAmount - totalExcessAmount;
      adjustedPayableAmount = totalSalesByCashAmount + totalShortageAmount;

      isLoadingAmounts = false;
      notifyListeners();
    } catch (error) {
      session.trackError(error.toString());
      print("Error fetching shortage/excess amounts: $error");
      isLoadingAmounts = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  DateTime? smHomeFromDateTime = DateTime.now();
  setSmHomeFromDate(DateTime date) {
    smHomeFromDateTime = date;
    customerFromDateCt.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String smHomeToDate = "";
  setSmHomeToDate(DateTime date) {
    customerToDateCt.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  Future<void> checkBottleStock(
    String bottleType,
    String enteredQuantity,
    BuildContext rootContext, // pass Scaffold context, not dialog's
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkBottleStock',
    );
    if (enteredQuantity.trim().isEmpty) {
      session.end();
      return;
    }

    int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
    if (requestedQuantity <= 0) {
      session.end();
      return;
    }

    try {
      // Get logged-in user
      final prefs = await SharedPreferences.getInstance();
      String? loginUserId = prefs.getString('userId');
      if (loginUserId == null) return;

      // Fetch stock document
      DocumentSnapshot driverDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(loginUserId)
          .get();
      session.trackRead("STOCKS", loginUserId);

      if (!driverDoc.exists) return;

      Map<String, dynamic>? driverData =
          driverDoc.data() as Map<String, dynamic>?;

      int currentStock = 0;
      String bottleName = "";

      if (bottleType == "FILLED") {
        currentStock = driverData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Filled 5 Gallon Bottle";
      } else if (bottleType == "EMPTY") {
        currentStock = driverData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Empty 5 Gallon Bottle";
      }

      // Show warning if stock is low
      if (currentStock < requestedQuantity) {
        showOverlayNotification(
            rootContext,
            "⚠ Stock Warning!\n\n"
            "$bottleName"
            "\n"
            "Available: $currentStock"
            "\nRequested: $requestedQuantity",
            Colors.orange);
      }
    } catch (e) {
      session.trackError(e.toString());
      debugPrint("Error in checkBottleStock: $e");
    } finally {
      session.end();
    }
  }

  String _selectedTaskCategory = "Pending";

  String get selectedTaskCategory => _selectedTaskCategory;

  void setTaskCategory(String category) {
    _selectedTaskCategory = category;
    notifyListeners();
  }

  /// route pending tasks
  List<TicketModelSm> ticketPendingTasksForSe = [];
  Future<void> fetchAssignedPendingTicketsForSe(
      String regionId, String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAssignedPendingTicketsForSe',
      customTag: 'region-$regionId-user-$userId',
    );
    try {
      ticketPendingTasksForSe.clear();
      final querySnapshot = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ASSIGNED_STAFF_ID", arrayContains: userId)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-tickets-$userId",
          querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        ticketPendingTasksForSe.clear();
        for (var doc in querySnapshot.docs) {
          try {
            ticketPendingTasksForSe
                .add(TicketModelSm.fromMap(doc.data(), doc.id));
          } catch (e, stack) {
            print("Error parsing pending ticket/task for SE ${doc.id}: $e");
            print(stack);
          }
        }
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  /// cancelled deliveries
  List<CancelDeliveryModel> cancelledDeliveriesList = [];
  int cancelledDeliveriesCount = 0;
  fetchDeliveriesCount(String regionId, String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDeliveriesCount',
      customTag: 'region-$regionId-status-$status',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> routeNumber = prefs.getStringList('routeString') ?? [];
      cancelledDeliveriesCount = 0;
      notifyListeners();

      print(
          "DEBUG: fetchDeliveriesCount start. status=$status, regionId=$regionId, routeNumber=$routeNumber");
      DateTime now = DateTime.now();
      final context = navigatorKey.currentContext;
      if (context != null) {
        try {
          final salesManPro =
              Provider.of<SalesManProvider>(context, listen: false);
          print(
              "DEBUG: fetchDeliveriesCount salesManPro found. selectedTaskDate=${salesManPro.selectedTaskDate}");
          if (salesManPro.selectedTaskDate != null) {
            now = salesManPro.selectedTaskDate!;
          }
        } catch (e) {
          print(
              "DEBUG: fetchDeliveriesCount error fetching SalesManProvider: $e");
        }
      } else {
        print("DEBUG: fetchDeliveriesCount context is null!");
      }
      final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0, 0);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      Query<Map<String, dynamic>> query = db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("RESPONSE_STATUS", isEqualTo: status)
          .where("STATUS", isEqualTo: 'CANCELLED')
          .where("CANCELLED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("CANCELLED_DATE", isLessThanOrEqualTo: endOfDay);

      if (routeNumber.isNotEmpty) {
        query = query.where("ROUTE_NUMBER", whereIn: routeNumber);
      }

      final cancelQueryCount = await query.aggregate(count()).get();
      session.trackRead("BILLS", "aggregate-count");
      cancelledDeliveriesCount = cancelQueryCount.count ?? 0;
      print(
          "DEBUG: fetchDeliveriesCount SUCCESS. startOfDay=$startOfDay, endOfDay=$endOfDay, count=$cancelledDeliveriesCount");
      try {
        final file = File(
            "C:/Users/Lenovo/.gemini/antigravity-ide/brain/e55f899e-5254-489e-be70-63b20eb30c78/debug_log.txt");
        await file.writeAsString(
            "SUCCESS fetchDeliveriesCount: status=$status, regionId=$regionId, routeNumber=$routeNumber, startOfDay=$startOfDay, endOfDay=$endOfDay, count=$cancelledDeliveriesCount\n",
            mode: FileMode.append);
      } catch (_) {}
    } catch (e) {
      session.trackError(e.toString());
      print("DEBUG: fetchDeliveriesCount ERROR: $e");
      debugPrint("Error in fetchDeliveriesCount: $e");
      try {
        final file = File(
            "C:/Users/Lenovo/.gemini/antigravity-ide/brain/e55f899e-5254-489e-be70-63b20eb30c78/debug_log.txt");
        await file.writeAsString(
            "ERROR fetchDeliveriesCount: status=$status, error=$e\n",
            mode: FileMode.append);
      } catch (_) {}
    } finally {
      notifyListeners();
      session.end();
    }
  }

  String cancelledDeliveryFromDate = "";
  DateTime? cancelledFromDate;
  String? selectedRouteForCancelledFilter;
  String? selectedSalesmanForCancelledFilter;
  String currentCancelledDeliveryStatus = "PENDING";

  void setSelectedRouteForCancelledFilter(String? route) async {
    selectedRouteForCancelledFilter = route;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    List<String> routeList = prefs.getStringList('routeString') ?? [];
    String? regionId = prefs.getString('regionId') ?? '';
    fetchCancelledDeliveries(
        regionId, routeList, currentCancelledDeliveryStatus);
  }

  void setSelectedSalesmanForCancelledFilter(String? salesman) async {
    selectedSalesmanForCancelledFilter = salesman;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    List<String> routeList = prefs.getStringList('routeString') ?? [];
    String? regionId = prefs.getString('regionId') ?? '';
    fetchCancelledDeliveries(
        regionId, routeList, currentCancelledDeliveryStatus);
  }

  void clearCancelledRouteFilter() {
    selectedRouteForCancelledFilter = null;
    selectedSalesmanForCancelledFilter = null;
    notifyListeners();
  }

  Future<void> setCancelledDeliveryFromDate(DateTime date) async {
    cancelledFromDate = DateTime(
      date.year,
      date.month,
      date.day,
      00,
      00,
      00,
      001,
    );
    cancelledDeliveryFromDate = DateFormat('dd-MM-yyyy').format(date);
    if (cancelledFromDate != null && cancelledToDate != null) {
      final prefs = await SharedPreferences.getInstance();
      List<String> routeList = prefs.getStringList('routeString') ?? [];
      String? regionId = prefs.getString('regionId') ?? '';
      String region = prefs.getString('region') ?? '';
      if (routeListForRegion.isEmpty && region.isNotEmpty) {
        fetchRoutesByRegion(region);
      }
      if (salesmanByRegionList.isEmpty && regionId.isNotEmpty) {
        fetchSalesmanByRegion(regionId);
      }
      fetchCancelledDeliveries(
          regionId, routeList, currentCancelledDeliveryStatus);
    }
    notifyListeners();
  }

  String cancelledDeliveryToDate = "";
  DateTime? cancelledToDate;
  Future<void> setCancelledDeliveryToDate(DateTime date) async {
    cancelledToDate = DateTime(
      date.year,
      date.month,
      date.day,
      23,
      59,
      59,
      999,
    );
    cancelledDeliveryToDate = DateFormat('dd-MM-yyyy').format(date);
    if (cancelledFromDate != null && cancelledToDate != null) {
      final prefs = await SharedPreferences.getInstance();
      List<String> routeList = prefs.getStringList('routeString') ?? [];
      String? regionId = prefs.getString('regionId') ?? '';
      String region = prefs.getString('region') ?? '';
      if (routeListForRegion.isEmpty && region.isNotEmpty) {
        fetchRoutesByRegion(region);
      }
      if (salesmanByRegionList.isEmpty && regionId.isNotEmpty) {
        fetchSalesmanByRegion(regionId);
      }
      fetchCancelledDeliveries(
          regionId, routeList, currentCancelledDeliveryStatus);
    }
    notifyListeners();
  }

  Future<void> fetchCancelledDeliveries(
      String regionId, List<String> routeNumber, String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledDeliveries',
      customTag: 'region-$regionId-status-$status',
    );
    print(
        "DEBUG: fetchCancelledDeliveries start. status=$status, regionId=$regionId, routeNumber=$routeNumber, cancelledFromDate=$cancelledFromDate, cancelledToDate=$cancelledToDate");
    currentCancelledDeliveryStatus = status;
    cancelledDeliveriesList.clear();
    notifyListeners();

    try {
      Query<Map<String, dynamic>> query = db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("RESPONSE_STATUS", isEqualTo: status)
          .where("STATUS", isEqualTo: 'CANCELLED')
          .where('CANCELLED_DATE', isGreaterThanOrEqualTo: cancelledFromDate)
          .where('CANCELLED_DATE', isLessThanOrEqualTo: cancelledToDate);

      if (selectedRouteForCancelledFilter != null &&
          selectedRouteForCancelledFilter!.isNotEmpty &&
          selectedRouteForCancelledFilter != 'Route' &&
          selectedRouteForCancelledFilter != 'All') {
        query = query.where("ROUTE_NUMBER",
            isEqualTo: selectedRouteForCancelledFilter);
      } else {
        if (routeNumber.isNotEmpty) {
          query = query.where("ROUTE_NUMBER", whereIn: routeNumber);
        }
      }

      if (selectedSalesmanForCancelledFilter != null &&
          selectedSalesmanForCancelledFilter!.isNotEmpty &&
          selectedSalesmanForCancelledFilter != 'All') {
        query = query.where("ADDED_BY_NAME",
            isEqualTo: selectedSalesmanForCancelledFilter);
      }

      final cancelQuery = await query.get();
      session.trackRead("BILLS", "query-cancelled", cancelQuery.docs.length);
      print(
          "DEBUG: fetchCancelledDeliveries query finished. docs length=${cancelQuery.docs.length}");

      if (cancelQuery.docs.isNotEmpty) {
        cancelledDeliveriesList.clear();
        for (var element in cancelQuery.docs) {
          try {
            cancelledDeliveriesList.add(
              CancelDeliveryModel.fromMap(
                  element.data() as Map<String, dynamic>),
            );
          } catch (e) {
            debugPrint("$e  wwwwwwwwwwwwwwwwwwwww");
          }
        }
        print("cancelledDeliveriesList ${cancelledDeliveriesList.length}");
        print(
            "DEBUG: fetchCancelledDeliveries SUCCESS. list length=${cancelledDeliveriesList.length}");
        try {
          final file = File(
              "C:/Users/Lenovo/.gemini/antigravity-ide/brain/e55f899e-5254-489e-be70-63b20eb30c78/debug_log.txt");
          await file.writeAsString(
              "SUCCESS fetchCancelledDeliveries: status=$status, regionId=$regionId, routeNumber=$routeNumber, cancelledFromDate=$cancelledFromDate, cancelledToDate=$cancelledToDate, listLength=${cancelledDeliveriesList.length}\n",
              mode: FileMode.append);
        } catch (_) {}
        notifyListeners();
      } else {
        debugPrint("No cancelled deliveries found");
        print("DEBUG: fetchCancelledDeliveries EMPTY (0 docs)");
        try {
          final file = File(
              "C:/Users/Lenovo/.gemini/antigravity-ide/brain/e55f899e-5254-489e-be70-63b20eb30c78/debug_log.txt");
          await file.writeAsString(
              "EMPTY fetchCancelledDeliveries: status=$status, regionId=$regionId, routeNumber=$routeNumber, cancelledFromDate=$cancelledFromDate, cancelledToDate=$cancelledToDate\n",
              mode: FileMode.append);
        } catch (_) {}
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      print("DEBUG: fetchCancelledDeliveries ERROR: $e");
      debugPrint("Error fetching cancelled deliveries: $e");
      try {
        final file = File(
            "C:/Users/Lenovo/.gemini/antigravity-ide/brain/e55f899e-5254-489e-be70-63b20eb30c78/debug_log.txt");
        await file.writeAsString(
            "ERROR fetchCancelledDeliveries: status=$status, error=$e\n",
            mode: FileMode.append);
      } catch (_) {}
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> initializeCancelledDeliveriesScreen({
    required String regionId,
    required List<String> routeList,
    required String status,
  }) async {
    clearCancelledRouteFilter();

    currentCancelledDeliveryStatus = status;

    DateTime now = DateTime.now();
    final context = navigatorKey.currentContext;
    if (context != null) {
      try {
        final salesManPro =
            Provider.of<SalesManProvider>(context, listen: false);
        if (salesManPro.selectedTaskDate != null) {
          now = salesManPro.selectedTaskDate!;
        }
      } catch (_) {}
    }
    cancelledFromDate = DateTime(now.year, now.month, now.day, 0, 0, 0, 1);
    cancelledDeliveryFromDate = DateFormat('dd-MM-yyyy').format(now);

    cancelledToDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    cancelledDeliveryToDate = DateFormat('dd-MM-yyyy').format(now);

    final prefs = await SharedPreferences.getInstance();
    String region = prefs.getString('region') ?? '';
    if (routeListForRegion.isEmpty && region.isNotEmpty) {
      fetchRoutesByRegion(region);
    }
    if (salesmanByRegionList.isEmpty && regionId.isNotEmpty) {
      fetchSalesmanByRegion(regionId);
    }

    notifyListeners();
    await fetchCancelledDeliveries(regionId, routeList, status);
  }

  TextEditingController cancelledResponseCt = TextEditingController();
  clearResponseController() {
    cancelledResponseCt.clear();
    notifyListeners();
  }

  updateCancelledResponse(String billId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCancelledResponse',
      customTag: 'bill-$billId-cust-$customerId',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      String loginUserId = prefs.getString('userId') ?? "";
      String loginUserName = prefs.getString('userName') ?? "";
      String loginPhoneNumber = prefs.getString('phoneNumber') ?? "";
      await db.collection("BILLS").doc(billId).set({
        "RESPONSE_STATUS": "COMPLETED",
        "SALES_EXECUTIVE_REMARK": cancelledResponseCt.text,
        "CUSTOMER_RESPONSE": cancelledResponseCt.text,
        "CUSTOMER_RESPONSE_UPDATE_BY": loginUserName,
        "CUSTOMER_RESPONSE_UPDATE_PHONE": loginPhoneNumber,
        "CUSTOMER_RESPONSE_UPDATE_ID": loginUserId,
        "CUSTOMER_RESPONSE_UPDATE_DATE": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite("BILLS", billId);

      await db.collection("CANCELLED_DSR").doc(billId).set({
        "FOLLOWUP_STAFF": loginUserName,
        "FOLLOWUP_REMARK": cancelledResponseCt.text,
      }, SetOptions(merge: true));
      session.trackWrite("CANCELLED_DSR", billId);

      //store in customer remarks
      String dsrDocId = DateTime.now().microsecondsSinceEpoch.toString();
      await db
          .collection("CUSTOMERS")
          .doc(customerId)
          .collection("DSR_REMARKS")
          .doc(dsrDocId)
          .set({
        "REMARKS": cancelledResponseCt.text,
        "CANCELLED_USER_TYPE": "Sales Executive",
        "CANCELLED_USER": loginUserName,
        "CANCELLED_USER_PHONE": loginPhoneNumber,
        "CANCELLED_USER_DESIGNATION": "Sales Executive",
        "CANCELLED_DATE": DateTime.now(),
        "CANCELLED_DATE_MILLIS": DateTime.now().microsecondsSinceEpoch,
      }, SetOptions(merge: true));
      session.trackWrite("CUSTOMERS/$customerId/DSR_REMARKS", dsrDocId);

      log("Customer remarks added successfully ${customerId}");
      cancelledDeliveriesList.removeWhere((e) => e.billId == billId);
      cancelledDeliveriesCount--;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  bool hasNoApprovedServiceRequests(controller) {
    return controller.approvedserviceRequests.isEmpty &&
        cancelledDeliveriesCount == 0;
  }

  TextEditingController fromDateControllerForSalesExecutiveBM =
      TextEditingController();
  TextEditingController toDateControllerForSalesExecutiveBM =
      TextEditingController();

  DateTime? selectedFromDateSalesExecutiveBM;
  DateTime? selectedToDateSalesExecutiveBM;

  Future<void> fromDatePickerSalesExecutiveBM(
    BuildContext context,
    BranchWiseExcecutiveModel bmSalesExcecutiveData,
    String currentTab,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesExecutiveBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesExecutiveBM) {
      selectedFromDateSalesExecutiveBM = picked;

      final DateTime firstDate = DateTime(
        picked.year,
        picked.month,
        picked.day,
      );

      final DateTime endDate = DateTime(
        picked.year,
        picked.month,
        picked.day,
        23,
        59,
        59,
        999,
      );

      await fetchEnquiries(
        bmSalesExcecutiveData.id,
        currentTab,
        bmSalesExcecutiveData.regionID,
        bmSalesExcecutiveData.routeNo,
        firstDate,
        endDate,
      );

      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesExecutiveBM(
    BuildContext context,
    BranchWiseExcecutiveModel bmSalesExcecutiveData,
    String currentTab,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesExecutiveBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesExecutiveBM) {
      selectedToDateSalesExecutiveBM = picked;

      // ✅ Use the previously selected FROM date as start
      final DateTime fromDate = DateTime(
        selectedFromDateSalesExecutiveBM?.year ?? picked.year,
        selectedFromDateSalesExecutiveBM?.month ?? picked.month,
        selectedFromDateSalesExecutiveBM?.day ?? picked.day,
      );

      // ✅ End date = picked to date (full day)
      final DateTime toDate = DateTime(
        picked.year,
        picked.month,
        picked.day,
        23,
        59,
        59,
        999,
      );

      // ✅ Ensure fromDate <= toDate before fetching
      if (fromDate.isAfter(toDate)) {
        // Optional: show a warning to the user
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('To date cannot be before From date')),
        );
        return;
      }

      print('$currentTab KFRKFRKJFRJF ');
      // ✅ Fetch data for the full range
      await fetchEnquiries(
        bmSalesExcecutiveData.id,
        currentTab,
        bmSalesExcecutiveData.regionID,
        bmSalesExcecutiveData.routeNo,
        fromDate,
        toDate,
      );

      notifyListeners();
    }
  }

  DateTime selectedDate = DateTime.now();
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  void clearBranchWiseSalesDateFilters() {
    print(' FRIFRIFMRF ');
    selectedFromDateSalesExecutiveBM = null;
    selectedToDateSalesExecutiveBM = null;
    selectedDate = DateTime.now();
    currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
    notifyListeners();
  }

  void setEditedPriceWithoutValidation(String productId, double newPrice) {
    final index = petBottleList.indexWhere((p) => p.productId == productId);
    if (index == -1) {
      print('Product not found!');
      return;
    }

    petBottleList[index].price = newPrice;
    notifyListeners();
  }

  bool validateEditedPrice(String productId) {
    final product = petBottleList.firstWhere(
      (p) => p.productId == productId,
      orElse: () => throw Exception('Product not found'),
    );

    final originalPrice = product.editedPrice;
    final minAllowed = originalPrice * 0.8;
    final currentPrice = product.price;

    final isValid = currentPrice >= minAllowed;

    return isValid;
  }

  void resetInvalidPrices(CustomerDetailsModel customerData) {
    print('Resetting invalid prices for ALL products...');

    for (var product in petBottleList) {
      final matchedProduct =
          customerData.products.values.whereType<ProductsModel>().firstWhere(
                (p) => p.productId == product.productId,
                orElse: () => ProductsModel(
                  productId: '',
                  productName: '',
                  price: -1,
                  originalPrice: -1,
                ),
              );

      final bool hasMatchInProducts = matchedProduct.productId.isNotEmpty;

      final double originalPrice =
          hasMatchInProducts ? matchedProduct.price : product.editedPrice;

      final minAllowed = originalPrice * 0.8;

      if (product.price < minAllowed) {
        print(
            'Resettinggg ${product.productName}: ${product.price} → $originalPrice, ${product.approvalStatus}');

        product.price = product.approvalStatus == 'PENDING'
            ? product.fetchedPrice!
            : originalPrice;
        product.priceController.text = product.approvalStatus == 'PENDING'
            ? product.fetchedPrice!.toStringAsFixed(1)
            : originalPrice.toStringAsFixed(1);
      }
    }

    notifyListeners();
    print('Reset complete\n');
  }

  // void resetInvalidPricesForContinue() {
  //   print('Resetting invalid prices for ALL products...');
  //
  //   for (var product in petBottleList) {
  //     final originalPrice = product.editedPrice;
  //     final minAllowed = originalPrice - 2;
  //     final maxAllowed = originalPrice;
  //
  //     if (product.price < minAllowed || product.price > maxAllowed) {
  //       print(
  //           'Resetting ${product.productName}: ${product.price} → $originalPrice');
  //
  //       product.price = originalPrice;
  //       product.priceController.text = originalPrice.toString();
  //     }
  //   }
  //
  //   notifyListeners();
  //   print('Reset complete\n');
  // }

  void resetInvalidPricesForContinue() {
    print('Resetting invalid prices for ALL products...');

    for (var product in petBottleList) {
      final originalPrice = product.editedPrice;
      final minAllowed = originalPrice * 0.8;

      if (product.price < minAllowed) {
        print(
            'Resetting ${product.productName}: ${product.price} → $originalPrice');

        product.price = originalPrice;
        product.priceController.text = originalPrice.toString();
      }
    }

    notifyListeners();
  }

  // void resetInvalidPrices(CustomerDetailsModel customerData) {
  //   print('Resetting invalid prices for ALL products...');
  //
  //   for (var product in petBottleList) {
  //     final originalPrice = product.editedPrice;
  //     final minAllowed = originalPrice - 2;
  //     final maxAllowed = originalPrice;
  //
  //     if (product.price < minAllowed || product.price > maxAllowed) {
  //       print(
  //           'Resettinggg ${product.approvalStatus}: ${product.productName}: ${product.price} → $originalPrice');
  //
  //       product.price = product.approvalStatus == "APPROVED"? product.price:originalPrice;
  //       product.priceController.text = product.approvalStatus == "APPROVED"? product.price.toStringAsFixed(1):originalPrice.toStringAsFixed(1);
  //     }
  //   }
  //
  //   notifyListeners();
  //   print('Reset complete\n');
  // }

  void resetSingleProductPrice(String productId) {
    print('Resetting single product price...');

    final index = petBottleList.indexWhere((p) => p.productId == productId);
    if (index == -1) {
      print('Product not found!');
      return;
    }

    final product = petBottleList[index];
    final originalPrice = product.editedPrice;

    product.price = originalPrice;
    product.priceController.text = originalPrice.toString();

    notifyListeners();
    print('Price reset complete\n');
  }

  void updatePetBottlePrice(String productId, String newValue) {
    if (newValue.isEmpty) return;

    double? newPrice = double.tryParse(newValue);
    if (newPrice != null) {
      setEditedPriceWithoutValidation(productId, newPrice);
    }
  }
  // void updatePetBottlePrice(String productId, String newValue) {
  //   final index =
  //       petBottleList.indexWhere((element) => element.productId == productId);
  //   if (index != -1) {
  //     final parsedPrice = double.tryParse(newValue) ?? 0.0;
  //
  //     // Update both the controller text and the price values
  //     petBottleList[index].priceController.text = newValue;
  //     petBottleList[index].editedPrice = parsedPrice;
  //     petBottleList[index].price = parsedPrice;
  //
  //     notifyListeners();
  //   }
  // }

  /// block continue button no stock .....................
  bool isValidating = false;
  Future<bool> validateAllStocksBeforeContinue(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateAllStocksBeforeContinue',
    );
    try {
      isValidating = true;
      notifyListeners();
      List<Map<String, dynamic>> stockErrors = [];
      final prefs = await SharedPreferences.getInstance();

      String? loginUserId = prefs.getString('userId');
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: loginUserId)
          .get();
      session.trackRead(
          "STOCKS", "query-user-$loginUserId", warehouseQuery.docs.length);

      if (warehouseQuery.docs.isEmpty) {
        return true;
      }

      String exeId = warehouseQuery.docs.first.id;
      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(exeId)
          .get();
      session.trackRead("STOCKS", exeId);

      Map<String, dynamic>? warehouseData =
          warehouseDoc.data() as Map<String, dynamic>?;

      int filledBottleQty =
          int.tryParse(loadingFiveGallonBottleController.text.trim()) ?? 0;
      if (filledBottleQty > 0) {
        int filledStock =
            warehouseData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        if (filledBottleQty > filledStock) {
          stockErrors.add({
            'name': 'Filled 5 Gallon Bottle',
            'available': filledStock,
            'entered': filledBottleQty,
            'shortage': filledBottleQty - filledStock,
          });
        }
      }

      int emptyBottleQty =
          int.tryParse(loadedEmptyFiveGallonBottleController.text.trim()) ?? 0;
      if (emptyBottleQty > 0) {
        int emptyStock = warehouseData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        if (emptyBottleQty > emptyStock) {
          stockErrors.add({
            'name': 'Empty 5 Gallon Bottle',
            'available': emptyStock,
            'entered': emptyBottleQty,
            'shortage': emptyBottleQty - emptyStock,
          });
        }
      }

      for (var item in loadingList) {
        int enteredQty = int.tryParse(item.controller.text.trim()) ?? 0;
        if (enteredQty > 0) {
          QuerySnapshot productQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(exeId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: item.productId)
              .get();
          session.trackRead("STOCKS/$exeId/PRODUCTS", item.productId,
              productQuery.docs.length);

          int availableStock = 0;
          if (productQuery.docs.isNotEmpty) {
            availableStock = productQuery.docs.first.get("STOCK") ?? 0;
          }

          if (enteredQty > availableStock) {
            stockErrors.add({
              'name': item.productName,
              'available': availableStock,
              'entered': enteredQty,
              'shortage': enteredQty - availableStock,
            });
          }
        }
      }

      if (stockErrors.isNotEmpty) {
        isValidating = false;
        Navigator.of(context, rootNavigator: true).pop();
        notifyListeners();
        showStockErrorDialog(context, stockErrors);
        return false;
      }
      isValidating = false;
      notifyListeners();
      return true;
    } catch (e) {
      session.trackError(e.toString());
      print("Error in validateAllStocksBeforeContinue: $e");
      return true;
    } finally {
      session.end();
    }
  }

  void showStockErrorDialog(
      BuildContext context, List<Map<String, dynamic>> errors) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: Colors.red, size: 30),
            const SizedBox(width: 10),
            Text(
              'Stock Shortage!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade700,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Following items have insufficient stock:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 15),
              ...errors.map((error) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          error['name'],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Available:',
                                style: TextStyle(
                                    fontSize: 13, color: Colors.black54)),
                            Text('${error['available']}',
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Entered:',
                                style: TextStyle(
                                    fontSize: 13, color: Colors.black54)),
                            Text('${error['entered']}',
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.red)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Shortage:',
                                style: TextStyle(
                                    fontSize: 13, color: Colors.black54)),
                            Text('${error['shortage']}',
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red.shade700)),
                          ],
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF008ED0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, bool> hasShownStockWarning = {};
  Timer? stockCheckTimer;
  Future<void> checkBottleStockRealTime(
      String bottleType, String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkBottleStockRealTime',
    );
    try {
      String warningKey = "${bottleType}_$enteredQuantity";

      if (hasShownStockWarning[warningKey] == true) {
        session.end();
        return;
      }

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) {
        session.end();
        return;
      }

      int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQuantity <= 0) {
        session.end();
        return;
      }

      // await loadCurrentStaffDetails();
      final prefs = await SharedPreferences.getInstance();

      String? loginUserId = prefs.getString('userId');
      QuerySnapshot driverQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: loginUserId)
          .get();
      session.trackRead(
          "STOCKS", "query-driver-$loginUserId", driverQuery.docs.length);

      if (driverQuery.docs.isEmpty) {
        session.end();
        return;
      }

      String driverId = driverQuery.docs.first.id;

      DocumentSnapshot driverDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(driverId)
          .get();
      session.trackRead("STOCKS", driverId);

      Map<String, dynamic>? driverData =
          driverDoc.data() as Map<String, dynamic>?;

      int currentStock = 0;
      String bottleName = "";

      if (bottleType == "FILLED") {
        currentStock = driverData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Filled 5 Gallon Bottle";
      } else if (bottleType == "EMPTY") {
        currentStock = driverData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Empty 5 Gallon Bottle";
      }

      if (currentStock < requestedQuantity) {
        hasShownStockWarning[warningKey] = true;

        Timer(const Duration(seconds: 5), () {
          hasShownStockWarning.remove(warningKey);
        });

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Bottle Stock Warning!\n"
                "Item: $bottleName\n"
                "Current Stock: $currentStock\n"
                "Requested Quantity: $requestedQuantity\n",
                style: const TextStyle(fontSize: 14),
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error in checkBottleStockRealTime: $e");
    } finally {
      session.end();
    }
  }

  Future<void> checkProductStockRealTime(String productId, String productName,
      String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkProductStockRealTime',
      customTag: productId,
    );
    try {
      String warningKey = "${productId}_$enteredQuantity";
      if (hasShownStockWarning[warningKey] == true) {
        session.end();
        return;
      }

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) {
        session.end();
        return;
      }

      int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQuantity <= 0) {
        session.end();
        return;
      }

      final prefs = await SharedPreferences.getInstance();

      String? loginUserId = prefs.getString('userId');
      QuerySnapshot driverQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: loginUserId)
          .get();
      session.trackRead(
          "STOCKS", "query-driver-$loginUserId", driverQuery.docs.length);

      if (driverQuery.docs.isEmpty) {
        session.end();
        return;
      }

      String driverId = driverQuery.docs.first.id;

      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(driverId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead(
          "STOCKS/$driverId/PRODUCTS", productId, productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> productData =
            productQuery.docs.first.data() as Map<String, dynamic>;
        int currentStock = productData["STOCK"] ?? 0;

        if (currentStock < requestedQuantity) {
          hasShownStockWarning[warningKey] = true;
          Timer(const Duration(seconds: 5), () {
            hasShownStockWarning.remove(warningKey);
          });

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Stock Warning!\n"
                  "Product: $productName\n"
                  "Current Stock: $currentStock\n"
                  "Requested Quantity: $requestedQuantity\n",
                  style: const TextStyle(fontSize: 14),
                ),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 4),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error in checkProductStockRealTime: $e");
    } finally {
      session.end();
    }
  }

  Future<String?> getUnifiedRouteId(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('routeId');
    if (list != null && list.isNotEmpty) return list.first;

    final single = prefs.getString('routeId');
    if (single != null && single.isNotEmpty) return single;

    showWarningSnackBar(context, '⚠️ Route ID not found in preferences');
    return null;
  }

  Future<String> getJobRole() async {
    final prefs = await SharedPreferences.getInstance();
    String? jobRole = prefs.getString('job_role');
    print('$jobRole FKRJ FR ');
    return jobRole.toString().toUpperCase();
  }

  /// damage stock checking ...........
  Future<bool> validateDamageStockBeforeSubmit(
    BuildContext context,
    String staffId,
    int totalFilledCount,
    int totalEmptyCount,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateDamageStockBeforeSubmit',
      customTag: staffId,
    );
    try {
      List<Map<String, dynamic>> stockErrors = [];

      DocumentSnapshot staffStockDoc =
          await db.collection("STOCKS").doc(staffId).get();
      session.trackRead("STOCKS", staffId);

      if (!staffStockDoc.exists) {
        return true;
      }

      Map<String, dynamic>? staffStockData =
          staffStockDoc.data() as Map<String, dynamic>?;

      if (totalFilledCount > 0) {
        int availableFilledStock =
            staffStockData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (totalFilledCount > availableFilledStock) {
          stockErrors.add({
            'name': 'Filled 5 Gallon Bottle',
            'available': availableFilledStock,
            'entered': totalFilledCount,
            'shortage': totalFilledCount - availableFilledStock,
          });
        }
      }

      if (totalEmptyCount > 0) {
        int availableEmptyStock =
            staffStockData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (totalEmptyCount > availableEmptyStock) {
          stockErrors.add({
            'name': 'Empty 5 Gallon Bottle',
            'available': availableEmptyStock,
            'entered': totalEmptyCount,
            'shortage': totalEmptyCount - availableEmptyStock,
          });
        }
      }

      if (stockErrors.isNotEmpty) {
        Navigator.of(context, rootNavigator: true).pop();
        showStockErrorDialog(context, stockErrors);
        return false;
      }

      return true;
    } catch (e) {
      session.trackError(e.toString());
      print("Error in validateDamageStockBeforeSubmit: $e");
      return true;
    } finally {
      session.end();
    }
  }

  /// fetch bottle price ,,,,,,,
  double regionWaterPrice = 0.0;
  Future<void> fetchWaterPriceByRegion({String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchWaterPriceByRegion',
      customTag: regionName,
    );
    try {
      print("Fetching water price for region...");
      String? targetRegion = regionName;

      if (targetRegion == null || targetRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        targetRegion = prefs.getString('region');
      }

      print("Target Region: $targetRegion");
      DocumentSnapshot regionPriceDoc =
          await db.collection("FIVE_GALLON_BOTTLE").doc(targetRegion).get();
      session.trackRead("FIVE_GALLON_BOTTLE", targetRegion ?? "");

      if (regionPriceDoc.exists) {
        Map<String, dynamic>? data =
            regionPriceDoc.data() as Map<String, dynamic>?;

        double waterPriceVal = (data?["WATER_PRICE"] ?? 0).toDouble();
        regionWaterPrice = waterPriceVal;
        waterPrice = waterPriceVal;

        double bottlePrice = (data?["BOTTLE_PRICE"] ?? 0).toDouble();
        fiveGallonBottlePrice = bottlePrice;

        enquiryCustomerWaterPriceCt.text = waterPriceVal.toString();
        notifyListeners();
      } else {
        enquiryCustomerWaterPriceCt.clear();
        fiveGallonBottlePrice = 0.0;
        waterPrice = 0.0;
        notifyListeners();
      }
      print(
          "Fetched water price for region $regionName: $regionWaterPrice, bottle price: $fiveGallonBottlePrice");
      print(
          "Fetched water price for region controller .... $regionName: $enquiryCustomerWaterPriceCt");
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching water price: $e");
      enquiryCustomerWaterPriceCt.clear();
      fiveGallonBottlePrice = 0.0;
      waterPrice = 0.0;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  bool isPriceValid() {
    double enteredPrice =
        double.tryParse(enquiryCustomerWaterPriceCt.text) ?? 0.0;

    // Check 5 Gallon Price - restore original behavior (>=)
    if (enteredPrice < regionWaterPrice) {
      return false;
    }

    // Check Pet Bottle Prices and FOC if applicable
    if (isPetBottleCustomer || petBottleList.any((product) => product.isSelected)) {
      for (var product in petBottleList) {
        if (product.isSelected) {
          // Strict Price check - maintain strict equality
          double fetched = product.fetchedPrice ?? product.price;
          if ((product.price - fetched).abs() > 0.01) {
            return false;
          }

          // FOC check - hide continue button if FOC > 0
          if (product.focCount > 0) {
            return false;
          }
        }
      }
    }

    return true;
  }

  String _previousPrice = "";

  void checkAndResetPrice(BuildContext context, String currentValue) {
    if (currentValue.isNotEmpty) {
      double? enteredPrice = double.tryParse(currentValue);
      double? prevPrice = double.tryParse(_previousPrice);

      if (enteredPrice != null &&
          regionWaterPrice > 0 &&
          enteredPrice > regionWaterPrice &&
          (prevPrice == null || enteredPrice > prevPrice)) {
        enquiryCustomerWaterPriceCt.text = regionWaterPrice.toString();
        enquiryCustomerWaterPriceCt.selection = TextSelection.fromPosition(
          TextPosition(offset: enquiryCustomerWaterPriceCt.text.length),
        );

        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Price automatically set to region price: $regionWaterPrice AED\n'
              'Price cannot be less than $regionWaterPrice AED',
            ),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }

    _previousPrice = enquiryCustomerWaterPriceCt.text;
  }

  ///fetch assigned tasks

  List<CustomerCareTaskClass> pendingCustomerCareList = [];
  List<CustomerCareTaskClass> filteredPendingCustomerCareList = [];
  bool pendingPhoneOrdersLoading = false;
  Future fetchCustomerTask(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerTask',
      customTag: staffId,
    );
    pendingPhoneOrdersLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    print("Searching for staffId: $staffId");
    print("Searching for regionId: $regionId");

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      QuerySnapshot snapshot1 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "OTHERCALL",
            "TICKET",
            "SERVICE_REQUEST",
            "NEW_CONNECTION",
            "SHIFT_LOCATION",
            "ENQUIRY",
          ])
          .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-assigned-$staffId",
          snapshot1.docs.length);

      QuerySnapshot snapshot2 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other",
            "LostAdjustment",
          ])
          .where("ADDED_BY", isEqualTo: "Salesman")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-salesman-$regionId",
          snapshot2.docs.length);

      QuerySnapshot snapshot3 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE',
              whereIn: ["LostAdjustment", "CancelAgreement", "LostAgreement"])
          .where("ADDED_BY",
              arrayContainsAny: ["Salesman", "Sales Executive", "Driver"])
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead(
          "CUSTOMER_CARE_LOGS", "query-lost-$regionId", snapshot3.docs.length);

      QuerySnapshot snapshot4 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other",
            "LostAdjustment",
          ])
          .where("ADDED_BY", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead(
          "CUSTOMER_CARE_LOGS", "query-se-$regionId", snapshot4.docs.length);

      QuerySnapshot snapshot5 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('ASSIGNED_REGION_ID', isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-assigned-region-$regionId",
          snapshot5.docs.length);

      pendingCustomerCareList.clear();
      filteredPendingCustomerCareList.clear();

      List<QueryDocumentSnapshot> allDocs = [
        ...snapshot1.docs,
        ...snapshot2.docs,
        ...snapshot3.docs,
        ...snapshot4.docs,
        ...snapshot5.docs,
      ];

      for (var doc in allDocs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['CALL_TYPE'] == 'LostAdjustment' ||
              data['CALL_TYPE'] == 'LostAgreement') {
            if (data['DOC_ID'] is List && (data['DOC_ID'] as List).isNotEmpty) {
              List<String> docIds = List<String>.from(data['DOC_ID']);

              String? ltDocId;
              try {
                ltDocId = docIds.firstWhere((id) => id.startsWith('Lt'));
              } catch (e) {
                ltDocId = null;
              }

              if (ltDocId != null && ltDocId.isNotEmpty) {
                try {
                  DocumentSnapshot ltDoc = await db
                      .collection("CUSTOMER_CARE_LOGS")
                      .doc(ltDocId)
                      .get();
                  session.trackRead("CUSTOMER_CARE_LOGS", ltDocId);

                  if (ltDoc.exists) {
                    Map<String, dynamic> ltData =
                        ltDoc.data() as Map<String, dynamic>;

                    if (data['CALL_TYPE'] == 'LostAgreement') {
                      data['PRODUCTS'] = ltData['PRODUCTS'] ?? {};
                      data['FIVE_GALLON_BOTTLE'] = ltData['FIVE_GALLON_BOTTLE'];
                    } else if (data['CALL_TYPE'] == 'LostAdjustment') {
                      data['LOST_PRODUCTS'] = ltData['LOST_PRODUCTS'] ?? {};
                    }
                  }
                } catch (fetchError) {
                  print("Error fetching Lt document: $fetchError");
                }
              }
            }
          }

          CustomerCareTaskClass customerCareTask =
              CustomerCareTaskClass.fromJson(data);
          pendingCustomerCareList.add(customerCareTask);
        } catch (docError) {
          print("Error processing document ${doc.id}: $docError");
          continue;
        }
      }

      // for (var doc in allDocs) {
      //   try {
      //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      //     CustomerCareTaskClass customerCareTask =
      //         CustomerCareTaskClass.fromJson(data);
      //     pendingCustomerCareList.add(customerCareTask);
      //   } catch (docError) {
      //     print("Error processing document ${doc.id}: $docError");
      //     continue;
      //   }
      // }

      filteredPendingCustomerCareList = List.from(pendingCustomerCareList);
      print("Total fetched: ${filteredPendingCustomerCareList.length}");
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching tasks: $e");
    } finally {
      pendingPhoneOrdersLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future fetchCustomerTaskCompleted(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerTaskCompleted',
      customTag: staffId,
    );
    pendingPhoneOrdersLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    print("Searching for staffId: $staffId");
    print("Searching for regionId: $regionId");

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      QuerySnapshot snapshot1 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "OTHERCALL",
            "TICKET",
            "SERVICE_REQUEST",
            "NEW_CONNECTION",
            "SHIFT_LOCATION",
            "ENQUIRY",
          ])
          .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-assigned-comp-$staffId",
          snapshot1.docs.length);

      QuerySnapshot snapshot2 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other"
          ])
          .where("ADDED_BY", isEqualTo: "Salesman")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-salesman-comp-$regionId",
          snapshot2.docs.length);

      QuerySnapshot snapshot3 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other"
          ])
          .where("ADDED_BY", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
          .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
          .where('CREATED_AT', isLessThanOrEqualTo: endDate)
          .orderBy("CREATED_AT", descending: true)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", "query-se-comp-$regionId",
          snapshot3.docs.length);

      pendingCustomerCareList.clear();
      filteredPendingCustomerCareList.clear();

      List<QueryDocumentSnapshot> allDocs = [
        ...snapshot1.docs,
        ...snapshot2.docs,
        ...snapshot3.docs
      ];

      for (var doc in allDocs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          CustomerCareTaskClass customerCareTask =
              CustomerCareTaskClass.fromJson(data);
          pendingCustomerCareList.add(customerCareTask);
        } catch (docError) {
          print("Error processing document ${doc.id}: $docError");
          continue;
        }
      }

      filteredPendingCustomerCareList = List.from(pendingCustomerCareList);
      print("Total fetched: ${filteredPendingCustomerCareList.length}");
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching tasks: $e");
    } finally {
      pendingPhoneOrdersLoading = false;
      notifyListeners();
      session.end();
    }
  }

  ///fetch edit data
  Future<void> fetchEditEnquiryData(String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchEditEnquiryData',
      customTag: enquiryId,
    );
    try {
      isEnquiryLoading = true;
      currentEnquiryId = enquiryId;
      notifyListeners();

      final doc = await FirebaseFirestore.instance
          .collection(
              'CUSTOMER_CARE_LOGS') // Usually enquiries are here until converted
          .doc(enquiryId)
          .get();
      session.trackRead("CUSTOMER_CARE_LOGS", enquiryId);

      if (!doc.exists) {
        debugPrint("Enquiry document not found: $enquiryId");
        return;
      }

      final data = doc.data()!;
      _assignEditDataToControllers(data);

      // If already converted to customer, you might want to fetch from CUSTOMERS too
      // Optional secondary fetch if needed
    } catch (e) {
      session.trackError(e.toString());
      debugPrint('Edit fetch failed: $e');
    } finally {
      isEnquiryLoading = false;
      notifyListeners();
      session.end();
    }
  }

  void _assignEditDataToControllers(Map<String, dynamic> data) {
    // === Company / Customer Name ===
    enquiryCustomerNameCt.text =
        data['COMPANY_NAME'] ?? data['CUSTOMER_NAME'] ?? '';

    // === Credit & Existing Customer Flags ===
    isCreditCustomer =
        (data['CREDIT_CUSTOMER'] == 'YES' || data['CREDIT_CUSTOMER'] == true);
    isExistingCustomer = (data['EXISTING_CUSTOMER'] == 'YES' ||
        data['EXISTING_CUSTOMER'] == true);

    // === Primary & Alternate Phone Numbers ===
    final List<String> phoneNumbers =
        List<String>.from(data['CUSTOMER_PHONE_NUMBERS'] ?? []);
    customerPhoneControllers.clear();
    alternateCountryCodes.clear();
    alternateCountryCodesISO.clear();
    if (phoneNumbers.isNotEmpty) {
      for (int i = 0; i < phoneNumbers.length; i++) {
        var parsed = parsePhoneNumber(phoneNumbers[i]);
        if (i == 0) {
          primaryCountryCode = parsed['dialCode']!;
          primaryCountryCodeISO = parsed['codeISO']!;
          customerPhoneControllers
              .add(TextEditingController(text: parsed['number']!));
        } else {
          alternateCountryCodes.add(parsed['dialCode']!);
          alternateCountryCodesISO.add(parsed['codeISO']!);
          customerPhoneControllers
              .add(TextEditingController(text: parsed['number']!));
        }
      }
    } else {
      customerPhoneControllers.add(TextEditingController()); // At least one
    }

    // === WhatsApp Number ===
    final String whatsapp =
        data['CUSTOMER_WHATSAP'] ?? data['WHATSAPP_NUMBER'] ?? '';
    if (whatsapp.isNotEmpty) {
      var parsed = parsePhoneNumber(whatsapp);
      whatsAppCountryCode = parsed['dialCode']!;
      whatsAppCountryCodeISO = parsed['codeISO']!;
      enquiryCustomerWhatsappCt.text = parsed['number']!;
    } else {
      enquiryCustomerWhatsappCt.clear();
    }
    // Determine if "Same as Primary" should be checked
    isSameAsMobile = (whatsapp.isNotEmpty &&
        phoneNumbers.isNotEmpty &&
        whatsapp == phoneNumbers[0]);

    // === Email ===
    enquiryCustomerEmailCt.text = data['EMAIL_ID'] ?? data['EMAIL'] ?? '';

    // === Authority (Contact Person) ===
    enquiryCustomerAuthorityNameCt.text = data['AUTHORITY_NAME'] ?? '';
    enquiryCustomerDesignationCt.text = data['DESIGNATION'] ?? '';
    enquiryCustomerStaffPhoneCt.text =
        data['AUTHORITY_NUMBER'] ?? data['STAFF_PHONE'] ?? '';

    // === TR Number ===
    enquiryTrnNumberController.text =
        data['TRN_NUMBER'] ?? data['TR_NUMBER'] ?? '';

    // === Location & Building ===
    enquiryCustomerLocationCt.text = data['LOCATION'] ?? '';
    selectedRoute = data['ROUTE_NUMBER'] ?? data['ROUTE'] ?? '';

    enquiryCustomerBuildingNameCt.text = data['BUILDING_NAME'] ?? '';
    enquiryCustomerBuildingNumberCt.text =
        (data['BUILDING_NUMBER']?.toString() ?? '');
    enquiryCustomerFloorCt.text = data['FLOOR'] ?? '';
    enquiryCustomerRoomNumberCt.text = data['ROOM_NUMBER'] ?? '';

    // === Delivery Day ===
    if (data['DELIVERY_DAY'] is List) {
      selectedDeliveryDays = List<String>.from(data['DELIVERY_DAY']);
      enquiryCustomerDeliveryDayCt.text = selectedDeliveryDays.join(', ');
    } else {
      enquiryCustomerDeliveryDayCt.text =
          data['DELIVERY_DAY']?.toString() ?? '';
      selectedDeliveryDays = enquiryCustomerDeliveryDayCt.text.isNotEmpty
          ? enquiryCustomerDeliveryDayCt.text
              .split(', ')
              .map((e) => e.trim())
              .toList()
          : [];
    }

    // === Building Location (Map) ===
    enquiryCustomerBuildingLocationCt.text =
        data['BUILDING_LOCATION'] ?? data['ADDRESS'] ?? '';
    enquiryCustomerStreetCt.text = data['STREET_NAME'] ?? '';
    enquiryCustomerMainRoadCt.text = data['MAIN_ROAD'] ?? '';
    enquiryCustomerLandmarkCt.text =
        data['LAND_MARK'] ?? data['LANDMARK'] ?? '';
    selectedCustomerCategory = data["CUSTOMER_CATEGORY"] == "Residence"
        ? "Residence Customer"
        : data["CUSTOMER_CATEGORY"] == "shop"
            ? "Shop"
            : data["CUSTOMER_CATEGORY"] ?? '';

    // === Credit Customer Fields ===
    if (isCreditCustomer) {
      enquiryCustomerCreditLimitCt.text =
          (data['CREDIT_LIMIT']?.toString() ?? '');
      paymentMode = data['PAYMENT_MODE'] ?? 'Cash'; // default fallback
      paymentTerm = data['PAYMENT_TERM'] ?? 'Immediate'; // default fallback
    }

    // VAT Type (Including/Excluding) ===
    // customerVatType = (data['VAT_TYPE'] == 'EXCLUDING') ? 'EXCLUDING' : 'INCLUDING';

    // === Required Bottles & Price (for New Enquiry) ===
    enquiryCustomerRequiredBottleCt.text =
        (data['REQUIRED_BOTTLES']?.toString() ?? '');
    enquiryCustomerFOCBottleCt.text = (data['FOC_BOTTLES']?.toString() ?? '0');

    // === Follow Up Date ===
    final followUpTimestamp = data['FOLLOW_UP_DATE'];
    if (followUpTimestamp != null) {
      final date = (followUpTimestamp is Timestamp)
          ? followUpTimestamp.toDate()
          : DateTime.parse(followUpTimestamp.toString());
      enquiryCustomerFollowUpDateCt.text =
          DateFormat('dd-MM-yyyy').format(date);
    }

    // === Do Not Disturb ===
    enquiryDndStatus =
        data['DND_STATUS'] == true || data['DND_STATUS'] == 'YES';

    // === Remarks ===
    enquiryCustomerRemarkCt.text = data['REMARKS'] ?? '';

    // === Current Supplier Info ===
    enquiryCustomerCurrentSupplierCt.text = data['CURRENT_SUPPLIER'] ?? '';
    enquiryCustomerCurrentPrizeCt.text =
        (data['CURRENT_PRICE']?.toString() ?? '');
    enquiryCustomerCurrentWeeklyConsumptionCt.text =
        (data['WEEKLY_CONSUMPTION']?.toString() ?? '');
    enquiryCustomerWaterPriceCt.text =
        (data['CUSTOMER_PRICE']?.toString() ?? '');

    // === Existing Customer Specific Fields (if applicable) ===
    if (isExistingCustomer) {
      existingDepositCt.text = (data['DEPOSIT']?.toString() ?? '');
      existingFacilityCt.text = (data['FACILITY']?.toString() ?? '');

      // // Accessories list (if stored as list of maps)
      // final List<dynamic>? accessories = data['ACCESSORIES'];
      // if (accessories != null) {
      //   existingAccessoriesList.clear();
      //   for (var acc in accessories) {
      //     existingAccessoriesList.add(ExistingAccessory(
      //       productName: acc['NAME'] ?? '',
      //       productSaleQuantity: TextEditingController(text: acc['SALE']?.toString() ?? ''),
      //       productFacilityQuantity: TextEditingController(text: acc['FACILITY']?.toString() ?? ''),
      //     ));
      //   }
      // }
    }

    // Trigger price validation check if needed
    fetchBottlePriceCalculation(enquiryCustomerRequiredBottleCt.text);

    notifyListeners();
  }

  List<SelectedCouponModel> selectedCouponsList = [];

  void removeSelectedCoupon(int index) {
    if (index >= 0 && index < selectedCoupons.length) {
      selectedCoupons.removeAt(index);
      notifyListeners();
    } else {
      print("⚠️ removeSelectedCoupon: Invalid index $index");
    }
  }

  double get totalCouponAmount {
    return selectedCouponsList.fold(
        0.0, (sum, c) => sum + (c.leafPrice * c.redeemedCount));
  }

  List<SelectedCouponModel> selectedCoupons = [];

  void clearSelectedCouponsList() {
    selectedCoupons.clear();
    notifyListeners();
  }

  void addSelectedCoupon(SelectedCouponModel model) {
    selectedCoupons
        .removeWhere((c) => c.couponId == model.couponId); // merge logic
    selectedCoupons.add(model);
    notifyListeners();
  }

  void clearSelectedCoupons() {
    selectedCoupons.clear();
    notifyListeners();
  }

  ///
  bool isEditFOC = false;

  void setFoc(
    String foc,
  ) {
    enquiryCustomerFOCBottleCt.text = foc.isNotEmpty ? foc : '';

    notifyListeners();
  }

  void toggleFOCEdit(
    bool value,
  ) {
    isEditFOC = value;

    notifyListeners();
  }

  bool isSavingFOC = false;
  Future<void> saveFocBottleDetails({
    required BuildContext context,
    required String userId,
    required String userName,
    required String userPhone,
    required String customerId,
    required String enquiryId,
    int? initialFoc,
    int? initialMfoc,
    double? initialPrice,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'saveFocBottleDetails',
      customTag: 'cust-$customerId-enq-$enquiryId',
    );
    if (customerId.isEmpty) {
      print("Error: customerId is empty");
      session.end();
      return;
    }

    try {
      isSavingFOC = true;
      notifyListeners();
      print("saaaaaaaaaaaaaaaaaaaaaaaaaa");
      int newFoc = int.tryParse(enquiryCustomerFOCBottleCt.text) ?? 0;
      int newMfoc = int.tryParse(enquiryCustomerMarketingFOCBottleCt.text) ?? 0;
      double newPrice =
          double.tryParse(enquiryCustomerPriceUpdateRequestCt.text) ?? 0;

      final customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead("CUSTOMERS", customerId);
      final c = customerDoc.data() ?? {};

      // Shared map builder for repeated fields
      Map<String, dynamic> buildBaseMap(int bottles, String remarks) {
        return {
          "REQUEST_FROM": "EXTRA_FOC",
          "NUMBER_OF_BOTTLES": bottles,
          "ENQUIRY_ID": enquiryId,
          "CUSTOMER_ID": customerId,
          "CUSTOMER_CODE": c["CUSTOMER_CODE"] ?? "",
          "STATUS": "PENDING",
          "ADDED_DATE": DateTime.now(),
          "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
          "ADDED_BY": userId,
          "ADDED_BY_NAME": userName,
          "ADDED_BY_PHONE": userPhone,
          "REMARKS": remarks,

          // ---- ADDING FULL CUSTOMER DETAILS ----
          "CUSTOMER_NAME": c["CUSTOMER_NAME"] ?? "",
          "CUSTOMER_PHONE": c["CUSTOMER_PHONE"] ?? "",
          "CUSTOMER_PHONE_NUMBERS": c["CUSTOMER_PHONE_NUMBERS"] ?? [],
          "CUSTOMER_CATEGORY": c["CUSTOMER_CATEGORY"] ?? "",
          "CUSTOMER_PRICE": c["CUSTOMER_PRICE"] ?? 0,
          "CUSTOMER_TAX_CATEGORY": c["CUSTOMER_TAX_CATEGORY"] ?? "",
          "CUSTOMER_WHATSAP": c["CUSTOMER_WHATSAP"] ?? "",
          "CUSTOMER_WHATSAPP_NUMBERS": c["CUSTOMER_WHATSAPP_NUMBERS"] ?? [],
          "CUSTOMER_STATUS": c["CUSTOMER_STATUS"] ?? "",
          "CUSTOMER_BACHELOR": c["CUSTOMER_BACHELOR"] ?? "",
          "CUSTOMER_EXISTING_CUSTOMER": c["CUSTOMER_EXISTING_CUSTOMER"] ?? "",

          "REGION": c["REGION"] ?? "",
          "REGION_ID": c["REGION_ID"] ?? "",
          "ROUTE_NUMBER": c["ROUTE_NUMBER"] ?? "",
          "ROUTE_ID": c["ROUTE_ID"] ?? "",
          "DELIVERY_DAY": c["DELIVERY_DAY"] ?? "",

          "BUILDING_ID": c["BUILDING_ID"] ?? "",
          "BUILDING_NAME": c["BUILDING_NAME"] ?? "",
          "BUILDING_NAME_SEARCH": c["BUILDING_NAME_SEARCH"] ?? "",
          "BUILDING_NUMBER": c["BUILDING_NUMBER"] ?? "",
          "BUILDING_LOCATION": c["BUILDING_LOCATION"] ?? "",
          "BUILDING_LOCATION_LOWERCASE": c["BUILDING_LOCATION_LOWERCASE"] ?? "",

          "ROOM_NUMBER": c["ROOM_NUMBER"] ?? "",
          "FLOOR": c["FLOOR"] ?? "",
          "LAND_MARK": c["LAND_MARK"] ?? "",
          "MAIN_ROAD": c["MAIN_ROAD"] ?? "",
          "LOCATION": c["LOCATION"] ?? "",
          "LOCATION_LOWERCASE": c["LOCATION_LOWERCASE"] ?? "",
          "LATITUDE": c["LATITUDE"] ?? 0,
          "LONGITUDE": c["LONGITUDE"] ?? 0,
          "STREET_NAME": c["STREET_NAME"] ?? "",

          "CREDIT_CUSTOMER": c["CREDIT_CUSTOMER"] ?? "",
          "APPROVED_CREDIT_CUSTOMER": c["APPROVED_CREDIT_CUSTOMER"] ?? "",
          "CURRENT_PRICE": c["CURRENT_PRICE"] ?? 0,
          "CURRENT_SUPPLIER": c["CURRENT_SUPPLIER"] ?? "",
          "CURRENT_SUPPLIER_ID": c["CURRENT_SUPPLIER_ID"] ?? "",
          "CURRENT_WEEKLY_CONSUMPTION": c["CURRENT_WEEKLY_CONSUMPTION"] ?? 0,
          "WEEKLY_CONSUMPTION": c["WEEKLY_CONSUMPTION"] ?? "",

          "DND_STATUS": c["DND_STATUS"] ?? "",
          "SAME_AS_MOBILE": c["SAME_AS_MOBILE"] ?? false,
          "VACATION_STATUS": c["VACATION_STATUS"] ?? "",
          "URGENT_ORDER": c["URGENT_ORDER"] ?? false,

          "ENQUIRY_STATUS": c["ENQUIRY_STATUS"] ?? "",
          "ENQUIRY_DATE": c["ENQUIRY_DATE"] ?? "",
          "FOLLOW_UP_DATE": c["FOLLOW_UP_DATE"] ?? "",
          "FOLLOW_UP_DATE_MILLIS": c["FOLLOW_UP_DATE_MILLIS"] ?? "",
          "SALE_DATE": c["SALE_DATE"] ?? "",
          "SALE_DATE_MILLI": c["SALE_DATE_MILLI"] ?? 0,
          "WHATSAPP_NUMBER": c["WHATSAPP_NUMBER"] ?? '',
        };
      }

      /// 1️⃣ SAVE FOC REQUEST -------------------------------------
      if (initialFoc == null || newFoc != initialFoc) {
        final focUpdateMap = buildBaseMap(newFoc, c["REMARKS"] ?? "");
        String key = "FR${DateTime.now().millisecondsSinceEpoch}";
        await db.collection("FOC_REQUESTS").doc(key).set(focUpdateMap);
        session.trackWrite("FOC_REQUESTS", key);
        print("✅ FOC request sent $key");
      }

      /// 2️⃣ SAVE MARKETING FOC REQUEST ---------------------------
      if (initialMfoc == null || newMfoc != initialMfoc) {
        final mfocUpdateMap = buildBaseMap(newMfoc, watchmanFocRemarkCt.text);
        mfocUpdateMap["REQUEST_FROM"] = "EXTRA_MFOC";
        String key = "MFOC${DateTime.now().millisecondsSinceEpoch}";
        await db
            .collection("MARKETING_FOC_REQUESTS")
            .doc(key)
            .set(mfocUpdateMap);
        session.trackWrite("MARKETING_FOC_REQUESTS", key);
        print("✅ Marketing FOC request sent $key");
      }

      /// 3️⃣ PRICE UPDATE -----------------------------------------
      if (initialPrice == null || newPrice != initialPrice) {
        String key = "PR${DateTime.now().millisecondsSinceEpoch}";
        await db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(key).set({
          "CUSTOMER_ID": customerId,
          "CUSTOMER_CODE": c["CUSTOMER_CODE"] ?? "",
          "ENQUIRY_ID": enquiryId,
          "DISCOUNT_PRICE": newPrice,
          "APPROVAL_STATUS": "PENDING",
          "REGION_ID": c["REGION_ID"] ?? "",
          "ADDED_DATE": DateTime.now(),
          "ADDED_BY_DATE": DateTime.now(),
          "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
          "ADDED_BY": userId,
          "ADDED_BY_NAME": userName,
          "DOC_ID": key,
          "REQUEST_TYPE": "NORMAL",
          "CUSTOMER_NAME": c["CUSTOMER_NAME"] ?? "",
          "CUSTOMER_PHONE": c["CUSTOMER_PHONE"] ?? "",
          "CUSTOMER_PHONE_NUMBERS": c["CUSTOMER_PHONE_NUMBERS"] ?? [],
          "CUSTOMER_CATEGORY": c["CUSTOMER_CATEGORY"] ?? "",
          "CUSTOMER_PRICE": c["CUSTOMER_PRICE"] ?? 0,
          "CUSTOMER_TAX_CATEGORY": c["CUSTOMER_TAX_CATEGORY"] ?? "",
          "CUSTOMER_WHATSAP": c["CUSTOMER_WHATSAP"] ?? "",
          "CUSTOMER_WHATSAPP_NUMBERS": c["CUSTOMER_WHATSAPP_NUMBERS"] ?? [],
          "CUSTOMER_STATUS": c["CUSTOMER_STATUS"] ?? "",
          "CUSTOMER_BACHELOR": c["CUSTOMER_BACHELOR"] ?? "",
          "CUSTOMER_EXISTING_CUSTOMER": c["CUSTOMER_EXISTING_CUSTOMER"] ?? "",
          "REGION": c["REGION"] ?? "",
          "ROUTE_NUMBER": c["ROUTE_NUMBER"] ?? "",
          "ROUTE_ID": c["ROUTE_ID"] ?? "",
          "DELIVERY_DAY": c["DELIVERY_DAY"] ?? "",
          "BUILDING_ID": c["BUILDING_ID"] ?? "",
          "BUILDING_NAME": c["BUILDING_NAME"] ?? "",
          "BUILDING_NAME_SEARCH": c["BUILDING_NAME_SEARCH"] ?? "",
          "BUILDING_NUMBER": c["BUILDING_NUMBER"] ?? "",
          "BUILDING_LOCATION": c["BUILDING_LOCATION"] ?? "",
          "BUILDING_LOCATION_LOWERCASE": c["BUILDING_LOCATION_LOWERCASE"] ?? "",
          "ROOM_NUMBER": c["ROOM_NUMBER"] ?? "",
          "FLOOR": c["FLOOR"] ?? "",
          "LAND_MARK": c["LAND_MARK"] ?? "",
          "MAIN_ROAD": c["MAIN_ROAD"] ?? "",
          "LOCATION": c["LOCATION"] ?? "",
          "LOCATION_LOWERCASE": c["LOCATION_LOWERCASE"] ?? "",
          "LATITUDE": c["LATITUDE"] ?? 0,
          "LONGITUDE": c["LONGITUDE"] ?? 0,
          "STREET_NAME": c["STREET_NAME"] ?? "",
          "CREDIT_CUSTOMER": c["CREDIT_CUSTOMER"] ?? "",
          "APPROVED_CREDIT_CUSTOMER": c["APPROVED_CREDIT_CUSTOMER"] ?? "",
          "CURRENT_PRICE": c["CURRENT_PRICE"] ?? 0,
          "CURRENT_SUPPLIER": c["CURRENT_SUPPLIER"] ?? "",
          "CURRENT_SUPPLIER_ID": c["CURRENT_SUPPLIER_ID"] ?? "",
          "CURRENT_WEEKLY_CONSUMPTION": c["CURRENT_WEEKLY_CONSUMPTION"] ?? 0,
          "WEEKLY_CONSUMPTION": c["WEEKLY_CONSUMPTION"] ?? "",
          "DND_STATUS": c["DND_STATUS"] ?? "",
          "SAME_AS_MOBILE": c["SAME_AS_MOBILE"] ?? false,
          "VACATION_STATUS": c["VACATION_STATUS"] ?? "",
          "URGENT_ORDER": c["URGENT_ORDER"] ?? false,
          "ENQUIRY_STATUS": c["ENQUIRY_STATUS"] ?? "",
          "ENQUIRY_DATE": c["ENQUIRY_DATE"] ?? "",
          "FOLLOW_UP_DATE": c["FOLLOW_UP_DATE"] ?? "",
          "FOLLOW_UP_DATE_MILLIS": c["FOLLOW_UP_DATE_MILLIS"] ?? "",
          "SALE_DATE": c["SALE_DATE"] ?? "",
          "SALE_DATE_MILLI": c["SALE_DATE_MILLI"] ?? 0,
          "WHATSAPP_NUMBER": c["WHATSAPP_NUMBER"] ?? '',
        }, SetOptions(merge: true));
        session.trackWrite("WATER_PRICE_DISCOUNT_APPROVALS", key);
        print("✅ Price discount request sent");
      }

      getCustomerDetailsFromCustomers(customerId);
      fetchFocRequestStatus(customerId);
      fetchMarketingFocRequestStatus(customerId);

      if (enquiryId.isNotEmpty) {
        fetchPriceApprovalStatus(customerId, enquiryId);
      } else {
        fetchPriceApprovalStatus(customerId, customerId);
      }

      isFocRequestSuccess = true;
      isEditFOC = false;
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("❌ SAVE FOC DETAILS FAILED: $e");
      isFocRequestSuccess = false;
      notifyListeners();
      rethrow;
    } finally {
      isSavingFOC = false;
      notifyListeners();
      session.end();
    }
  }

  /// Executive coupon approve .............

  List<TransferModel> executiveCouponPendingList = [];
  List<TransferModel> executiveCouponApprovedList = [];
  List<TransferModel> executiveCouponRejectedList = [];
  bool isLoadingExecutiveCouponPending = false;
  bool isLoadingExecutiveCouponApproved = false;
  bool isLoadingExecutiveCouponRejected = false;
  Future<void> getExecutivePendingCoupons(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutivePendingCoupons',
      customTag: executiveId,
    );
    if (isLoadingExecutiveCouponPending) {
      session.end();
      return;
    }
    isLoadingExecutiveCouponPending = true;
    notifyListeners();

    try {
      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead(
          "STOCK_TRANSFER", "query-pending-$executiveId", snapshot.docs.length);

      executiveCouponPendingList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        executiveCouponPendingList.add(transfer);
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching executive pending coupons: $e");
    } finally {
      isLoadingExecutiveCouponPending = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> getExecutiveApprovedCoupons(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutiveApprovedCoupons',
      customTag: executiveId,
    );
    if (isLoadingExecutiveCouponApproved) {
      session.end();
      return;
    }
    isLoadingExecutiveCouponApproved = true;
    notifyListeners();

    try {
      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead("STOCK_TRANSFER", "query-approved-$executiveId",
          snapshot.docs.length);

      executiveCouponApprovedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        executiveCouponApprovedList.add(transfer);
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching executive approved coupons: $e");
    } finally {
      isLoadingExecutiveCouponApproved = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> getExecutiveRejectedCoupons(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExecutiveRejectedCoupons',
      customTag: executiveId,
    );
    if (isLoadingExecutiveCouponRejected) {
      session.end();
      return;
    }
    isLoadingExecutiveCouponRejected = true;
    notifyListeners();

    try {
      DateTime day = DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Rejected")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead("STOCK_TRANSFER", "query-rejected-$executiveId",
          snapshot.docs.length);

      executiveCouponRejectedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        executiveCouponRejectedList.add(transfer);
      }
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching executive rejected coupons: $e");
    } finally {
      isLoadingExecutiveCouponRejected = false;
      notifyListeners();
      session.end();
    }
  }

  // Future<void> approveExecutiveCouponTransfer(
  //   BuildContext context,
  //   TransferModel transfer,
  //   String currentExecutiveId,
  // )
  // async {
  //   bool? confirm = await showDialog<bool>(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: const Text('Confirm Approval'),
  //         content: const Text(
  //             'Are you sure you want to approve this coupon transfer?'),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(false),
  //             child: const Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(true),
  //             child: const Text('OK'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  //
  //   if (confirm != true) return;
  //
  //   try {
  //     showDialog(
  //       context: context,
  //       barrierDismissible: false,
  //       builder: (context) {
  //         return Center(
  //           child: Image.asset('assets/loading.gif', scale: 4.5),
  //         );
  //       },
  //     );
  //
  //     await FirebaseFirestore.instance
  //         .collection('STOCK_TRANSFER')
  //         .doc(transfer.id)
  //         .set({
  //       'TRANSFER_STATUS': 'Approved',
  //       'APPROVED_BY': currentExecutiveId,
  //       'APPROVED_DATE': FieldValue.serverTimestamp(),
  //     }, SetOptions(merge: true));
  //
  //     String cashierId = transfer.addedBy!;
  //
  //     await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(cashierId)
  //         .collection('STOCK_TRANSFER')
  //         .doc(transfer.id)
  //         .set({
  //       'TRANSFER_STATUS': 'Approved',
  //       'APPROVED_BY': currentExecutiveId,
  //       'APPROVED_DATE': FieldValue.serverTimestamp(),
  //     }, SetOptions(merge: true));
  //
  //     await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(currentExecutiveId)
  //         .collection('STOCK_TRANSFER')
  //         .doc(transfer.id)
  //         .set({
  //       'TRANSFER_STATUS': 'Approved',
  //       'APPROVED_BY': currentExecutiveId,
  //       'APPROVED_DATE': FieldValue.serverTimestamp(),
  //     }, SetOptions(merge: true));
  //
  //     final stockBatch = FirebaseFirestore.instance.batch();
  //
  //     await updateCashierStockForExecutive(
  //       stockBatch,
  //       cashierId,
  //       transfer.regionId!,
  //       transfer.coupons as List,
  //     );
  //
  //     await updateExecutiveStock(
  //       stockBatch,
  //       currentExecutiveId,
  //       transfer.regionId!,
  //       transfer.coupons as List,
  //     );
  //
  //     await stockBatch.commit();
  //     Navigator.of(context).pop();
  //     executiveCouponPendingList.removeWhere((t) => t.id == transfer.id);
  //     transfer.transferStatus = 'Approved';
  //     transfer.approvedBy = currentExecutiveId;
  //     executiveCouponApprovedList.insert(0, transfer);
  //
  //     notifyListeners();
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Coupon transfer approved successfully'),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //   } catch (e) {
  //     Navigator.of(context).pop();
  //     print("Error approving transfer: $e");
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Error: ${e.toString()}')),
  //     );
  //   }
  // }

  Future<void> approveExecutiveCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentExecutiveId,
  ) async {
    print(
        "[approveExecutiveCouponTransfer] STEP 1 - dialog shown transferId=${transfer.id} currentExecutiveId=$currentExecutiveId");

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Approval'),
          content: const Text(
              'Are you sure you want to approve this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    print(
        "[approveExecutiveCouponTransfer] STEP 2 - user confirm=$confirm transferId=${transfer.id}");

    if (confirm != true) {
      print(
          "[approveExecutiveCouponTransfer] STEP 2 - user cancelled transferId=${transfer.id}");
      return;
    }

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Center(
            child: Image.asset('assets/loading.gif', scale: 4.5),
          );
        },
      );

      print(
          "[approveExecutiveCouponTransfer] STEP 3 - calling backend API transferId=${transfer.id} currentExecutiveId=$currentExecutiveId url=$backendUrl/api/approve-executive-coupon-transfer");

      final response = await http.post(
        Uri.parse('$backendUrl/api/approve-executive-coupon-transfer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'transferId': transfer.id,
          'currentExecutiveId': currentExecutiveId,
        }),
      );

      print(
          "[approveExecutiveCouponTransfer] STEP 4 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        print(
            "[approveExecutiveCouponTransfer] STEP 5 - SUCCESS transferId=${transfer.id} currentExecutiveId=$currentExecutiveId");

        Navigator.of(context).pop();
        executiveCouponPendingList.removeWhere((t) => t.id == transfer.id);
        transfer.transferStatus = 'Approved';
        transfer.approvedBy = currentExecutiveId;
        executiveCouponApprovedList.insert(0, transfer);

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Coupon transfer approved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print(
            "[approveExecutiveCouponTransfer] STEP 5 - BACKEND RETURNED FAILURE transferId=${transfer.id} message=${responseData['message']} error=${responseData['error']}");

        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Error: ${responseData['message'] ?? 'Approval failed'}')),
        );
      }
    } catch (e) {
      print(
          "[approveExecutiveCouponTransfer] STEP X - EXCEPTION transferId=${transfer.id} currentExecutiveId=$currentExecutiveId error=$e");

      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<void> rejectExecutiveCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentExecutiveId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'rejectExecutiveCouponTransfer',
      customTag: transfer.id,
    );
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Rejection'),
          content: const Text(
              'Are you sure you want to reject this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (confirm != true) {
      session.end();
      return;
    }

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Center(
            child: Image.asset('assets/loading.gif', scale: 4.5),
          );
        },
      );

      await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentExecutiveId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite("STOCK_TRANSFER", transfer.id);

      String cashierId = transfer.addedBy!;
      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(cashierId)
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentExecutiveId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite("STOCKS/$cashierId/STOCK_TRANSFER", transfer.id);

      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(currentExecutiveId)
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentExecutiveId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      session.trackWrite(
          "STOCKS/$currentExecutiveId/STOCK_TRANSFER", transfer.id);

      Navigator.of(context).pop();

      executiveCouponPendingList.removeWhere((t) => t.id == transfer.id);
      transfer.transferStatus = 'Rejected';
      executiveCouponRejectedList.insert(0, transfer);

      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Coupon transfer rejected'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      session.trackError(e.toString());
      Navigator.of(context).pop();
      print("Error rejecting transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      session.end();
    }
  }

  // Future<void> updateCashierStockForExecutive(
  //   WriteBatch batch,
  //   String cashierId,
  //   String regionId,
  //   List coupons,
  // )
  // async {
  //   final receivedSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_CASHIER_ID', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .get();
  //
  //   final loadingSentSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('ADDED_BY', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'LOADING')
  //       .get();
  //
  //   final unloadingBackSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('ADDED_BY', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'UNLOADING')
  //       .get();
  //
  //   Map<String, int> receivedTotals = {};
  //   Map<String, int> loadingSentTotals = {};
  //   Map<String, int> unloadingReceivedTotals = {};
  //
  //   for (var doc in receivedSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         receivedTotals[couponId] = (receivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in loadingSentSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         loadingSentTotals[couponId] =
  //             (loadingSentTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in unloadingBackSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         unloadingReceivedTotals[couponId] =
  //             (unloadingReceivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var coupon in coupons) {
  //     String couponId = coupon['couponId'] ?? '';
  //     int totalReceived = receivedTotals[couponId] ?? 0;
  //     int totalSent = loadingSentTotals[couponId] ?? 0;
  //     int totalUnloadReceived = unloadingReceivedTotals[couponId] ?? 0;
  //
  //     int currentStock = totalReceived + totalUnloadReceived - totalSent;
  //
  //     final stockDoc = FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(cashierId)
  //         .collection('PRODUCTS')
  //         .doc(couponId);
  //
  //     batch.set(
  //       stockDoc,
  //       {
  //         'STOCK': currentStock,
  //         'LAST_UPDATE': FieldValue.serverTimestamp(),
  //       },
  //       SetOptions(merge: true),
  //     );
  //   }
  // }
  //
  // Future<void> updateExecutiveStock(
  //   WriteBatch batch,
  //   String executiveId,
  //   String regionId,
  //   List coupons,
  // )
  // async {
  //   final loadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: executiveId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'LOADING')
  //       .get();
  //
  //   final unloadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: executiveId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'UNLOADING')
  //       .get();
  //
  //   Map<String, int> receivedTotals = {};
  //   Map<String, int> unloadingTotals = {};
  //
  //   for (var doc in loadingSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         receivedTotals[couponId] = (receivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in unloadingSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         unloadingTotals[couponId] =
  //             (unloadingTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   final billsSnapshot = await FirebaseFirestore.instance
  //       .collection('BILLS')
  //       .where('ADDED_BY_ID', isEqualTo: executiveId)
  //       .where('BILL_TYPE', isEqualTo: 'SALE')
  //       .where('COUPON_BOOK', isEqualTo: 'YES')
  //       .get();
  //
  //   Map<String, int> soldTotals = {};
  //   for (var billDoc in billsSnapshot.docs) {
  //     Map<String, dynamic> billData = billDoc.data();
  //     if (billData.containsKey('COUPON_DATA') &&
  //         billData['COUPON_DATA'] != null) {
  //       Map<String, dynamic> couponData =
  //           billData['COUPON_DATA'] as Map<String, dynamic>;
  //       couponData.forEach((couponName, couponDetails) {
  //         if (couponDetails is Map) {
  //           String couponId =
  //               couponDetails['COUPON_ID'] ?? couponDetails['PRODUCT_ID'] ?? '';
  //           int quantity = couponDetails['QUANTITY'] ?? 0;
  //           if (couponId.isNotEmpty && quantity > 0) {
  //             soldTotals[couponId] = (soldTotals[couponId] ?? 0) + quantity;
  //           }
  //         }
  //       });
  //     }
  //   }
  //
  //   for (var coupon in coupons) {
  //     String couponId = coupon['couponId'] ?? '';
  //     int totalReceived = receivedTotals[couponId] ?? 0;
  //     int totalUnloaded = unloadingTotals[couponId] ?? 0;
  //     int totalSold = soldTotals[couponId] ?? 0;
  //
  //     int finalStock = totalReceived - totalUnloaded - totalSold;
  //
  //     final stockDoc = FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(executiveId)
  //         .collection('PRODUCTS')
  //         .doc(couponId);
  //
  //     batch.set(
  //       stockDoc,
  //       {
  //         'STOCK': finalStock,
  //         'LAST_UPDATE': FieldValue.serverTimestamp(),
  //       },
  //       SetOptions(merge: true),
  //     );
  //   }
  // }

  Future<void> updateCashierStockForExecutive(
    String cashierId,
    String regionId,
    List coupons,
  ) async {
    print(
        "[updateCashierStockForExecutive] STEP 1 - calling backend cashierId=$cashierId regionId=$regionId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-cashier-stock'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'cashierId': cashierId,
          'regionId': regionId,
          'coupons': coupons,
        }),
      );

      print(
          "[updateCashierStockForExecutive] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print(
            "[updateCashierStockForExecutive] STEP 3 - SUCCESS cashierId=$cashierId");
      } else {
        print(
            "[updateCashierStockForExecutive] STEP 3 - FAILED cashierId=$cashierId error=${responseData['error']}");
      }
    } catch (e) {
      print(
          "[updateCashierStockForExecutive] STEP X - EXCEPTION cashierId=$cashierId error=$e");
    }
  }

  // ================= updateExecutiveStock =================
  Future<void> updateExecutiveStock(
    String executiveId,
    String regionId,
    List coupons,
  ) async {
    print(
        "[updateExecutiveStock] STEP 1 - calling backend executiveId=$executiveId regionId=$regionId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-executive-stock'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'executiveId': executiveId,
          'regionId': regionId,
          'coupons': coupons,
        }),
      );

      print(
          "[updateExecutiveStock] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print(
            "[updateExecutiveStock] STEP 3 - SUCCESS executiveId=$executiveId");
      } else {
        print(
            "[updateExecutiveStock] STEP 3 - FAILED executiveId=$executiveId error=${responseData['error']}");
      }
    } catch (e) {
      print(
          "[updateExecutiveStock] STEP X - EXCEPTION executiveId=$executiveId error=$e");
    }
  }

  /// EXECUTIVE COUPON REPORT ..................

  DateTime? executiveSelectedReportDate;
  String executiveSelectedReportCoupon = 'All';
  List<Map<String, dynamic>> executiveReportCouponList = [];
  List<Map<String, dynamic>> executiveAllReportData = [];
  List<Map<String, dynamic>> executiveFilteredReportData = [];
  bool isExecutiveLoadingReport = false;
  void selectExecutiveReportDate(DateTime date) {
    executiveSelectedReportDate = date;
    notifyListeners();
  }

  void selectExecutiveReportCoupon(String couponId) {
    executiveSelectedReportCoupon = couponId;
    notifyListeners();
  }

  Future<void> fetchExecutiveCouponReport(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutiveCouponReport',
      customTag: executiveId,
    );
    if (isExecutiveLoadingReport) {
      session.end();
      return;
    }

    isExecutiveLoadingReport = true;
    notifyListeners();

    try {
      DateTime targetDate = executiveSelectedReportDate ?? DateTime.now();
      String startDate =
          "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TO_STAFF_ID', isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead("STOCK_TRANSFER", "query-coupon-report-$executiveId",
          snapshot.docs.length);

      executiveAllReportData.clear();
      Set<String> couponIds = {};

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List coupons = data['COUPONS'] ?? [];
        DateTime displayDate = DateTime.now();
        if (data['ADDED_DATE'] is String) {
          displayDate = DateTime.tryParse(data['ADDED_DATE']) ?? DateTime.now();
        } else if (data['ADDED_DATE'] is Timestamp) {
          displayDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }
        for (var coupon in coupons) {
          couponIds.add(coupon['couponId']);

          executiveAllReportData.add({
            'date': DateFormat('dd/MM/yyyy').format(displayDate),
            'time': DateFormat('hh:mm a').format(displayDate),
            'from': data['ADDED_BY_NAME'] ?? 'Cashier',
            'count': coupon['quantity'],
            'couponId': coupon['couponId'],
            'couponName': coupon['couponName'],
          });
        }
      }

      executiveReportCouponList.clear();

      if (couponIds.isNotEmpty) {
        List<Future<DocumentSnapshot>> futures = [];
        for (String couponId in couponIds) {
          futures.add(db.collection('COUPONS').doc(couponId).get());
          session.trackRead("COUPONS", couponId);
        }

        List<DocumentSnapshot> couponDocs = await Future.wait(futures);

        for (var couponDoc in couponDocs) {
          if (couponDoc.exists) {
            Map<String, dynamic> couponData =
                couponDoc.data() as Map<String, dynamic>;
            executiveReportCouponList.add({
              'couponId': couponDoc.id,
              'name': couponData['NAME'] ?? '',
            });
          }
        }
      }

      filterExecutiveReportData();
    } catch (e) {
      session.trackError(e.toString());
      print('Error fetching executive report: $e');
    } finally {
      isExecutiveLoadingReport = false;
      notifyListeners();
      session.end();
    }
  }

  void filterExecutiveReportData() {
    executiveFilteredReportData = executiveAllReportData.where((data) {
      bool couponMatch = executiveSelectedReportCoupon == 'All' ||
          data['couponId'] == executiveSelectedReportCoupon;

      return couponMatch;
    }).toList();

    notifyListeners();
  }

  List<CouponItem> staffCoupons = [];
  Future<void> getStaffCoupons(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStaffCoupons',
      customTag: staffId,
    );
    try {
      QuerySnapshot productsSnapshot = await db
          .collection("STOCKS")
          .doc(staffId)
          .collection("PRODUCTS")
          .get();
      session.trackRead(
          "STOCKS/$staffId/PRODUCTS", "all", productsSnapshot.docs.length);

      staffCoupons.clear();

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          if (productData.containsKey('COUPON_ID') &&
              productData['COUPON_ID'] != null &&
              productData['COUPON_ID'].toString().isNotEmpty) {
            CouponItem couponItem = CouponItem.fromMap(productData);
            staffCoupons.add(couponItem);
          }
        } catch (e) {
          print("Error parsing coupon: $e");
        }
      }

      print("Fetched ${staffCoupons.length} coupons for staff: $staffId");
      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching staff coupons: $e");
    } finally {
      session.end();
    }
  }

  DateTime getFormattedDateTime(dynamic firestoreDate) {
    try {
      if (firestoreDate is DateTime) {
        return firestoreDate;
      } else if (firestoreDate is Timestamp) {
        return firestoreDate.toDate();
      } else if (firestoreDate is int) {
        return DateTime.fromMillisecondsSinceEpoch(firestoreDate);
      } else if (firestoreDate is String && firestoreDate.isNotEmpty) {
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

  int _getMonthNumber(String monthName) {
    final months = {
      'January': 1,
      'February': 2,
      'March': 3,
      'April': 4,
      'May': 5,
      'June': 6,
      'July': 7,
      'August': 8,
      'September': 9,
      'October': 10,
      'November': 11,
      'December': 12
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

  void validateAndSetPetBottleFoc(ProductModel product, String value) {
    if (value.isEmpty) {
      product.focCount = 0;
      product.focController.text = "";
    } else {
      int? count = int.tryParse(value);
      if (count != null && count >= 0) {
        if (product.focController.text != product.focCount.toString()) {
          product.focApprovalStatus = 'PENDING';
        }
        product.focCount = count;
      } else {
        product.focController.text = product.focCount.toString();
      }
    }
    notifyListeners();
  }

  Future<int> checkPetBottleStock(String productId, String selectedId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkPetBottleStock',
      customTag: 'product-$productId-staff-$selectedId',
    );
    try {
      print("checkPetBottleStock........." + selectedId);

      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(selectedId)
          .collection('PRODUCTS')
          .doc(productId)
          .get();
      session.trackRead("STOCKS/$selectedId/PRODUCTS", productId);

      if (!stockDoc.exists) return 0;

      int stock = stockDoc.data()?['STOCK'] ?? 0;
      print("Stock for $productId: $stock");

      return stock;
    } catch (e) {
      session.trackError(e.toString());
      print("Stock check error: $e");
      return 0;
    } finally {
      session.end();
    }
  }

  void startQRScanningProcessForCouponNew(
      List<CouponDetailsModel> productsList) {
    if (_isShowingQRDialog) return;
    _selectedCouponForQR.clear();

    for (var coupon in productsList) {
      if (coupon.isSelected && checkCouponHasQRProduct(coupon)) {
        int purchasedQty = coupon.selectedQuantity;
        int scannedQty = _localSerialNumbers
            .where((serial) => serial.productName == coupon.couponName)
            .length;
        // print("📋 all localSerialNumbers:");
        for (var s in _localSerialNumbers) {
          print("   - ${s.productName}");
        }
        print("🔢 purchasedQty: $purchasedQty");
        print("✅ scannedQty: $scannedQty");
        print("⏳ remainingToScan: ${purchasedQty - scannedQty}");
        int remainingToScan = purchasedQty - scannedQty;
        print("🎫 couponName: ${coupon.couponName}");
        print("🔢 purchasedQty: $purchasedQty");
        print("✅ scannedQty: $scannedQty");
        print("⏳ remainingToScan: $remainingToScan");
        if (remainingToScan > 0) {
          for (int i = 0; i < remainingToScan; i++) {
            _selectedCouponForQR.add(coupon);
          }
        }
      }
    }

    _currentQRIndex = 0;
    if (_selectedCouponForQR.isNotEmpty) {
      _singleQRProduct = _selectedCouponForQR.first;
      _singleQRQuantity = _selectedCouponForQR.length;
      _singleQRIndex = 0;
      _isShowingQRDialog = true;
      notifyListeners();
    }
  }

  bool checkCouponHasQRProduct(CouponDetailsModel coupon) {
    print("🎫 checking coupon: ${coupon.couponName}");
    print("🎫 couponProducts: ${coupon.couponProducts}");

    // if (!coupon.couponName.contains('J Coupon- 28+Cooler (AED 375)')) {
    //   print("❌ not J coupon");
    //   return false;
    // }
    // print("✅ is J coupon");

    List<String> qrRequiredProducts = [
      "Fresh Hot & Cool Dispenser",
    ];
    for (var product in coupon.couponProducts.values) {
      final name = product['NAME']?.toString() ?? '';
      print("📦 product name in couponProducts: $name");
      if (qrRequiredProducts.contains(name)) {
        print("✅ QR required product found!");
        return true;
      }
    }
    // print("❌ no QR product found in couponProducts");
    return false;
  }

  void clearLocalSerialNumbersForProduct(String productId) {
    _localSerialNumbers.removeWhere((serial) => serial.productId == productId);
    notifyListeners();
  }

  void clearLocalSerialNumbersForCoupon(String couponName) {
    _localSerialNumbers
        .removeWhere((serial) => serial.productName == couponName);
  }

  void cancelAllQRProcessForCouponNew() {
    _localSerialNumbers
        .removeWhere((serial) => serial.productCategory == "COUPON");
    _singleQRSerialData
        .removeWhere((serial) => serial.productCategory == "COUPON");
    _multiQRSerialData
        .removeWhere((serial) => serial.productCategory == "COUPON");
    _singleQRSerials.clear();
    _selectedCouponForQR.clear();
    _isShowingQRDialog = false;
    _isShowingSingleQRDialog = false;
    _currentQRIndex = 0;
    _singleQRIndex = 0;
    serialNumberController.clear();
    print("🗑️ cleared all coupon QR data");
    notifyListeners();
  }

  String filledFiveGallonId = '';
  String emptyFiveGallonId = '';

  Future<void> fetchBottleProductIds() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBottleProductIds',
    );
    try {
      // Filled Five Gallon Bottle — exact name match
      final filledSnap = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
          .limit(1)
          .get();
      session.trackRead(
          "PRODUCTS", "filled-five-gallon", filledSnap.docs.length);

      if (filledSnap.docs.isNotEmpty) {
        filledFiveGallonId = filledSnap.docs.first.data()['PRODUCT_ID'] ?? '';
      } else {
        filledFiveGallonId = '';
        print(
            "⚠️ WARNING: 'Filled Five Gallon Bottle' product not found in PRODUCTS collection");
      }

      // Empty Five Gallon Bottle — exact name match
      final emptySnap = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_NAME', isEqualTo: 'Empty Five Gallon Bottle')
          .limit(1)
          .get();
      session.trackRead("PRODUCTS", "empty-five-gallon", emptySnap.docs.length);

      if (emptySnap.docs.isNotEmpty) {
        emptyFiveGallonId = emptySnap.docs.first.data()['PRODUCT_ID'] ?? '';
      } else {
        emptyFiveGallonId = '';
        print(
            "⚠️ WARNING: 'Empty Five Gallon Bottle' product not found in PRODUCTS collection");
      }

      print(
          "✅ Bottle IDs fetched — Filled: $filledFiveGallonId, Empty: $emptyFiveGallonId");
    } catch (e) {
      session.trackError(e.toString());
      print("Error fetching bottle product IDs: $e");
    } finally {
      session.end();
    }
  }

  List<String> routeListForRegion = [];
  void fetchRoutesByRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
      customTag: regionName,
    );
    try {
      final snapshot = await db
          .collection('ROUTES')
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead(
          "ROUTES", "query-region-$regionName", snapshot.docs.length);
      routeListForRegion = [];
      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final name = doc.data()['ROUTE_NO'] as String?;
          if (name != null && name.isNotEmpty) {
            routeListForRegion.add(name);
          }
        }
        notifyListeners();
      }
    } catch (e) {
      session.trackError(e.toString());
      routeListForRegion = ['Route'];
    } finally {
      session.end();
    }
  }

  List<String> salesmanByRegionList = [];

  Future<void> fetchSalesmanByRegion(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesmanByRegion',
      customTag: regionId,
    );
    salesmanByRegionList.clear();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead(
          "STAFF_DETAILS", "query-region-$regionId", snapshot.docs.length);

      for (var doc in snapshot.docs) {
        salesmanByRegionList.add(doc['STAFF_NAME'] ?? '');
      }

      notifyListeners();
    } catch (e) {
      session.trackError(e.toString());
      rethrow;
    } finally {
      session.end();
    }
  }

  List<SalesReportModelForSe> salesByOnlineList = [];
  List<SalesReportModelForSe> filterSalesByOnlineList = [];
  List<Map<String, dynamic>> aggregatedOnlineProductsList = [];
  bool isLoadingOnlinePayments = false;
  TextEditingController salesByOnlineDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  double totalOnlinePayments = 0;
  int totalOnlinePaymentsCount = 0;

  Future<void> fetchSalesByOnlineForSalesman(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      print("🟡 [ONLINE DEBUG] fetchSalesByOnlineForSalesman CALLED"); // ★ NEW
      print("🟡 [ONLINE DEBUG] userId = $userId"); // ★ NEW
      print("🟡 [ONLINE DEBUG] startDate = $startDate"); // ★ NEW
      print("🟡 [ONLINE DEBUG] endDate = $endDate"); // ★ NEW

      aggregatedOnlineProductsList.clear();
      isLoadingOnlinePayments = true;
      notifyListeners();

      filterSalesByOnlineList.clear();
      salesByOnlineList.clear();
      totalOnlinePayments = 0;
      totalOnlinePaymentsCount = 0;

      String startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      print("🟡 [ONLINE DEBUG] startDateStr = $startDateStr"); // ★ NEW
      print("🟡 [ONLINE DEBUG] endDateStr = $endDateStr"); // ★ NEW

      final salesAmount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('BANK_AMOUNT'))
          .get();

      totalOnlinePayments = salesAmount.getSum('BANK_AMOUNT') ?? 0;
      print(
          "🟡 [ONLINE DEBUG] totalOnlinePayments = $totalOnlinePayments"); // ★ NEW

      final salesCount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("BANK_AMOUNT", isGreaterThan: 0)
          .count()
          .get();

      totalOnlinePaymentsCount = salesCount.count ?? 0;
      print(
          "🟡 [ONLINE DEBUG] totalOnlinePaymentsCount = $totalOnlinePaymentsCount"); // ★ NEW
      notifyListeners();

      // ★ NEW — no-date-filter check, just userId + BANK_AMOUNT>0, to isolate if date range is the problem
      final debugCheck = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("BANK_AMOUNT", isGreaterThan: 0)
          .get();
      print(
          "🟡 [ONLINE DEBUG] docs with BANK_AMOUNT>0 for this user (NO date filter) = ${debugCheck.docs.length}");
      for (var d in debugCheck.docs) {
        print(
            "🟡 [ONLINE DEBUG]   doc=${d.id} ADDED_BY_DATE=${d.data()['ADDED_BY_DATE']} BANK_AMOUNT=${d.data()['BANK_AMOUNT']}");
      }

      final snapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("BANK_AMOUNT", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      print(
          "🟡 [ONLINE DEBUG] final snapshot docs.length = ${snapshot.docs.length}"); // ★ NEW

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          salesByOnlineList.add(SalesReportModelForSe.fromMap(map));
        }
        filterSalesByOnlineList = List.from(salesByOnlineList);
      }
    } catch (e, stack) {
      print("🔴 [ONLINE DEBUG] ERROR: $e"); // ★ CHANGED — visible error
      print("🔴 [ONLINE DEBUG] STACK: $stack"); // ★ NEW
    } finally {
      isLoadingOnlinePayments = false;
      notifyListeners();
    }
  }
}

class Region {
  final String regionId;
  final String regionName;

  Region({
    required this.regionId,
    required this.regionName,
  });
}

class UpdateButtonState {
  static bool isProcessing = false;
}

extension TakeLast on String {
  String takeLast(int n) => length <= n ? this : substring(length - n);
}
