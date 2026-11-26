import 'package:riviere/Services/firestore_logger.dart';
import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:riviere/Models/dsrRemarksModel.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Sales Executive/models/customerDetailsModel.dart';
import '../modalClass/cancelledDSRModelForSalemanager.dart';
import '../modalClass/deliveryOrdelModel.dart';
import '../modalClass/discountPriceModel.dart';
import '../modalClass/discountProductModelClass.dart';
import '../modalClass/modalClass.dart';
import '../modalClass/serviceAgreementModelForSalesManager.dart';
import '../modelsScreen/percentage_Model.dart';
import '../views/homeScreen.dart/assignedToMe_Screen.dart';
import '../views/homeScreen.dart/salesManager_Alert_Screen.dart';

class SalesManagerHomeScreenProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  bool? isSubmitButtonClicked;
  void submitButtonClick() {
    isSubmitButtonClicked = true;
    notifyListeners();
  }

  List<bool> isSubmitButtonClickedList = List.filled(5, false);

  DateTime? selectedDateForHome;
  void updateSelectedDate(DateTime date) {
    selectedDateForHome = date;
    notifyListeners();
  }

  String dsrClearanceTabHome = "Pending";
  void updateDsrClearanceHome(String item) {
    dsrClearanceTabHome = item;
    dsrClearReqControllers();
    notifyListeners();
  }

  String discountPriceStatus = "Pending";
  updateDiscountPrice(String status) {
    discountPriceStatus = status;
    notifyListeners();
  }

  //discount price overview sins
  bool _discountPriceOverViewVisible = false;
  bool get discountPriceOverViewVisible => _discountPriceOverViewVisible;

  void toggleDiscountPriceOverViewVisible() {
    _discountPriceOverViewVisible = !_discountPriceOverViewVisible;
    notifyListeners();
  }

  // Stores APPROVAL_STATUS for each today's discount-price doc (for overview counts)
  List<String> discountPriceOverViewList = [];

  /// Fetches discount-price records for the overview count banner.
  /// Uses the same date range that is currently active in the list view:
  ///   - Water price  → dpFromDateTime / dpToDateTime
  ///   - Pet bottle   → pbFromDateTime / pbToDateTime
  /// Falls back to today when no date filter is set.
  Future<void> fetchDiscountPriceOverView() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDiscountPriceOverView',
    );
    try {
      discountPriceOverViewList.clear();
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      log("Region id for discount price overview: $regionId");

      if (regionId == null || regionId.isEmpty) return;

      final DateTime now = DateTime.now();
      final DateTime todayStart = DateTime(now.year, now.month, now.day);

      DateTime startDate;
      DateTime endDate;

      if (_selectedDiscountPriceType == 'PET_BOTTLE') {
        // Use the pet-bottle date filter (same as petBottleDiscountPriceList.dart uses)
        final DateTime fromDt = pbFromDateTime ?? todayStart;
        final DateTime toDt = pbToDateTime ??
            DateTime(fromDt.year, fromDt.month, fromDt.day, 23, 59, 59);
        startDate = DateTime(fromDt.year, fromDt.month, fromDt.day);
        endDate = DateTime(toDt.year, toDt.month, toDt.day, 23, 59, 59);
        print("🔍 Fetching PetBottle Discounts...");
        print("Start: $startDate");
        print("End: $endDate");
        print("Region ID: $regionId");
        log("Pet bottle date range: $startDate - $endDate");

        final snapshot = await db
            .collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead("PETBOTTLE_PRICE_DISCOUNT_APPROVALS",
            "REGION_ID=$regionId,startDate=$startDate,endDate=$endDate",snapshot.size);
        print("📊 Total documents fetched: ${snapshot.docs.length}");
        for (var doc in snapshot.docs) {
          final data = doc.data();
          // APPROVAL_STATUS is per-product inside the PRODUCTS map,
          // not at the document level (mirrors PetBottleDiscountModel.fromMap)
          final productsMap = Map<String, dynamic>.from(data['PRODUCTS'] ?? {});
          for (var productEntry in productsMap.values) {
            final productData = Map<String, dynamic>.from(productEntry);
            final String status =
                (productData['APPROVAL_STATUS'] as String? ?? 'PENDING')
                    .toUpperCase();
            log("Pet bottle product status: $status");
            discountPriceOverViewList.add(status);
          }
        }
      } else {
        // Use the water-price date filter (same as discountPriceList.dart uses)
        final DateTime fromDt = dpFromDateTime ?? todayStart;
        final DateTime toDt = dpToDateTime != null && dpToDate.isNotEmpty
            ? dpToDateTime!
            : DateTime(fromDt.year, fromDt.month, fromDt.day, 23, 59, 59);
        startDate = DateTime(fromDt.year, fromDt.month, fromDt.day);
        endDate = DateTime(toDt.year, toDt.month, toDt.day, 23, 59, 59);

        log("Water price date range: $startDate - $endDate");

        final snapshot = await db
            .collection('WATER_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead("WATER_PRICE_DISCOUNT_APPROVALS",
            "REGION_ID=$regionId,startDate=$startDate,endDate=$endDate",snapshot.size);

        for (var doc in snapshot.docs) {
          print(
              "Processing water price doc: ${doc.id} with data: ${doc.data()}");
          final data = doc.data();
          final String status =
              (data['APPROVAL_STATUS'] as String? ?? 'PENDING').toUpperCase();
          log("Water price status: $status and ${data['APPROVAL_STATUS']}");
          discountPriceOverViewList.add(status);
        }
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching discount price overview: $e');
    } finally {
      session.end();
    }
  }

  String _selectedDiscountPriceType = "WATER_PRICE";
  String get selectedDiscountPriceType => _selectedDiscountPriceType;

  void setSelectedDiscountPriceType(String type) {
    _selectedDiscountPriceType = type;
    notifyListeners();
  }

  int _facilityQuantity = 0;

  int get facilityQuantity => _facilityQuantity;

  void incrementFacility() {
    _facilityQuantity++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityQuantity > 0) {
      _facilityQuantity--;
      notifyListeners();
    }
  }

  String _dateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isDateTextVisible = true;

  String get dateValue => _dateValue;
  bool get isDateTextVisible => _isDateTextVisible;

  void updateDateReport(String newDate) {
    _dateValue = newDate;
    notifyListeners();
  }

  void hideDateText() {
    _isDateTextVisible = false;
    notifyListeners();
  }

  void showDateText() {
    _isDateTextVisible = true;
    notifyListeners();
  }

  TextEditingController datePickerController = TextEditingController();
  TextEditingController datePickerControllerSalesByCard =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCredit =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOnlineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOfflineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerClearance = TextEditingController();
  TextEditingController datePickerControllerMaintenanceCharge =
      TextEditingController();
  TextEditingController datePickerControllerShortageCompansation =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCash =
      TextEditingController();
  TextEditingController datePickerControllerCorporateCustomer =
      TextEditingController();
  TextEditingController datePickerControllerCouponsBookSale =
      TextEditingController();

  void updateDate(String date) {
    datePickerController.text = date;
    notifyListeners();
  }

  void updateDateSalesByCard(String date) {
    datePickerControllerSalesByCard.text = date;
    notifyListeners();
  }

  void updateDateSalesByCredit(String date) {
    datePickerControllerSalesByCredit.text = date;
    notifyListeners();
  }

  void updateDateSalesByOnlineCoupon(String date) {
    datePickerControllerSalesByOnlineCoupon.text = date;
    notifyListeners();
  }

  void updateDateSalesByOfflineCoupon(String date) {
    datePickerControllerSalesByOfflineCoupon.text = date;
    notifyListeners();
  }

  void updateDateClearance(String date) {
    datePickerControllerClearance.text = date;
    notifyListeners();
  }

  void updateDateMaintenanceCharge(String date) {
    datePickerControllerMaintenanceCharge.text = date;
    notifyListeners();
  }

  void updateDateShortageCompansation(String date) {
    datePickerControllerShortageCompansation.text = date;
    notifyListeners();
  }

  void updateDateSalesByCash(String date) {
    datePickerControllerSalesByCash.text = date;
    notifyListeners();
  }

  void updateDateCorporateCustomer(String date) {
    datePickerControllerCorporateCustomer.text = date;
    notifyListeners();
  }

  void updateDateCouponsBookSale(String date) {
    datePickerControllerCouponsBookSale.text = date;
    notifyListeners();
  }

  // Map<int, bool> approvalStatus = {};
  Map<String, bool> approvalStatus = {};

  // void toggleApprovalStatus(int index) {
  //   approvalStatus[index] = !(approvalStatus[index] ?? false);
  //   notifyListeners();
  // }
  void toggleApprovalStatus(String documentId) {
    approvalStatus[documentId] = !(approvalStatus[documentId] ?? false);
    notifyListeners();
  }

  // bool getApprovalStatus(int index) {
  //   return approvalStatus[index] ?? false;
  // }
  bool getApprovalStatus(String documentId) {
    return approvalStatus[documentId] ?? false;
  }

  void clearApprovalStatus(String documentId) {
    approvalStatus.remove(documentId);
    notifyListeners();
  }
  // whatsApp Navigation Function

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // phone Navigation

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
  }

  // Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }

