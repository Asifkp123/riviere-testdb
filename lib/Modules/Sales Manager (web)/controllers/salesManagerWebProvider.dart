import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Modules/SalesManager/modalClass/discountPriceModel.dart';
import 'package:riviere/Modules/SalesManager/modalClass/discountProductModelClass.dart';
import 'package:riviere/Modules/SalesManager/modalClass/Focrequest.dart';
import 'package:riviere/Modules/SalesManager/modalClass/MissingAndExcessModel.dart';
import 'package:riviere/Modules/SalesManager/modalClass/staffModel.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';

class SalesManagerWebProvider extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // ----------------------------------------------------
  // Global & Loading States
  // ----------------------------------------------------
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool get isLoadingForFoc => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String errorMessage = '';

  // ----------------------------------------------------
  // FOC Approvals State & Methods
  // ----------------------------------------------------
  String _selectedFocType = 'FOC'; // 'FOC', 'MARKETING_FOC', 'PETBOTTLE_FOC'
  String get selectedFocType => _selectedFocType;

  void setSelectedFocType(String type) {
    _selectedFocType = type;
    notifyListeners();
  }

  String _selectedRoute = 'All';
  String get selectedRoute => _selectedRoute;

  String _selectedName = 'All';
  String get selectedName => _selectedName;

  String _selectedType = 'route';
  String get selectedType => _selectedType;

  List<RouteOrExecutiveModel> combinedRouteAndStaffList = [];
  List<RouteOrExecutiveModel> filteredCombinedRouteAndStaffList = [];
  List<RoutesForSalesManagerModel> salesManagerRoutes = [];
  List<Map<String, dynamic>> routesForListing = [];
  List<Map<String, dynamic>> filteredRoutesForListing = [];

  DateTime? salesReportFromDateTime;
  DateTime? salesReportToDateTime;

  String get salesReportFromDate => salesReportFromDateTime != null
      ? DateFormat('dd-MM-yyyy').format(salesReportFromDateTime!)
      : '';

  String get salesReportToDate => salesReportToDateTime != null
      ? DateFormat('dd-MM-yyyy').format(salesReportToDateTime!)
      : '';

  List<FOCCombinedModel> focRequestOverViewList = [];
  List<FOCCombinedModel> combinedList = [];
  List<FOCCombinedModel> marketingCombinedList = [];
  List<FOCCombinedModel> _filteredList = [];

  List<FOCCombinedModel> get originalList {
    if (_selectedFocType == 'MARKETING_FOC') {
      return marketingCombinedList;
    }
    if (_selectedRoute == 'All' &&
        salesReportFromDateTime == null &&
        salesReportToDateTime == null) {
      return combinedList;
    }
    return _filteredList;
  }

  set originalList(List<FOCCombinedModel> value) {
    if (_selectedFocType == 'MARKETING_FOC') {
      marketingCombinedList = value;
    } else {
      combinedList = value;
      _filteredList = value;
    }
    notifyListeners();
  }

  void selectRouteNumber(String value, {String? type, String? displayName}) {
    _selectedRoute = value;
    _selectedName = displayName ?? value;
    if (type != null) {
      _selectedType = type;
    }
    notifyListeners();
  }

  void setSalesReportFromDate(DateTime date) {
    salesReportFromDateTime =
        DateTime(date.year, date.month, date.day, 0, 0, 0);
    notifyListeners();
  }

  void setSalesReportToDate(DateTime date) {
    salesReportToDateTime =
        DateTime(date.year, date.month, date.day, 23, 59, 59);
    notifyListeners();
  }

  void clearFocData() {
    combinedList.clear();
    marketingCombinedList.clear();
    _filteredList.clear();
    notifyListeners();
  }

  // 1. Fetch FOC Overview Count (Targeted, Fast)
  Future<void> fetchFOCRequestOverView(String addedRegion) async {
    try {
      focRequestOverViewList.clear();
      final String collection = _selectedFocType == 'MARKETING_FOC'
          ? 'MARKETING_FOC_REQUESTS'
          : _selectedFocType == 'PETBOTTLE_FOC'
              ? 'PETBOTTLE_FOC_REQUESTS'
              : 'FOC_REQUESTS';

      Query query =
          db.collection(collection).where('REGION', isEqualTo: addedRegion);

      // Default to today only if no dates set
      if (salesReportFromDateTime == null && salesReportToDateTime == null) {
        final DateTime now = DateTime.now();
        final DateTime startOfDay = DateTime(now.year, now.month, now.day);
        final DateTime endOfDay =
            DateTime(now.year, now.month, now.day, 23, 59, 59);
        query = query
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
      } else {
        if (salesReportFromDateTime != null) {
          query = query.where('ADDED_DATE',
              isGreaterThanOrEqualTo:
                  Timestamp.fromDate(salesReportFromDateTime!));
        }
        if (salesReportToDateTime != null) {
          query = query.where('ADDED_DATE',
              isLessThanOrEqualTo: Timestamp.fromDate(salesReportToDateTime!));
        }
      }

      final QuerySnapshot focSnapshot = await query.get();
      if (focSnapshot.docs.isNotEmpty) {
        focRequestOverViewList.addAll(
          focSnapshot.docs.map((doc) => FOCCombinedModel.fromData(
                focData: doc.data() as Map<String, dynamic>,
                id: doc.id,
              )),
        );
      }
      notifyListeners();
    } catch (e) {
      log("Error fetching FOC Overview in Web Provider: $e");
    }
  }

  // 2. Fetch standard FOC data
  Future<void> fetchFOCStatusWiseData(String addedRegion, String status,
      DateTime startDate, DateTime endDate, BuildContext context) async {
    _isLoading = true;
    notifyListeners();
    try {
      combinedList.clear();
      _filteredList.clear();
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

      if (focSnapshot.docs.isNotEmpty) {
        combinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            return FOCCombinedModel.fromData(
              focData: focDoc.data() as Map<String, dynamic>,
              id: focDoc.id,
            );
          }),
        );
        _filteredList = List.from(combinedList);
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(combinedList);
          routeProvider.initializePetBottleCounts(combinedList);
        }
      }
    } catch (e, stack) {
      log("Error fetching Standard FOC data in Web Provider: $e\n$stack");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 3. Fetch Pet Bottle FOC data
  Future<void> fetchPetBottleFOCStatusWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      BuildContext context) async {
    _isLoading = true;
    notifyListeners();
    try {
      combinedList.clear();
      _filteredList.clear();
      String dateField = 'ADDED_DATE';
      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);

      final QuerySnapshot focSnapshot = await db
          .collection('PETBOTTLE_FOC_REQUESTS')
          .where('REGION', isEqualTo: addedRegion)
          .where('STATUS', isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startTimestamp)
          .where(dateField, isLessThanOrEqualTo: endTimestamp)
          .orderBy(dateField, descending: true)
          .get();

      if (focSnapshot.docs.isNotEmpty) {
        combinedList.addAll(
          focSnapshot.docs.map((focDoc) {
            return FOCCombinedModel.fromData(
              focData: focDoc.data() as Map<String, dynamic>,
              id: focDoc.id,
              filterByApprovalStatus: status,
            );
          }),
        );
        _filteredList = List.from(combinedList);
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(combinedList);
          routeProvider.initializePetBottleCounts(combinedList);
        }
      }
    } catch (e, stack) {
      log("Error fetching Pet Bottle FOC data in Web Provider: $e\n$stack");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 4. Fetch Marketing FOC data
  Future<void> fetchMarketingFOCStatusWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      BuildContext context) async {
    _isLoading = true;
    notifyListeners();
    try {
      marketingCombinedList.clear();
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
            return FOCCombinedModel.fromData(
              focData: focDoc.data() as Map<String, dynamic>,
              id: focDoc.id,
            );
          }),
        );
        if (context.mounted) {
          final routeProvider =
              Provider.of<RouteProvider>(context, listen: false);
          routeProvider.initializeMissingCountFromFOC(marketingCombinedList);
          routeProvider.initializePetBottleCounts(marketingCombinedList);
        }
      }
    } catch (e, stack) {
      log("Error fetching Marketing FOC data in Web Provider: $e\n$stack");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 5. Reload route-wise / executive-wise sorted FOC
  Future<void> reloadFOCData(String region, String sortedValue,
      String sortedType, String status, BuildContext context) async {
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    final start = salesReportFromDateTime ?? firstDate;
    final end = salesReportToDateTime ?? endDate;

    await fetchFOCStatusRouteWiseData(
        region, status, start, end, sortedValue, sortedType, context);
  }

  Future<void> fetchFOCStatusRouteWiseData(
      String addedRegion,
      String status,
      DateTime startDate,
      DateTime endDate,
      String sortedValue,
      String sortedType,
      BuildContext context) async {
    try {
      _isLoading = true;
      notifyListeners();

      combinedList.clear();
      _filteredList.clear();

      String dateField = status == 'PENDING'
          ? 'ADDED_DATE'
          : (status == 'APPROVED' ? 'APPROVED_TIME' : 'REJECTED_TIME');

      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(
          DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59));

      Query query = db
          .collection(_selectedFocType == 'MARKETING_FOC'
              ? 'MARKETING_FOC_REQUESTS'
              : _selectedFocType == 'PETBOTTLE_FOC'
                  ? 'PETBOTTLE_FOC_REQUESTS'
                  : 'FOC_REQUESTS')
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
      combinedList.addAll(
        focSnapshot.docs.map((focDoc) {
          return FOCCombinedModel.fromData(
            focData: focDoc.data() as Map<String, dynamic>,
            id: focDoc.id,
            filterByApprovalStatus:
                _selectedFocType == 'PETBOTTLE_FOC' ? status : null,
          );
        }),
      );

      _filteredList = List.from(combinedList);

      if (context.mounted) {
        final routeProvider =
            Provider.of<RouteProvider>(context, listen: false);
        routeProvider.initializeMissingCountFromFOC(combinedList);
        routeProvider.initializePetBottleCounts(combinedList);
      }
    } catch (e, stack) {
      log("Error fetching FOC route data in Web Provider: $e\n$stack");
      combinedList.clear();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 6. FOC Approve / Reject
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
    if (_selectedFocType == 'MARKETING_FOC') {
      await changeStatusOfMarketingFocPending(
          enquiryId,
          id,
          addedbyId,
          addedByName,
          addedByPhone,
          context,
          addedregion,
          finalBottleCount,
          customerId,
          requestFrom);
      return;
    }

    String collectionPath = _selectedFocType == "PETBOTTLE_FOC"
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

    await db
        .collection(collectionPath)
        .doc(id)
        .set(updateRequestData, SetOptions(merge: true));

    var customerDoc = await db.collection("CUSTOMERS").doc(customerId).get();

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

    removeFocFromList(id);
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
    if (_selectedFocType == 'MARKETING_FOC') {
      await changeStatusOfMarketingFocReject(
          enquiryId, id, addedbyId, addedByName, addedByPhone);
      return;
    }

    String collectionPath = _selectedFocType == "PETBOTTLE_FOC"
        ? "PETBOTTLE_FOC_REQUESTS"
        : "FOC_REQUESTS";

    if (_selectedFocType == "PETBOTTLE_FOC") {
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
      await db
          .collection("CUSTOMERS")
          .doc(customerId)
          .set(updateData, SetOptions(merge: true));
    } else {
      await db
          .collection("ENQUIRIES")
          .doc(enquiryId)
          .set(updateData, SetOptions(merge: true));
    }

    removeMarketingFocFromList(id);
  }

  Future<void> changeStatusOfMarketingFocReject(
    String enquiryId,
    String id,
    String addedbyId,
    String addedByName,
    String addedByPhone,
  ) async {
    await db.collection("MARKETING_FOC_REQUESTS").doc(id).set({
      'STATUS': 'REJECTED',
      'REJECTED_BY_ID': addedbyId,
      'REJECTED_BY_NAME': addedByName,
      'REJECTED_BY_PHONE': addedByPhone,
      'REJECTED_TIME': DateTime.now(),
    }, SetOptions(merge: true));

    await db.collection("ENQUIRIES").doc(enquiryId).set({
      'MARKETING_FOC_STATUS': 'REJECTED',
    }, SetOptions(merge: true));

    removeMarketingFocFromList(id);
  }

  void removeFocFromList(String id) {
    combinedList.removeWhere((item) => item.id == id);
    _filteredList.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void removeMarketingFocFromList(String id) {
    marketingCombinedList.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<void> removeApprovedItem(
      String itemId, int index, BuildContext context) async {
    final routeProvider = Provider.of<RouteProvider>(context, listen: false);
    if (_selectedFocType == 'MARKETING_FOC') {
      marketingCombinedList.removeWhere((item) => item.id == itemId);
    } else {
      combinedList.removeWhere((item) => item.id == itemId);
      _filteredList.removeWhere((item) => item.id == itemId);
    }
    if (index >= 0 && index < routeProvider.valuesMissingCountFoc.length) {
      routeProvider.valuesMissingCountFoc.removeAt(index);
    }
    notifyListeners();
  }

  // 7. Route / Executive dropdown values fetching
  Future<void> getSalesManagerRoutesAndExecutives(String regionId) async {
    await getSalesManagerRoutes(regionId);
    await fetchSalesExecutiveByRegion(regionId);
  }

  Future<void> getSalesManagerRoutes(String regionId) async {
    routesForListing.clear();
    salesManagerRoutes.clear();
    filteredRoutesForListing.clear();
    try {
      salesManagerRoutes.add(RoutesForSalesManagerModel("", "All", "", ""));
      final routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      if (routesSnapshot.docs.isNotEmpty) {
        for (final doc in routesSnapshot.docs) {
          final data = doc.data();
          final routeId = data["ROUTE_ID"] ?? "";
          final routeName = data["ROUTE_NO"] ?? "";
          final regionName = data["REGION_NAME"] ?? "";

          salesManagerRoutes.add(RoutesForSalesManagerModel(
            routeId,
            routeName,
            regionName,
            regionId,
          ));
        }
        routesForListing = routesSnapshot.docs.map((d) => d.data()).toList();
        filteredRoutesForListing = List.from(routesForListing);
        notifyListeners();
      }
    } catch (e) {
      log('Error getting sales manager routes: $e');
    }
  }

  Future<void> fetchSalesExecutiveByRegion(String regionId) async {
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
      buildCombinedList(executiveItems: executiveItems);
    } catch (e) {
      log("Error fetching staff by region: $e");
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

  // ----------------------------------------------------
  // Discount Approvals State & Methods
  // ----------------------------------------------------
  String _selectedDiscountPriceType =
      "WATER_PRICE"; // 'WATER_PRICE', 'PET_BOTTLE'
  String get selectedDiscountPriceType => _selectedDiscountPriceType;

  void setSelectedDiscountPriceType(String type) {
    _selectedDiscountPriceType = type;
    notifyListeners();
  }

  List<String> discountPriceOverViewList = [];
  List<DiscountPriceModel> discountPriceDataList = [];
  List<PetBottleDiscountModel> petBottleDiscountApprovalList = [];
  bool isFetchingPetBottleDiscounts = false;

  String _selectedDiscountStatus = 'Pending';
  String get petBottleDiscountStatus => _selectedDiscountStatus;

  DateTime? dpFromDateTime;
  DateTime? dpToDateTime;

  String get dpFromDate => dpFromDateTime != null
      ? DateFormat('dd-MM-yyyy').format(dpFromDateTime!)
      : '';

  String get dpToDate => dpToDateTime != null
      ? DateFormat('dd-MM-yyyy').format(dpToDateTime!)
      : '';

  void setDpFromDate(DateTime date) {
    dpFromDateTime = DateTime(date.year, date.month, date.day, 0, 0, 0);
    notifyListeners();
  }

  void setDpTODate(DateTime date) {
    dpToDateTime = DateTime(date.year, date.month, date.day, 23, 59, 59);
    notifyListeners();
  }

  void updateDiscountPrice(String status) {
    _selectedDiscountStatus = status;
    notifyListeners();
  }

  void updatePetBottleDiscountStatus(String status) {
    _selectedDiscountStatus = status;
    notifyListeners();
  }

  // 1. Fetch Discount Price Overview Count (Targeted, Fast)
  Future<void> fetchDiscountPriceOverView() async {
    try {
      discountPriceOverViewList.clear();
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      if (regionId == null || regionId.isEmpty) return;

      final DateTime now = DateTime.now();
      final DateTime todayStart = DateTime(now.year, now.month, now.day);

      DateTime startDate;
      DateTime endDate;

      if (_selectedDiscountPriceType == 'PET_BOTTLE') {
        startDate = dpFromDateTime ?? todayStart;
        endDate = dpToDateTime ??
            DateTime(
                startDate.year, startDate.month, startDate.day, 23, 59, 59);

        final snapshot = await db
            .collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();

        for (var doc in snapshot.docs) {
          final data = doc.data();
          final productsMap = Map<String, dynamic>.from(data['PRODUCTS'] ?? {});
          for (var productEntry in productsMap.values) {
            final productData = Map<String, dynamic>.from(productEntry);
            final String status =
                (productData['APPROVAL_STATUS'] as String? ?? 'PENDING')
                    .toUpperCase();
            discountPriceOverViewList.add(status);
          }
        }
      } else {
        startDate = dpFromDateTime ?? todayStart;
        endDate = dpToDateTime ??
            DateTime(
                startDate.year, startDate.month, startDate.day, 23, 59, 59);

        final snapshot = await db
            .collection('WATER_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get();

        for (var doc in snapshot.docs) {
          final data = doc.data();
          final status =
              (data['APPROVAL_STATUS'] as String? ?? 'PENDING').toUpperCase();
          discountPriceOverViewList.add(status);
        }
      }
      notifyListeners();
    } catch (e) {
      log("Error fetching Discount Overview in Web Provider: $e");
    }
  }

  // 2. Fetch Water Price Discounts
  Future<void> fetchDiscountPrice(
      String status, DateTime startDate, DateTime endDate) async {
    try {
      discountPriceDataList.clear();
      petBottleDiscountApprovalList.clear();
      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      if (regionId == null || regionId.isEmpty) return;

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
        log("Error fetching region water price: $e");
      }

      final String dateField = status == "PENDING"
          ? "ADDED_BY_DATE"
          : (status == "APPROVED" ? "APPROVED_DATE" : "REJECTED_DATE");

      final discountQuery = await db
          .collection("WATER_PRICE_DISCOUNT_APPROVALS")
          .where("APPROVAL_STATUS", isEqualTo: status)
          .where(dateField, isGreaterThanOrEqualTo: startDate)
          .where(dateField, isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      discountPriceDataList = discountQuery.docs
          .map((doc) => DiscountPriceModel.fromMap(doc.data()))
          .where((item) => item.discountPrice < regionWaterPrice)
          .toList();

      notifyListeners();
    } catch (e) {
      log("Error fetching Discount Price data in Web Provider: $e");
    }
  }

  // 3. Fetch Pet Bottle Price Discounts
  Future<void> fetchPetBottleDiscountApprovals(
      String status, DateTime fromDate, DateTime toDate) async {
    try {
      isFetchingPetBottleDiscounts = true;
      petBottleDiscountApprovalList.clear();
      discountPriceDataList.clear();
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      if (regionId == null || regionId.isEmpty) return;

      final QuerySnapshot snapshot = await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: toDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      List<PetBottleDiscountModel> tempList = [];
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final model = PetBottleDiscountModel.fromMap(data, status);
        if (model.products.isNotEmpty) {
          tempList.add(model);
        }
      }
      petBottleDiscountApprovalList = tempList;
    } catch (e) {
      log("Error fetching Pet Bottle Discount data in Web Provider: $e");
    } finally {
      isFetchingPetBottleDiscounts = false;
      notifyListeners();
    }
  }

  // 4. Discount Action: Approve
  Future<void> approveDiscountPrice(String discountPrice, String itemId,
      String customerId, String requestType) async {
    discountPriceDataList
        .removeWhere((e) => e.enquiryId == itemId || e.docId == itemId);
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? userPhone = prefs.getString('phoneNumber');
    double price = double.tryParse(discountPrice) ?? 0;

    await db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(itemId).set({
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
  }

  // 5. Discount Action: Reject
  Future<void> rejectDiscountPrice(String discountPrice, String itemId,
      String customerId, String requestType) async {
    discountPriceDataList
        .removeWhere((e) => e.enquiryId == itemId || e.docId == itemId);
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? userPhone = prefs.getString('phoneNumber');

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
      log("Error fetching region water price in reject: $e");
    }

    double rejectedPrice = double.tryParse(discountPrice) ?? 0.0;

    await db.collection("WATER_PRICE_DISCOUNT_APPROVALS").doc(itemId).set({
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

  Future<void> updatePetBottleDiscountApprovalStatus(
    BuildContext context,
    PetBottleDiscountModel customerData,
    String status,
    String remarks,
  ) async {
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
      log("Error updating status: $e");
    }
  }

  void toggleApprovalStatus(String id) {}
  void clearApprovalStatus(String id) {}

  // ----------------------------------------------------
  // Home Dashboard Metrics Counting (Real-time, Precise)
  // ----------------------------------------------------
  int pendingFocCount = 0;
  int pendingDiscountCount = 0;
  bool isFetchingHomeCounts = false;

  Future<void> fetchHomePendingCounts(String regionId, String addedRegion) async {
    try {
      isFetchingHomeCounts = true;
      notifyListeners();

      final DateTime now = DateTime.now();
      final DateTime startOfDay = DateTime(now.year, now.month, now.day);
      final DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final Timestamp startTimestamp = Timestamp.fromDate(startOfDay);
      final Timestamp endTimestamp = Timestamp.fromDate(endOfDay);

      // Fetch pending FOC across FOC_REQUESTS, MARKETING_FOC_REQUESTS, and PETBOTTLE_FOC_REQUESTS (Today only)
      // Fetch pending discounts across WATER_PRICE_DISCOUNT_APPROVALS and PETBOTTLE_PRICE_DISCOUNT_APPROVALS (Today only)
      final results = await Future.wait([
        db
            .collection('FOC_REQUESTS')
            .where('REGION', isEqualTo: addedRegion)
            .where('STATUS', isEqualTo: 'PENDING')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
            .get(),
        db
            .collection('MARKETING_FOC_REQUESTS')
            .where('REGION', isEqualTo: addedRegion)
            .where('STATUS', isEqualTo: 'PENDING')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
            .get(),
        db
            .collection('PETBOTTLE_FOC_REQUESTS')
            .where('REGION', isEqualTo: addedRegion)
            .where('STATUS', isEqualTo: 'PENDING')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
            .get(),
        db
            .collection('WATER_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('APPROVAL_STATUS', isEqualTo: 'PENDING')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
            .get(),
        db
            .collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startTimestamp)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endTimestamp)
            .get(),
      ]);

      final focSnap = results[0];
      final mFocSnap = results[1];
      final pbFocSnap = results[2];
      final waterDiscountSnap = results[3];
      final pbDiscountSnap = results[4];

      pendingFocCount = focSnap.docs.length + mFocSnap.docs.length + pbFocSnap.docs.length;

      int pbPending = 0;
      for (var doc in pbDiscountSnap.docs) {
        final productsMap = Map<String, dynamic>.from(doc.data()['PRODUCTS'] ?? {});
        final hasPending = productsMap.values.any((p) {
          final String status =
              ((p as Map<String, dynamic>)['APPROVAL_STATUS'] as String? ?? 'PENDING')
                  .toUpperCase();
          return status == 'PENDING';
        });
        if (hasPending) {
          pbPending++;
        }
      }

      pendingDiscountCount = waterDiscountSnap.docs.length + pbPending;
    } catch (e) {
      log("Error fetching home pending counts in Web Provider: $e");
    } finally {
      isFetchingHomeCounts = false;
      notifyListeners();
    }
  }
}