// assignRoute selectioln index
  int _selectedIndex = -1;

  int get selectedIndex => _selectedIndex;

  void toggleSelectedIndex(int index) {
    if (_selectedIndex == index) {
      _selectedIndex = -1;
    } else {
      _selectedIndex = index;
    }
    notifyListeners();
  }

  int _selectedIndexSalesManger = 0;

  int get selectedIndexSalesManager => _selectedIndexSalesManger;

  void onItemTapped(int index) {
    _selectedIndexSalesManger = index;
    notifyListeners();
  }

  List<CustomerCareTaskModel> assignedCustomerCaretList = [];
  List<CustomerCareTaskModel> filteredAssignedCustomerList = [];

  bool assignedPendingLoading = false;

  List<CustomerCareTaskClass> pendingCustomerCareList = [];
  List<CustomerCareTaskClass> filteredPendingCustomerCareList = [];
  List<CustomerCareTaskClass> assignedCustomerCareList = [];
  List<CustomerCareTaskClass> filteredAssignedCustomerCareList = [];
  List<CustomerCareTaskClass> completedCustomerCareList = [];
  List<CustomerCareTaskClass> filteredCompletedCustomerCareList = [];
  bool pendingPhoneOrdersLoading = false;
  // Future fetchCustomerTask(String staffId) async {
  //   pendingPhoneOrdersLoading = true;
  //   notifyListeners();
  //
  //   print("Searching for sstsffId: $staffId");
  //
  //   try {
  //     DateTime day = DateTime.now();
  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
  //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //
  //     QuerySnapshot snapshot = await db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('CALL_TYPE', whereIn: [
  //           "OTHERCALL",
  //           "TICKET",
  //           "SERVICE_REQUEST",
  //           "NEW_CONNECTION",
  //           "SHIFT_LOCATION",
  //         ])
  //         .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .orderBy("CREATED_AT", descending: true)
  //         .get();
  //     pendingCustomerCareList.clear();
  //     filteredPendingCustomerCareList.clear();
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var doc in snapshot.docs) {
  //         try {
  //           Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //           CustomerCareTaskClass customerCareTask =
  //               CustomerCareTaskClass.fromJson(data);
  //           pendingCustomerCareList.add(customerCareTask);
  //         } catch (docError) {
  //           print("Error processing document: $docError");
  //         }
  //       }
  //       filteredPendingCustomerCareList = List.from(pendingCustomerCareList);
  //       print("Final List Length: ${filteredPendingCustomerCareList.length}");
  //     } else {
  //       print("No documents found matching the criteria");
  //     }
  //   } catch (e) {
  //     print("Error fetching data from customer care: $e");
  //   } finally {
  //     pendingPhoneOrdersLoading = false;
  //     notifyListeners();
  //   }
  // }
  DateTime? selectedFilterDate;
  TextEditingController dateController = TextEditingController();

  Future<void> selectTaskFilterDate({
    required BuildContext context,
    required String staffId,
    required String status, // "Pending" | "Assigned" | "Completed"
    String? regionId,
  }) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFilterDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    selectedFilterDate = picked;
    dateController.text = DateFormat('E, dd MMM').format(picked);
    notifyListeners();

    if (status == "Pending" || status == "Reassigned") {
      await fetchCustomerTask(staffId, regionIdParam: regionId);
    } else if (status == "Assigned") {
      await fetchCustomerTaskAssigned(staffId, regionIdParam: regionId);
    } else if (status == "Completed") {
      await fetchCustomerTaskCompleted(staffId, regionIdParam: regionId);
    }
  }

  void clearTaskDateFilter(String staffId, String status, {String? regionId}) {
    selectedFilterDate = null;
    dateController.clear();
    notifyListeners();
    if (status == "Pending" || status == "Reassigned") {
      fetchCustomerTask(staffId, regionIdParam: regionId);
    } else if (status == "Assigned") {
      fetchCustomerTaskAssigned(staffId, regionIdParam: regionId);
    } else if (status == "Completed") {
      fetchCustomerTaskCompleted(staffId, regionIdParam: regionId);
    }
  }

  void clearTaskFilters() {
    selectedFilterDate = null;
    dateController.clear();
    notifyListeners();
  }

  void setTodayFilter() {
    selectedFilterDate = DateTime.now();
    dateController.text = DateFormat('E, dd MMM').format(selectedFilterDate!);
    notifyListeners();
  }

  Future fetchCustomerTask(String staffId, {String? regionIdParam}) async {
    pendingPhoneOrdersLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = (regionIdParam != null && regionIdParam.isNotEmpty)
        ? regionIdParam
        : prefs.getString('regionId');

    if (regionId == null || regionId.isEmpty) {
      try {
        DocumentSnapshot staffDoc =
            await db.collection("STAFF").doc(staffId).get();
        if (staffDoc.exists) {
          regionId = staffDoc.get("STAFF_REGION_ID")?.toString();
          if (regionId != null && regionId.isNotEmpty) {
            prefs.setString('regionId', regionId);
          }
        }
      } catch (_) {}
    }

    print("Searching for staffId: $staffId");
    print("Searching for regionId: $regionId");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerTask',
    );
    try {
      QuerySnapshot snapshot1 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "ASSIGNED_STAFF_ID=$staffId",snapshot1.size);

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
            "COMPLAINT",
            "Complaint",
            "Register Complaint",
          ])
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,REGION_ID=$regionId,CALL_TYPE_STATUS=$staffId",snapshot2.size);

      QuerySnapshot snapshot3 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE',
              whereIn: ["LostAdjustment", "CancelAgreement", "LostAgreement"])
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,REGION_ID=$regionId,CALL_TYPE_STATUS=$staffId",snapshot3.size);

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
            "COMPLAINT",
            "Complaint",
            "Register Complaint",
          ])
          .where("ADDED_BY", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,ADDED_BY=$staffId,REGION_ID=$regionId,CALL_TYPE_STATUS=$staffId",snapshot4.size);

      QuerySnapshot snapshot5 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('ASSIGNED_REGION_ID', isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,ASSIGNED_REGION_ID=$staffId,CALL_TYPE_STATUS=$staffId",snapshot5.size);

      QuerySnapshot snapshot6 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other",
            "LostAdjustment",
            "COMPLAINT",
            "Complaint",
            "Register Complaint",
          ])
          .where("ADDED_BY", isEqualTo: "CUSTOMER")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,ADDED_BY=$staffId,REGION_ID=$regionId,CALL_TYPE_STATUS=$staffId",snapshot6.size);

      QuerySnapshot snapshot7 = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', isEqualTo: "SHIFT_LOCATION")
          .where("ADDED_BY", isEqualTo: "CUSTOMER")
          .where("SHIFTED_REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", whereIn: [
            "PENDING",
            "Pending",
          ])
          .get();

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE=$staffId,ADDED_BY=$staffId,SHIFTED_REGION_ID=$staffId,CALL_TYPE_STATUS=$staffId",snapshot7.size);

      // QuerySnapshot snapshot8 = await db
      //     .collection("CUSTOMER_CARE_LOGS")
      //     .where('CALL_TYPE', whereIn: [
      //   "PRODUCT RETURN",
      // ])
      //     .where("ADDED_BY", isEqualTo: "CUSTOMER")
      //     .where("RETURN_STATUS", isEqualTo: "PENDING")
      //     .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
      //     .where('CREATED_AT', isLessThanOrEqualTo: endDate)
      //     .orderBy("CREATED_AT", descending: true)
      //     .get();

      pendingCustomerCareList.clear();
      filteredPendingCustomerCareList.clear();

      final allowedCallTypesForSm = {
        "OTHERCALL",
        "TICKET",
        "SERVICE_REQUEST",
        "NEW_CONNECTION",
        "SHIFT_LOCATION",
        "ENQUIRY",
        "PHONEORDER",
        "NEW CUSTOMER",
        "EXISTING CUSTOMER",
        "EXISTING_CUSTOMER",
        "COMPLAINT",
        "Complaint",
        "Register Complaint",
        "REGISTER COMPLAINT",
      };
      final allowedStatusesForSm = {
        "PENDING",
        "Pending",
        "REASSIGN",
        "ATTENDING",
        "Attending"
      };

      final filteredSnapshot1Docs = snapshot1.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) return false;
        final callType = (data['CALL_TYPE'] ?? '').toString();
        final status = (data['CALL_TYPE_STATUS'] ?? data['STATUS'] ?? '').toString();
        return (allowedCallTypesForSm.contains(callType) || callType.isEmpty) &&
            allowedStatusesForSm.contains(status);
      }).toList();

      bool matchesAddedBy(dynamic raw, List<String> targets) {
        if (raw is List) {
          return raw.any((item) => targets.contains(item.toString()));
        } else if (raw != null) {
          return targets.contains(raw.toString());
        }
        return false;
      }

      final filteredSnapshot2Docs = snapshot2.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        return matchesAddedBy(data?['ADDED_BY'], ["Salesman", "Customer Care"]);
      }).toList();

      final filteredSnapshot3Docs = snapshot3.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        return matchesAddedBy(
            data?['ADDED_BY'], ["Salesman", "Sales Executive", "Driver"]);
      }).toList();

      List<QueryDocumentSnapshot> allDocs = [
        ...filteredSnapshot1Docs,
        ...filteredSnapshot2Docs,
        ...filteredSnapshot3Docs,
        ...snapshot4.docs,
        ...snapshot5.docs,
        ...snapshot6.docs,
        ...snapshot7.docs,
        // ...snapshot8.docs,
      ];

      final Map<String, CustomerCareTaskClass> tempMap = {};

      for (var doc in allDocs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          // Fix: Convert LAND_MARK to String if it's a number
          if (data['LAND_MARK'] != null && data['LAND_MARK'] is! String) {
            data['LAND_MARK'] = data['LAND_MARK'].toString();
          }

          // Exclude PHONEORDER if already assigned to a route
          final callType = (data['CALL_TYPE'] ?? '').toString();
          final assignedTo =
              (data['ASSIGNED_TO'] ?? '').toString().toUpperCase();
          final assignedRoute = (data['ASSIGNED_ROUTE'] ?? '').toString();
          if (callType == 'PHONEORDER' &&
              (assignedTo == 'ROUTE' || assignedRoute.isNotEmpty)) {
            continue;
          }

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

          bool shouldAdd = true;
          if (data['EFFECTIVE_DATE'] != null) {
            DateTime effDate;
            if (data['EFFECTIVE_DATE'] is Timestamp) {
              effDate = (data['EFFECTIVE_DATE'] as Timestamp).toDate();
            } else if (data['EFFECTIVE_DATE'] is String) {
              effDate =
                  DateTime.tryParse(data['EFFECTIVE_DATE']) ?? DateTime.now();
            } else {
              effDate = DateTime.now();
            }
            if (selectedFilterDate != null) {
              if (effDate.year != selectedFilterDate!.year ||
                  effDate.month != selectedFilterDate!.month ||
                  effDate.day != selectedFilterDate!.day) {
                shouldAdd = false;
              }
            } else {
              DateTime now = DateTime.now();
              DateTime endOfToday =
                  DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
              if (effDate.isAfter(endOfToday)) {
                shouldAdd = false;
              }
            }
          } else {
            if (selectedFilterDate != null) {
              DateTime? docDate;
              if (data['CREATED_AT'] != null) {
                var createdAt = data['CREATED_AT'];
                if (createdAt is Timestamp) {
                  docDate = createdAt.toDate();
                } else if (createdAt is String) {
                  docDate = DateTime.tryParse(createdAt);
                }
              }
              if (docDate == null && data['DATE'] != null) {
                String dateStr = data['DATE'].toString();
                List<String> dateFormats = [
                  'yyyy-MM-dd',
                  'dd-MM-yyyy',
                  'MM/dd/yyyy',
                  'dd/MM/yyyy',
                  'yyyy/MM/dd',
                  'dd-MM-yy',
                  'MM-dd-yyyy',
                ];
                for (String format in dateFormats) {
                  try {
                    docDate = DateFormat(format).parse(dateStr);
                    break;
                  } catch (_) {}
                }
                docDate ??= DateTime.tryParse(dateStr);
              }

              if (docDate != null) {
                if (docDate.year != selectedFilterDate!.year ||
                    docDate.month != selectedFilterDate!.month ||
                    docDate.day != selectedFilterDate!.day) {
                  shouldAdd = false;
                }
              } else {
                shouldAdd = false;
              }
            }
          }

          if (shouldAdd) {
            CustomerCareTaskClass customerCareTask =
                CustomerCareTaskClass.fromJson(data);
            tempMap[doc.id] = customerCareTask;
          }
        } catch (docError) {
          print("Error processing document ${doc.id}: $docError");
          continue;
        }
      }

      pendingCustomerCareList = tempMap.values.toList();
      pendingCustomerCareList.sort((a, b) {
        DateTime dateA = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        DateTime dateB = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return dateB.compareTo(dateA); // Descending (newest first)
      });

      filteredPendingCustomerCareList = List.from(pendingCustomerCareList);
      print("Total fetched: ${filteredPendingCustomerCareList.length}");
    } catch (e) {
      print("Error fetching tasks: $e");
    } finally {
      session.end();
    }

    pendingPhoneOrdersLoading = false;
    notifyListeners();
  }

  Future fetchCustomerTaskAssigned(String staffId, {String? regionIdParam}) async {
    pendingPhoneOrdersLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = (regionIdParam != null && regionIdParam.isNotEmpty)
        ? regionIdParam
        : prefs.getString('regionId');

    if (regionId == null || regionId.isEmpty) {
      try {
        DocumentSnapshot staffDoc =
            await db.collection("STAFF_DETAILS").doc(staffId).get();
        if (!staffDoc.exists) {
          staffDoc = await db.collection("STAFF").doc(staffId).get();
        }
        if (staffDoc.exists) {
          var regVal = staffDoc.get("STAFF_REGION_ID");
          if (regVal is List && regVal.isNotEmpty) {
            regionId = regVal.first.toString();
          } else if (regVal != null) {
            regionId = regVal.toString();
          }
          if (regionId != null && regionId.isNotEmpty) {
            prefs.setString('regionId', regionId);
          }
        }
      } catch (_) {}
    }

    print("Searching for staffId: $staffId");
    print("Searching for regionId: $regionId");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerTaskAssigned',
    );
    try {
      final callTypes = [
        "OTHERCALL",
        "TICKET",
        "SERVICE_REQUEST",
        "NEW_CONNECTION",
        "SHIFT_LOCATION",
        "ENQUIRY",
        "PHONEORDER",
        "NEW CUSTOMER",
        "EXISTING CUSTOMER",
        "EXISTING_CUSTOMER",
      ];

      Future<List<QueryDocumentSnapshot>> safeQuery(Query q) async {
        try {
          final snap = await q.get();
          return snap.docs;
        } catch (e) {
          print("Safe query failed in fetchCustomerTaskAssigned: $e");
          return [];
        }
      }

      List<Future<List<QueryDocumentSnapshot>>> futures = [
        // Active requested tasks
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")),
        // Rejected/Reassigned tasks
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
        // Attending tasks via CALLED_STATUS == "Attending"
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALLED_STATUS", isEqualTo: "Attending")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "Attending")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "Attending")),
        // Attending tasks via CALLED_STATUS == "ATTENDING"
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
        // Attending tasks via CALL_TYPE_STATUS == "ATTENDING"
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypes)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),

        // --- Single-field status queries: NEVER require composite indexes! ---
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALLED_STATUS", isEqualTo: "Attending")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("ACKNOWLEDGMENT_STATUS", isEqualTo: "REJECTED")),
      ];

      // Single-field date queries for today: NEVER require composite indexes!
      if (selectedFilterDate != null) {
        String filterDateStr =
            DateFormat('yyyy-MM-dd').format(selectedFilterDate!);
        futures.add(safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("DATE", isEqualTo: filterDateStr)));
        futures.add(safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("ATTENDED_DATE", isEqualTo: filterDateStr)));
      }

      if (regionId != null && regionId.isNotEmpty) {
        futures.addAll([
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "Attending")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ACKNOWLEDGMENT_STATUS", isEqualTo: "REJECTED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where('CALL_TYPE',
                  whereIn: ["LostAdjustment", "CancelAgreement", "LostAgreement"])
              .where("ADDED_BY",
                  arrayContainsAny: ["Salesman", "Sales Executive", "Driver"])
              .where("REGION_ID", isEqualTo: regionId)
              .where("APPROVED_STATUS", isEqualTo: "APPROVED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where('CALL_TYPE', isEqualTo: 'Replacement')
              .where("ADDED_BY", whereIn: ["Salesman", "Driver", "CUSTOMER"])
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "APPROVED")),
          // Also check ASSIGNED_REGION_ID
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "REASSIGN")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "ATTENDING")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "Attending")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "ATTENDING")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("ACKNOWLEDGMENT_STATUS", isEqualTo: "REJECTED")),
        ]);
      }

      final results = await Future.wait(futures);

      final Map<String, QueryDocumentSnapshot> uniqueDocsMap = {};
      for (var docList in results) {
        for (var doc in docList) {
          uniqueDocsMap[doc.id] = doc;
        }
      }

      session.trackRead("CUSTOMER_CARE_LOGS",
          "fetchCustomerTaskAssigned:staffId=$staffId,regionId=$regionId",
          uniqueDocsMap.length);

      assignedCustomerCareList.clear();
      filteredAssignedCustomerCareList.clear();

      List<QueryDocumentSnapshot> allDocs = uniqueDocsMap.values.toList();

      for (var doc in allDocs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['LAND_MARK'] != null && data['LAND_MARK'] is! String) {
            data['LAND_MARK'] = data['LAND_MARK'].toString();
          }

          // Exclude PHONEORDER if already assigned to a route
          final callType = (data['CALL_TYPE'] ?? '').toString();
          final assignedTo =
              (data['ASSIGNED_TO'] ?? '').toString().toUpperCase();
          final assignedRoute = (data['ASSIGNED_ROUTE'] ?? '').toString();
          if (callType == 'PHONEORDER' &&
              (assignedTo == 'ROUTE' || assignedRoute.isNotEmpty)) {
            continue;
          }

          // Match region: If the doc has a region specified, it must match the Sales Manager's region
          if (regionId != null && regionId.isNotEmpty) {
            String docRegionId =
                (data['REGION_ID'] ?? data['ASSIGNED_REGION_ID'] ?? '').toString();
            if (docRegionId.isNotEmpty && docRegionId != regionId) {
              continue;
            }
          }

          // Exclude completed tasks from Assigned tab
          String callTypeStatus = (data['CALL_TYPE_STATUS'] ?? '').toString().toUpperCase();
          String calledStatus = (data['CALLED_STATUS'] ?? '').toString().toUpperCase();
          String status = (data['STATUS'] ?? '').toString().toUpperCase();
          if (callTypeStatus == 'COMPLETED' ||
              calledStatus == 'COMPLETED' ||
              status == 'COMPLETED') {
            continue;
          }

          // Exclude purely pending unassigned tasks from Assigned tab
          if (callTypeStatus == 'PENDING' && calledStatus != 'ATTENDING') {
            continue;
          }

          CustomerCareTaskClass customerCareTask =
              CustomerCareTaskClass.fromJson(data);

          bool shouldAdd = true;
          if (selectedFilterDate != null) {
            List<DateTime> candidateDates = [];
            if (data['ATTENDED_DATE'] != null) {
              String dStr = data['ATTENDED_DATE'].toString();
              try {
                candidateDates.add(DateFormat('yyyy-MM-dd').parse(dStr));
              } catch (_) {
                DateTime? d = DateTime.tryParse(dStr);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['CALLED_DATE'] != null) {
              String dStr = data['CALLED_DATE'].toString();
              try {
                candidateDates.add(DateFormat('yyyy-MM-dd').parse(dStr));
              } catch (_) {
                DateTime? d = DateTime.tryParse(dStr);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['REQUESTED_DATE'] != null) {
              var rd = data['REQUESTED_DATE'];
              if (rd is Timestamp) candidateDates.add(rd.toDate());
              if (rd is String) {
                var d = DateTime.tryParse(rd);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['CREATED_AT'] != null) {
              var ca = data['CREATED_AT'];
              if (ca is Timestamp) candidateDates.add(ca.toDate());
              if (ca is String) {
                var d = DateTime.tryParse(ca);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['DATE'] != null) {
              String dateStr = data['DATE'].toString();
              List<String> dateFormats = [
                'yyyy-MM-dd',
                'dd-MM-yyyy',
                'MM/dd/yyyy',
                'dd/MM/yyyy',
                'yyyy/MM/dd',
                'dd-MM-yy',
                'MM-dd-yyyy',
              ];
              for (String format in dateFormats) {
                try {
                  candidateDates.add(DateFormat(format).parse(dateStr));
                  break;
                } catch (_) {}
              }
              var d = DateTime.tryParse(dateStr);
              if (d != null) candidateDates.add(d);
            }

            bool matches = candidateDates.any((d) =>
                d.year == selectedFilterDate!.year &&
                d.month == selectedFilterDate!.month &&
                d.day == selectedFilterDate!.day);

            if (!matches) {
              shouldAdd = false;
            }
          }

          if (shouldAdd) {
            assignedCustomerCareList.add(customerCareTask);
          }
        } catch (docError) {
          print("Error processing document ${doc.id}: $docError");
          continue;
        }
      }

      filteredAssignedCustomerCareList = List.from(assignedCustomerCareList);
      filteredAssignedCustomerCareList.sort((a, b) {
        DateTime dateA = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        DateTime dateB = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return dateB.compareTo(dateA); // Descending (newest first)
      });
      print(
          "Total fetched (assigned): ${filteredAssignedCustomerCareList.length}");
    } catch (e) {
      print("Error fetching assigned tasks: $e");
    } finally {
      session.end();
      pendingPhoneOrdersLoading = false;
      notifyListeners();
    }
  }

  Future fetchCustomerTaskCompleted(String staffId, {String? regionIdParam}) async {
    pendingPhoneOrdersLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = (regionIdParam != null && regionIdParam.isNotEmpty)
        ? regionIdParam
        : prefs.getString('regionId');

    if (regionId == null || regionId.isEmpty) {
      try {
        DocumentSnapshot staffDoc =
            await db.collection("STAFF_DETAILS").doc(staffId).get();
        if (!staffDoc.exists) {
          staffDoc = await db.collection("STAFF").doc(staffId).get();
        }
        if (staffDoc.exists) {
          var regVal = staffDoc.get("STAFF_REGION_ID");
          if (regVal is List && regVal.isNotEmpty) {
            regionId = regVal.first.toString();
          } else if (regVal != null) {
            regionId = regVal.toString();
          }
          if (regionId != null && regionId.isNotEmpty) {
            prefs.setString('regionId', regionId);
          }
        }
      } catch (_) {}
    }

    print("Searching for staffId: $staffId");
    print("Searching for regionId: $regionId");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerTaskCompleted',
    );
    try {
      final callTypesForCompleted = [
        "OTHERCALL",
        "TICKET",
        "SERVICE_REQUEST",
        "NEW_CONNECTION",
        "SHIFT_LOCATION",
        "ENQUIRY",
        "PHONEORDER",
        "NEW CUSTOMER",
        "EXISTING CUSTOMER",
        "EXISTING_CUSTOMER",
      ];

      Future<List<QueryDocumentSnapshot>> safeQuery(Query q) async {
        try {
          final snap = await q.get();
          return snap.docs;
        } catch (e) {
          print("Safe query failed in fetchCustomerTaskCompleted: $e");
          return [];
        }
      }

      List<Future<List<QueryDocumentSnapshot>>> futures = [
        // Completed via CALL_TYPE_STATUS == 'COMPLETED'
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
        // Completed via CALLED_STATUS == 'Completed'
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("ASSIGNED_STAFF_ID", arrayContains: staffId)
            .where("CALLED_STATUS", isEqualTo: "Completed")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("REQUESTED_TYPE_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "Completed")),
        safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where('CALL_TYPE', whereIn: callTypesForCompleted)
            .where("SALES_MANAGER_ID", isEqualTo: staffId)
            .where("CALLED_STATUS", isEqualTo: "Completed")),
      ];

      // Single-field date queries for today: NEVER require composite indexes!
      if (selectedFilterDate != null) {
        String filterDateStr =
            DateFormat('yyyy-MM-dd').format(selectedFilterDate!);
        futures.add(safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("DATE", isEqualTo: filterDateStr)));
        futures.add(safeQuery(db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALLED_DATE", isEqualTo: filterDateStr)));
      }

      if (regionId != null && regionId.isNotEmpty) {
        futures.addAll([
          // Region completed by CALL_TYPE_STATUS
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
          // Region completed by CALLED_STATUS
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "Completed")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "COMPLETED")),
          // Region completed by STATUS
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("STATUS", isEqualTo: "COMPLETED")),
          // ASSIGNED_REGION_ID completed
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "Completed")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("CALLED_STATUS", isEqualTo: "COMPLETED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where("ASSIGNED_REGION_ID", isEqualTo: regionId)
              .where("STATUS", isEqualTo: "COMPLETED")),
          // Specific types with ADDED_BY
          safeQuery(db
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
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
          safeQuery(db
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
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
          safeQuery(db
              .collection("CUSTOMER_CARE_LOGS")
              .where('CALL_TYPE', whereIn: [
                "Replacement",
                "Service Issue",
                "Quality",
                "Equipment Issue",
                "Support Agent",
                "Other"
              ])
              .where("ADDED_BY", isEqualTo: "CUSTOMER")
              .where("REGION_ID", isEqualTo: regionId)
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")),
        ]);
      }

      final results = await Future.wait(futures);

      final Map<String, QueryDocumentSnapshot> uniqueDocsMap = {};
      for (var docList in results) {
        for (var doc in docList) {
          uniqueDocsMap[doc.id] = doc;
        }
      }

      session.trackRead("CUSTOMER_CARE_LOGS",
          "fetchCustomerTaskCompleted:staffId=$staffId,regionId=$regionId",
          uniqueDocsMap.length);

      completedCustomerCareList.clear();
      filteredCompletedCustomerCareList.clear();

      List<QueryDocumentSnapshot> allDocs = uniqueDocsMap.values.toList();

      for (var doc in allDocs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['LAND_MARK'] != null && data['LAND_MARK'] is! String) {
            data['LAND_MARK'] = data['LAND_MARK'].toString();
          }

          // Exclude PHONEORDER if already assigned to a route
          final callType = (data['CALL_TYPE'] ?? '').toString();
          final assignedTo =
              (data['ASSIGNED_TO'] ?? '').toString().toUpperCase();
          final assignedRoute = (data['ASSIGNED_ROUTE'] ?? '').toString();
          if (callType == 'PHONEORDER' &&
              (assignedTo == 'ROUTE' || assignedRoute.isNotEmpty)) {
            continue;
          }

          // Match region: If the doc has a region specified, it must match the Sales Manager's region
          if (regionId != null && regionId.isNotEmpty) {
            String docRegionId =
                (data['REGION_ID'] ?? data['ASSIGNED_REGION_ID'] ?? '').toString();
            if (docRegionId.isNotEmpty && docRegionId != regionId) {
              continue;
            }
          }

          // Must be completed
          String callTypeStatus = (data['CALL_TYPE_STATUS'] ?? '').toString().toUpperCase();
          String calledStatus = (data['CALLED_STATUS'] ?? '').toString().toUpperCase();
          String status = (data['STATUS'] ?? '').toString().toUpperCase();
          if (callTypeStatus != 'COMPLETED' &&
              calledStatus != 'COMPLETED' &&
              status != 'COMPLETED') {
            continue;
          }

          CustomerCareTaskClass customerCareTask =
              CustomerCareTaskClass.fromJson(data);

          bool shouldAdd = true;
          if (selectedFilterDate != null) {
            List<DateTime> candidateDates = [];
            if (data['COMPLETED_BY_DATE'] != null) {
              var cd = data['COMPLETED_BY_DATE'];
              if (cd is Timestamp) candidateDates.add(cd.toDate());
              if (cd is String) {
                var d = DateTime.tryParse(cd);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['CALLED_DATE'] != null) {
              String dStr = data['CALLED_DATE'].toString();
              try {
                candidateDates.add(DateFormat('yyyy-MM-dd').parse(dStr));
              } catch (_) {
                DateTime? d = DateTime.tryParse(dStr);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['ATTENDED_DATE'] != null) {
              String dStr = data['ATTENDED_DATE'].toString();
              try {
                candidateDates.add(DateFormat('yyyy-MM-dd').parse(dStr));
              } catch (_) {
                DateTime? d = DateTime.tryParse(dStr);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['CREATED_AT'] != null) {
              var ca = data['CREATED_AT'];
              if (ca is Timestamp) candidateDates.add(ca.toDate());
              if (ca is String) {
                var d = DateTime.tryParse(ca);
                if (d != null) candidateDates.add(d);
              }
            }
            if (data['DATE'] != null) {
              String dateStr = data['DATE'].toString();
              List<String> dateFormats = [
                'yyyy-MM-dd',
                'dd-MM-yyyy',
                'MM/dd/yyyy',
                'dd/MM/yyyy',
                'yyyy/MM/dd',
                'dd-MM-yy',
                'MM-dd-yyyy',
              ];
              for (String format in dateFormats) {
                try {
                  candidateDates.add(DateFormat(format).parse(dateStr));
                  break;
                } catch (_) {}
              }
              var d = DateTime.tryParse(dateStr);
              if (d != null) candidateDates.add(d);
            }

            bool matches = candidateDates.any((d) =>
                d.year == selectedFilterDate!.year &&
                d.month == selectedFilterDate!.month &&
                d.day == selectedFilterDate!.day);

            if (!matches) {
              shouldAdd = false;
            }
          }

          if (shouldAdd) {
            completedCustomerCareList.add(customerCareTask);
          }
        } catch (docError) {
          print("Error processing document ${doc.id}: $docError");
          continue;
        }
      }

      filteredCompletedCustomerCareList = List.from(completedCustomerCareList);
      filteredCompletedCustomerCareList.sort((a, b) {
        DateTime dateA = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        DateTime dateB = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return dateB.compareTo(dateA); // Descending (newest first)
      });
      print("Total fetched: ${filteredCompletedCustomerCareList.length}");
    } catch (e) {
      print("Error fetching tasks: $e");
    } finally {
      session.end();
    }

    pendingPhoneOrdersLoading = false;
    notifyListeners();
  }

  bool isUpdating = false;
  Set<String> updatingTaskIds = {};
  Future<void> updateTaskOnAssign({
    required BuildContext context,
    required String addedById,
    required String docId,
    required String addedByName,
    required String regionId,
    required String customerRoute,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateTaskOnAssign',
    );
    try {
      print("adhbjhbfhjf");
      clearTaskControllers();
      updatingTaskIds.add(docId);
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      final docRef = FirebaseFirestore.instance
          .collection('CUSTOMER_CARE_LOGS')
          .doc(docId);
      final docSnapshot = await docRef.get();
      print("dfdfdfdfdfds");
      if (docSnapshot.exists) {
        print("dfdfdfdsf");
        Map<String, dynamic> taskData =
            docSnapshot.data() as Map<String, dynamic>;
        String callType = taskData['CALL_TYPE'] ?? "";
        print(callType);
        print("callType");
        if (callType == 'SHIFT_LOCATION') {
          String shiftedRegionId = taskData['SHIFTED_REGION_ID'] ?? '';
          taskAssignedBySm = 'Route';
          isNeedCheckBox(true);
          isAssignedTaskTo(false);
          if (shiftedRegionId.isNotEmpty) {
            await fetchRoutes(regionId!);
            await fetchExecutive(regionId!);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RouteSelectionScreen(
                  taskId: docId,
                  shiftedRegionId: shiftedRegionId,
                  addedById: addedById,
                  addedByName: addedByName,
                  callType: callType,
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Shifted region ID not found'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else if (callType == 'NEW_CONNECTION' ||
            callType == 'NEW CUSTOMER' ||
            callType == 'EXISTING CUSTOMER' ||
            callType == 'EXISTING_CUSTOMER' ||
            callType == 'ENQUIRY') {
          taskAssignedBySm = 'Sales Executive';
          isNeedCheckBox(true);
          isAssignedTaskTo(true);
          updateItem(CheckBoxModel(title: "Sales Executive", value: true));
          await fetchRoutes(regionId!);
          await fetchExecutive(regionId!);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RouteSelectionScreen(
                taskId: docId,
                shiftedRegionId: regionId,
                addedById: addedById,
                addedByName: addedByName,
                callType: callType,
              ),
            ),
          );
        } else if (callType == 'OTHERCALL' ||
            callType == 'TICKET' ||
            callType == "PHONEORDER") {
          final String mainIssue = (taskData['MAIN_ISSUE'] ?? '').toString().trim().toLowerCase();
          final String subIssue = (taskData['SUB_ISSUE'] ?? '').toString().trim().toLowerCase();
          final bool isQuality = callType.trim().toLowerCase() == 'quality' ||
              mainIssue == 'quality' ||
              subIssue == 'water quality' ||
              subIssue == 'bottle quality';
          taskAssignedBySm = 'Route';
          isNeedCheckBox(true);
          isAssignedTaskTo(false);
          await fetchRoutes(regionId!);
          await fetchExecutive(regionId!);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RouteSelectionScreen(
                taskId: docId,
                shiftedRegionId: regionId,
                addedById: addedById,
                addedByName: addedByName,
                callType: isQuality ? 'Quality' : callType,
              ),
            ),
          );
        } else {
          final Map<String, dynamic> updateMap = {
            'REQUESTED_TYPE_ID': addedById,
            'REQUESTED_REGION_ID': regionId,
            'REQUESTED_TYPE_NAME': addedByName,
            'REQUESTED_DATE': DateTime.now(),
            'CALL_TYPE_STATUS': 'REQUESTED',
            "ASSIGNED_ROUTE": customerRoute,
            "ASSIGNED_TO": "Route",
            "ASSIGNED_STAFF_ID": [],
            "ASSIGNED_STAFF_NAME": [],
            "ASSIGNED_EXECUTIVE_STAFF_ID": [],
            "ASSIGNED_EXECUTIVE_STAFF_NAME": [],
            "ACKNOWLEDGED_BY": addedByName,
            "ACKNOWLEDGED_BY_ID": addedById,
            "ACKNOWLEDGED_AT": DateTime.now(),
          
          };
          await docRef.set(updateMap, SetOptions(merge: true));
          await FirebaseFirestore.instance
              .collection('CUSTOMER_LOGS')
              .doc(docId)
              .set(updateMap, SetOptions(merge: true));
          final String rootDocId =
              docId.contains('_') ? docId.split('_').first : docId;
          await FirebaseFirestore.instance
              .collection('SERVICE_REQUEST')
              .doc(docId)
              .set(updateMap, SetOptions(merge: true));
          if (docId != rootDocId) {
            await FirebaseFirestore.instance
                .collection('SERVICE_REQUEST')
                .doc(rootDocId)
                .set(updateMap, SetOptions(merge: true));
          }
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_PENDING_TASKS')
              .doc(docId)
              .delete();
          if (docId != rootDocId) {
            await FirebaseFirestore.instance
                .collection('CUSTOMER_CARE_PENDING_TASKS')
                .doc(rootDocId)
                .delete();
          }

          try {
            final enqSnap = await FirebaseFirestore.instance
                .collection('ENQUIRIES')
                .doc(docId)
                .get();
            if (enqSnap.exists) {
              await FirebaseFirestore.instance
                  .collection('ENQUIRIES')
                  .doc(docId)
                  .set(updateMap, SetOptions(merge: true));
            }
          } catch (e) {
            print("Error updating ENQUIRIES in updateTaskOnAssign: $e");
          }

          // 🔔 Send push notification to Drivers/Salesmen on assigned customerRoute
          try {
            print(
                "🔔 [updateTaskOnAssign] Starting notification trigger for docId: $docId, callType: $callType, route: $customerRoute");
            String customerId = taskData['CUSTOMER_ID'] ??
                taskData['CUSTOMER_CARE_ID'] ??
                taskData['CUSTOMER_DOC_ID'] ??
                '';
            String customerName =
                taskData['CUSTOMER_NAME'] ?? taskData['NAME'] ?? '';

            if (customerId.isEmpty || customerName.isEmpty) {
              final srSnap = await FirebaseFirestore.instance
                  .collection('SERVICE_REQUEST')
                  .doc(docId)
                  .get();
              if (srSnap.exists) {
                final sData = srSnap.data();
                if (sData != null) {
                  if (customerId.isEmpty) {
                    customerId = sData['CUSTOMER_ID'] ?? '';
                  }
                  if (customerName.isEmpty) {
                    customerName =
                        sData['CUSTOMER_NAME'] ?? sData['NAME'] ?? '';
                  }
                }
              }
            }

            print(
                "🔍 [updateTaskOnAssign] Resolved Customer: customerId='$customerId', customerName='$customerName'");

            String notificationEndpoint =
                "$backendUrl/api/notifications/send-phone-order";

            final payload = {
              "customerId": customerId.isNotEmpty ? customerId : docId,
              "customerName": customerName,
              "routeNo": customerRoute,
              "selectedStaffIds": [],
              "targetRole": "Driver/Salesman",
              "addedById": addedById,
              "assignedByName": addedByName,
              "callType": callType.isNotEmpty ? callType : "SERVICE_REQUEST",
              "mainIssue": callType.isNotEmpty ? callType : "SERVICE_REQUEST",
              "notificationTitle":
                  callType == "SERVICE_REQUEST" || callType == "SERVICE REQUEST"
                      ? "Service Request Assigned"
                      : "New Task Assigned",
              "notificationType": "TICKET",
            };

            print("🚀 [updateTaskOnAssign] Posting to backend: $notificationEndpoint");
            print("📦 [updateTaskOnAssign] Payload: ${jsonEncode(payload)}");

            final response = await http.post(
              Uri.parse(notificationEndpoint),
              headers: {"Content-Type": "application/json"},
              body: jsonEncode(payload),
            );

            print(
                "✅ [updateTaskOnAssign] Backend Response Status: ${response.statusCode}");
            print(
                "📩 [updateTaskOnAssign] Backend Response Body: ${response.body}");
          } catch (e) {
            print("⚠️ [updateTaskOnAssign] Error triggering notification: $e");
          }

          pendingCustomerCareList.removeWhere((task) => task.id == docId);
          filteredPendingCustomerCareList
              .removeWhere((task) => task.id == docId);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Task successfully updated.'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Document does not exist.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error updating task: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating task.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      session.end();
      updatingTaskIds.remove(docId);
      notifyListeners();
    }
  }

  List<CheckBoxModel> taskAssignList = [
    CheckBoxModel(title: "Route", value: false),
    CheckBoxModel(title: "Sales Executive", value: false),
  ];

  clearTaskControllers() {
    taskAssignList = [
      CheckBoxModel(title: "Route", value: false),
      CheckBoxModel(title: "Sales Executive", value: false),
    ];
    updateItem(CheckBoxModel(title: "Route", value: true));
    selectedRouteId = null;
    selectedExecutiveId = null;
    notifyListeners();
  }

  String taskAssignedBySm = "";
  void updateItem(CheckBoxModel updated) {
    selectedRouteId = null;
    selectedExecutiveId = null;

    taskAssignList = taskAssignList.map((item) {
      if (item.title == updated.title) {
        // Always keep the clicked one checked
        if (updated.title == "Sales Executive") {
          taskAssignedBySm = 'Sales Executive';
          isAssignedTaskTo(true);
        } else {
          taskAssignedBySm = 'Route';
          isAssignedTaskTo(false);
        }
        return updated.copyWith(value: true); // force checked
      } else {
        return item.copyWith(value: false); // unselect others
      }
    }).toList();

    notifyListeners(); // update UI
  }

  Future<void> assignRouteToTask({
    required BuildContext context,
    required String taskId,
    required String callType,
    String? addedById,
    String? addedByName,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? regionId = prefs.getString('regionId');
    final session = FirestoreLogger.I.startSession(
      functionName: 'assignRouteToTask',
    );
    try {
      isAssigningRoute = true;
      notifyListeners();

      final docRef = FirebaseFirestore.instance
          .collection('CUSTOMER_CARE_LOGS')
          .doc(taskId);
      final phoneRef =
          FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(taskId);

      HashMap<String, Object> taskMap = HashMap();
      HashMap<String, Object> phoneMap = HashMap();

      taskMap["ASSIGNED_BY"] = userName ?? "";
      taskMap["ASSIGNED_BY_ID"] = userId ?? "";
      taskMap["ASSIGNED_AT"] = DateTime.now();
      taskMap["ACKNOWLEDGMENT_STATUS"] = "PENDING";

      phoneMap["ASSIGNED_BY"] = userName ?? "";
      phoneMap["ASSIGNED_BY_ID"] = userId ?? "";
      phoneMap["ASSIGNED_AT"] = DateTime.now();
      phoneMap["ACKNOWLEDGMENT_STATUS"] = "PENDING";
      // if (callType == "SHIFT_LOCATION") {
      //   taskMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
      //   taskMap["ROUTE"] = selectedRouteName ?? "";
      //   taskMap["ROUTE_ID"] = selectedRouteId ?? "";
      //   taskMap["ROUTE_NUMBER"] = selectedRouteName ?? "";
      //   taskMap["SHIFTED_ROUTE"] = selectedRouteName ?? "";
      //   taskMap["SHIFTED_ROUTE_ID"] = selectedRouteId ?? "";
      //   taskMap["SHIFTED_STATUS"] = 'ASSIGNED';
      //   taskMap["REQUESTED_DATE"] = DateTime.now();
      //   taskMap["CALL_TYPE_STATUS"] = 'REQUESTED';
      //   taskMap["ASSIGNED_TO"] = "Route";
      //   taskMap["ASSIGNED_STAFF_ID"] = [];
      //   taskMap["ASSIGNED_STAFF_NAME"] = [];
      //   taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [];
      //   taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [];
      // } else {
      //   taskMap["REQUESTED_TYPE_ID"] = userId ?? "";
      //   taskMap["REQUESTED_REGION_ID"] = regionId ?? "";
      //   taskMap["REQUESTED_TYPE_NAME"] = userName ?? "";
      //   taskMap["REQUESTED_DATE"] = DateTime.now();
      //   taskMap["CALL_TYPE_STATUS"] = "REQUESTED";
      //   taskMap["SALESMANAGER_ASSIGNED_TO"] = taskAssignedBySm;
      //   taskMap["ASSIGNED_TO"] = taskAssignedBySm;
      //   if (taskAssignedBySm == "Route") {
      //     taskMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
      //     taskMap["ASSIGNED_ROUTE_ID"] = selectedRouteId ?? "";
      //     taskMap["ROUTE"] = selectedRouteName ?? "";
      //     taskMap["ROUTE_ID"] = selectedRouteId ?? "";
      //     taskMap["ROUTE_NUMBER"] = selectedRouteName ?? "";
      //     taskMap["ASSIGNED_STAFF_ID"] = [];
      //     taskMap["ASSIGNED_STAFF_NAME"] = [];
      //     taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [];
      //     taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [];
      //     if (callType == "PHONEORDER") {
      //       phoneMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
      //       phoneMap["ASSIGNED_TO"] = taskAssignedBySm;
      //     }
      //   } else {
      //     taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [selectedExecutiveId ?? ""];
      //     taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [
      //       selectedExecutiveName ?? ""
      //     ];
      //     taskMap["ASSIGNED_STAFF_ID"] = [];
      //     taskMap["ASSIGNED_STAFF_NAME"] = [];
      //   }
      //   if (callType == "ENQUIRY") {
      //     taskMap["ASSIGNED_STAFF_ID"] = [userId ?? ""];
      //   }
      // }
      if (callType == "SHIFT_LOCATION") {
        taskMap["SHIFTED_STATUS"] = 'ASSIGNED';
        taskMap["REQUESTED_DATE"] = DateTime.now();
        taskMap["CALL_TYPE_STATUS"] = 'REQUESTED';
        taskMap["REQUESTED_TYPE_ID"] = userId ?? "";
        taskMap["SALES_MANAGER_ID"] = userId ?? "";

        if (taskAssignedBySm == "Sales Executive" || isAssignedToSalesEx) {
          // ========== EXECUTIVE CASE ==========
          taskMap["ASSIGNED_TO"] = "Sales Executive";
          taskMap["SALESMANAGER_ASSIGNED_TO"] = "Sales Executive";
          taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [selectedExecutiveId ?? ""];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [
            selectedExecutiveName ?? ""
          ];
          taskMap["ASSIGNED_STAFF_ID"] = [];
          taskMap["ASSIGNED_STAFF_NAME"] = [];
        } else {
          // ========== ROUTE CASE ==========
          taskMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
          taskMap["ROUTE"] = selectedRouteName ?? "";
          taskMap["ROUTE_ID"] = selectedRouteId ?? "";
          taskMap["ROUTE_NUMBER"] = selectedRouteName ?? "";
          taskMap["SHIFTED_ROUTE"] = selectedRouteName ?? "";
          taskMap["SHIFTED_ROUTE_ID"] = selectedRouteId ?? "";
          taskMap["ASSIGNED_TO"] = "Route";
          taskMap["ASSIGNED_STAFF_ID"] = [];
          taskMap["ASSIGNED_STAFF_NAME"] = [];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [];
        }
      } else {
        // ========== OTHER CALL TYPES
        taskMap["REQUESTED_TYPE_ID"] = userId ?? "";
        taskMap["SALES_MANAGER_ID"] = userId ?? "";
        taskMap["REQUESTED_REGION_ID"] = regionId ?? "";
        taskMap["REQUESTED_TYPE_NAME"] = userName ?? "";
        taskMap["REQUESTED_DATE"] = DateTime.now();
        taskMap["CALL_TYPE_STATUS"] = "REQUESTED";
        taskMap["SALESMANAGER_ASSIGNED_TO"] = taskAssignedBySm;
        taskMap["ASSIGNED_TO"] = taskAssignedBySm;

        if (taskAssignedBySm == "Route") {
          taskMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
          taskMap["ASSIGNED_ROUTE_ID"] = selectedRouteId ?? "";
          taskMap["ROUTE"] = selectedRouteName ?? "";
          taskMap["ROUTE_ID"] = selectedRouteId ?? "";
          taskMap["ROUTE_NUMBER"] = selectedRouteName ?? "";
          taskMap["ASSIGNED_STAFF_ID"] = [];
          taskMap["ASSIGNED_STAFF_NAME"] = [];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [];
          if (callType == "PHONEORDER") {
            phoneMap["ASSIGNED_ROUTE"] = selectedRouteName ?? "";
            phoneMap["ASSIGNED_TO"] = taskAssignedBySm;
          }
        } else {
          taskMap["ASSIGNED_EXECUTIVE_STAFF_ID"] = [selectedExecutiveId ?? ""];
          taskMap["ASSIGNED_EXECUTIVE_STAFF_NAME"] = [
            selectedExecutiveName ?? ""
          ];
          taskMap["ASSIGNED_STAFF_ID"] = [];
          taskMap["ASSIGNED_STAFF_NAME"] = [];
        }

        if (callType == "ENQUIRY") {
          taskMap["ASSIGNED_STAFF_ID"] = [userId ?? ""];
        }
      }
      final docSnapshot = await docRef.get();
      final Map<String, dynamic> existingData =
          (docSnapshot.data() as Map<String, dynamic>?) ?? {};

      final String existingCallType = (existingData['CALL_TYPE'] ?? callType).toString().trim().toLowerCase();
      final String existingMainIssue = (existingData['MAIN_ISSUE'] ?? '').toString().trim().toLowerCase();
      final String existingSubIssue = (existingData['SUB_ISSUE'] ?? '').toString().trim().toLowerCase();

      final bool isQualityTask = existingCallType == 'quality' ||
          existingMainIssue == 'quality' ||
          existingSubIssue == 'water quality' ||
          existingSubIssue == 'bottle quality';

      if (isQualityTask) {
        taskMap["CALL_TYPE_STATUS"] = "APPROVED";
        taskMap["APPROVED_STATUS"] = "APPROVED";
        taskMap["APPROVED_BY_ID"] = userId ?? "";
      }

      final bool isReassign = (existingData['CALL_TYPE_STATUS'] == 'REASSIGN' ||
          existingData['STATUS'] == 'REASSIGN' ||
          existingData['ACKNOWLEDGMENT_STATUS'] == 'REJECTED');

      final String origActiveLogId = (existingData['ACTIVE_LOG_ID'] != null &&
              existingData['ACTIVE_LOG_ID'].toString().isNotEmpty)
          ? existingData['ACTIVE_LOG_ID'].toString()
          : taskId;
      final String orderNumber = (existingData['ORDER_NUMBER'] ?? '').toString();

      if (isReassign) {
        final String rootTaskId =
            taskId.contains('_') ? taskId.split('_').first : taskId;
        final String newLogId =
            "${rootTaskId}_${DateTime.now().millisecondsSinceEpoch}";
        final Map<String, dynamic> newTaskData = {
          ...existingData,
          ...taskMap,
          'ACTIVE_LOG_ID': newLogId,
          'DOC_ID': newLogId,
          'ID': newLogId,
          'STATUS': 'PENDING',
          'CALL_TYPE_STATUS': isQualityTask ? 'APPROVED' : 'REQUESTED',
          if (isQualityTask) 'APPROVED_STATUS': 'APPROVED',
          if (isQualityTask) 'APPROVED_BY_ID': userId ?? "",
          'ACKNOWLEDGMENT_STATUS': 'PENDING',
          if (orderNumber.isNotEmpty) 'ORDER_NUMBER': orderNumber,
          'CREATED_AT': Timestamp.now(),
        };
        newTaskData.remove('REJECTION_REMARK');

        // Write new active document in CUSTOMER_CARE_LOGS and CUSTOMER_LOGS
        await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(newLogId)
            .set(newTaskData, SetOptions(merge: true));

        await FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(newLogId)
            .set(newTaskData, SetOptions(merge: true));

        // Update the previous log in CUSTOMER_CARE_LOGS and CUSTOMER_LOGS
        // so it marks reassignment complete and is no longer picked up by fetchCustomerTask
        final Map<String, dynamic> oldLogUpdate = {
          'CALL_TYPE_STATUS': 'REASSIGNED',
          'STATUS': 'REASSIGNED',
          'ACTIVE_LOG_ID': newLogId,
          'ASSIGNED_STAFF_ID': [],
          'REASSIGNED_TO_LOG_ID': newLogId,
          'REASSIGNED_AT': FieldValue.serverTimestamp(),
          'REASSIGNED_BY': userName ?? '',
          'REASSIGNED_BY_ID': userId ?? '',
        };

        await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(taskId)
            .set(oldLogUpdate, SetOptions(merge: true));

        await FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(taskId)
            .set(oldLogUpdate, SetOptions(merge: true));

        if (taskId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_LOGS')
              .doc(rootTaskId)
              .set(oldLogUpdate, SetOptions(merge: true));

          await FirebaseFirestore.instance
              .collection('CUSTOMER_LOGS')
              .doc(rootTaskId)
              .set(oldLogUpdate, SetOptions(merge: true));
        }

        if (origActiveLogId.isNotEmpty &&
            origActiveLogId != taskId &&
            origActiveLogId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_LOGS')
              .doc(origActiveLogId)
              .set(oldLogUpdate, SetOptions(merge: true));

          await FirebaseFirestore.instance
              .collection('CUSTOMER_LOGS')
              .doc(origActiveLogId)
              .set(oldLogUpdate, SetOptions(merge: true));
        }

        // Update the master/parent document with the pointer to newLogId
        final Map<String, dynamic> parentUpdate = {
          ...taskMap,
          'ACTIVE_LOG_ID': newLogId,
          'STATUS': 'PENDING',
          'CALL_TYPE_STATUS': 'REQUESTED',
          'REJECTION_REMARK': FieldValue.delete(),
        };

        await FirebaseFirestore.instance
            .collection('TICKETS')
            .doc(rootTaskId)
            .set(parentUpdate, SetOptions(merge: true));

        await FirebaseFirestore.instance
            .collection('SERVICE_REQUEST')
            .doc(rootTaskId)
            .set(parentUpdate, SetOptions(merge: true));

        if (callType == "PHONEORDER") {
          await FirebaseFirestore.instance
              .collection('PHONE_ORDERS')
              .doc(rootTaskId)
              .set({
            ...phoneMap,
            'ACTIVE_LOG_ID': newLogId,
            'REJECTION_REMARK': FieldValue.delete(),
          }, SetOptions(merge: true));
        }

        if (callType == "NEW_CONNECTION") {
          final Map<String, dynamic> customerReassignUpdate = {
            ...taskMap,
            'ACTIVE_LOG_ID': newLogId,
            'STATUS': 'PENDING',
            'CALL_TYPE_STATUS': 'REQUESTED',
            'ACKNOWLEDGMENT_STATUS': 'PENDING',
            'REJECTION_REMARK': FieldValue.delete(),
          };
          await FirebaseFirestore.instance
              .collection('CUSTOMERS')
              .doc(rootTaskId)
              .set(customerReassignUpdate, SetOptions(merge: true));
        }

        // Delete from CUSTOMER_CARE_PENDING_TASKS because it has been reassigned to Route
        await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_PENDING_TASKS')
            .doc(taskId)
            .delete();
        if (taskId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_PENDING_TASKS')
              .doc(rootTaskId)
              .delete();
        }
        if (origActiveLogId.isNotEmpty &&
            origActiveLogId != taskId &&
            origActiveLogId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_PENDING_TASKS')
              .doc(origActiveLogId)
              .delete();
        }
      } else {
        final String rootTaskId =
            taskId.contains('_') ? taskId.split('_').first : taskId;
        await docRef.set(taskMap, SetOptions(merge: true));
        await FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(taskId)
            .set(taskMap, SetOptions(merge: true));
        await FirebaseFirestore.instance
            .collection('SERVICE_REQUEST')
            .doc(taskId)
            .set(taskMap, SetOptions(merge: true));
        if (taskId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('SERVICE_REQUEST')
              .doc(rootTaskId)
              .set(taskMap, SetOptions(merge: true));
        }
        await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_PENDING_TASKS')
            .doc(taskId)
            .delete();
        if (taskId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_PENDING_TASKS')
              .doc(rootTaskId)
              .delete();
        }
        if (origActiveLogId.isNotEmpty &&
            origActiveLogId != taskId &&
            origActiveLogId != rootTaskId) {
          await FirebaseFirestore.instance
              .collection('CUSTOMER_CARE_PENDING_TASKS')
              .doc(origActiveLogId)
              .delete();
        }
        await phoneRef.set(phoneMap, SetOptions(merge: true));
        if (callType == "NEW_CONNECTION") {
          await FirebaseFirestore.instance
              .collection('CUSTOMERS')
              .doc(taskId)
              .set(taskMap, SetOptions(merge: true));
        }
      }

      try {
        final enqSnap = await FirebaseFirestore.instance
            .collection('ENQUIRIES')
            .doc(taskId)
            .get();
        if (enqSnap.exists) {
          await FirebaseFirestore.instance
              .collection('ENQUIRIES')
              .doc(taskId)
              .set(taskMap, SetOptions(merge: true));
        } else {
          final taskDataSnap = await docRef.get();
          if (taskDataSnap.exists) {
            final tData = taskDataSnap.data() as Map<String, dynamic>?;
            final enqId = tData?['ENQUIRY_ID'] ?? tData?['CUSTOMER_ID'] ?? '';
            if (enqId.isNotEmpty) {
              final secondaryEnqSnap = await FirebaseFirestore.instance
                  .collection('ENQUIRIES')
                  .doc(enqId)
                  .get();
              if (secondaryEnqSnap.exists) {
                await FirebaseFirestore.instance
                    .collection('ENQUIRIES')
                    .doc(enqId)
                    .set(taskMap, SetOptions(merge: true));
              }
            }
          }
        }
      } catch (e) {
        print("Error updating ENQUIRIES in assignRouteToTask: $e");
      }

      // 🔔 Send push notification to Driver and Salesman on assigned Route (or selected Sales Executive)
      try {
        print(
            "🔔 [assignRouteToTask] Starting notification trigger for taskId: $taskId, callType: $callType");
        String customerId = '';
        String customerName = '';
        final taskSnap = await docRef.get();
        if (taskSnap.exists) {
          final data = taskSnap.data() as Map<String, dynamic>?;
          if (data != null) {
            customerId = data['CUSTOMER_ID'] ??
                data['CUSTOMER_CARE_ID'] ??
                data['CUSTOMER_DOC_ID'] ??
                '';
            customerName = data['CUSTOMER_NAME'] ?? data['NAME'] ?? '';
          }
        }
        if (customerId.isEmpty || customerName.isEmpty) {
          final srSnap = await FirebaseFirestore.instance
              .collection('SERVICE_REQUEST')
              .doc(taskId)
              .get();
          if (srSnap.exists) {
            final sData = srSnap.data();
            if (sData != null) {
              if (customerId.isEmpty) {
                customerId = sData['CUSTOMER_ID'] ?? '';
              }
              if (customerName.isEmpty) {
                customerName = sData['CUSTOMER_NAME'] ?? sData['NAME'] ?? '';
              }
            }
          }
        }
        if (customerId.isEmpty || customerName.isEmpty) {
          final phoneSnap = await phoneRef.get();
          if (phoneSnap.exists) {
            final pData = phoneSnap.data() as Map<String, dynamic>?;
            if (pData != null) {
              if (customerId.isEmpty) {
                customerId = pData['CUSTOMER_ID'] ??
                    pData['CUSTOMER_CARE_ID'] ??
                    pData['CUSTOMER_DOC_ID'] ??
                    '';
              }
              if (customerName.isEmpty) {
                customerName = pData['CUSTOMER_NAME'] ?? pData['NAME'] ?? '';
              }
            }
          }
        }

        print(
            "🔍 [assignRouteToTask] Resolved Customer: customerId='$customerId', customerName='$customerName'");

        List<String> targetExecutiveIds = [];
        if (taskAssignedBySm == "Sales Executive" &&
            selectedExecutiveId != null &&
            selectedExecutiveId!.isNotEmpty) {
          targetExecutiveIds.add(selectedExecutiveId!);
        }

        String notificationEndpoint =
            "$backendUrl/api/notifications/send-phone-order";

        final payload = {
          "customerId": customerId.isNotEmpty ? customerId : taskId,
          "customerName": customerName,
          "routeId": selectedRouteId ?? "",
          "routeNo": selectedRouteName ?? "",
          "selectedStaffIds": targetExecutiveIds,
          "targetRole": taskAssignedBySm == "Sales Executive"
              ? "Sales Executive"
              : "Driver/Salesman",
          "assignedByName": userName ?? "",
          "callType": callType,
          "mainIssue": callType,
          "notificationTitle": callType == "SHIFT_LOCATION"
              ? "Location Shift Assigned"
              : (callType == "SERVICE_REQUEST" || callType == "SERVICE REQUEST"
                  ? "Service Request Assigned"
                  : (callType == "TICKET"
                      ? "New Ticket Assigned"
                      : "New Task Assigned")),
          "notificationType":
              (callType == "PHONE_ORDER" || callType == "PHONE ORDER")
                  ? "PHONE_ORDER"
                  : "TICKET",
        };

        print("🚀 [assignRouteToTask] Posting to backend: $notificationEndpoint");
        print("📦 [assignRouteToTask] Payload: ${jsonEncode(payload)}");

        final response = await http.post(
          Uri.parse(notificationEndpoint),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(payload),
        );

        print(
            "✅ [assignRouteToTask] Backend Response Status: ${response.statusCode}");
        print("📩 [assignRouteToTask] Backend Response Body: ${response.body}");
      } catch (e) {
        print("⚠️ [assignRouteToTask] Error triggering notification: $e");
      }

      pendingCustomerCareList.removeWhere((task) => task.id == taskId);
      filteredPendingCustomerCareList.removeWhere((task) => task.id == taskId);

      clearRouteSelection();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Assigned successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print('Error assigning route: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error assigning route'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      session.end();
      isAssigningRoute = false;
      notifyListeners();
    }
  }
  // Future<void> updateTaskOnAssign({
  //   required BuildContext context,
  //   required String addedById,
  //   required String docId,
  //   required String addedByName,
  //   required String regionId,
  // })
  // async {
  //   try {
  //     updatingTaskIds.add(docId);
  //     notifyListeners();
  //
  //     final docRef = FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(docId);
  //     final docSnapshot = await docRef.get();
  //
  //     if (docSnapshot.exists) {
  //       await docRef.set({
  //         'REQUESTED_TYPE_ID': addedById,
  //         'REQUESTED_REGION_ID': regionId,
  //         'REQUESTED_TYPE_NAME': addedByName,
  //         'REQUESTED_DATE': DateTime.now(),
  //         'CALL_TYPE_STATUS': 'REQUESTED',
  //       }, SetOptions(merge: true));
  //
  //       pendingCustomerCareList.removeWhere((task) => task.id == docId);
  //       filteredPendingCustomerCareList.removeWhere((task) => task.id == docId);
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Task successfully updated.'),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //     } else {
  //       print('Document does not exist, so not updating.');
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Document does not exist.'),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     print('Error updating task: $e');
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Error updating task.'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   } finally {
  //     updatingTaskIds.remove(docId);
  //     notifyListeners();
  //   }
  // }

  List<CustomerCareTaskModel> newAssignedList = [];
  void fetchAssignedPhoneOrders(String loginid) async {
    print("fetching assigned phone orders....");
    assignedPendingLoading = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAssignedPhoneOrders',
    );
    try {
      QuerySnapshot snapshot = await db
          .collection('CUSTOMER_CARE_LOGS')
          .where('CUSTOMER_STATUS', isEqualTo: 'ASSIGNED')
          .where("ASSIGNED_STAFF_ID", arrayContains: loginid)
          .orderBy("CREATED_AT", descending: true)
          .get();
      
      session.trackRead("CUSTOMER_CARE_LOGS",
          "CUSTOMER_STATUS=ASSIGNED,ASSIGNED_STAFF_ID=$loginid",snapshot.size);
      
      assignedCustomerCaretList.clear();

      for (var doc in snapshot.docs) {
        print("xxxxxxxxxxxxx");
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String dateString = data["DATE"] is DateTime
            ? data["DATE"].toString()
            : data["DATE"] ?? DateTime.now().toString();

        newAssignedList.add(CustomerCareTaskModel(
            doc.id,
            data["CUSTOMER_ID"] ?? "-",
            data["REGION"] ?? "",
            data["ROUTE"] ?? "",
            data["LOCATION"] ?? "",
            data["MAIN_ROAD"] ?? "",
            data["STREET_NAME"] ?? "",
            data["BUILDING_NAME"] ?? "",
            data["BUILDING_NUMBER"] ?? "",
            data["FLOOR"] ?? "",
            data["ROOM_NUMBER"] ?? "",
            data["REMARKS"] ?? "",
            dateString,
            data["CUSTOMER_STATUS"] ?? "",
            data["ADDED_ADMIN_TYPE"] ?? ""));
        print("aaaaaaaaaa");
      }
      assignedCustomerCaretList = newAssignedList;
      // filteredAssignedCustomerList = List.from(assignedCustomerCaretList);
      filteredAssignedCustomerList =
          List<CustomerCareTaskModel>.from(assignedCustomerCaretList);

      print("Loaded ${assignedCustomerCaretList.length} assigned items");
    } catch (e) {
      debugPrint("Error fetching assigned shift location requests: $e");
    } finally {
      session.end();
      assignedPendingLoading = false;
      notifyListeners();
    }
  }

  Future<void> assignPendingRequest(BuildContext context, String requestId,
      String addedById, String addedByName, String addedByPhone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'assignPendingRequest',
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

      print("sadddasdasd");
      print(requestId);

      // Update the request status in Firestore
      await db.collection('CUSTOMER_CARE_LOGS').doc(requestId).set({
        'CUSTOMER_STATUS': 'ASSIGNED',
        'ASSIGNED_BY': addedByName,
        'ASSIGNED_BY_ID': addedById,
        'ASSIGNED_AT': DateTime.now(),
        'ACKNOWLEDGMENT_STATUS': 'PENDING',
      }, SetOptions(merge: true));

      session.trackUpdate("CUSTOMER_CARE_LOGS", requestId, 1);

      await db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(requestId).delete();

      await db.collection('PHONE_ORDERS').doc("CCE_$requestId").set({
        'CUSTOMER_STATUS': 'ASSIGNED',
        'ASSIGNED_BY': addedByName,
        'ASSIGNED_BY_ID': addedById,
        'ASSIGNED_AT': DateTime.now(),
        'ACKNOWLEDGMENT_STATUS': 'PENDING',
      }, SetOptions(merge: true));

      session.trackUpdate("PHONE_ORDERS", "CCE_$requestId", 1);

      await db.collection('PHONE_ORDER_CUSTOMER').doc(requestId).set({
        'CUSTOMER_STATUS': 'ASSIGNED',
        'ASSIGNED_BY': addedByName,
        'ASSIGNED_BY_ID': addedById,
        'ASSIGNED_AT': DateTime.now(),
        'ACKNOWLEDGMENT_STATUS': 'PENDING',
      }, SetOptions(merge: true));

      session.trackUpdate("PHONE_ORDER_CUSTOMER", requestId, 1);

      print("knblk");
      // pendingCustomerCareList.removeWhere((element) => element.docId==requestId,);
      // filteredPendingCustomerCareList.removeWhere((element) => element.docId==requestId,);
      taskCount--;
      // Close the loading dialog
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request assigned successfully'),
          // backgroundColor: ,
        ),
      );

      // fetchShiftLocationRequests();
      fetchAssignedPhoneOrders(addedById);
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

  /// home screen over view

  int totalCustomersCount = 0;
  int completedCustomersCount = 0;
  int cancelledCustomersCount = 0;
  int withdrewCustomersCount = 0;
  int unavailableCustomersCount = 0;
  double totalBottlesCount = 0;
  double totalCompletedBottlesCount = 0;
  double totalCancelledBottlesCount = 0;
  double totalWithdrewBottlesCount = 0;
  double totalUnavailableBottlesCount = 0;
  double totalPendingBottlesCount = 0;
  int totalPhoneOrders = 0;
  int completedPhoneOrders = 0;
  int cancelledPhoneOrders = 0;
  List<ProgressBarItemRoute> _routeProgressBarsCount = [];
  List<ProgressBarItemRoute> get routeProgressBarsCount =>
      _routeProgressBarsCount;
  // ---------- State in your provider ----------

  List<ProgressBarItemRoute> _filteredRouteProgressBars = [];
  List<ProgressBarItemRoute> get filteredrouteProgressBarsCount =>
      _filteredRouteProgressBars;
  // active filter → return hits only

  void searchRouteProgressBars(String query) {
    final text = query.trim().toLowerCase();

    if (text.isEmpty) {
      // show every route again
      _filteredRouteProgressBars = List.from(_routeProgressBarsCount);
    } else {
      _filteredRouteProgressBars = _routeProgressBarsCount
          .where((item) => item.routeNumber.toLowerCase().contains(text))
          .toList();
    }

    notifyListeners();
  }

  bool isRouteProgressLoading = false;
  setRouteProgressLoading(bool value) {
    isRouteProgressLoading = value;
    notifyListeners();
  }

  bool isGMLoading = false;
  setGMLoading(bool value) {
    isGMLoading = value;
    notifyListeners();
  }

  final Map<String, Map<String, dynamic>> _cachedDeliveryProgressMap = {};

  Future<void> fetchTodayDeliveriesCountProgress(
      String regionId, DateTime startDate, DateTime endDate,
      {bool forceRefresh = false}) async {
    setRouteProgressLoading(true);
    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    withdrewCustomersCount = 0;
    unavailableCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalWithdrewBottlesCount = 0;
    totalUnavailableBottlesCount = 0;
    totalPendingBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;
    _routeProgressBarsCount = []; // Clear existing route progress data
    _filteredRouteProgressBars = []; // Clear existing route progress data

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    FirebaseFirestore db = FirebaseFirestore.instance;

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountProgress',
    );
    try {
      // Fetch routes for the region
      QuerySnapshot routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      session.trackRead("ROUTES",
          "REGION_ID=$regionId",routesSnapshot.size);

      // Fetch all necessary data concurrently
      final results = await Future.wait([
        // Query 1: Total customers count for today
        db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("DELIVERY_DAY", arrayContains: today)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .count()
            .get(),

        // Query 2: Total bottles for today
        db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("DELIVERY_DAY", arrayContains: today)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .aggregate(sum('DSR_BOTTLES'))
            .get(),

        // Query 3: Get customers for today
        db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .where("DELIVERY_DAY", arrayContains: today)
            .get(),

        // Query 4: Get completed bills for date range
        db
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("REGION_ID", isEqualTo: regionId)
            .get(),

        // Query 5: Get completed bottles count
        db
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("REGION_ID", isEqualTo: regionId)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // Query 6: Get cancelled bills
        db
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("REGION_ID", isEqualTo: regionId)
            .get(),

        // Query 7: Get cancelled bottles count
        db
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("REGION_ID", isEqualTo: regionId)
            .aggregate(sum('DSR_BOTTLES'))
            .get(),

        // Query 8: Get phone orders to filter SE
        db
            .collection("PHONE_ORDERS")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .where("REGION_ID", isEqualTo: regionId)
            .get(),
      ]);

      // Extract results
      final customersCount = results[0] as AggregateQuerySnapshot;
      final totalBottleQuery = results[1] as AggregateQuerySnapshot;
      final querySnapshot = results[2] as QuerySnapshot;
      final billQuerySnapshot = results[3] as QuerySnapshot;
      final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
      final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
      final cancelBillCancelledBottleQuery =
          results[6] as AggregateQuerySnapshot;
      final phoneOrdersSnapshot = results[7] as QuerySnapshot;

      session.trackRead("CUSTOMERS",
          "REGION_ID=$regionId,DELIVERY_DAY=$today,CUSTOMER_STATUS=ACTIVE", 1);
      session.trackRead("CUSTOMERS",
          "REGION_ID=$regionId,DELIVERY_DAY=$today,CUSTOMER_STATUS=ACTIVE", 1);
      session.trackRead("CUSTOMERS",
          "REGION_ID=$regionId,CUSTOMER_STATUS=ACTIVE,DELIVERY_DAY=$today",querySnapshot.size);
      session.trackRead("BILLS",
          "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=COMPLETED,REGION_ID=$regionId",billQuerySnapshot.size);
      session.trackRead("BILLS",
          "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=COMPLETED,REGION_ID=$regionId", 1);
      session.trackRead("BILLS",
          "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=CANCELLED,REGION_ID=$regionId",cancelBillQuerySnapshot.size);
      session.trackRead("BILLS",
          "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=CANCELLED,REGION_ID=$regionId", 1);
      session.trackRead("PHONE_ORDERS",
          "ADDED_DATE=$startDate..$endDate,REGION_ID=$regionId",phoneOrdersSnapshot.size);

      // Filter phone orders to exclude Sales Executive
      final filteredPhoneDocs = phoneOrdersSnapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) return false;
        final fromWhere = (data['FROM_WHERE'] ?? data['fromWhere'] ?? '')
            .toString()
            .toUpperCase();
        final addedAdminType =
            (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
        final addedByType =
            (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
        return fromWhere != 'SALES_EXECUTIVE' &&
            fromWhere != 'SALES EXECUTIVE' &&
            addedAdminType != 'SALES EXECUTIVE' &&
            addedByType != 'SALES EXECUTIVE' &&
            addedAdminType != 'SALESEXECUTIVE' &&
            addedByType != 'SALESEXECUTIVE' &&
            addedAdminType != 'SE' &&
            addedByType != 'SE';
      }).toList();

      totalPhoneOrders = filteredPhoneDocs.length;
      completedPhoneOrders = filteredPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        return data?['PHONE_ORDER_STATUS'] == 'COMPLETED';
      }).length;
      cancelledPhoneOrders = filteredPhoneDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        return data?['PHONE_ORDER_STATUS'] == 'CANCELLED';
      }).length;
      totalCustomersCount = customersCount.count ?? 0;
      totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

      // Process customers data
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

      // Completed bills
      List<String> billCustomerIds = billQuerySnapshot.docs
          .where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final addedAdminType =
                (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
            final addedByType =
                (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
            final addedByRole =
                (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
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
            final fromWhere =
                (data['FROM_WHERE'] ?? '').toString().toUpperCase();
            final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
            return fromWhere != "PHONE_ORDER" &&
                fromWhere != "PHONE ORDER" &&
                fromWhere != "PHONEORDER" &&
                phoneOrderId.isEmpty;
          })
          .map((doc) =>
              (doc.data() as Map<String, dynamic>)["CUSTOMER_ID"]?.toString() ??
              "")
          .where((id) => id.isNotEmpty)
          .toList();

      List<Map<String, dynamic>> filteredCustomers = rawData
          .where((customerData) =>
              billCustomerIds.contains(customerData["id"]?.toString()))
          .toList();

      List<String> withdrewCancelBillCustomerIds = [];
      List<String> unavailableCancelBillCustomerIds = [];

      for (final doc in cancelBillQuerySnapshot.docs) {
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
        final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
        final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
        if (fromWhere == "PHONE_ORDER" ||
            fromWhere == "PHONE ORDER" ||
            fromWhere == "PHONEORDER" ||
            phoneOrderId.isNotEmpty) {
          continue;
        }
        final customerId = data["CUSTOMER_ID"]?.toString() ?? "";
        if (customerId.isEmpty || billCustomerIds.contains(customerId)) {
          continue;
        }
        final cancelType = (data['CANCELLATION_TYPE'] ?? '').toString();
        if (cancelType == 'Unavailable') {
          unavailableCancelBillCustomerIds.add(customerId);
        } else {
          withdrewCancelBillCustomerIds.add(customerId);
        }
      }

      List<String> cancelBillCustomerIds = [
        ...withdrewCancelBillCustomerIds,
        ...unavailableCancelBillCustomerIds
      ];

      List<Map<String, dynamic>> withdrewFilteredCustomers = rawData
          .where((customerData) => withdrewCancelBillCustomerIds
              .contains(customerData["id"]?.toString()))
          .toList();

      List<Map<String, dynamic>> unavailableFilteredCustomers = rawData
          .where((customerData) => unavailableCancelBillCustomerIds
              .contains(customerData["id"]?.toString()))
          .toList();

      List<Map<String, dynamic>> cancelFilteredCustomers = [
        ...withdrewFilteredCustomers,
        ...unavailableFilteredCustomers,
      ];

      completedCustomersCount = filteredCustomers.length;
      totalCompletedBottlesCount =
          billCompletedBottleQuery.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      withdrewCustomersCount = withdrewFilteredCustomers.length;
      unavailableCustomersCount = unavailableFilteredCustomers.length;
      cancelledCustomersCount =
          withdrewCustomersCount + unavailableCustomersCount;

      totalWithdrewBottlesCount = 0;
      totalUnavailableBottlesCount = 0;

      for (final doc in cancelBillQuerySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        final customerId = data?['CUSTOMER_ID'] as String? ?? '';
        if (customerId.isNotEmpty && billCustomerIds.contains(customerId)) {
          continue;
        }
        final value = data?['DSR_BOTTLES'] ?? 0;
        double amt = 0.0;
        if (value is num) {
          amt = value.toDouble();
        } else if (value is String) {
          amt = double.tryParse(value) ?? 0.0;
        }
        final cancelType = (data?['CANCELLATION_TYPE'] ?? '').toString();
        if (cancelType == 'Unavailable') {
          totalUnavailableBottlesCount += amt;
        } else {
          totalWithdrewBottlesCount += amt;
        }
      }
      totalCancelledBottlesCount =
          totalWithdrewBottlesCount + totalUnavailableBottlesCount;

      totalPendingBottlesCount = rawData
          .where((e) =>
              !billCustomerIds.contains(e['id']?.toString()) &&
              !cancelBillCustomerIds.contains(e['id']?.toString()))
          .fold<double>(0.0, (p, e) {
        try {
          final value = e['DSR_BOTTLES'];
          if (value is num) return p + value.toDouble();
          if (value is String) return p + (double.tryParse(value) ?? 0.0);
        } catch (err) {
          print("Error parsing pending DSR_BOTTLES: $err");
        }
        return p;
      });

      // Calculate route progress
      for (var routeDoc in routesSnapshot.docs) {
        String routeNumber = routeDoc['ROUTE_NO']?.toString() ?? '';

        // Filter customers for this route
        List<Map<String, dynamic>> routeCustomers = rawData
            .where((customer) =>
                customer['ROUTE_NUMBER']?.toString() == routeNumber)
            .toList();

        int totalRouteCustomers = routeCustomers.length;
        int deliveredCount = filteredCustomers
            .where((customer) =>
                customer['ROUTE_NUMBER']?.toString() == routeNumber)
            .length;

        int cancelledCount = cancelFilteredCustomers
            .where((customer) =>
                customer['ROUTE_NUMBER']?.toString() == routeNumber)
            .length;
        int pendingCount =
            totalRouteCustomers - (deliveredCount + cancelledCount);

        // Calculate flex values based on counts relative to total
        int totalCount = deliveredCount + cancelledCount + pendingCount;
        int flex1 = totalCount > 0 ? (deliveredCount * 100 ~/ totalCount) : 0;
        int flex2 = totalCount > 0 ? (cancelledCount * 100 ~/ totalCount) : 0;
        int flex3 = totalCount > 0 ? (pendingCount * 100 ~/ totalCount) : 0;

        // Add to routeProgressBars
        _routeProgressBarsCount.add(ProgressBarItemRoute(
          deliveredCount: deliveredCount,
          cancelledCount: cancelledCount,
          pendingCount: pendingCount,
          flex1: flex1,
          flex2: flex2,
          flex3: flex3,
          routeNumber: routeNumber,
          total: totalRouteCustomers,
        ));
      }
      _filteredRouteProgressBars = List.from(_routeProgressBarsCount);
      notifyListeners();
      setRouteProgressLoading(false);
    } catch (e) {
      setRouteProgressLoading(false);
      print('Error fetching route progress: $e');
      // Optionally handle error (e.g., show a snackbar)
    } finally {
      session.end();
    }
  }

  // ===================== GM ROUTE OVERVIEW (ALL REGIONS LAZY FETCH) =====================
  List<ProgressBarItemRoute> _gmRouteProgressBarsCount = [];
  List<ProgressBarItemRoute> get gmRouteProgressBarsCount =>
      _gmRouteProgressBarsCount;

  List<ProgressBarItemRoute> _filteredGmRouteProgressBars = [];
  List<ProgressBarItemRoute> get filteredGmRouteProgressBarsCount =>
      _filteredGmRouteProgressBars;

  bool isGmRouteProgressLoading = false;
  bool isGmRouteLoadingMore = false;
  bool hasMoreGmRoutes = true;
  DocumentSnapshot? _lastGmRouteDoc;

  String _gmRouteSearchQuery = '';
  String _gmRegionSearchQuery = '';

  Map<String, int> _gmRouteCustCountMap = {};
  Map<String, int> _gmRouteDeliveredCountMap = {};
  Map<String, int> _gmRouteCancelledCountMap = {};

  void setGmRouteProgressLoading(bool value) {
    isGmRouteProgressLoading = value;
    notifyListeners();
  }

  Future<void> searchGmRoutes({String? routeQuery, String? regionQuery}) async {
    if (routeQuery != null)
      _gmRouteSearchQuery = routeQuery.trim().toLowerCase();
    if (regionQuery != null)
      _gmRegionSearchQuery = regionQuery.trim().toLowerCase();

    final Set<String> seenKeys = {};
    if (_gmRouteSearchQuery.isEmpty && _gmRegionSearchQuery.isEmpty) {
      _filteredGmRouteProgressBars = _gmRouteProgressBarsCount.where((item) {
        final key =
            "${item.routeNumber.trim().toLowerCase()}_${item.regionId.trim().toLowerCase()}_${item.regionName.trim().toLowerCase()}";
        if (seenKeys.contains(key)) return false;
        seenKeys.add(key);
        return true;
      }).toList();
      notifyListeners();
      return;
    }

    // First filter locally in already loaded routes with deduplication
    _filteredGmRouteProgressBars = _gmRouteProgressBarsCount.where((item) {
      final matchesRoute = _gmRouteSearchQuery.isEmpty ||
          item.routeNumber.toLowerCase().contains(_gmRouteSearchQuery);
      final matchesRegion = _gmRegionSearchQuery.isEmpty ||
          item.regionName.toLowerCase().contains(_gmRegionSearchQuery) ||
          item.regionId.toLowerCase().contains(_gmRegionSearchQuery);
      if (!matchesRoute || !matchesRegion) return false;

      final key =
          "${item.routeNumber.trim().toLowerCase()}_${item.regionId.trim().toLowerCase()}_${item.regionName.trim().toLowerCase()}";
      if (seenKeys.contains(key)) return false;
      seenKeys.add(key);
      return true;
    }).toList();
    notifyListeners();

    // Query Firestore for un-fetched matching routes if user searched
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchGmRoutes',
    );
    try {
      FirebaseFirestore db = FirebaseFirestore.instance;
      QuerySnapshot searchSnap = await db.collection('ROUTES').get();
      session.trackRead('ROUTES', 'query', searchSnap.docs.length);

      List<QueryDocumentSnapshot> matchingDocs = searchSnap.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNo = (data['ROUTE_NO'] ?? data['ROUTE_NUMBER'] ?? '')
            .toString()
            .toLowerCase();
        final regName = (data['REGION_NAME'] ?? data['REGION'] ?? '')
            .toString()
            .toLowerCase();
        final regId = (data['REGION_ID'] ?? '').toString().toLowerCase();

        final matchesR = _gmRouteSearchQuery.isEmpty ||
            routeNo.contains(_gmRouteSearchQuery);
        final matchesReg = _gmRegionSearchQuery.isEmpty ||
            regName.contains(_gmRegionSearchQuery) ||
            regId.contains(_gmRegionSearchQuery);
        return matchesR && matchesReg;
      }).toList();

      List<QueryDocumentSnapshot> newDocs = matchingDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final rNo = (data['ROUTE_NO'] ?? data['ROUTE_NUMBER'] ?? '')
            .toString()
            .trim()
            .toLowerCase();
        final regId = (data['REGION_ID'] ?? '').toString().trim().toLowerCase();
        final regName = (data['REGION_NAME'] ?? data['REGION'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        return !_gmRouteProgressBarsCount.any((item) {
          final itemRNo = item.routeNumber.trim().toLowerCase();
          final itemRegId = item.regionId.trim().toLowerCase();
          final itemRegName = item.regionName.trim().toLowerCase();
          return itemRNo == rNo &&
              ((regId.isNotEmpty && itemRegId == regId) ||
                  (regName.isNotEmpty && itemRegName == regName) ||
                  (regId.isEmpty && regName.isEmpty));
        });
      }).toList();

      if (newDocs.isNotEmpty) {
        _processGmRoutesBatch(newDocs);
        final Set<String> updatedKeys = {};
        _filteredGmRouteProgressBars = _gmRouteProgressBarsCount.where((item) {
          final matchesRoute = _gmRouteSearchQuery.isEmpty ||
              item.routeNumber.toLowerCase().contains(_gmRouteSearchQuery);
          final matchesRegion = _gmRegionSearchQuery.isEmpty ||
              item.regionName.toLowerCase().contains(_gmRegionSearchQuery) ||
              item.regionId.toLowerCase().contains(_gmRegionSearchQuery);
          if (!matchesRoute || !matchesRegion) return false;

          final key =
              "${item.routeNumber.trim().toLowerCase()}_${item.regionId.trim().toLowerCase()}_${item.regionName.trim().toLowerCase()}";
          if (updatedKeys.contains(key)) return false;
          updatedKeys.add(key);
          return true;
        }).toList();
        notifyListeners();
      }
    } catch (e) {
      print('Error querying Firestore for search: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchGMDeliveriesCountProgress(
      DateTime startDate, DateTime endDate) async {
    setGmRouteProgressLoading(true);
    _gmRouteProgressBarsCount.clear();
    _filteredGmRouteProgressBars.clear();
    _gmRouteCustCountMap.clear();
    _gmRouteDeliveredCountMap.clear();
    _gmRouteCancelledCountMap.clear();
    _lastGmRouteDoc = null;
    hasMoreGmRoutes = true;
    _gmRouteSearchQuery = '';
    _gmRegionSearchQuery = '';

    String today = DateFormat('EEEE').format(startDate);
    DateTime startOfDay =
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    DateTime endOfDay =
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    FirebaseFirestore db = FirebaseFirestore.instance;

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchGMDeliveriesCountProgress',
    );
    try {
      // 1. Fetch only initial batch of 50 routes
      final routesSnapshot = await db.collection('ROUTES').limit(50).get();
      session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);

      if (routesSnapshot.docs.length < 50) {
        hasMoreGmRoutes = false;
      }
      if (routesSnapshot.docs.isNotEmpty) {
        _lastGmRouteDoc = routesSnapshot.docs.last;
      }

      // 2. Fetch customer and bill stats scoped strictly to these 50 routes
      await _fetchAndProcessGmRoutesData(
        routesSnapshot.docs,
        today,
        startOfDay,
        endOfDay,
        startDateStr,
        endDateStr,
      );

      _filteredGmRouteProgressBars = List.from(_gmRouteProgressBarsCount);
      setGmRouteProgressLoading(false);
    } catch (e) {
      setGmRouteProgressLoading(false);
      print('Error fetching GM route progress: $e');
    } finally {
      session.end();
    }
  }

  Future<void> _fetchAndProcessGmRoutesData(
      List<QueryDocumentSnapshot> routeDocs,
      String today,
      DateTime startOfDay,
      DateTime endOfDay,
      String startDateStr,
      String endDateStr) async {
    FirebaseFirestore db = FirebaseFirestore.instance;

    List<String> routeNumbers = routeDocs
        .map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return (data['ROUTE_NO'] ?? data['ROUTE_NUMBER'] ?? '').toString();
        })
        .where((r) => r.isNotEmpty)
        .toList();

    if (routeNumbers.isEmpty) {
      _processGmRoutesBatch(routeDocs);
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAndProcessGmRoutesData',
    );
    try {
      // Fetch active customers for these specific routes in chunks of 30
      List<QueryDocumentSnapshot> custDocs = [];
      for (int i = 0; i < routeNumbers.length; i += 30) {
        final chunk = routeNumbers.sublist(
            i, i + 30 > routeNumbers.length ? routeNumbers.length : i + 30);
        final snap = await db
            .collection('CUSTOMERS')
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .where("DELIVERY_DAY", arrayContains: today)
            .where("ROUTE_NUMBER", whereIn: chunk)
            .get();

        session.trackRead("CUSTOMERS",
            "CUSTOMER_STATUS=ACTIVE,DELIVERY_DAY=$today,ROUTE_NUMBER IN [${chunk.join(',')}]",snap.size);
        for (final doc in snap.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          final fromWhere = (data['FROM_WHERE'] ?? data['fromWhere'] ?? '')
              .toString()
              .toUpperCase();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE' ||
              fromWhere == 'SALES_EXECUTIVE' ||
              fromWhere == 'SALES EXECUTIVE') {
            continue;
          }
          custDocs.add(doc);
        }
      }

      // Fetch bills for these specific routes in chunks of 30
      Set<String> billCustomerIds = {};
      Set<String> cancelBillCustomerIds = {};

      for (int i = 0; i < routeNumbers.length; i += 30) {
        final chunk = routeNumbers.sublist(
            i, i + 30 > routeNumbers.length ? routeNumbers.length : i + 30);

        final billResults = await Future.wait([
          db
              .collection("BILLS")
              .where("ROUTE_NUMBER", whereIn: chunk)
              .where('ADDED_BY_DATE',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where('ADDED_BY_DATE',
                  isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
              .where("STATUS", isEqualTo: "COMPLETED")
              .get(),
          db
              .collection("BILLS")
              .where("ROUTE_NUMBER", whereIn: chunk)
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
              .where("STATUS", isEqualTo: "COMPLETED")
              .get(),
          db
              .collection("BILLS")
              .where("ROUTE_NUMBER", whereIn: chunk)
              .where('ADDED_BY_DATE',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where('ADDED_BY_DATE',
                  isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
              .where("STATUS", isEqualTo: "CANCELLED")
              .get(),
          db
              .collection("BILLS")
              .where("ROUTE_NUMBER", whereIn: chunk)
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
              .where("STATUS", isEqualTo: "CANCELLED")
              .get(),
        ]);

        session.trackRead("BILLS",
            "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=COMPLETED,ROUTE_NUMBER IN [${chunk.join(',')}]", 1);
        session.trackRead("BILLS",
            "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=COMPLETED,ROUTE_NUMBER IN [${chunk.join(',')}]", 1);
        session.trackRead("BILLS",
            "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=CANCELLED,ROUTE_NUMBER IN [${chunk.join(',')}]", 1);
        session.trackRead("BILLS",
            "ADDED_BY_DATE=$startDateStr..$endDateStr,STATUS=CANCELLED,ROUTE_NUMBER IN [${chunk.join(',')}]", 1);

        bool _isSEorPhoneBill(Map<String, dynamic> data) {
          final addedAdminType =
              (data['ADDED_ADMIN_TYPE'] ?? '').toString().toUpperCase();
          final addedByType =
              (data['ADDED_BY_TYPE'] ?? '').toString().toUpperCase();
          final addedByRole = (data['ADDED_BY_ROLE'] ?? data['JOB_ROLE'] ?? '')
              .toString()
              .toUpperCase();
          final fromWhere = (data['FROM_WHERE'] ?? data['fromWhere'] ?? '')
              .toString()
              .toUpperCase();
          final phoneOrderId =
              (data['PHONE_ORDER_ID'] ?? data['phoneOrderId'] ?? '').toString();
          if (addedAdminType == 'SALES EXECUTIVE' ||
              addedByType == 'SALES EXECUTIVE' ||
              addedByRole == 'SALES EXECUTIVE' ||
              addedAdminType == 'SALESEXECUTIVE' ||
              addedByType == 'SALESEXECUTIVE' ||
              addedAdminType == 'SE' ||
              addedByType == 'SE' ||
              fromWhere == 'SALES_EXECUTIVE' ||
              fromWhere == 'SALES EXECUTIVE') {
            return true;
          }
          if (fromWhere == "PHONE_ORDER" ||
              fromWhere == "PHONE ORDER" ||
              fromWhere == "PHONEORDER" ||
              phoneOrderId.isNotEmpty) {
            return true;
          }
          return false;
        }

        for (var doc in (billResults[0] as QuerySnapshot).docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (_isSEorPhoneBill(data)) continue;
          final id = data["CUSTOMER_ID"]?.toString();
          if (id != null && id.isNotEmpty) billCustomerIds.add(id);
        }
        for (var doc in (billResults[1] as QuerySnapshot).docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (_isSEorPhoneBill(data)) continue;
          final id = data["CUSTOMER_ID"]?.toString();
          if (id != null && id.isNotEmpty) billCustomerIds.add(id);
        }
        for (var doc in (billResults[2] as QuerySnapshot).docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (_isSEorPhoneBill(data)) continue;
          final id = data["CUSTOMER_ID"]?.toString();
          if (id != null && id.isNotEmpty && !billCustomerIds.contains(id)) {
            cancelBillCustomerIds.add(id);
          }
        }
        for (var doc in (billResults[3] as QuerySnapshot).docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (_isSEorPhoneBill(data)) continue;
          final id = data["CUSTOMER_ID"]?.toString();
          if (id != null && id.isNotEmpty && !billCustomerIds.contains(id)) {
            cancelBillCustomerIds.add(id);
          }
        }
      }

      // Aggregate counts per route
      for (var doc in custDocs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNo = data['ROUTE_NUMBER']?.toString() ?? '';
        final custId = doc.id;

        if (routeNo.isNotEmpty) {
          _gmRouteCustCountMap[routeNo] =
              (_gmRouteCustCountMap[routeNo] ?? 0) + 1;
          if (billCustomerIds.contains(custId)) {
            _gmRouteDeliveredCountMap[routeNo] =
                (_gmRouteDeliveredCountMap[routeNo] ?? 0) + 1;
          } else if (cancelBillCustomerIds.contains(custId)) {
            _gmRouteCancelledCountMap[routeNo] =
                (_gmRouteCancelledCountMap[routeNo] ?? 0) + 1;
          }
        }
      }
    } catch (e) {
      print('Error processing route batch data: $e');
    } finally {
      session.end();
    }

    _processGmRoutesBatch(routeDocs);
  }

  Future<void> fetchMoreGMRoutes(DateTime startDate, DateTime endDate) async {
    if (isGmRouteLoadingMore || !hasMoreGmRoutes || _lastGmRouteDoc == null) {
      return;
    }
    isGmRouteLoadingMore = true;
    notifyListeners();

    String today = DateFormat('EEEE').format(startDate);
    DateTime startOfDay =
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    DateTime endOfDay =
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMoreGMRoutes',
    );
    try {
      FirebaseFirestore db = FirebaseFirestore.instance;
      QuerySnapshot nextRoutesSnapshot = await db
          .collection('ROUTES')
          .startAfterDocument(_lastGmRouteDoc!)
          .limit(50)
          .get();

      session.trackRead("ROUTES",
          "LAST_DOC_ID=${_lastGmRouteDoc!.id}",nextRoutesSnapshot.size);

      if (nextRoutesSnapshot.docs.length < 50) {
        hasMoreGmRoutes = false;
      }
      if (nextRoutesSnapshot.docs.isNotEmpty) {
        _lastGmRouteDoc = nextRoutesSnapshot.docs.last;
        await _fetchAndProcessGmRoutesData(
          nextRoutesSnapshot.docs,
          today,
          startOfDay,
          endOfDay,
          startDateStr,
          endDateStr,
        );
      }

      searchGmRoutes();
    } catch (e) {
      print('Error fetching more GM routes: $e');
    } finally {
      session.end();
      isGmRouteLoadingMore = false;
      notifyListeners();
    }
  }

  void _processGmRoutesBatch(List<QueryDocumentSnapshot> routeDocs) {
    for (var routeDoc in routeDocs) {
      Map<String, dynamic> data = routeDoc.data() as Map<String, dynamic>;
      String routeNumber = data['ROUTE_NO']?.toString() ??
          data['ROUTE_NUMBER']?.toString() ??
          '';
      String regionName = data['REGION_NAME']?.toString() ??
          data['REGION']?.toString() ??
          data['REGION_ID']?.toString() ??
          '';
      String regionId = data['REGION_ID']?.toString() ?? '';

      if (routeNumber.isEmpty) continue;

      final bool isDuplicate = _gmRouteProgressBarsCount.any((item) {
        final sameRoute = item.routeNumber.trim().toLowerCase() ==
            routeNumber.trim().toLowerCase();
        final sameRegId = regionId.isNotEmpty && item.regionId.isNotEmpty
            ? item.regionId.trim().toLowerCase() ==
                regionId.trim().toLowerCase()
            : true;
        final sameRegName = regionName.isNotEmpty && item.regionName.isNotEmpty
            ? item.regionName.trim().toLowerCase() ==
                regionName.trim().toLowerCase()
            : true;
        return sameRoute && sameRegId && sameRegName;
      });

      if (isDuplicate) continue;

      int totalRouteCustomers = _gmRouteCustCountMap[routeNumber] ?? 0;
      int deliveredCount = _gmRouteDeliveredCountMap[routeNumber] ?? 0;
      int cancelledCount = _gmRouteCancelledCountMap[routeNumber] ?? 0;
      int pendingCount =
          totalRouteCustomers - (deliveredCount + cancelledCount);
      if (pendingCount < 0) pendingCount = 0;

      int totalCount = deliveredCount + cancelledCount + pendingCount;
      int flex1 = totalCount > 0 ? (deliveredCount * 100 ~/ totalCount) : 0;
      int flex2 = totalCount > 0 ? (cancelledCount * 100 ~/ totalCount) : 0;
      int flex3 = totalCount > 0 ? (pendingCount * 100 ~/ totalCount) : 0;

      _gmRouteProgressBarsCount.add(ProgressBarItemRoute(
        deliveredCount: deliveredCount,
        cancelledCount: cancelledCount,
        pendingCount: pendingCount,
        flex1: flex1,
        flex2: flex2,
        flex3: flex3,
        routeNumber: routeNumber,
        total: totalRouteCustomers,
        regionName: regionName,
        regionId: regionId,
      ));
    }
  }

  bool isLoadingCounts = false;
  setLoadingCounts(bool value) {
    isLoadingCounts = value;
    notifyListeners();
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

  Future<void> fetchTodayDeliveriesCount(
    String regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCount',
    );
    try {
      log("fetching today deliveries count SM from backend...");

      // RESET
      totalCustomersCount = 0;
      completedCustomersCount = 0;
      cancelledCustomersCount = 0;
      withdrewCustomersCount = 0;
      unavailableCustomersCount = 0;
      totalBottlesCount = 0;
      totalCompletedBottlesCount = 0;
      totalCancelledBottlesCount = 0;
      totalWithdrewBottlesCount = 0;
      totalUnavailableBottlesCount = 0;
      totalPendingBottlesCount = 0;
      totalPhoneOrders = 0;
      completedPhoneOrders = 0;
      cancelledPhoneOrders = 0;
      smCurrentPercent = 0;
      totalPetBottles = 0;
      totalBuildings = 0;
      totalDeliveredBuilding = 0;
      totalPendingBuilding = 0;
      totalCancelledBuildings = 0;

      buildingOverView = [];
      totalProgressItems = [];
      cancelledProgressItems = [];
      deliveredProgressItems = [];
      pendingProgressItems = [];

      final url = Uri.parse(
        "$backendUrl/api/today-delivery-overview"
        // "http://localhost:8080/api/today-delivery-overview"
        "?regionId=$regionId"
        "&startDate=${startDate.toIso8601String()}"
        "&endDate=${endDate.toIso8601String()}",
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception("Failed to load dashboard data");
      }

      final body = jsonDecode(response.body);

      if (body['success'] != true) {
        throw Exception(body['message'] ?? "Something went wrong");
      }

      final data = body['data'];

      // ASSIGN EXISTING VARIABLES
      totalCustomersCount = (data['totalCustomersCount'] ?? 0);
      completedCustomersCount = (data['completedCustomersCount'] ?? 0);
      cancelledCustomersCount = (data['cancelledCustomersCount'] ?? 0);
      withdrewCustomersCount = (data['withdrewCustomersCount'] ?? 0);
      unavailableCustomersCount = (data['unavailableCustomersCount'] ?? 0);

      totalBottlesCount = (data['totalBottlesCount'] ?? 0).toDouble();

      totalCompletedBottlesCount =
          (data['totalCompletedBottlesCount'] ?? 0).toDouble();

      totalCancelledBottlesCount =
          (data['totalCancelledBottlesCount'] ?? 0).toDouble();

      totalWithdrewBottlesCount =
          (data['totalWithdrewBottlesCount'] ?? 0).toDouble();

      totalUnavailableBottlesCount =
          (data['totalUnavailableBottlesCount'] ?? 0).toDouble();

      totalPendingBottlesCount =
          (data['totalPendingBottlesCount'] ?? 0).toDouble();

      totalPhoneOrders = (data['totalPhoneOrders'] ?? 0);
      completedPhoneOrders = (data['completedPhoneOrders'] ?? 0);
      cancelledPhoneOrders = (data['cancelledPhoneOrders'] ?? 0);

      smCurrentPercent = (data['smCurrentPercent'] ?? 0).toDouble();

      totalPetBottles = (data['totalProgressItems']?[3] ?? 0);

      // BUILDING OVERVIEW
      final buildingData = data['buildingOverView'] ?? {};
      buildingOverView = [
        ChartData(
          delivered: buildingData['delivered'] ?? 0,
          pending: buildingData['pending'] ?? 0,
          cancelled: buildingData['cancelled'] ?? 0,
        ),
      ];

      totalBuildings = data['totalBuildings'] ??
          buildingData['total'] ??
          ((buildingData['delivered'] ?? 0) +
              (buildingData['pending'] ?? 0) +
              (buildingData['cancelled'] ?? 0));
      totalDeliveredBuilding =
          data['totalDeliveredBuilding'] ?? buildingData['delivered'] ?? 0;
      totalPendingBuilding =
          data['totalPendingBuilding'] ?? buildingData['pending'] ?? 0;
      totalCancelledBuildings =
          data['totalCancelledBuildings'] ?? buildingData['cancelled'] ?? 0;

      // PROGRESS ARRAYS
      totalProgressItems = List<int>.from(data['totalProgressItems'] ?? []);
      cancelledProgressItems =
          List<int>.from(data['cancelledProgressItems'] ?? []);
      deliveredProgressItems =
          List<int>.from(data['deliveredProgressItems'] ?? []);
      pendingProgressItems = List<int>.from(data['pendingProgressItems'] ?? []);

      notifyListeners();

      print("Sales Manager dashboard loaded successfully from backend");
    } catch (e) {
      print("Sales Manager Dashboard API Error: $e");
    } finally {
      session.end();
    }
  }

  // Future<void> fetchTodayDeliveriesCount(
  //   String regionId,
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   // ---------- reset ----------
  //   print("fetching today deliveries count...");
  //   totalCustomersCount = 0;
  //   completedCustomersCount = 0;
  //   cancelledCustomersCount = 0;
  //   totalBottlesCount = 0;
  //   totalCompletedBottlesCount = 0;
  //   totalCancelledBottlesCount = 0;
  //   totalPhoneOrders = 0;
  //   completedPhoneOrders = 0;
  //   cancelledPhoneOrders = 0;

  //   final today = DateFormat('EEEE').format(startDate);

  //   // ---------- 1st network round ----------
  //   final custSnap = await db
  //       .collection('CUSTOMERS')
  //       .where('REGION_ID', isEqualTo: regionId)
  //       .where('DELIVERY_DAY', isEqualTo: today)
  //       .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
  //       .get();

  //   // ---------- 2nd network round ----------
  //   final billSnap = await db
  //       .collection('BILLS')
  //       .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //       .where('REGION_ID', isEqualTo: regionId)
  //       .get();

  //   // ---------- 3rd network round ----------
  //   final phoneSnap = await db
  //       .collection('PHONE_ORDERS')
  //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //       .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //       .where('REGION_ID', isEqualTo: regionId)
  //       .get();

  //   // ---------- build helper maps ----------
  //   final custById = {
  //     for (final d in custSnap.docs) d.id: d.data()..['id'] = d.id,
  //   };

  //   int sum(List<QueryDocumentSnapshot> docs, String field) =>
  //       docs.fold<int>(0, (p, e) => p + ((e[field] as int?) ?? 0));

  //   // ---------- CUSTOMERS ----------
  //   totalCustomersCount = custSnap.docs.length;
  //   totalBottlesCount = custSnap.docs
  //       .fold<int>(0, (p, e) => p + ((e['DSR_BOTTLES'] as int?) ?? 0))
  //       .toDouble();

  //   // ---------- BILLS ----------
  //   final completedBills =
  //       billSnap.docs.where((b) => b['STATUS'] == 'COMPLETED').toList();
  //   final cancelledBills =
  //       billSnap.docs.where((b) => b['STATUS'] == 'CANCELLED').toList();

  //   final completedCustIds = completedBills
  //       .map((b) => (b['CUSTOMER_ID'] as String?) ?? '')
  //       .where((id) => id.isNotEmpty)
  //       .toSet();

  //   final cancelledCustIds = cancelledBills
  //       .map((b) => (b['CUSTOMER_ID'] as String?) ?? '')
  //       .where((id) => id.isNotEmpty)
  //       .toSet();

  //   completedCustomersCount =
  //       custById.keys.where(completedCustIds.contains).length;
  //   totalCompletedBottlesCount = sum(completedBills, 'DSR_BOTTLES').toDouble();

  //   cancelledCustomersCount =
  //       custById.keys.where(cancelledCustIds.contains).length;
  //   totalCancelledBottlesCount = sum(cancelledBills, 'DSR_BOTTLES').toDouble();

  //   // ---------- PHONE ORDERS ----------
  //   totalPhoneOrders = phoneSnap.docs.length;
  //   completedPhoneOrders = phoneSnap.docs
  //       .where((p) => p['PHONE_ORDER_STATUS'] == 'COMPLETED')
  //       .length;
  //   cancelledPhoneOrders = phoneSnap.docs
  //       .where((p) => p['PHONE_ORDER_STATUS'] == 'CANCELLED')
  //       .length;

  //   // ---------- downstream ----------
  //   await updatePercentage();
  //   await fetchTodayOverView(regionId, startDate, endDate);
  //   await fetchPetBottlesOverview(regionId, startDate);
  //   notifyListeners();
  // }

  /// for bm...........

  Future<void> fetchTodayDeliveriesCountBM(
    String regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountBM',
    );
    try {
      log("fetching today deliveries count BM from backend...");

      // RESET
      totalCustomersCount = 0;
      completedCustomersCount = 0;
      cancelledCustomersCount = 0;
      withdrewCustomersCount = 0;
      unavailableCustomersCount = 0;
      totalBottlesCount = 0;
      totalCompletedBottlesCount = 0;
      totalCancelledBottlesCount = 0;
      totalWithdrewBottlesCount = 0;
      totalUnavailableBottlesCount = 0;
      totalPendingBottlesCount = 0;
      totalPhoneOrders = 0;
      completedPhoneOrders = 0;
      cancelledPhoneOrders = 0;
      smCurrentPercent = 0;
      totalPetBottles = 0;

      final url = Uri.parse(
        // "$backendUrl/api/today-delivery-overview"
        "$backendUrl/api/today-delivery-overview-bigquery"
        "?regionId=$regionId"
        "&startDate=${startDate.toIso8601String()}"
        "&endDate=${endDate.toIso8601String()}",
      );

      final response = await http.get(url);
      if (response.statusCode != 200) {
        throw Exception("Failed to load dashboard data");
      }
      final body = jsonDecode(response.body);
      if (body['success'] != true) {
        throw Exception(body['message'] ?? "Something went wrong");
      }
      final data = body['data'];

      // ===============================
      // ASSIGN EXISTING VARIABLES
      // ===============================

      totalCustomersCount = (data['totalCustomersCount'] ?? 0);
      completedCustomersCount = (data['completedCustomersCount'] ?? 0);
      cancelledCustomersCount = (data['cancelledCustomersCount'] ?? 0);
      withdrewCustomersCount = (data['withdrewCustomersCount'] ?? 0);
      unavailableCustomersCount = (data['unavailableCustomersCount'] ?? 0);

      totalBottlesCount = (data['totalBottlesCount'] ?? 0).toDouble();

      totalCompletedBottlesCount =
          (data['totalCompletedBottlesCount'] ?? 0).toDouble();

      totalCancelledBottlesCount =
          (data['totalCancelledBottlesCount'] ?? 0).toDouble();

      totalWithdrewBottlesCount =
          (data['totalWithdrewBottlesCount'] ?? 0).toDouble();

      totalUnavailableBottlesCount =
          (data['totalUnavailableBottlesCount'] ?? 0).toDouble();

      totalPendingBottlesCount =
          (data['totalPendingBottlesCount'] ?? 0).toDouble();

      totalPhoneOrders = (data['totalPhoneOrders'] ?? 0);
      completedPhoneOrders = (data['completedPhoneOrders'] ?? 0);
      cancelledPhoneOrders = (data['cancelledPhoneOrders'] ?? 0);

      smCurrentPercent = (data['smCurrentPercent'] ?? 0).toDouble();

      totalPetBottles = (data['totalProgressItems']?[3] ?? 0);

      // ===============================
      // BUILDING OVERVIEW
      // ===============================

      final buildingData = data['buildingOverView'] ?? {};
      buildingOverView = [
        ChartData(
          delivered: buildingData['delivered'] ?? 0,
          pending: buildingData['pending'] ?? 0,
          cancelled: buildingData['cancelled'] ?? 0,
        ),
      ];

      totalBuildings = data['totalBuildings'] ??
          buildingData['total'] ??
          ((buildingData['delivered'] ?? 0) +
              (buildingData['pending'] ?? 0) +
              (buildingData['cancelled'] ?? 0));
      totalDeliveredBuilding =
          data['totalDeliveredBuilding'] ?? buildingData['delivered'] ?? 0;
      totalPendingBuilding =
          data['totalPendingBuilding'] ?? buildingData['pending'] ?? 0;
      totalCancelledBuildings =
          data['totalCancelledBuildings'] ?? buildingData['cancelled'] ?? 0;

      // ===============================
      // PROGRESS ARRAYS
      // ===============================

      totalProgressItems = List<int>.from(data['totalProgressItems'] ?? []);

      cancelledProgressItems =
          List<int>.from(data['cancelledProgressItems'] ?? []);

      deliveredProgressItems =
          List<int>.from(data['deliveredProgressItems'] ?? []);

      pendingProgressItems = List<int>.from(data['pendingProgressItems'] ?? []);

      notifyListeners();

      print("Dashboard loaded successfully from backend");
    } catch (e) {
      print("Dashboard API Error: $e");
    } finally {
      session.end();
    }
  }

  /// for gm ...................

  String selectedRegionNameForSalesOverview = "All";
  String selectedRegionIdForSalesOverview = "all";
  void selectRegionForSalesOverview(String regionName, String regionId) {
    selectedRegionNameForSalesOverview = regionName;
    selectedRegionIdForSalesOverview = regionId;
    notifyListeners();

    DateTime day = selectedDate ?? DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

    fetchTodayDeliveriesCountGM(firstDate, endDate);
  }

  Future<void> fetchTodayDeliveriesCountGM(
      DateTime startDate, DateTime endDate) async {
    print(">>> [fetchTodayDeliveriesCountGM] Started with startDate: $startDate, endDate: $endDate");
    setGMLoading(true);

    // ---------- reset ----------
    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    withdrewCustomersCount = 0;
    unavailableCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalWithdrewBottlesCount = 0;
    totalUnavailableBottlesCount = 0;
    totalPendingBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;
    smCurrentPercent = 0;
    totalPetBottles = 0;
    totalBuildings = 0;
    totalDeliveredBuilding = 0;
    totalPendingBuilding = 0;
    totalCancelledBuildings = 0;

    buildingOverView = [];
    totalProgressItems = [];
    cancelledProgressItems = [];
    deliveredProgressItems = [];
    pendingProgressItems = [];

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountGM',
    );
    try {
      final url = Uri.parse(
        "$backendUrl/api/today-delivery-overview-gm-bigquery"
        // "$backendUrl/api/today-delivery-overview-gm"
        // "http://localhost:8080/api/today-delivery-overview-gm"
        "?regionId=$selectedRegionIdForSalesOverview"
        "&startDate=${startDate.toIso8601String()}"
        "&endDate=${endDate.toIso8601String()}",
      );

      print(">>> [fetchTodayDeliveriesCountGM] Sending GET request to: $url");
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception("Failed to load dashboard data");
      }

      final body = jsonDecode(response.body);

      if (body['success'] != true) {
        throw Exception(body['message'] ?? "Something went wrong");
      }

      final data = body['data'];

      // ===============================
      // ASSIGN EXISTING VARIABLES
      // ===============================
      totalCustomersCount = (data['totalCustomersCount'] ?? 0);
      completedCustomersCount = (data['completedCustomersCount'] ?? 0);
      cancelledCustomersCount = (data['cancelledCustomersCount'] ?? 0);
      withdrewCustomersCount = (data['withdrewCustomersCount'] ?? 0);
      unavailableCustomersCount = (data['unavailableCustomersCount'] ?? 0);

      totalBottlesCount = (data['totalBottlesCount'] ?? 0).toDouble();

      totalCompletedBottlesCount =
          (data['totalCompletedBottlesCount'] ?? 0).toDouble();

      totalCancelledBottlesCount =
          (data['totalCancelledBottlesCount'] ?? 0).toDouble();

      totalWithdrewBottlesCount =
          (data['totalWithdrewBottlesCount'] ?? 0).toDouble();

      totalUnavailableBottlesCount =
          (data['totalUnavailableBottlesCount'] ?? 0).toDouble();

      totalPendingBottlesCount =
          (data['totalPendingBottlesCount'] ?? 0).toDouble();

      totalPhoneOrders = (data['totalPhoneOrders'] ?? 0);
      completedPhoneOrders = (data['completedPhoneOrders'] ?? 0);
      cancelledPhoneOrders = (data['cancelledPhoneOrders'] ?? 0);

      smCurrentPercent = (data['smCurrentPercent'] ?? 0).toDouble();

      totalPetBottles = (data['totalProgressItems']?[3] ?? 0);

      // ===============================
      // BUILDING OVERVIEW
      // ===============================
      final buildingData = data['buildingOverView'] ?? {};
      buildingOverView = [
        ChartData(
          delivered: buildingData['delivered'] ?? 0,
          pending: buildingData['pending'] ?? 0,
          cancelled: buildingData['cancelled'] ?? 0,
        ),
      ];

      totalBuildings = data['totalBuildings'] ??
          buildingData['total'] ??
          ((buildingData['delivered'] ?? 0) +
              (buildingData['pending'] ?? 0) +
              (buildingData['cancelled'] ?? 0));
      totalDeliveredBuilding =
          data['totalDeliveredBuilding'] ?? buildingData['delivered'] ?? 0;
      totalPendingBuilding =
          data['totalPendingBuilding'] ?? buildingData['pending'] ?? 0;
      totalCancelledBuildings =
          data['totalCancelledBuildings'] ?? buildingData['cancelled'] ?? 0;

      // ===============================
      // PROGRESS ARRAYS
      // ===============================
      totalProgressItems = List<int>.from(data['totalProgressItems'] ?? []);

      cancelledProgressItems =
          List<int>.from(data['cancelledProgressItems'] ?? []);

      deliveredProgressItems =
          List<int>.from(data['deliveredProgressItems'] ?? []);

      pendingProgressItems = List<int>.from(data['pendingProgressItems'] ?? []);

      notifyListeners();

      print(">>> [fetchTodayDeliveriesCountGM] Success! Total Customers: $totalCustomersCount, Total Bottles: $totalBottlesCount, Percentage: $smCurrentPercent%");
      print("GM Dashboard loaded successfully from backend");
    } catch (e) {
      print("Error in fetchTodayDeliveriesCountGM: $e");
    } finally {
      session.end();
      setGMLoading(false);
    }
  }

  List<int> totalProgressItems = [];
  List<int> deliveredProgressItems = [];
  List<int> pendingProgressItems = [];
  List<int> cancelledProgressItems = [];

  double smCurrentPercent = 0;
  Future<void> updatePercentage() async {
    print("heree count");
    print("heree count" + completedCustomersCount.toString());
    print("heree count" + cancelledCustomersCount.toString());
    print("heree count" + totalCustomersCount.toString());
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

  int totalCancelledBottles = 0;
  int totalBuildings = 0;
  int totalCancelledBuildings = 0;
  int totalDeliveredBuilding = 0;
  int totalPendingBuilding = 0;
  List<ChartData> buildingOverView = [];

  fetchTodayOverView(
      String regionId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverView',
    );
    try {
    buildingOverView = [];
    totalProgressItems = [];
    deliveredProgressItems = [];
    pendingProgressItems = [];
    cancelledProgressItems = [];
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    String today = DateFormat('EEEE').format(startDate);
    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    // Completed BILLS: Timestamp and String queries
    final qCompletedTS = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .get();

    final qCompletedStr = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .get();

    // Cancelled BILLS: Timestamp and String queries
    final qCancelledTS = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "CANCELLED")
        .get();

    final qCancelledStr = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
        .where("REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "CANCELLED")
        .get();

    final results = await Future.wait([
      db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .get(),
      qCompletedTS,
      qCompletedStr,
      qCancelledTS,
      qCancelledStr,
    ]);

    final customersQuery = results[0];
    final completedTSQuery = results[1];
    final completedStrQuery = results[2];
    final cancelledTSQuery = results[3];
    final cancelledStrQuery = results[4];

    session.trackRead("CUSTOMERS",
        "REGION_ID=$regionId,DELIVERY_DAY=$today,CUSTOMER_STATUS=ACTIVE",customersQuery.size);
    session.trackRead("BILLS",
        "ADDED_BY_DATE=$startDate..$endDate,STATUS=COMPLETED,REGION_ID=$regionId",completedTSQuery.size);
    session.trackRead("BILLS",
        "ADDED_BY_DATE=$startOfDay..$endOfDay,STATUS=COMPLETED,REGION_ID=$regionId",completedStrQuery.size);
    session.trackRead("BILLS",
        "ADDED_BY_DATE=$startDate..$endDate,STATUS=CANCELLED,REGION_ID=$regionId",cancelledTSQuery.size);
    session.trackRead("BILLS",
        "ADDED_BY_DATE=$startOfDay..$endOfDay,STATUS=CANCELLED,REGION_ID=$regionId",cancelledStrQuery.size);

    // Merge unique completed bills for total bottle sum
    final Map<String, QueryDocumentSnapshot> allCompletedMap = {};
    for (final doc in completedTSQuery.docs) {
      allCompletedMap[doc.id] = doc;
    }
    for (final doc in completedStrQuery.docs) {
      allCompletedMap[doc.id] = doc;
    }
    double totalCompletedBottles = 0.0;
    for (final doc in allCompletedMap.values) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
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
      totalCompletedBottles += amt;
    }
    totalCompletedBottlesCount = totalCompletedBottles;

    // Merge unique completed bills (excluding phone orders)
    final Map<String, QueryDocumentSnapshot> completedMap = {};
    for (final doc in completedTSQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      completedMap[doc.id] = doc;
    }
    for (final doc in completedStrQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      completedMap[doc.id] = doc;
    }
    final completedDocs = completedMap.values.toList();

    // Merge unique cancelled bills (excluding phone orders)
    final Map<String, QueryDocumentSnapshot> cancelledMap = {};
    for (final doc in cancelledTSQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      cancelledMap[doc.id] = doc;
    }
    for (final doc in cancelledStrQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (isPhoneOrderDoc(data)) continue;
      cancelledMap[doc.id] = doc;
    }
    final cancelledDocs = cancelledMap.values.toList();

    final custById = <String, Map<String, dynamic>>{};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      custById[doc.id] = data;
    }

    for (final doc in completedDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!custById.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        custById[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
        };
      }
    }

    for (final doc in cancelledDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      if (isPhoneOrderDoc(data)) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!custById.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        custById[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
        };
      }
    }

    final Map<String, List<String>> buildingCustomers = {};
    for (final data in custById.values) {
      final bid = data['BUILDING_ID'] as String?;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        if (!buildingCustomers[bid]!.contains(customerId)) {
          buildingCustomers[bid]!.add(customerId);
        }
      }
    }
    totalBuildings = buildingCustomers.length;

    final Set<String> completedCustomerIds = completedDocs
        .map((doc) =>
            ((doc.data() as Map<String, dynamic>?)?['CUSTOMER_ID']
                as String?) ??
            '')
        .where((id) => id.isNotEmpty)
        .toSet();

    final Set<String> cancelledCustomerIds = cancelledDocs
        .map((doc) =>
            ((doc.data() as Map<String, dynamic>?)?['CUSTOMER_ID']
                as String?) ??
            '')
        .where((id) => id.isNotEmpty && !completedCustomerIds.contains(id))
        .toSet();

    totalDeliveredBuilding = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allProcessed = customerIds.every((cid) =>
          completedCustomerIds.contains(cid) ||
          cancelledCustomerIds.contains(cid));
      bool atLeastOneCompleted =
          customerIds.any((cid) => completedCustomerIds.contains(cid));

      if (allProcessed && atLeastOneCompleted) {
        totalDeliveredBuilding++;
      }
    }

    totalCancelledBuildings = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allCancelled =
          customerIds.every((cid) => cancelledCustomerIds.contains(cid));

      if (allCancelled) {
        totalCancelledBuildings++;
      }
    }

    int totalDelivered = totalDeliveredBuilding + totalCancelledBuildings;
    totalPendingBuilding = totalBuildings - totalDelivered;
    if (totalPendingBuilding < 0) totalPendingBuilding = 0;

    buildingOverView = [
      ChartData(
        delivered: totalDelivered,
        pending: totalPendingBuilding,
        cancelled: totalCancelledBuildings,
      ),
    ];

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
    final pendingCustomersVal = totalCustomersCount -
        (completedCustomersCount + cancelledCustomersCount);
    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedDocs) {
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

    int pendingBottlesVal = 0;
    for (final e in custById.values) {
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
          pendingBottlesVal += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottlesVal += dsrBottles;
      }
    }
    totalPendingBottlesCount = pendingBottlesVal.toDouble();
    totalBottlesCount = totalCompletedBottlesCount +
        totalPendingBottlesCount +
        totalCancelledBottlesCount;
    totalProgressItems[1] = totalBottlesCount.toInt();
    final pendingPhoneOrdersVal =
        totalPhoneOrders - (completedPhoneOrders + cancelledPhoneOrders);

    pendingProgressItems = [
      pendingCustomersVal < 0 ? 0 : pendingCustomersVal,
      pendingBottlesVal < 0 ? 0 : pendingBottlesVal,
      pendingPhoneOrdersVal < 0 ? 0 : pendingPhoneOrdersVal,
      0
    ];

    notifyListeners();
    } finally {
      session.end();
    }
  }

  /// FOR GM...........
  fetchTodayOverViewGM(
    List<dynamic> customersDocs,
    List<Map<String, dynamic>> completedDocs,
    List<Map<String, dynamic>> cancelledDocs,
  ) async {
    buildingOverView = [];
    totalProgressItems = [];
    deliveredProgressItems = [];
    pendingProgressItems = [];
    cancelledProgressItems = [];
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    totalPendingBottlesCount = 0;

    final Map<String, List<String>> buildingCustomers = {};
    for (final doc in customersDocs) {
      final data = doc is QueryDocumentSnapshot
          ? doc.data() as Map<String, dynamic>?
          : doc as Map<String, dynamic>?;
      final bid = data?['BUILDING_ID'] as String?;
      final customerId = data?['CUSTOMER_ID'] as String?;
      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        buildingCustomers[bid]!.add(customerId);
      }
    }
    totalBuildings = buildingCustomers.length;

    final Set<String> completedCustomerIds = completedDocs
        .map((data) => (data['CUSTOMER_ID'] as String?) ?? '')
        .where((id) => id.isNotEmpty)
        .toSet();

    final Set<String> cancelledCustomerIds = cancelledDocs
        .map((data) => (data['CUSTOMER_ID'] as String?) ?? '')
        .where((id) => id.isNotEmpty && !completedCustomerIds.contains(id))
        .toSet();

    totalDeliveredBuilding = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allProcessed = customerIds.every((cid) =>
          completedCustomerIds.contains(cid) ||
          cancelledCustomerIds.contains(cid));
      bool atLeastOneCompleted =
          customerIds.any((cid) => completedCustomerIds.contains(cid));

      if (allProcessed && atLeastOneCompleted) {
        totalDeliveredBuilding++;
      }
    }

    totalCancelledBuildings = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allCancelled =
          customerIds.every((cid) => cancelledCustomerIds.contains(cid));

      if (allCancelled) {
        totalCancelledBuildings++;
      }
    }

    int totalDelivered = totalDeliveredBuilding + totalCancelledBuildings;
    totalPendingBuilding = totalBuildings - totalDelivered;
    if (totalPendingBuilding < 0) totalPendingBuilding = 0;

    buildingOverView = [
      ChartData(
        delivered: totalDelivered,
        pending: totalPendingBuilding,
        cancelled: totalCancelledBuildings,
      ),
    ];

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

    final pendingCustomersVal = totalCustomersCount -
        (completedCustomersCount + cancelledCustomersCount);
    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedDocs) {
      final customerId = (doc['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      final value = doc['FILLED_FIVE_GALLON_BOTTLE'] ?? doc['DSR_BOTTLES'] ?? 0;
      double amt = 0.0;
      if (value is num)
        amt = value.toDouble();
      else if (value is String) amt = double.tryParse(value) ?? 0.0;
      customerDeliveredBottles[customerId] =
          (customerDeliveredBottles[customerId] ?? 0.0) + amt;
    }

    int pendingBottlesVal = 0;
    for (final doc in customersDocs) {
      final data = doc is QueryDocumentSnapshot
          ? doc.data() as Map<String, dynamic>?
          : doc as Map<String, dynamic>?;
      if (data == null) continue;
      final custId = (data['CUSTOMER_ID'] ?? data['id'] ?? '').toString();
      if (custId.isEmpty) continue;

      int dsrBottles = 0;
      final value = data['DSR_BOTTLES'];
      if (value is int)
        dsrBottles = value;
      else if (value is double)
        dsrBottles = value.toInt();
      else if (value is String) dsrBottles = int.tryParse(value) ?? 0;

      if (completedCustomerIds.contains(custId)) {
        final delivered = (customerDeliveredBottles[custId] ?? 0.0).toInt();
        if (dsrBottles > delivered) {
          pendingBottlesVal += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottlesVal += dsrBottles;
      }
    }
    totalPendingBottlesCount = pendingBottlesVal.toDouble();
    totalBottlesCount = totalCompletedBottlesCount +
        totalPendingBottlesCount +
        totalCancelledBottlesCount;
    totalProgressItems[1] = totalBottlesCount.toInt();
    final pendingPhoneOrdersVal =
        totalPhoneOrders - (completedPhoneOrders + cancelledPhoneOrders);

    pendingProgressItems = [
      pendingCustomersVal < 0 ? 0 : pendingCustomersVal,
      pendingBottlesVal < 0 ? 0 : pendingBottlesVal,
      pendingPhoneOrdersVal < 0 ? 0 : pendingPhoneOrdersVal,
      0
    ];

    notifyListeners();
  }

  int totalPetBottles = 0;
  fetchPetBottlesOverview(String regionId, DateTime startDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverview',
    );
    try {
    totalPetBottles = 0;
    final String today = DateFormat('EEEE').format(startDate);
    final querySnap = await db
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();

    session.trackRead("CUSTOMERS",
        "REGION_ID=$regionId,DELIVERY_DAY=$today,CUSTOMER_STATUS=ACTIVE",querySnap.size);
    if (querySnap.docs.isEmpty) return 0;
    for (final doc in querySnap.docs) {
      final productsRaw = doc.data()['PRODUCTS'];
      if (productsRaw is! Map) continue; // skip if malformed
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

  fetchPetBottlesOverviewGM(List<QueryDocumentSnapshot> customerDocs) async {
    totalPetBottles = 0;
    if (customerDocs.isEmpty) return;

    for (final doc in customerDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      final productsRaw = data['PRODUCTS'];
      if (productsRaw is! Map) continue;

      final products = Map<String, dynamic>.from(productsRaw);

      for (var product in products.values) {
        if (product is! Map) continue;

        final category = (product['CATEGORY'] as String?)?.trim() ?? '';
        final plan = (product['PLAN'] as String?)?.trim() ?? '';

        if (category == 'Pet Bottles' && plan == 'Weekly') {
          final quantity = product['QUANTITY'];

          if (quantity is int) {
            totalPetBottles += quantity;
          } else if (quantity is double) {
            totalPetBottles += quantity.toInt();
          } else if (quantity is num) {
            totalPetBottles += quantity.toInt();
          }
        }
      }
    }

    notifyListeners();
  }

  /// home screen all tabs count

  int taskCount = 0;
  int cancelledDRSCount = 0;
  int serviceAgreementCount = 0;
  int missingExcessCount = 0;
  int productWiseSalesReportCount = 0;
  int focRequestCount = 0;
  int newEnquiryCount = 0;
  int dSRClearenceRequestCount = 0;
  int discountPriceCount = 0;
  // Future<void> fetchAllTabsCount(
  //   String loginid,
  //   String regionId,
  //   DateTime firstDate,
  //   DateTime endDate,
  // ) async {
  //   // reset counters
  //   taskCount = 0;
  //   newEnquiryCount = 0;
  //   discountPriceCount = 0;
  //   cancelledDRSCount = 0;
  //   missingExcessCount = 0;
  //   focRequestCount = 0;
  //   dSRClearenceRequestCount = 0;
  //   serviceAgreementCount = 0;
  //
  //   /// Helper that adds the common date-range filters.
  //   Query<T> applyDateRange<T>(Query<T> q, String dateField) => q
  //       .where(dateField, isGreaterThanOrEqualTo: firstDate)
  //       .where(dateField, isLessThanOrEqualTo: endDate);
  //
  //   try {
  //     // 1) CUSTOMER_CARE_LOGS  -----------------------------------------------
  //     final q1 = db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('CALL_TYPE', whereIn: [
  //           "OTHERCALL",
  //           "TICKET",
  //           "SERVICE_REQUEST",
  //           "NEW_CONNECTION",
  //           "SHIFT_LOCATION",
  //           "PHONEORDER",
  //         ])
  //         .where("ASSIGNED_STAFF_ID", arrayContains: loginid)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     final q2 = db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('CALL_TYPE', whereIn: [
  //           "Replacement",
  //           "Service Issue",
  //           "Quality",
  //           "Equipment Issue",
  //           "Support Agent",
  //           "Other",
  //           "LostAdjustment",
  //         ])
  //         .where("ADDED_BY", isEqualTo: "Salesman")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     final q3 = db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('CALL_TYPE',
  //             whereIn: ["LostAdjustment", "CancelAgreement", "LostAgreement"])
  //         .where("ADDED_BY",
  //             arrayContainsAny: ["Salesman", "Sales Executive", "Driver"])
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     final q4 = db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('ASSIGNED_REGION_ID', isEqualTo: regionId)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .orderBy("CREATED_AT", descending: true)
  //         .get();
  //
  //     final q5 = db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where('CALL_TYPE', whereIn: [
  //           "Replacement",
  //           "Service Issue",
  //           "Quality",
  //           "Equipment Issue",
  //           "Support Agent",
  //           "Other",
  //           "LostAdjustment",
  //         ])
  //         .where("ADDED_BY", isEqualTo: "CUSTOMER")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //         .where('CREATED_AT', isGreaterThanOrEqualTo: firstDate)
  //         .where('CREATED_AT', isLessThanOrEqualTo: endDate)
  //         .orderBy("CREATED_AT", descending: true)
  //         .get();
  //
  //     final results = await Future.wait([q1, q2, q3, q4, q5]);
  //
  //     // final mergedTaskCount =
  //     //     results[0].docs.length +
  //     //         results[1].docs.length +
  //     //         results[2].docs.length;
  //
  //     List<QueryDocumentSnapshot> allDocs = [
  //       ...results[0].docs,
  //       ...results[1].docs,
  //       ...results[2].docs,
  //       ...results[3].docs,
  //       ...results[4].docs,
  //     ];
  //
  //     Map<String, dynamic> uniqueMap = {};
  //
  //     for (var doc in allDocs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final callType = data["CALL_TYPE"];
  //       final customerId = data["CUSTOMER_ID"];
  //       final docId = doc.id;
  //
  //       if (callType == "LostAdjustment" || callType == "LostAgreement") {
  //         String key = "${customerId}_${callType}";
  //         uniqueMap[key] = data;
  //       } else {
  //         uniqueMap[docId] = data;
  //       }
  //     }
  //
  //     final mergedTaskCount = uniqueMap.length;
  //
  //     print("TOTAL TASK COUNT = $mergedTaskCount");
  //
  //     print("TOTAL TASK COUNT = $mergedTaskCount");
  //     // final taskFuture = applyDateRange(
  //     //   db
  //     //       .collection('CUSTOMER_CARE_LOGS')
  //     //       .where('CALL_TYPE', whereIn: [
  //     //         "OTHERCALL",
  //     //         "TICKET",
  //     //         "SERVICE_REQUEST",
  //     //         "MARK VACATION",
  //     //         "SHIFT_LOCATION",
  //     //         "NEW_CONNECTION",
  //     //         "Replacement",
  //     //         "Service Issue",
  //     //         "Quality",
  //     //         "Equipment Issue",
  //     //         "Support Agent",
  //     //         "Other",
  //     //         "LostAdjustment",
  //     //         "CancelAgreement"
  //     //       ])
  //     //       .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
  //     //       .where("ASSIGNED_STAFF_ID", arrayContains: loginid),
  //     //   'CREATED_AT',
  //     // ).count().get().then((r) => r.count ?? 0);
  //     // 2) CANCELLED BILLS  ---------------------------------------------------
  //     // final cancelledFuture = applyDateRange(
  //     //   db
  //     //       .collection('BILLS')
  //     //       .where('STATUS', isEqualTo: 'CANCELLED')
  //     //       .where('REGION_ID', isEqualTo: regionId)
  //     //       .where('ORDER_TYPE', isEqualTo: 'DSR'),
  //     //   'ADDED_BY_DATE',
  //     // ).count().get().then((r) => r.count ?? 0);
  //     final cancelledFuture = db
  //         .collection('BILLS')
  //         .where('STATUS', isEqualTo: 'CANCELLED')
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('ORDER_TYPE', isEqualTo: 'DSR')
  //         .get()
  //         .then((snapshot) {
  //       int count = 0;
  //
  //       for (var doc in snapshot.docs) {
  //         final data = doc.data();
  //
  //         DateTime? addedDate;
  //
  //         final dateField = data['ADDED_BY_DATE'];
  //
  //         if (dateField is Timestamp) {
  //           addedDate = dateField.toDate();
  //         } else if (dateField is String &&
  //             dateField.trim().isNotEmpty) {
  //           try {
  //             addedDate = DateFormat('yyyy-MM-dd HH:mm:ss')
  //                 .parse(dateField);
  //           } catch (e) {
  //             print('Date parse error in ${doc.id}: $e');
  //           }
  //         }
  //
  //         if (addedDate != null) {
  //           final isWithinRange =
  //               !addedDate.isBefore(firstDate) &&
  //                   !addedDate.isAfter(endDate);
  //
  //           if (isWithinRange) {
  //             count++;
  //           }
  //         }
  //       }
  //
  //       return count;
  //     });
  //     // 3) SHORTAGE  ----------------------------------------------------------
  //     final shortageFuture = applyDateRange(
  //       db
  //           .collection('SHORTAGE_OR_EXCESS')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('TYPE', whereIn: ['Shortage', 'Excess']),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     // 4) FOC REQUESTS  ------------------------------------------------------
  //     final focFuture = applyDateRange(
  //       db
  //           .collection('FOC_REQUESTS')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('STATUS', isEqualTo: 'PENDING'),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     final marketingFocFuture = applyDateRange(
  //       db
  //           .collection('MARKETING_FOC_REQUESTS')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('STATUS', isEqualTo: 'PENDING'),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     final petBottleFocFuture = applyDateRange(
  //       db
  //           .collection('PETBOTTLE_FOC_REQUESTS')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('STATUS', isEqualTo: 'PENDING'),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     // 5) ENQUIRIES  ---------------------------------------------------------
  //     final enquiryFuture = applyDateRange(
  //       db
  //           .collection('ENQUIRIES')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ENQUIRY_STATUS', isEqualTo: 'SAVED'),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     // 6) DSR CLEARANCE  -----------------------------------------------------
  //     final dsrFuture = applyDateRange(
  //       db
  //           .collection('DSR_CLEARANCE_REQUESTS')
  //           .where('REGION_ID', isEqualTo: regionId),
  //       'ADDED_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     // 7) SERVICE AGREEMENTS  ------------------------------------------------
  //     // final saFuture = applyDateRange(
  //     //   db
  //     //       .collection('SERVICE_AGREEMENTS')
  //     //       .where('REGION_ID', isEqualTo: regionId),
  //     //   // .where('AGREEMENT_TYPE', isEqualTo: 'NEW'),
  //     //   'ADDED_BY_DATE',
  //     // ).count().get().then((r) => r.count ?? 0);
  //     final saFuture = db
  //         .collection('SERVICE_AGREEMENTS')
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .get()
  //         .then((snapshot) {
  //       int count = 0;
  //
  //       for (var doc in snapshot.docs) {
  //         final data = doc.data();
  //
  //         DateTime? addedDate;
  //
  //         final dateField = data['ADDED_BY_DATE'];
  //
  //         if (dateField is Timestamp) {
  //           addedDate = dateField.toDate();
  //         } else if (dateField is String &&
  //             dateField.trim().isNotEmpty) {
  //           try {
  //             addedDate = DateFormat('yyyy-MM-dd HH:mm:ss')
  //                 .parse(dateField);
  //           } catch (e) {
  //             print('Date parse error: $e');
  //           }
  //         }
  //
  //         if (addedDate != null) {
  //           final isWithinRange =
  //               !addedDate.isBefore(firstDate) &&
  //                   !addedDate.isAfter(endDate);
  //
  //           if (isWithinRange) {
  //             count++;
  //           }
  //         }
  //       }
  //
  //       return count;
  //     });
  //     // 8) DISCOUNT PRICE------------------------------------------------
  //     final discountPrice = applyDateRange(
  //       db
  //           .collection('WATER_PRICE_DISCOUNT_APPROVALS')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('APPROVAL_STATUS', isEqualTo: 'PENDING'),
  //       // .where('AGREEMENT_TYPE', isEqualTo: 'NEW'),
  //       'ADDED_BY_DATE',
  //     ).count().get().then((r) => r.count ?? 0);
  //
  //     final petBottleDiscountPrice = applyDateRange(
  //       db
  //           .collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS')
  //           .where('REGION_ID', isEqualTo: regionId),
  //       'ADDED_BY_DATE',
  //     ).get().then((snapshot) {
  //       int count = 0;
  //       for (var doc in snapshot.docs) {
  //         final productsMap =
  //             Map<String, dynamic>.from(doc.data()['PRODUCTS'] ?? {});
  //         bool hasPending = false;
  //         for (var productEntry in productsMap.values) {
  //           final productData = Map<String, dynamic>.from(productEntry);
  //           final String status =
  //               (productData['APPROVAL_STATUS'] as String? ?? 'PENDING')
  //                   .toUpperCase();
  //           if (status == 'PENDING') {
  //             hasPending = true;
  //             break;
  //           }
  //         }
  //         if (hasPending) {
  //           count++;
  //         }
  //       }
  //       return count;
  //     });
  //
  //     // ------------------------------------------------------------------
  //     // Fire all in parallel and destructure the record
  //     // ------------------------------------------------------------------
  //     final tabResults = await Future.wait([
  //       cancelledFuture,
  //       shortageFuture,
  //       focFuture,
  //       marketingFocFuture,
  //       petBottleFocFuture,
  //       enquiryFuture,
  //       dsrFuture,
  //       saFuture,
  //       discountPrice,
  //       petBottleDiscountPrice,
  //     ]);
  //
  //     final cancelled = tabResults[0];
  //     final shortage = tabResults[1];
  //     final foc = tabResults[2];
  //     final markFoc = tabResults[3];
  //     final petBottleFoc = tabResults[4];
  //     final enquiry = tabResults[5];
  //     final dsr = tabResults[6];
  //
  //     final sa = tabResults[7];
  //     final dp = tabResults[8];
  //     final pbdp = tabResults[9];
  //
  //     taskCount = mergedTaskCount;
  //     cancelledDRSCount = cancelled;
  //     missingExcessCount = shortage;
  //     focRequestCount = foc + markFoc + petBottleFoc;
  //     newEnquiryCount = enquiry;
  //     dSRClearenceRequestCount = dsr;
  //     serviceAgreementCount = sa;
  //     discountPriceCount = dp + pbdp;
  //
  //     notifyListeners();
  //   } catch (e, st) {
  //     print('Error fetching tab counts: $e\n$st');
  //   }
  // }

  Future<void> fetchAllTabsCount(
    String loginid,
    String regionId,
    DateTime firstDate,
    DateTime endDate,
  ) async {
    // reset counters
    taskCount = 0;
    newEnquiryCount = 0;
    discountPriceCount = 0;
    cancelledDRSCount = 0;
    missingExcessCount = 0;
    focRequestCount = 0;
    dSRClearenceRequestCount = 0;
    serviceAgreementCount = 0;

    Future<int> getDualDateCount(
        Query<Map<String, dynamic>> query, String dateField) async {
      final qTimestamp = query
          .where(dateField, isGreaterThanOrEqualTo: firstDate)
          .where(dateField, isLessThanOrEqualTo: endDate)
          .count()
          .get();

      // final firstDateStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(firstDate);
      // final endDateStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(endDate);
      final firstDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final qString = query
          .where(dateField, isGreaterThanOrEqualTo: firstDateStr)
          .where(dateField, isLessThanOrEqualTo: endDateStr)
          .count()
          .get();

      final counts = await Future.wait([qTimestamp, qString]);
      return (counts[0].count ?? 0) + (counts[1].count ?? 0);
    }

    Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getDualDateDocs(
        Query<Map<String, dynamic>> query, String dateField) async {
      final qTimestamp = query
          .where(dateField, isGreaterThanOrEqualTo: firstDate)
          .where(dateField, isLessThanOrEqualTo: endDate)
          .get();

      final firstDateStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(firstDate);
      final endDateStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(endDate);
      final qString = query
          .where(dateField, isGreaterThanOrEqualTo: firstDateStr)
          .where(dateField, isLessThanOrEqualTo: endDateStr)
          .get();

      final results = await Future.wait([qTimestamp, qString]);

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>
          uniqueDocs = {};
      for (final doc in results[0].docs) {
        uniqueDocs[doc.id] = doc;
      }
      for (final doc in results[1].docs) {
        uniqueDocs[doc.id] = doc;
      }
      return uniqueDocs.values.toList();
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllTabsCount',
    );
    try {
      // ── 1) CUSTOMER_CARE_LOGS ─────────────────────────────────────────────
      final baseQ1 = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "OTHERCALL",
            "TICKET",
            "SERVICE_REQUEST",
            "NEW_CONNECTION",
            "SHIFT_LOCATION",
            "PHONEORDER",
            "ENQUIRY",
            "NEW CUSTOMER",
            "EXISTING CUSTOMER",
            "EXISTING_CUSTOMER",
          ])
          .where("ASSIGNED_STAFF_ID", arrayContains: loginid)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final baseQ2 = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', whereIn: [
            "Replacement",
            "Service Issue",
            "Quality",
            "Equipment Issue",
            "Support Agent",
            "Other",
          ])
          .where("ADDED_BY", whereIn: ["Salesman", 'Customer Care'])
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final baseQ3 = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE',
              whereIn: ["LostAdjustment", "CancelAgreement", "LostAgreement"])
          .where("ADDED_BY",
              arrayContainsAny: ["Salesman", "Sales Executive", "Driver"])
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final baseQ4 = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('ASSIGNED_REGION_ID', isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final baseQ5 = db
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
          .where("ADDED_BY", isEqualTo: "CUSTOMER")
          .where("REGION_ID", isEqualTo: regionId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final results = await Future.wait([
        baseQ1.get(),
        baseQ2.get(),
        baseQ3.get(),
        baseQ4.get(),
        baseQ5.get(),
      ]);

      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE IN [OTHERCALL,TICKET,SERVICE_REQUEST,NEW_CONNECTION,SHIFT_LOCATION,PHONEORDER,ENQUIRY,NEW CUSTOMER,EXISTING CUSTOMER,EXISTING_CUSTOMER],ASSIGNED_STAFF_ID=$loginid,CALL_TYPE_STATUS=PENDING",results[0].docs.length);
      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE IN [Replacement, Service Issue, Quality, Equipment Issue, Support Agent, Other],ADDED_BY IN [Salesman, Customer Care],REGION_ID=$regionId,CALL_TYPE_STATUS=PENDING",results[1].docs.length);
      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE IN [LostAdjustment, CancelAgreement, LostAgreement],ADDED_BY IN [Salesman, Sales Executive, Driver],REGION_ID=$regionId,CALL_TYPE_STATUS=PENDING",results[2].docs.length);
      session.trackRead("CUSTOMER_CARE_LOGS",
          "ASSIGNED_REGION_ID=$regionId,CALL_TYPE_STATUS=PENDING",results[3].docs.length);
      session.trackRead("CUSTOMER_CARE_LOGS",
          "CALL_TYPE IN [Replacement, Service Issue, Quality, Equipment Issue, Support Agent, Other, LostAdjustment],ADDED_BY=CUSTOMER,REGION_ID=$regionId,CALL_TYPE_STATUS=PENDING",results[4].docs.length);

      final List<QueryDocumentSnapshot<Map<String, dynamic>>> allDocs = [
        ...results[0].docs,
        ...results[1].docs,
        ...results[2].docs,
        ...results[3].docs,
        ...results[4].docs,
      ];

      final Map<String, bool> uniqueMap = {};
      for (final doc in allDocs) {
        final data = doc.data();

        // Exclude PHONEORDER if already assigned to a route
        final callType = (data['CALL_TYPE'] ?? '').toString();
        final assignedTo =
            (data['ASSIGNED_TO'] ?? '').toString().toUpperCase();
        final assignedRoute = (data['ASSIGNED_ROUTE'] ?? '').toString();
        if (callType == 'PHONEORDER' &&
            (assignedTo == 'ROUTE' || assignedRoute.isNotEmpty)) {
          continue;
        }

        bool shouldAdd = true;
        DateTime? resolvedDate;

        if (data['EFFECTIVE_DATE'] != null) {
          if (data['EFFECTIVE_DATE'] is Timestamp) {
            resolvedDate = (data['EFFECTIVE_DATE'] as Timestamp).toDate();
          } else if (data['EFFECTIVE_DATE'] is String) {
            resolvedDate = DateTime.tryParse(data['EFFECTIVE_DATE']);
          }
        }

        if (resolvedDate == null) {
          if (data['CREATED_AT'] != null) {
            var createdAt = data['CREATED_AT'];
            if (createdAt is Timestamp) {
              resolvedDate = createdAt.toDate();
            } else if (createdAt is String) {
              resolvedDate = DateTime.tryParse(createdAt);
            }
          }
          if (resolvedDate == null && data['DATE'] != null) {
            String dateStr = data['DATE'].toString();
            List<String> dateFormats = [
              'yyyy-MM-dd',
              'dd-MM-yyyy',
              'MM/dd/yyyy',
              'dd/MM/yyyy',
              'yyyy/MM/dd',
              'dd-MM-yy',
              'MM-dd-yyyy',
            ];
            for (String format in dateFormats) {
              try {
                resolvedDate = DateFormat(format).parse(dateStr);
                break;
              } catch (_) {}
            }
            resolvedDate ??= DateTime.tryParse(dateStr);
          }
        }

        if (resolvedDate != null) {
          if (resolvedDate.isBefore(firstDate) ||
              resolvedDate.isAfter(endDate)) {
            shouldAdd = false;
          }
        } else {
          shouldAdd = false;
        }

        if (shouldAdd) {
          final callType = data["CALL_TYPE"] as String?;
          final customerId = data["CUSTOMER_ID"];
          if (callType == "LostAdjustment" || callType == "LostAgreement") {
            uniqueMap["${customerId}_$callType"] = true;
          } else {
            uniqueMap[doc.id] = true;
          }
        }
      }
      final mergedTaskCount = uniqueMap.length;

      // ── 2) CANCELLED BILLS ────────────────────────────────────────────────
      final baseCancelled = db
          .collection('BILLS')
          .where('STATUS', isEqualTo: 'CANCELLED')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ORDER_TYPE', isEqualTo: 'DSR');
      final cancelledFuture = getDualDateCount(baseCancelled, 'ADDED_BY_DATE');

      // ── 3) SHORTAGE / EXCESS ──────────────────────────────────────────────
      final baseShortage = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TYPE', whereIn: ['Shortage', 'Excess']);
      final shortageFuture = getDualDateCount(baseShortage, 'ADDED_DATE');

      // ── 4) FOC REQUESTS ───────────────────────────────────────────────────
      final baseFoc = db
          .collection('FOC_REQUESTS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'PENDING');
      final focFuture = getDualDateCount(baseFoc, 'ADDED_DATE');

      final baseMarketingFoc = db
          .collection('MARKETING_FOC_REQUESTS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'PENDING');
      final marketingFocFuture =
          getDualDateCount(baseMarketingFoc, 'ADDED_DATE');

      final basePetBottleFoc = db
          .collection('PETBOTTLE_FOC_REQUESTS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'PENDING');
      final petBottleFocFuture =
          getDualDateCount(basePetBottleFoc, 'ADDED_DATE');

      // ── 5) ENQUIRIES ──────────────────────────────────────────────────────
      final baseEnquiry = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED');
      final enquiryFuture = getDualDateCount(baseEnquiry, 'ADDED_DATE');

      // ── 6) DSR CLEARANCE ──────────────────────────────────────────────────
      final baseDsr = db
          .collection('DSR_CLEARANCE_REQUESTS')
          .where('REGION_ID', isEqualTo: regionId);
      final dsrFuture = getDualDateCount(baseDsr, 'ADDED_DATE');

      // ── 7) SERVICE AGREEMENTS ─────────────────────────────────────────────
      final baseSa = db
          .collection('SERVICE_AGREEMENTS')
          .where('REGION_ID', isEqualTo: regionId);
      final saFuture = getDualDateCount(baseSa, 'ADDED_BY_DATE');

      // ── 8) DISCOUNT PRICE ─────────────────────────────────────────────────
      final baseDiscountPrice = db
          .collection('WATER_PRICE_DISCOUNT_APPROVALS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('APPROVAL_STATUS', isEqualTo: 'PENDING');
      final discountPrice =
          getDualDateCount(baseDiscountPrice, 'ADDED_BY_DATE');

      // ── 9) PETBOTTLE DISCOUNT PRICE ───────────────────────────────────────
      final basePetBottleDiscountPrice = db
          .collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS')
          .where('REGION_ID', isEqualTo: regionId);

      final petBottleDiscountPrice =
          getDualDateDocs(basePetBottleDiscountPrice, 'ADDED_BY_DATE')
              .then((docs) {
        int count = 0;
        for (final doc in docs) {
          final productsMap =
              Map<String, dynamic>.from(doc.data()['PRODUCTS'] ?? {});
          final hasPending = productsMap.values.any((p) {
            final status =
                ((p as Map<String, dynamic>)['APPROVAL_STATUS'] as String? ??
                        'PENDING')
                    .toUpperCase();
            return status == 'PENDING';
          });
          if (hasPending) count++;
        }
        return count;
      });

      // ── Fire all remaining queries in parallel ────────────────────────────
      final tabResults = await Future.wait([
        cancelledFuture,
        shortageFuture,
        focFuture,
        marketingFocFuture,
        petBottleFocFuture,
        enquiryFuture,
        dsrFuture,
        saFuture,
        discountPrice,
        petBottleDiscountPrice,
      ]);

      taskCount = mergedTaskCount;
      cancelledDRSCount = tabResults[0];
      missingExcessCount = tabResults[1];
      focRequestCount = tabResults[2] + tabResults[3] + tabResults[4];
      newEnquiryCount = tabResults[5];
      dSRClearenceRequestCount = tabResults[6];
      serviceAgreementCount = tabResults[7];
      discountPriceCount = tabResults[8] + tabResults[9];

      notifyListeners();
    } catch (e, st) {
      print('Error fetching tab counts: $e\n$st');
    } finally {
      session.end();
    }
  }

  /// for bm................

  String _selectedCategory = "New";

  String get selectedServiceCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDatee(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void clearDate() {
    _selectedDate = DateTime.now();
    notifyListeners();
  }

  // extra
  String _selectDateExtra = ''; // Default to current date

  // Getter
  String get selectDateExtra => _selectDateExtra;

  void updateSelectDateExtra(DateTime date, String fromWhere, String route,
      {String? staffId}) {
    _selectDateExtra = DateFormat('dd/MM/yyyy').format(date);
    if (_selectedCategory != null && _selectedCategory.isNotEmpty) {
      fetchServiceAgreementsForSalesMan(date, route, fromWhere,
          agreementType: _selectedCategory.toUpperCase(), staffId: staffId);
    }
    notifyListeners();
  }

  // Return
  DateTime _selectedDateReturn = DateTime.now();

  DateTime get selectedDateReturn => _selectedDateReturn;

  void updateSelectedDateReturn(DateTime date) {
    _selectedDateReturn = date;
    notifyListeners();
  }

  // Lost
  DateTime _selectedDateLost = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateLost => _selectedDateLost;

  // Method to update the selected date
  void updateSelectedDateLost(DateTime date) {
    _selectedDateLost = date;
    notifyListeners();
  }

  // cancel
  DateTime _selectedDateCancel = DateTime.now();

  // Getter for selected date
  DateTime get selectedDateCancel => _selectedDateCancel;

  // Method to update the selected date
  void updateSelectedDateCancel(DateTime date) {
    _selectedDateCancel = date;
    notifyListeners();
  }

  // For expanded UI elements
  List<bool> _expandedItems = [];
  List<bool> _expandedReturnItems = [];
  List<bool> _expandedLostItems = [];
  List<bool> _expandedCancelItems = [];

  bool isExpandedd(int index) {
    if (index >= 0 && index < _expandedItems.length) {
      return _expandedItems[index];
    }
    return false;
  }

  bool isReturnExpanded(int index) {
    if (index >= 0 && index < _expandedReturnItems.length) {
      return _expandedReturnItems[index];
    }
    return false;
  }

  bool isLostExpanded(int index) {
    if (index >= 0 && index < _expandedLostItems.length) {
      return _expandedLostItems[index];
    }
    return false;
  }

  bool isCancelExpanded(int index) {
    if (index >= 0 && index < _expandedCancelItems.length) {
      return _expandedCancelItems[index];
    }
    return false;
  }

  void togglee(int index) {
    // Ensure the list has enough items
    while (_expandedItems.length <= index) {
      _expandedItems.add(false);
    }
    _expandedItems[index] = !_expandedItems[index];
    notifyListeners();
  }

  void toggleReturn(int index) {
    // Ensure the list has enough items
    while (_expandedReturnItems.length <= index) {
      _expandedReturnItems.add(false);
    }
    _expandedReturnItems[index] = !_expandedReturnItems[index];
    notifyListeners();
  }

  void toggleLost(int index) {
    // Ensure the list has enough items
    while (_expandedLostItems.length <= index) {
      _expandedLostItems.add(false);
    }
    _expandedLostItems[index] = !_expandedLostItems[index];
    notifyListeners();
  }

  void toggleCancel(int index) {
    // Ensure the list has enough items
    while (_expandedCancelItems.length <= index) {
      _expandedCancelItems.add(false);
    }
    _expandedCancelItems[index] = !_expandedCancelItems[index];
    notifyListeners();
  }

  // For PDF generation
  bool _isGeneratePdf = false;

  bool get isGeneratePdf => _isGeneratePdf;

  void isLoadingPdf(bool val) {
    _isGeneratePdf = val;
    notifyListeners();
  }

  void toggleExtra(int index) {
    for (int i = 0; i < serviceAgreementsBySalesMan.length; i++) {
      serviceAgreementsBySalesMan[i].isExpanded =
          i == index ? !serviceAgreementsBySalesMan[i].isExpanded : false;
    }
    notifyListeners();
  }

  // For salesmanager agreements...........
  bool isFirstLoad = true;
  List<ServiceAgreementModelForSalesmanager> serviceAgreementsBySalesMan = [];

  int serviceAgreementsCount = 0;

  // Future<void> fetchServiceAgreementsForSalesMan(DateTime selectedDate,
  //     String route, {String? agreementType}) async {
  //   serviceAgreementsBySalesMan.clear();
  //   if (isFirstLoad) {
  //     serviceAgreementsCount = 0;
  //   }
  //
  //   DateTime startOfDay = DateTime(
  //       selectedDate.year, selectedDate.month, selectedDate.day, 0, 0, 0);
  //   DateTime endOfDay = DateTime(
  //       selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59);
  //
  //   Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
  //   Timestamp endTimestamp = Timestamp.fromDate(endOfDay);
  //
  //   final billQuerySnapshot = await db.collection("SERVICE_AGREEMENTS")
  //       .where("ADDED_ADMIN_TYPE", whereIn: ["SALES EXECUTIVE", "SALESMAN"])
  //       .where("AGREEMENT_TYPE", isEqualTo: agreementType)
  //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
  //       .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
  //       .where('ROUTE_NUMBER', isEqualTo: route)
  //       .orderBy('ADDED_DATE', descending: true)
  //       .get();
  //
  //   if (billQuerySnapshot.docs.isNotEmpty) {
  //     serviceAgreementsBySalesMan.clear();
  //     for (var element in billQuerySnapshot.docs) {
  //       Map<dynamic, dynamic>map = element.data();
  //
  //       Map<String, ProductsModel> products = {};
  //       if (map['PRODUCTS'] != null) {
  //         try {
  //           final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
  //           productsMap.forEach((key, value) {
  //             if (value["CATEGORY"] == 'Accessories') {
  //               products[key] =
  //                   ProductsModel.fromMap(value as Map<String, dynamic>);
  //             }
  //           });
  //         } catch (e) {
  //           print('Error parsing PRODUCTS: $e');
  //         }
  //       }
  //
  //       FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
  //         deposit: 0,
  //         facility: 0,
  //         totalPrice: 0,
  //         totalCount: 0,
  //         depositPrice: 0,
  //         facilityPrice: 0,
  //       );
  //
  //       if (map['FIVE_GALLON_BOTTLE'] != null) {
  //         try {
  //           fiveGallonBottle = FiveGallonBottleModel.fromMap(
  //               map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
  //         } catch (e) {
  //           print('Error parsing FIVE_GALLON_BOTTLE: $e');
  //         }
  //       }
  //
  //       serviceAgreementsBySalesMan.add(ServiceAgreementModelForSalesman(
  //         billId: map["BILL_ID"] ?? '',
  //         customerId: map["CUSTOMER_ID"] ?? '',
  //         customerName: map["CUSTOMER_NAME"] ?? '',
  //         customerPhone: map["CUSTOMER_PHONE"] ?? '',
  //         agreementType: map["AGREEMENT_TYPE"] ?? '',
  //         buildingName: map["BUILDING_NAME"] ?? '',
  //         buildingNumber: map["BUILDING_NUMBER"] ?? '',
  //         buildingId: map["BUILDING_ID"] ?? '',
  //         region: map["REGION"] ?? '',
  //         landMark: map["LANDMARK"] ?? "",
  //         roomNumber: map["ROOM_NUMBER"] ?? '',
  //         route: map["ROUTE_NUMBER"] ?? '',
  //         floor: map["FLOOR"] ?? '',
  //         addedDate: map["ADDED_BY_DATE"].toDate(),
  //         fiveGallonBottle: fiveGallonBottle,
  //         products: products,
  //         isExpanded: false,
  //         totalPrice: map["TOTAL_PRICE"] ?? 0,
  //         serviceDay: map["DELIVERY_DAY"] ?? '',
  //         email: map["EMAIL_ID"] ?? '',
  //       ));
  //     }
  //     if (isFirstLoad) {
  //       serviceAgreementsCount = serviceAgreementsBySalesMan.length;
  //       isFirstLoad = false;
  //     }
  //     notifyListeners();
  //   } else {
  //     serviceAgreementsBySalesMan.clear();
  //
  //     if (isFirstLoad) {
  //       serviceAgreementsCount = 0;
  //       isFirstLoad = false;
  //     }
  //     notifyListeners();
  //   }
  // }
  Future<void> CheckServiceAgreementsForSalesMan({
    DateTime? selectedDate, // Optional date, defaults to today
    String? route, // Optional route, defaults to a default route number
    String? agreementType,
    String? staffId,
  }) async {
    // Clear the existing list of service agreements
    serviceAgreementsBySalesMan.clear();

    // Set default date to today if not provided
    DateTime effectiveDate = selectedDate ?? DateTime.now();

    // Set default route number if not provided
    String effectiveRoute =
        route ?? "DEFAULT_ROUTE"; // Replace with your default route number

    // Define start and end of the day for the selected date
    DateTime startOfDay = DateTime(
        effectiveDate.year, effectiveDate.month, effectiveDate.day, 0, 0, 0);
    DateTime endOfDay = DateTime(
        effectiveDate.year, effectiveDate.month, effectiveDate.day, 23, 59, 59);

    // Convert to Firestore timestamps
    Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
    Timestamp endTimestamp = Timestamp.fromDate(endOfDay);

    final session = FirestoreLogger.I.startSession(
      functionName: 'CheckServiceAgreementsForSalesMan',
    );
    try {
      // Build Firestore query
      Query query = db
          .collection("SERVICE_AGREEMENTS")
          // .where("ADDED_ADMIN_TYPE", whereIn: ["SALES EXECUTIVE", "SALESMAN"])
          .where("ROUTE_NUMBER", isEqualTo: "8181")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp);

      // Execute query
      QuerySnapshot billQuerySnapshot = await query.get();

      session.trackRead("SERVICE_AGREEMENTS",
          "ADDED_BY_DATE=$startOfDay..$endOfDay,ROUTE_NUMBER=$effectiveRoute",billQuerySnapshot.size);

      // Count the number of service agreements
      int agreementCount = billQuerySnapshot.docs.length;

      // Print the count
      print("Number of service agreements for route $effectiveRoute on "
          "${effectiveDate.toString().split(' ')[0]}: $agreementCount");

      // // Optionally store agreements in the list if needed
      // serviceAgreementsBySalesMan.addAll(billQuerySnapshot.docs);
    } catch (e) {
      print("Error fetching service agreements: $e");
    } finally {
      session.end();
    }
  }

  int salesmanServiceAgreementsCount = 0;
  bool isLoadingAgre = false;
  Future<void> fetchServiceAgreementsForSalesMan(
    DateTime selectedDate,
    String fromWhere,
    String route, {
    String? agreementType,
    String? staffId,
  }) async {
    isLoadingAgre = true;
    notifyListeners();
    serviceAgreementsBySalesMan.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionId = prefs.getString('regionId') ?? '';
    salesmanServiceAgreementsCount = 0;
    DateTime startOfDay = DateTime(
        selectedDate.year, selectedDate.month, selectedDate.day, 0, 0, 0);
    DateTime endOfDay = DateTime(
        selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59);

    Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
    Timestamp endTimestamp = Timestamp.fromDate(endOfDay);
    print("entered to fromWhere $fromWhere ");
    Query query;
    if (fromWhere == "salesman") {
      print("entered to salesman ");
      print("entered to agreementType $agreementType ");
      // serviceAgreementsCount
      final queryCount = await db
          .collection("SERVICE_AGREEMENTS")
          .where('ADDED_BY_ID', isEqualTo: staffId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
          .where('ROUTE_NUMBER', isEqualTo: route)
          .where('REGION_ID', isEqualTo: regionId)
          .count()
          .get();
      salesmanServiceAgreementsCount = queryCount.count!;
      print("serviceAgreementsCount $salesmanServiceAgreementsCount");
      notifyListeners();

      query = db
          .collection("SERVICE_AGREEMENTS")
          .where('ADDED_BY_ID', isEqualTo: staffId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
          .where('ROUTE_NUMBER', isEqualTo: route)
          .where('REGION_ID', isEqualTo: regionId)
          .where('AGREEMENT_TYPE', isEqualTo: agreementType)
          .orderBy('ADDED_BY_DATE', descending: true);
    } else {
      serviceAgreementsCount = 0;
      final queryCount = await db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_ADMIN_TYPE",
              whereIn: ["SALES EXECUTIVE", "SALESMAN", "DRIVER"])
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
          .where('ROUTE_NUMBER', isEqualTo: route)
          .where('REGION_ID', isEqualTo: regionId)
          .count()
          .get();
      serviceAgreementsCount = queryCount.count!;
      notifyListeners();
      query = db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_ADMIN_TYPE",
              whereIn: ["SALES EXECUTIVE", "SALESMAN", "DRIVER"])
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
          .where('ROUTE_NUMBER', isEqualTo: route)
          .where('REGION_ID', isEqualTo: regionId)
          .where('AGREEMENT_TYPE', isEqualTo: agreementType)
          .orderBy('ADDED_BY_DATE', descending: true);
    }

    final QuerySnapshot snapshot = await query.get();

    if (snapshot.docs.isNotEmpty) {
      serviceAgreementsBySalesMan.clear();
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        // Parse products
        Map<String, ProductsModel> products = {};
        if (map['PRODUCTS'] is Map<String, dynamic>) {
          try {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            productsMap.forEach((key, value) {
              if (value is Map<String, dynamic> &&
                  value["CATEGORY"] == 'Accessories') {
                products[key] = ProductsModel.fromMap(value);
              }
            });
          } catch (e) {
            print('Error parsing PRODUCTS: $e');
          }
        }

        // Parse five gallon bottle
        FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
          deposit: 0,
          facility: 0,
          totalPrice: 0,
          totalCount: 0,
          depositPrice: 0,
          facilityPrice: 0,
        );

        if (map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
          try {
            fiveGallonBottle =
                FiveGallonBottleModel.fromMap(map['FIVE_GALLON_BOTTLE']);
          } catch (e) {
            print('Error parsing FIVE_GALLON_BOTTLE: $e');
          }
        }

        // Parse addedDate safely
        DateTime? addedDate;
        if (map["ADDED_BY_DATE"] is Timestamp) {
          addedDate = (map["ADDED_BY_DATE"] as Timestamp).toDate();
        }

        serviceAgreementsBySalesMan.add(
          ServiceAgreementModelForSalesmanager(
            agreementId: map["AGREEMENT_ID"] ?? '',
            billId: map["BILL_ID"] ?? '',
            customerId: map["CUSTOMER_ID"] ?? '',
            customerName: map["CUSTOMER_NAME"] ?? '',
            customerPhone: map["CUSTOMER_PHONE"] ?? '',
            agreementType: map["AGREEMENT_TYPE"] ?? '',
            buildingName: map["BUILDING_NAME"] ?? '',
            buildingNumber: map["BUILDING_NUMBER"] ?? '',
            buildingId: map["BUILDING_ID"] ?? '',
            region: map["REGION"] ?? '',
            landMark: map["LANDMARK"] ?? "",
            roomNumber: map["ROOM_NUMBER"] ?? '',
            route: map["ROUTE_NUMBER"] ?? '',
            floor: map["FLOOR"] ?? '',
            addedDate: addedDate ?? DateTime.now(),
            fiveGallonBottle: fiveGallonBottle,
            products: products,
            isExpanded: false,
            totalPrice: map["TOTAL_PRICE"] ?? 0,
            serviceDay: map["DELIVERY_DAY"] ?? '',
            email: map["EMAIL_ID"] ?? '',
            addedByName: map["ADDED_BY_NAME"] ?? '',
            addedBy: map["ADDED_BY_ID"] ?? '',
            regionId: map["REGION_ID"] ?? '',
            trn: map['TRN_NUMBER'] ?? '',
            focBottles: map["FOC_BOTTLES"] ?? 0,
            addedById: map['ADDED_BY_ID'] ?? '',
            customerCode: (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? '').toString(),
          ),
        );
      }
      // serviceAgreementsCount = serviceAgreementsBySalesMan.length;
      print("Service Agreements Count: $serviceAgreementsCount");
    } else {
      serviceAgreementsBySalesMan.clear();
      // serviceAgreementsCount = 0;
    }

    isLoadingAgre = false;
    notifyListeners();
  }

  List<DsrClearanceRequestsModelForSM> dsrClearanceRequestsList = [];
  List<DsrClearanceRequestsModelForSM> filterDsrClearanceRequestsList = [];

  String dsrClearReqToDate = "";

  dsrClearReqTodDate(DateTime date) {
    dsrClearReqToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String selectedDsrClearanceRoute = "";

  setDsrClearanceRoute(String route) {
    selectedDsrClearanceRoute = route;
    dsrClearReqToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    dsrClearReqFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    notifyListeners();
  }

  dsrClearReqControllers() {
    dsrClearReqToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    dsrClearReqFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    dsrClearReqFromDateTime = null;
    selectedDsrClearanceRoute = "All";
    notifyListeners();
  }

  String dsrClearReqFromDate = "";
  DateTime? dsrClearReqFromDateTime = DateTime.now();
  setDsrClearReqFromDate(DateTime date) {
    dsrClearReqToDate = "";
    dsrClearReqFromDateTime = date;
    dsrClearReqFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  Future<void> createDummyDuplicateDsrClearance(String docId) async {
    try {
      DocumentSnapshot doc =
          await db.collection("DSR_CLEARANCE_REQUESTS").doc(docId).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['CUSTOMER_NAME'] = 'SinS';
        data['CUSTOMER_ID'] = 'CT1773635229777';
        await db.collection("DSR_CLEARANCE_REQUESTS").add(data);
        print("Dummy doc created successfully");
      }
    } catch (e) {
      print("Error creating dummy doc: $e");
    }
  }

  fetchDsrClearanceRequests(DateTime startDate, DateTime endDate, String status,
      String regionId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDsrClearanceRequests',
    );
    try {
    print("testtttt");
    print(status + "status");

    dsrClearanceRequestsList.clear();
    filterDsrClearanceRequestsList.clear();

    final querySnapshot = routeNumber == "All"
        ? await db
            .collection("DSR_CLEARANCE_REQUESTS")
            .where('REGION_ID', isEqualTo: regionId)
            .where('STATUS', isEqualTo: status)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get()
        : await db
            .collection("DSR_CLEARANCE_REQUESTS")
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('STATUS', isEqualTo: status)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get();

    session.trackRead("DSR_CLEARANCE_REQUESTS",
        "STATUS=$status,REGION_ID=$regionId,ROUTE_NUMBER=$routeNumber,ADDED_DATE=$startDate..$endDate",querySnapshot.size);

    // Process and store fetched data
    if (querySnapshot.docs.isNotEmpty) {
      for (var element in querySnapshot.docs) {
        Map<dynamic, dynamic> map = element.data();
        final addedDate =
            (map['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now();
        dsrClearanceRequestsList.add(DsrClearanceRequestsModelForSM(
          element.id,
          map["CUSTOMER_CATEGORY"] ?? "",
          map["SALES_EXECUTIVE_REMARK"] ?? "",
          map["MANAGER_REMARK_ADDED_STATUS"] ?? "",
          map["MANAGER_REMARK"] ?? "",
          map["BUILDING_NAME"] ?? "",
          map["BUILDING_ID"] ?? "",
          map["BUILDING_NUMBER"] ?? "",
          map["FLOOR"] ?? "",
          map["ROOM_NUMBER"] ?? "",
          map["REGION"] ?? "",
          map["REGION_ID"] ?? "",
          map["ROUTE_NUMBER"] ?? "",
          map["DSR_BOTTLES"] ?? 0,
          map["CUSTOMER_PRICE"] ?? 0,
          map["CUSTOMER_ID"] ?? '',
          map["CUSTOMER_NAME"] ?? '',
          map["CUSTOMER_PHONE"] ?? '',
          addedDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] ?? "",
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["STATUS"] ?? "",
        ));
      }
      notifyListeners();
    }

    print(dsrClearanceRequestsList.length.toString() + " length");
    } finally {
      session.end();
    }
  }

  TextEditingController dsrClearanceRemarkForSMCt = TextEditingController();

  addDSRClearanceRemarkForSm(String docId, name) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDSRClearanceRemarkForSm',
    );
    try {
    dsrClearanceRequestsList[
            dsrClearanceRequestsList.indexWhere((e) => e.docId == docId)]
        .managerRemarkStatus = "YES";
    db.collection("DSR_CLEARANCE_REQUESTS").doc(docId).set({
      "MANAGER_REMARK": dsrClearanceRemarkForSMCt.text,
      "MANAGER_REMARK_ADDED_STATUS": "YES",
      "SALES_MANAGER_NAME": name,
    }, SetOptions(merge: true));
    session.trackWrite("DSR_CLEARANCE_REQUESTS", docId, 1);
    notifyListeners();
    } finally {
      session.end();
    }
  }

  sendDsrClearanceRequestFromSM(BuildContext context, String docId,
      String addedbyname, String addedbyid) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'sendDsrClearanceRequestFromSM',
    );
    try {
    dsrClearanceRequestsList[
            dsrClearanceRequestsList.indexWhere((e) => e.docId == docId)]
        .status = "REQUESTED";
    db.collection("DSR_CLEARANCE_REQUESTS").doc(docId).set({
      "STATUS": "REQUESTED",
      "REQUEST_APPROVED_BY_ID": addedbyid,
      "REQUEST_APPROVED_BY_NAME": addedbyname,
      "REQUEST_ADDED_DATE": DateTime.now()
    }, SetOptions(merge: true));
    session.trackWrite("DSR_CLEARANCE_REQUESTS", docId, 1);
    dsrClearanceRequestsList.removeWhere(
      (element) => element.docId == docId,
    );
    notifyListeners();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      backgroundColor: Colors.green,
      content: Text("Request sended"),
      duration: Duration(milliseconds: 3000),
    ));
    } finally {
      session.end();
    }
  }

  Future<void> updateStockProductsWithImages() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateStockProductsWithImages',
    );
    try {
    print("🔄 Starting update of stock product images...");

    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Step 1: Fetch master PRODUCTS collection
    final productsSnapshot = await firestore.collection('PRODUCTS').get();
    session.trackRead('PRODUCTS', 'query', productsSnapshot.docs.length);

    // Step 2: Map PRODUCT_ID -> Image data
    Map<String, Map<String, String>> productImageMap = {
      for (var doc in productsSnapshot.docs)
        doc['PRODUCT_ID']: {
          'PRODUCT_IMAGE': doc.data()['PRODUCT_IMAGE'] ?? '',
          'PRODUCT_IMAGE_BASE64': doc.data()['PRODUCT_IMAGE_BASE64'] ?? '',
        }
    };

    // Step 3: Fetch STOCKS
    final stocksSnapshot = await firestore.collection('STOCKS').get();
    session.trackRead('STOCKS', 'query', stocksSnapshot.docs.length);

    int stockIndex = 0;

    for (var stockDoc in stocksSnapshot.docs) {
      stockIndex++;
      final stockId = stockDoc.id;
      print(
          "📦 Processing stock [$stockIndex/${stocksSnapshot.docs.length}]: $stockId");

      final productsSubcollection =
          firestore.collection('STOCKS').doc(stockId).collection('PRODUCTS');

      final subProductsSnapshot = await productsSubcollection.get();

      WriteBatch batch = firestore.batch();

      int productIndex = 0;

      for (var productDoc in subProductsSnapshot.docs) {
        productIndex++;
        final productId = productDoc.id;
        final imageData = productImageMap[productId];

        if (imageData != null) {
          batch.update(
            productsSubcollection.doc(productDoc.id),
            {
              'PRODUCT_IMAGE': imageData['PRODUCT_IMAGE'],
              'PRODUCT_IMAGE_BASE64': imageData['PRODUCT_IMAGE_BASE64'],
            },
          );

          debugPrint(
              "  ✅ Updated product [$productIndex/${subProductsSnapshot.docs.length}] in stock $stockId: $productId");
        } else {
          debugPrint(
              "  ⚠️ No image found for product [$productIndex/${subProductsSnapshot.docs.length}] in stock $stockId: $productId");
        }
      }

      await batch.commit();
      print("✅ Finished stock: $stockId");
    }

    print("🎉 All product images and base64 updates completed.");
    } finally {
      session.end();
    }
  }

  /// fetch graph salesMen....

  Future<void> fetchTodayDeliveriesCountSalesMan(
    String regionId,
    String routeNumber,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountSalesMan',
    );
    // ---------- reset ----------
    print("fetching today deliveries count...salesMen");
    print("routeNumber: $routeNumber");
    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;

    final today = DateFormat('EEEE').format(startDate);

    // ---------- 1st network round ----------
    final custSnap = await db
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();
    session.trackRead('CUSTOMERS', 'query', custSnap.docs.length);

    // ---------- 2nd network round ----------
    final billSnap = await db
        .collection('BILLS')
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .get();
    session.trackRead('BILLS', 'query', billSnap.docs.length);

    // ---------- 3rd network round ----------
    final phoneSnap = await db
        .collection('PHONE_ORDERS')
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .get();
    session.trackRead('PHONE_ORDERS', 'query', phoneSnap.docs.length);

    // ---------- build helper maps ----------
    final custById = {
      for (final d in custSnap.docs) d.id: d.data()..['id'] = d.id,
    };

    // Add any unscheduled/new billed customer to custById
    for (final doc in billSnap.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!custById.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        custById[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    int sum(List<QueryDocumentSnapshot> docs, String field) {
      return docs.fold<int>(0, (p, e) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDeliveriesCountSalesMan',
    );
        try {
          final data = e.data() as Map<String, dynamic>?;
          if (data == null) return p;
          int val = 0;
          if (field == 'FILLED_FIVE_GALLON_BOTTLE') {
            final mainVal =
                data['FILLED_FIVE_GALLON_BOTTLE'] ?? data['DSR_BOTTLES'] ?? 0;
            final focVal = data['FOC_BOTTLES'] ?? 0;
            final mfocVal = data['M_FOC_BOTTLES'] ?? 0;

            if (mainVal is num)
              val += mainVal.toInt();
            else if (mainVal is String) val += int.tryParse(mainVal) ?? 0;

            if (focVal is num)
              val += focVal.toInt();
            else if (focVal is String) val += int.tryParse(focVal) ?? 0;

            if (mfocVal is num)
              val += mfocVal.toInt();
            else if (mfocVal is String) val += int.tryParse(mfocVal) ?? 0;
          } else {
            final value = data[field];
            if (value is int)
              val = value;
            else if (value is double)
              val = value.toInt();
            else if (value is String) val = int.tryParse(value) ?? 0;
          }
          return p + val;
        } catch (err) {
          print("Error in sum for field $field: $err");
        }
        return p;
      });
    }

    // ---------- CUSTOMERS ----------
    totalCustomersCount = custById.length;
    totalBottlesCount = custById.values.fold<int>(0, (p, e) {
      try {
        final value = e['DSR_BOTTLES'];
        if (value is int) return p + value;
        if (value is double) return p + value.toInt();
        if (value is String) return p + (int.tryParse(value) ?? 0);
      } catch (err) {
        print("Error parsing DSR_BOTTLES: $err");
      }
      return p;
    }).toDouble();

    // ---------- BILLS ----------
    final completedBills =
        billSnap.docs.where((b) => b['STATUS'] == 'COMPLETED').toList();

    final completedCustIds = completedBills
        .map((b) => (b['CUSTOMER_ID'] as String?) ?? '')
        .where((id) => id.isNotEmpty)
        .toSet();

    final cancelledBills = billSnap.docs.where((b) {
      if (b['STATUS'] != 'CANCELLED') return false;
      final custId = (b['CUSTOMER_ID'] as String?) ?? '';
      return !completedCustIds.contains(custId);
    }).toList();

    final cancelledCustIds = cancelledBills
        .map((b) => (b['CUSTOMER_ID'] as String?) ?? '')
        .where((id) => id.isNotEmpty)
        .toSet();

    completedCustomersCount =
        custById.keys.where(completedCustIds.contains).length;
    totalCompletedBottlesCount =
        sum(completedBills, 'FILLED_FIVE_GALLON_BOTTLE').toDouble();

    cancelledCustomersCount =
        custById.keys.where(cancelledCustIds.contains).length;
    totalCancelledBottlesCount = sum(cancelledBills, 'DSR_BOTTLES').toDouble();

    // ---------- PHONE ORDERS ----------
    totalPhoneOrders = phoneSnap.docs.length;
    completedPhoneOrders = phoneSnap.docs
        .where((p) => p['PHONE_ORDER_STATUS'] == 'COMPLETED')
        .length;
    cancelledPhoneOrders = phoneSnap.docs
        .where((p) => p['PHONE_ORDER_STATUS'] == 'CANCELLED')
        .length;

    // ---------- downstream ----------
    await updatePercentage();
    await fetchTodayOverViewSalesMan(regionId, routeNumber, startDate, endDate);
    await fetchPetBottlesOverviewSalesMan(regionId, routeNumber, startDate);
    notifyListeners();
    session.end();
  }

  fetchTodayOverViewSalesMan(String regionId, String routeNumber,
      DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverViewSalesMan',
    );
    try {
    buildingOverView = [];
    totalProgressItems = [];
    deliveredProgressItems = [];
    pendingProgressItems = [];
    cancelledProgressItems = [];
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    totalPendingBottlesCount = 0;
    String today = DateFormat('EEEE').format(startDate);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    // Completed BILLS: Timestamp and String queries
    final qCompletedTS = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where("STATUS", isEqualTo: "COMPLETED")
        .get();

    final qCompletedStr = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where("STATUS", isEqualTo: "COMPLETED")
        .get();

    // Cancelled BILLS: Timestamp and String queries
    final qCancelledTS = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where("STATUS", isEqualTo: "CANCELLED")
        .get();

    final qCancelledStr = db
        .collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
        .where("REGION_ID", isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where("STATUS", isEqualTo: "CANCELLED")
        .get();

    final results = await Future.wait([
      db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get(),
      qCompletedTS,
      qCompletedStr,
      qCancelledTS,
      qCancelledStr,
    ]);

    final customersQuery = results[0];
    final completedTSQuery = results[1];
    final completedStrQuery = results[2];
    final cancelledTSQuery = results[3];
    final cancelledStrQuery = results[4];

    session.trackRead('CUSTOMERS', 'query', customersQuery.docs.length);
    session.trackRead('BILLS', 'query', completedTSQuery.docs.length);
    session.trackRead('BILLS', 'query', completedStrQuery.docs.length);
    session.trackRead('BILLS', 'query', cancelledTSQuery.docs.length);
    session.trackRead('BILLS', 'query', cancelledStrQuery.docs.length);

    // Merge completed bills
    final Map<String, QueryDocumentSnapshot> completedMap = {};
    for (final doc in completedTSQuery.docs) {
      completedMap[doc.id] = doc;
    }
    for (final doc in completedStrQuery.docs) {
      completedMap[doc.id] = doc;
    }
    final completedDocs = completedMap.values.toList();

    // Merge cancelled bills
    final Map<String, QueryDocumentSnapshot> cancelledMap = {};
    for (final doc in cancelledTSQuery.docs) {
      cancelledMap[doc.id] = doc;
    }
    for (final doc in cancelledStrQuery.docs) {
      cancelledMap[doc.id] = doc;
    }
    final cancelledDocs = cancelledMap.values.toList();

    final custById = <String, Map<String, dynamic>>{};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      custById[doc.id] = data;
    }

    for (final doc in completedDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!custById.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        custById[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    for (final doc in cancelledDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!custById.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles =
            data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        custById[customerId] = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
      }
    }

    final Map<String, List<String>> buildingCustomers = {};
    for (final doc in customersQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      final customerId = doc.data()['CUSTOMER_ID'] as String?;
      if (bid != null &&
          bid.isNotEmpty &&
          customerId != null &&
          customerId.isNotEmpty) {
        if (!buildingCustomers.containsKey(bid)) {
          buildingCustomers[bid] = [];
        }
        buildingCustomers[bid]!.add(customerId);
      }
    }
    totalBuildings = buildingCustomers.length;

    final Set<String> completedCustomerIds = completedDocs
        .map((doc) =>
            ((doc.data() as Map<String, dynamic>?)?['CUSTOMER_ID']
                as String?) ??
            '')
        .where((id) => id.isNotEmpty)
        .toSet();

    final Set<String> cancelledCustomerIds = cancelledDocs
        .map((doc) =>
            ((doc.data() as Map<String, dynamic>?)?['CUSTOMER_ID']
                as String?) ??
            '')
        .where((id) => id.isNotEmpty && !completedCustomerIds.contains(id))
        .toSet();

    totalDeliveredBuilding = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allProcessed = customerIds.every((cid) =>
          completedCustomerIds.contains(cid) ||
          cancelledCustomerIds.contains(cid));
      bool atLeastOneCompleted =
          customerIds.any((cid) => completedCustomerIds.contains(cid));

      if (allProcessed && atLeastOneCompleted) {
        totalDeliveredBuilding++;
      }
    }

    totalCancelledBuildings = 0;
    for (String buildingId in buildingCustomers.keys) {
      final customerIds = buildingCustomers[buildingId]!;
      bool allCancelled =
          customerIds.every((cid) => cancelledCustomerIds.contains(cid));

      if (allCancelled) {
        totalCancelledBuildings++;
      }
    }

    int totalDelivered = totalDeliveredBuilding + totalCancelledBuildings;
    totalPendingBuilding = totalBuildings - totalDelivered;
    if (totalPendingBuilding < 0) totalPendingBuilding = 0;

    buildingOverView = [
      ChartData(
        delivered: totalDelivered,
        pending: totalPendingBuilding,
        cancelled: totalCancelledBuildings,
      ),
    ];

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
    final pendingCustomersVal = totalCustomersCount -
        (completedCustomersCount + cancelledCustomersCount);
    final Map<String, double> customerDeliveredBottles = {};
    for (final doc in completedDocs) {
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

    int pendingBottlesVal = 0;
    for (final e in custById.values) {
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
          pendingBottlesVal += (dsrBottles - delivered);
        }
      } else if (!cancelledCustomerIds.contains(custId)) {
        pendingBottlesVal += dsrBottles;
      }
    }
    totalPendingBottlesCount = pendingBottlesVal.toDouble();
    totalBottlesCount = totalCompletedBottlesCount +
        totalPendingBottlesCount +
        totalCancelledBottlesCount;
    totalProgressItems[1] = totalBottlesCount.toInt();
    final pendingPhoneOrdersVal =
        totalPhoneOrders - (completedPhoneOrders + cancelledPhoneOrders);

    pendingProgressItems = [
      pendingCustomersVal < 0 ? 0 : pendingCustomersVal,
      pendingBottlesVal < 0 ? 0 : pendingBottlesVal,
      pendingPhoneOrdersVal < 0 ? 0 : pendingPhoneOrdersVal,
      0
    ];

    notifyListeners();
    } finally {
      session.end();
    }
  }

  fetchPetBottlesOverviewSalesMan(
      String regionId, String routeNumber, DateTime startDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverviewSalesMan',
    );
    try {
    totalPetBottles = 0;
    final String today = DateFormat('EEEE').format(startDate);
    final querySnap = await db
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();
    session.trackRead('CUSTOMERS', 'query', querySnap.docs.length);
    if (querySnap.docs.isEmpty) return 0;
    for (final doc in querySnap.docs) {
      final productsRaw = doc.data()['PRODUCTS'];
      if (productsRaw is! Map) continue; // skip if malformed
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

  /// fetch routes for task ....

  List<RouteModelTask> routesList = [];
  bool routesLoading = false;
  String? selectedRouteId;
  String? selectedRouteName;
  bool isAssigningRoute = false;
  bool isAssignedToSalesEx = false;

  isAssignedTaskTo(bool value) {
    isAssignedToSalesEx = value;
    notifyListeners();
  }

  Future<void> fetchRoutes(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutes',
    );
    try {
      routesLoading = true;
      notifyListeners();

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      routesList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        RouteModelTask route = RouteModelTask.fromJson(data);
        routesList.add(route);
      }

      print("Fetched ${routesList.length} routes for region: $regionId");
    } catch (e) {
      print("Error fetching routes: $e");
    } finally {
      session.end();
      routesLoading = false;
      notifyListeners();
    }
  }

  List<ExecutiveModelTask> salesExecutivesList = [];
  bool loadingExecutives = false;
  String? selectedExecutiveId;
  String? selectedExecutiveName;
  bool needTaskCheckBox = false;
  isNeedCheckBox(bool value) {
    needTaskCheckBox = value;
    notifyListeners();
  }

  void selectExecutive(String exeId, String exeName) {
    if (selectedExecutiveId == exeId) {
      selectedExecutiveId = null;
      selectedExecutiveName = null;
    } else {
      selectedExecutiveId = exeId;
      selectedExecutiveName = exeName;
    }
    notifyListeners();
  }

  isLoadingExecutiveList(bool value) {
    loadingExecutives = value;
    notifyListeners();
  }

  Future<void> fetchExecutive(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutive',
    );
    try {
      isLoadingExecutiveList(true);
      salesExecutivesList.clear();
      print("regionId $regionId");
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);
      if (snapshot.docs.isNotEmpty) {
        salesExecutivesList.clear();
        for (var doc in snapshot.docs) {
          print("dkmmmmmmmmmmmmmmm ");
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          ExecutiveModelTask executive = ExecutiveModelTask.fromJson(data);
          salesExecutivesList.add(executive);
        }
      } else {
        isLoadingExecutiveList(false);
        salesExecutivesList.clear();
      }

      print(
          "Fetched ${salesExecutivesList.length} salesExecutivesList for region: $regionId");
    } catch (e) {
      print("Error fetching routes: $e");
    } finally {
      session.end();
      isLoadingExecutiveList(false);
      notifyListeners();
    }
  }

  void selectRoute(String routeId, String routeName) {
    if (selectedRouteId == routeId) {
      selectedRouteId = null;
      selectedRouteName = null;
    } else {
      selectedRouteId = routeId;
      selectedRouteName = routeName;
    }
    notifyListeners();
  }

  void clearRouteSelection() {
    selectedRouteId = null;
    selectedRouteName = null;
    routesList.clear();
    notifyListeners();
  }

  List<DiscountPriceModel> discountPriceDataList = [];

  // Future<void> fetchDiscountPrice(
  //     String status, DateTime startDate, DateTime endDate)
  // async {
  //   try {
  //     // Clear existing data
  //     discountPriceDataList.clear();
  //
  //     double regionWaterPrice = 0.0;
  //     try {
  //       final prefs = await SharedPreferences.getInstance();
  //       String? regionName = prefs.getString('region');
  //
  //       if (regionName != null) {
  //         DocumentSnapshot regionPriceDoc = await db
  //             .collection("FIVE_GALLON_BOTTLE")
  //             .doc(regionName)
  //             .get();
  //
  //         if (regionPriceDoc.exists) {
  //           Map? data = regionPriceDoc.data() as Map?;
  //           regionWaterPrice = (data?["WATER_PRICE"] ?? 0).toDouble();
  //         }
  //       }
  //     } catch (e) {
  //       print("Error fetching region price: $e");
  //     }
  //
  //     final collectionRef = db.collection("WATER_PRICE_DISCOUNT_APPROVALS");
  //
  //     String dateField;
  //     if (status == "PENDING") {
  //       dateField = "ADDED_BY_DATE";
  //     } else if (status == "APPROVED") {
  //       dateField = "APPROVED_DATE";
  //     } else {
  //       dateField = "REJECTED_DATE";
  //     }
  //
  //     // Perform Firestore query
  //     final discountQuery = await collectionRef
  //         .where("APPROVAL_STATUS", isEqualTo: status)
  //         .where(dateField, isGreaterThanOrEqualTo: startDate)
  //         .where(dateField, isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     // discountPriceDataList = discountQuery.docs
  //     //     .map((doc) => DiscountPriceModel.fromMap(doc.data()))
  //     //     .toList();
  //
  //      discountPriceDataList = discountQuery.docs
  //         .map((doc) => DiscountPriceModel.fromMap(doc.data()))
  //         .where((item) {
  //       double itemPrice = item.customerPrice ?? 0.0;
  //       return itemPrice < regionWaterPrice;
  //     }).toList();
  //
  //     print("discountPriceDataList ${discountPriceDataList.length}");
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ Error fetching discount price data: $e");
  //   }
  // }
  StreamSubscription? _discountPriceSubscription;

  Future<void> fetchDiscountPrice(
      String status, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDiscountPrice',
    );
    try {
      print(
          "fetchDiscountPrice called with status: $status, startDate: $startDate, endDate: $endDate");
      discountPriceDataList.clear();
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');

      double regionWaterPrice = 0.0;
      try {
        String? regionName = prefs.getString('region');

        if (regionName != null) {
          DocumentSnapshot regionPriceDoc =
              await db.collection("FIVE_GALLON_BOTTLE").doc(regionName).get();

          if (regionPriceDoc.exists) {
            Map? data = regionPriceDoc.data() as Map?;
            regionWaterPrice = (data?["WATER_PRICE"] ?? 0).toDouble();
          }
        }
      } catch (e) {
        print("Error fetching region price: $e");
      }

      final collectionRef = db.collection("WATER_PRICE_DISCOUNT_APPROVALS");

      String dateField;
      if (status == "PENDING") {
        dateField = "ADDED_BY_DATE";
      } else if (status == "APPROVED") {
        dateField = "APPROVED_DATE";
      } else {
        dateField = "REJECTED_DATE";
      }

      final discountQuery = await collectionRef
          .where("APPROVAL_STATUS", isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startDate)
          .where(dateField, isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead('WATER_PRICE_DISCOUNT_APPROVALS', 'query', discountQuery.docs.length);
      print("Total docs fetched BEFORE filter: ${discountQuery.docs.length}");
      for (var doc in discountQuery.docs) {
        print(
            "DOssssssssssssssssC ID: ${doc.id} | customerPrice: ${doc.data()['CUSTOMER_PRICE']} | regionWaterPrice: $regionWaterPrice");
      }

      discountPriceDataList = discountQuery.docs
          .map((doc) => DiscountPriceModel.fromMap(doc.data()))
          .where((item) {
        return item.discountPrice < regionWaterPrice;
      }).toList();

      print("discountPriceDataList ${discountPriceDataList.length}");
      notifyListeners();

      _discountPriceSubscription?.cancel();
      _discountPriceSubscription = collectionRef
          .where("APPROVAL_STATUS", isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startDate)
          .where(dateField, isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .snapshots()
          .listen((querySnapshot) {
        discountPriceDataList = querySnapshot.docs
            .map((doc) => DiscountPriceModel.fromMap(doc.data()))
            .where((item) {
          return item.discountPrice < regionWaterPrice;
        }).toList();
        notifyListeners();
      });
    } catch (e) {
      print("❌ Error fetching discount price data: $e");
    } finally {
      session.end();
    }
  }

  void dispose() {
    _discountPriceSubscription?.cancel();
    super.dispose();
  }

  approveDiscountPrice(
    String discountPrice,
    String itemId,
    String customerId,
    String requestType,
  )
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'approveDiscountPrice',
    );
    try {
    // discountPriceDataList.removeWhere((e) => e.enquiryId == itemId);
    discountPriceDataList
        .removeWhere((e) => e.enquiryId == itemId || e.docId == itemId);
    print(itemId);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? userPhone = prefs.getString('phoneNumber');
    double price = double.tryParse(discountPrice) ?? 0;
    db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(itemId).set({
      "APPROVED_PRICE": price,
      "APPROVAL_STATUS": 'APPROVED',
      "APPROVED_BY": userName,
      "APPROVED_BY_PHONE": userPhone,
      "APPROVED_BY_ID": userId,
      "APPROVED_DATE": FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    if (requestType != "NORMAL") {
      db.collection("ENQUIRIES").doc(itemId).set({
        "CUSTOMER_PRICE": price,
        "APPROVED_PRICE": price,
        "PRICE_CHANGE_STATUS": "APPROVED",
      }, SetOptions(merge: true));
    }

    if (customerId.isNotEmpty) {
      db.collection("CUSTOMERS").doc(customerId).set(
        {
          "CUSTOMER_PRICE": price,
        },
        SetOptions(merge: true),
      );
    }
    notifyListeners();
    } finally {
      session.end();
    }
  }

  rejectDiscountPrice(
    String discountPrice,
    String itemId,
    String customerId,
    String requestType,
  ) async {
    discountPriceDataList
        .removeWhere((e) => e.enquiryId == itemId || e.docId == itemId);

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? userPhone = prefs.getString('phoneNumber');

    double regionWaterPrice = 0.0;
    final session = FirestoreLogger.I.startSession(
      functionName: 'rejectDiscountPrice',
    );
    try {
      String? regionName = prefs.getString('region');

      if (regionName != null) {
        DocumentSnapshot regionPriceDoc =
            await db.collection("FIVE_GALLON_BOTTLE").doc(regionName).get();

        if (regionPriceDoc.exists) {
          Map? data = regionPriceDoc.data() as Map?;
          regionWaterPrice = (data?["WATER_PRICE"] ?? 0).toDouble();
        }
      }
    } catch (e) {
      print("Error fetching region price: $e");
    } finally {
      session.end();
    }

    double rejectedPrice = double.tryParse(discountPrice) ?? 0.0;

    db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(itemId).set({
      "APPROVAL_STATUS": 'REJECTED',
      "REJECTED_BY": userName,
      "REJECTED_BY_PHONE": userPhone,
      "REJECTED_BY_ID": userId,
      "REJECTED_DATE": FieldValue.serverTimestamp(),
      "REJECTED_CUSTOMER_PRICE": rejectedPrice,
      "CUSTOMER_PRICE": regionWaterPrice,
    }, SetOptions(merge: true));
    if (requestType != "NORMAL") {
      db.collection("ENQUIRIES").doc(itemId).set(
        {
          "PRICE_CHANGE_STATUS": "REJECTED",
          "CUSTOMER_PRICE": regionWaterPrice,
        },
        SetOptions(merge: true),
      );
    }
    if (customerId.isNotEmpty) {
      db.collection("CUSTOMERS").doc(customerId).set(
        {
          "CUSTOMER_PRICE": regionWaterPrice,
        },
        SetOptions(merge: true),
      );
    }
    notifyListeners();
  }

  String dpFromDate = "";
  DateTime? dpFromDateTime = DateTime.now();
  DateTime? dpToDateTime = DateTime.now();
  String dpToDate = "";
  setDpFromDate(DateTime date) {
    dpToDate = "";
    dpFromDateTime = date;
    dpFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setDpTODate(DateTime date) {
    dpToDateTime = date;
    dpToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  /// fetch customer weekly consum....

  double customerAverageConsumption = 0.0;
  Future<double> weeklyAverageConsumption(String customerId) async {
    print('Fetching weekly average consumption for: $customerId');
    customerAverageConsumption = 0.0;
    final session = FirestoreLogger.I.startSession(
      functionName: 'weeklyAverageConsumption',
    );
    try {
      final totalAggSnap = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();

      final totalBottles =
          totalAggSnap.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toDouble() ?? 0.0;

      print("Total bottles filled: $totalBottles");
      if (totalBottles == 0.0) {
        print("No bottles found for this customer.");
        return 0.0;
      }
      final countAggSnap = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
          .aggregate(count())
          .get();

      final deliveryCount = countAggSnap.count ?? 0;
      print("Delivery count (non-zero bottles): $deliveryCount");
      if (deliveryCount == 0) {
        print("No valid deliveries found for this customer.");
        return 0.0;
      }

      customerAverageConsumption = totalBottles / deliveryCount;

      print("Average consumption per delivery: $customerAverageConsumption");
    } catch (e, st) {
      print("Error in weeklyAverageConsumption: $e");
      print(st);
    } finally {
      session.end();
    }

    notifyListeners();
    return customerAverageConsumption;
  }

  /// bottle count update.......

  int bottleCount = 0;

  void setInitialCount(int count) {
    bottleCount = count;
    notifyListeners();
  }

  void incrementBottleCount() {
    bottleCount++;
    notifyListeners();
  }

  void decrementBottleCount() {
    if (bottleCount > 0) {
      bottleCount--;
      notifyListeners();
    }
  }

  Future<void> updateBottleCount(String docId, int newBottleCount) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateBottleCount',
    );
    try {
      print('Updating bottle count for docId: $docId to $newBottleCount');
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      filteredPendingCustomerCareList.removeWhere((item) => item.id == docId);
      notifyListeners();
      String complaintId = "Complaint$docId";
      final complaintsDoc =
          await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).get();
      if (complaintsDoc.exists) {
        await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).set({
          'BOTTLE_COUNT': newBottleCount,
          'APPROVED_BY_ID': userId,
          'APPROVED_STATUS': "APPROVED",
          'CALL_TYPE_STATUS': "APPROVED",
          'STATUS': "APPROVED",
        }, SetOptions(merge: true));
      }

      final careLogsDoc =
          await db.collection('CUSTOMER_CARE_LOGS').doc(docId).get();
      if (careLogsDoc.exists) {
        await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set({
          'BOTTLE_COUNT': newBottleCount,
          'APPROVED_BY_ID': userId,
          'APPROVED_STATUS': "APPROVED",
          'CALL_TYPE_STATUS': "APPROVED",
        }, SetOptions(merge: true));
      }

      final srDoc =
          await db.collection('SERVICE_REQUEST').doc(docId).get();
      if (srDoc.exists) {
        await db.collection('SERVICE_REQUEST').doc(docId).set({
          'BOTTLE_COUNT': newBottleCount,
          'APPROVED_BY_ID': userId,
          'APPROVED_STATUS': "APPROVED",
          'CALL_TYPE_STATUS': "APPROVED",
        }, SetOptions(merge: true));
      }

      final custLogDoc =
          await db.collection('CUSTOMER_LOGS').doc(docId).get();
      if (custLogDoc.exists) {
        await db.collection('CUSTOMER_LOGS').doc(docId).set({
          'BOTTLE_COUNT': newBottleCount,
          'APPROVED_BY_ID': userId,
          'APPROVED_STATUS': "APPROVED",
          'CALL_TYPE_STATUS': "APPROVED",
        }, SetOptions(merge: true));
      }
    } catch (e) {
      print('Error updating bottle count: $e');
    } finally {
      session.end();
    }
  }

  // Future<void> addRejectRemark(String docId, String remark) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? userId = prefs.getString('userId');
  //     await db.collection('CUSTOMER_COMPLAINTS').doc(docId).set({
  //       'REJECT_REMARK': remark,
  //       'REJECTED_BY_ID': userId,
  //       'REJECTED_STATUS': "REJECTED",
  //       'CALL_TYPE_STATUS': "REJECTED",
  //     }, SetOptions(merge: true));
  //
  //     await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set({
  //       'REJECT_REMARK': remark,
  //       'REJECTED_BY_ID': userId,
  //       'REJECTED_STATUS': "REJECTED",
  //       'CALL_TYPE_STATUS': "REJECTED",
  //     }, SetOptions(merge: true));
  //
  //     filteredPendingCustomerCareList.removeWhere((item) => item.id == docId);
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error adding reject remark: $e');
  //   }
  // }
  Future<void> addRejectRemark(
      String docId, String remark, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addRejectRemark',
    );
    try {
      String complaintId = "Complaint$docId";
      await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).delete();
      await db.collection('CUSTOMER_CARE_LOGS').doc(docId).delete();

      int index =
          filteredPendingCustomerCareList.indexWhere((e) => e.id == docId);
      print(index.toString() + ' KFNRJFKRF ');
      if (index != -1) {
        filteredPendingCustomerCareList.removeAt(index);
        notifyListeners();
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(child: Text('Rejected Successfully.')),
          backgroundColor: Colors.blue,
          duration: Duration(seconds: 2),
        ),
      );
      print('Document deleted successfully on reject');
    } catch (e) {
      print('Error deleting rejected document: $e');
    } finally {
      session.end();
    }
  }

  /// update the lost adjustment data's...........

  Future<void> updateLostAdjustment(
    String docId, [
    String? remark,
  ]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateLostAdjustment',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      filteredPendingCustomerCareList.removeWhere((item) => item.id == docId);
      notifyListeners();
      String complaintId = "Complaint$docId";
      Map<String, dynamic> updateData = {
        'APPROVED_BY_ID': userId,
        'APPROVED_STATUS': "APPROVED",
        'CALL_TYPE_STATUS': "APPROVED",
      };
      if (remark != null && remark.trim().isNotEmpty) {
        updateData['APPROVED_REMARK'] = remark.trim();
        updateData['SM_REMARK'] = remark.trim();
        updateData['SALES_MANAGER_REMARK'] = remark.trim();
        updateData['REMARKS'] = remark.trim();
      }

      final complaintsDoc =
          await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).get();
      if (complaintsDoc.exists) {
        await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).set(
              updateData,
              SetOptions(merge: true),
            );
      }

      final careLogsDoc =
          await db.collection('CUSTOMER_CARE_LOGS').doc(docId).get();
      if (careLogsDoc.exists) {
        await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set(
              updateData,
              SetOptions(merge: true),
            );
      }
    } catch (e) {
      print('Error updating bottle count: $e');
    } finally {
      session.end();
    }
  }

  Future<void> updateLostAdjustmentForArray(
    String docId, [
    String? remark,
  ]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateLostAdjustmentForArray',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      CustomerCareTaskClass? taskItem =
          filteredPendingCustomerCareList.firstWhere(
        (item) => item.id == docId,
      );

      List<String> docIdsToUpdate = taskItem.agreementsIdArray ?? [docId];
      filteredPendingCustomerCareList.removeWhere((item) => item.id == docId);
      notifyListeners();
      String complaintId = "Complaint$docId";
      Map<String, dynamic> updateData = {
        'APPROVED_BY_ID': userId,
        'APPROVED_STATUS': "APPROVED",
        'CALL_TYPE_STATUS': "APPROVED",
      };
      if (remark != null && remark.trim().isNotEmpty) {
        updateData['APPROVED_REMARK'] = remark.trim();
        updateData['SM_REMARK'] = remark.trim();
        updateData['SALES_MANAGER_REMARK'] = remark.trim();
        updateData['REMARKS'] = remark.trim();
      }
      if (taskItem.addedAdminType.toUpperCase().trim() == "SALES EXECUTIVE" &&
          taskItem.addedById != null &&
          taskItem.addedById!.isNotEmpty) {
        updateData['ASSIGNED_EXECUTIVE_STAFF_ID'] = [taskItem.addedById!];
      }
      for (String id in docIdsToUpdate) {
        String complaintId = "Complaint$id";
        await db
            .collection('CUSTOMER_COMPLAINTS')
            .doc(complaintId)
            .set(updateData, SetOptions(merge: true));
        await db
            .collection('CUSTOMER_CARE_LOGS')
            .doc(id)
            .set(updateData, SetOptions(merge: true));
      }

      session.trackWrite('CUSTOMER_COMPLAINTS', complaintId, docIdsToUpdate.length);
      session.trackWrite('CUSTOMER_CARE_LOGS', complaintId, docIdsToUpdate.length);

      print(" Completed! Updated ${docIdsToUpdate.length} documents");
    } catch (e) {
      print('Error: $e');
    } finally {
      session.end();
    }
  }

  Future<void> addCompletedRemark(
      String docId, String remark, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCompletedRemark',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String? userName = prefs.getString('userName');
      DateTime completedTime = DateTime.now();
      String complaintId = "Complaint$docId";
      await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).set({
        'COMPLETED_REMARK': remark,
        'COMPLETED_BY_ID': userId,
        'COMPLETED_BY_NAME': userName,
        'COMPLETED_BY_DATE': completedTime,
        'CALL_TYPE_STATUS': "COMPLETED",
        'STATUS': "COMPLETED",
      }, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_COMPLAINTS', complaintId, 1);

      await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set({
        'COMPLETED_REMARK': remark,
        'COMPLETED_BY_ID': userId,
        'COMPLETED_BY_NAME': userName,
        'COMPLETED_BY_DATE': completedTime,
        'CALL_TYPE_STATUS': "COMPLETED",
      }, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_CARE_LOGS', complaintId, 1);

      await db.collection('CUSTOMER_LOGS').doc(docId).set({
        'COMPLETED_REMARK': remark,
        'COMPLETED_BY_ID': userId,
        'COMPLETED_BY_NAME': userName,
        'COMPLETED_BY_DATE': completedTime,
        'CALL_TYPE_STATUS': "COMPLETED",
      }, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_LOGS', complaintId, 1);

      filteredPendingCustomerCareList.removeWhere((item) => item.id == docId);
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(child: Text('Completed Successfully')),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      print('Error adding reject remark: $e');
    } finally {
      session.end();
    }
  }

  List<PetBottleDiscountModel> petBottleDiscountApprovalList = [];
  bool isFetchingPetBottleDiscounts = false;
  String petBottleDiscountStatus = "Pending";
  String pbFromDate = '';
  String pbToDate = '';
  DateTime? pbFromDateTime;
  DateTime? pbToDateTime;

  void updatePetBottleDiscountStatus(String status) {
    petBottleDiscountStatus = status;
    notifyListeners();
  }

  setPbFromDate(DateTime date) {
    pbToDate = "";
    pbFromDateTime = date;
    pbFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setPbTODate(DateTime date) {
    pbToDateTime = date;
    pbToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  void updateDiscountProductPrice(
      String docId, int productIndex, double newPrice) {
    final itemIndex =
        petBottleDiscountApprovalList.indexWhere((e) => e.docId == docId);
    if (itemIndex != -1) {
      petBottleDiscountApprovalList[itemIndex]
          .products[productIndex]
          .productPrice = newPrice;
    }
  }

  Future<void> fetchPetBottleDiscountApprovals(
    String status,
    DateTime fromDate,
    DateTime toDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottleDiscountApprovals',
    );
    try {
      isFetchingPetBottleDiscounts = true;
      petBottleDiscountApprovalList.clear();
      notifyListeners();
      log("Status: $status");
      log("From Date: ${fromDate.toString()}");
      log("To Date: ${toDate.toString()}");
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');

      if (regionId == null || regionId.isEmpty) {
        debugPrint("Region ID not found in prefs");
        return;
      }
      log("From Date: ${fromDate.toString()}");
      log("To Date: ${toDate.toString()}");
      log("From Date UTC: ${fromDate.toUtc()}");
      log("To Date UTC: ${toDate.toUtc()}");
      log("Region ID: $regionId");
      final DateTime queryFromDate = DateTime(
          fromDate.year, fromDate.month, fromDate.day, 0, 0, 0 // 00:00:00
          );
      final DateTime queryToDate =
          DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59 // 23:59:59
              );
      final QuerySnapshot snapshot = await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: queryFromDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: queryToDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      List<PetBottleDiscountModel> tempList = [];

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        print("Doc ID: ${doc.id}");
        print(
            "Products count before filter: ${(data['PRODUCTS'] as Map).length}");
        final model = PetBottleDiscountModel.fromMap(
          data,
          status,
        );
        print("Products count after filter: ${model.products.length}");

        /// Only add if products exist after filtering
        if (model.products.isNotEmpty) {
          tempList.add(model);
        }
      }

      petBottleDiscountApprovalList = tempList;

      debugPrint("Fetched ${petBottleDiscountApprovalList.length} records");
    } catch (e) {
      debugPrint("Error fetching pet bottle discounts: $e");
    } finally {
      session.end();
      isFetchingPetBottleDiscounts = false;
      notifyListeners();
    }
  }

  // Future<void> updatePetBottleDiscountApprovalStatus(
  //     BuildContext context,
  //     String docId,
  //     String status,
  //     String remarks,
  //     ) async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String? loginUserId = prefs.getString('userId');
  //     String? loginUserName = prefs.getString('userName');
  //
  //     final item = petBottleDiscountApprovalList.firstWhere((e) => e.docId == docId);
  //
  //     List<Map<String, dynamic>> updatedProducts = item.products.map((p) => {
  //       "PRODUCT_ID": p.productId,
  //       "PRODUCT_NAME": p.productName,
  //       "ACTUAL_PRICE": p.actualPrice,
  //       "PRODUCT_PRICE": p.productPrice,
  //       "DISCOUNT_AMOUNT": p.actualPrice - p.productPrice,
  //       "DISCOUNT_PERCENTAGE": p.actualPrice > 0
  //           ? (((p.actualPrice - p.productPrice) / p.actualPrice) * 100).toStringAsFixed(2)
  //           : '0',
  //       "COUNT": p.count,
  //       "TOTAL_EDITED_AMOUNT": p.productPrice * p.count,
  //       "TOTAL_ACTUAL_AMOUNT": p.actualPrice * p.count,
  //     }).toList();
  //
  //     await db.collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS").doc(docId).update({
  //       "APPROVAL_STATUS": status,
  //       "PRODUCTS": updatedProducts,
  //       "APPROVED_REJECTED_BY_ID": loginUserId ?? '',
  //       "APPROVED_REJECTED_BY_NAME": loginUserName ?? '',
  //       "APPROVED_REJECTED_REMARKS": remarks,
  //       "APPROVED_REJECTED_DATE": FieldValue.serverTimestamp(),
  //       "APPROVED_REJECTED_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
  //     });
  //
  //     petBottleDiscountApprovalList.removeWhere((e) => e.docId == docId);
  //     String? changedStatus;
  //     status == "APPROVED"?changedStatus = 'Approved':'Rejected';
  //     ScaffoldMessenger.of(context).showSnackBar(
  //        SnackBar(
  //         content: Text("Discount $changedStatus Successfully"),
  //         backgroundColor: Colors.green,
  //         duration: Duration(seconds: 2),
  //       ),
  //     );
  //     notifyListeners();
  //
  //     debugPrint("Status updated to $status for docId: $docId");
  //   } catch (e) {
  //     debugPrint("Error updating status: $e");
  //   }
  // }

  Future<void> updatePetBottleDiscountApprovalStatus(
    BuildContext context,
    PetBottleDiscountModel customerData,
    String status,
    String remarks,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updatePetBottleDiscountApprovalStatus',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      String? loginUserId = prefs.getString('userId');
      String? loginUserName = prefs.getString('userName');

      Map<String, Map<String, dynamic>> enquiryProductsMap = {
        for (var petBottle in customerData.products)
          petBottle.productName: {
            'PRODUCT_ID': petBottle.productId,
            'NAME': petBottle.productName,
            'PRICE': status == 'REJECTED'
                ? petBottle.actualPrice
                : petBottle.productPrice,
            'ORIGINAL_PRICE': petBottle.actualPrice,
            'PLAN': petBottle.plan,
            'QUANTITY': petBottle.count,
            'CATEGORY': 'Pet Bottles',
            'APPROVAL_STATUS': status,
          }
      };
      Map<String, Map<String, dynamic>> productsMap = {
        for (var product in customerData.products)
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
            "APPROVAL_STATUS": status,
            "APPROVED_REJECTED_BY_ID": loginUserId ?? '',
            "APPROVED_REJECTED_BY_NAME": loginUserName ?? '',
            "APPROVED_REJECTED_REMARKS": remarks,
            "APPROVED_REJECTED_DATE": FieldValue.serverTimestamp(),
            "APPROVED_REJECTED_DATE_MILLIS":
                DateTime.now().millisecondsSinceEpoch,
          }
      };

      await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .doc(customerData.docId)
          .set({
        "PRODUCTS": productsMap,
      }, SetOptions(merge: true));
      session.trackWrite('PETBOTTLE_PRICE_DISCOUNT_APPROVALS', customerData.docId, 1);

      await db.collection("ENQUIRIES").doc(customerData.docId).set({
        "PRODUCTS": enquiryProductsMap,
      }, SetOptions(merge: true));

      petBottleDiscountApprovalList
          .removeWhere((e) => e.docId == customerData.docId);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Discount ${status == "APPROVED" ? "Approved" : "Rejected"} Successfully"),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );

      notifyListeners();
    } catch (e) {
      debugPrint("Error updating status: $e");
    } finally {
      session.end();
    }
  }

  // dsr remark section
  List<DsrRemarksModel> dsrRemarksList = [];
  bool isDsrRemarksLoading = false;

  void setLoading(bool value) {
    isDsrRemarksLoading = value;
    notifyListeners();
  }

  Future<void> fetchDsrRemarks(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDsrRemarks',
    );
    try {
      setLoading(true);
      dsrRemarksList.clear();
      final snapshot = await db
          .collection("CUSTOMERS")
          .doc(customerId)
          .collection("DSR_REMARKS")
          .where("CANCELLED_USER_TYPE", isEqualTo: "Sales Executive")
          .get();
      for (var doc in snapshot.docs) {
        dsrRemarksList.add(DsrRemarksModel.fromMap(doc.id, doc.data()));
      }
      notifyListeners();
      log("dsrRemarksList: ${dsrRemarksList.length}");
    } catch (e) {
      debugPrint("Error fetching dsr remarks: $e");
    } finally {
      session.end();
      setLoading(false);
    }
  }
}
