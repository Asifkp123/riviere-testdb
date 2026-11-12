import 'dart:convert';
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../../../../Constants/myColors.dart';
import '../../../../utils/api_urls.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';

/// Item representing a customer with their status and bill (if already completed)
class ConsumptionCustomerItem {
  final CustomerDetailsModel model;
  final bool isCompleted;
  final Map<String, dynamic>? billData;

  ConsumptionCustomerItem({
    required this.model,
    required this.isCompleted,
    this.billData,
  });
}

/// Floor grouping holding customers
class ConsumptionFloorGroup {
  final String floorName;
  final List<ConsumptionCustomerItem> customers;
  bool isExpanded;

  ConsumptionFloorGroup({
    required this.floorName,
    required this.customers,
    this.isExpanded = false,
  });

  int get totalBottles => customers.fold<int>(
        0,
        (sum, item) => sum + (item.model.dsrBottles),
      );
}

/// Building grouping holding floors and metadata
class ConsumptionBuildingGroup {
  final String buildingKey;
  final String buildingId;
  final String buildingName;
  final String buildingNumber;
  final String section;
  final String location;
  final List<ConsumptionFloorGroup> floors;
  bool isExpanded;

  ConsumptionBuildingGroup({
    required this.buildingKey,
    required this.buildingId,
    required this.buildingName,
    required this.buildingNumber,
    required this.section,
    required this.location,
    required this.floors,
    this.isExpanded = false,
  });

  int get totalBottles => floors.fold<int>(
        0,
        (sum, f) => sum + f.totalBottles,
      );

  int get totalCustomers => floors.fold<int>(
        0,
        (sum, f) => sum + f.customers.length,
      );
}

/// State Management Controller for Consumption Adding Portal
class ConsumptionController extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // -------------------------------------------------------------
  // REGION STATE
  // -------------------------------------------------------------
  List<Map<String, dynamic>> regionsList = [];
  bool isLoadingRegions = false;
  String? selectedRegionId;
  String? selectedRegionName;

  // -------------------------------------------------------------
  // ROUTE STATE
  // -------------------------------------------------------------
  List<Map<String, dynamic>> routesList = [];
  bool isLoadingRoutes = false;
  String? selectedRouteId;
  String? selectedRouteNumber;
  String? selectedRouteName;

  // -------------------------------------------------------------
  // SALESMAN STATE
  // -------------------------------------------------------------
  List<Map<String, dynamic>> salesmenList = [];
  bool isLoadingSalesmen = false;
  Map<String, dynamic>? selectedSalesman;
  String? selectedSalesmanId;
  String? selectedSalesmanName;
  String? selectedSalesmanPhone;
  String? selectedSalesmanSection;

  // -------------------------------------------------------------
  // DATE & FILTER STATE
  // -------------------------------------------------------------
  DateTime selectedDate = DateTime.now();
  String selectedTab = "Pending"; // "Pending" or "Completed"
  String searchQuery = "";

  // -------------------------------------------------------------
  // CUSTOMER DATA STATE
  // -------------------------------------------------------------
  bool isLoadingCustomers = false;
  List<ConsumptionCustomerItem> allCustomerItems = [];
  List<ConsumptionBuildingGroup> pendingBuildings = [];
  List<ConsumptionBuildingGroup> completedBuildings = [];

  // Filtered views based on search query
  List<ConsumptionBuildingGroup> get currentBuildingsList {
    final list = selectedTab == "Pending" ? pendingBuildings : completedBuildings;
    if (searchQuery.trim().isEmpty) return list;

    final q = searchQuery.trim().toLowerCase();
    List<ConsumptionBuildingGroup> filtered = [];

    for (var b in list) {
      bool bMatch = b.buildingName.toLowerCase().contains(q) ||
          b.buildingNumber.toLowerCase().contains(q) ||
          b.location.toLowerCase().contains(q);

      List<ConsumptionFloorGroup> matchingFloors = [];
      for (var f in b.floors) {
        final matchingCusts = f.customers.where((c) {
          return c.model.customerName.toLowerCase().contains(q) ||
              c.model.customerPhone.contains(q) ||
              c.model.customerCode.toLowerCase().contains(q) ||
              c.model.roomNumber.toLowerCase().contains(q);
        }).toList();

        if (matchingCusts.isNotEmpty || bMatch) {
          matchingFloors.add(ConsumptionFloorGroup(
            floorName: f.floorName,
            customers: matchingCusts.isNotEmpty ? matchingCusts : f.customers,
            isExpanded: true,
          ));
        }
      }

      if (bMatch || matchingFloors.isNotEmpty) {
        filtered.add(ConsumptionBuildingGroup(
          buildingKey: b.buildingKey,
          buildingId: b.buildingId,
          buildingName: b.buildingName,
          buildingNumber: b.buildingNumber,
          section: b.section,
          location: b.location,
          floors: matchingFloors.isNotEmpty ? matchingFloors : b.floors,
          isExpanded: true,
        ));
      }
    }
    return filtered;
  }

  int get totalPendingCustomers =>
      pendingBuildings.fold<int>(0, (sum, b) => sum + b.totalCustomers);

  int get totalCompletedCustomers =>
      completedBuildings.fold<int>(0, (sum, b) => sum + b.totalCustomers);

  // -------------------------------------------------------------
  // SALE SUBMIT / PROCESSING STATE
  // -------------------------------------------------------------
  bool isSubmittingSale = false;

  // Products for optional upsell (Pet bottles / accessories)
  List<Map<String, dynamic>> availableProducts = [];
  bool isLoadingProducts = false;

  ConsumptionController() {
    fetchRegions();
    fetchAvailableProducts();
  }

  // -------------------------------------------------------------
  // 1. FETCH REGIONS
  // -------------------------------------------------------------
  Future<void> fetchRegions() async {
    try {
      isLoadingRegions = true;
      notifyListeners();

      final snapshot = await _db.collection('REGIONS').get();

      List<Map<String, dynamic>> list = [];
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final name = (data['REGION_NAME'] ?? data['NAME'] ?? doc.id).toString().trim();
        if (name.isNotEmpty) {
          list.add({
            'id': doc.id,
            'name': name,
            'code': (data['REGION_CODE'] ?? '').toString(),
          });
        }
      }

      list.sort((a, b) =>
          (a['name'] as String).toLowerCase().compareTo((b['name'] as String).toLowerCase()));

      regionsList = list;
      debugPrint("✅ [CONSUMPTION PORTAL] Loaded ${regionsList.length} regions");
    } catch (e) {
      debugPrint("Error fetching regions: $e");
    } finally {
      isLoadingRegions = false;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // 2. ON SELECT REGION
  // -------------------------------------------------------------
  void selectRegion(String id, String name) {
    if (selectedRegionId == id) return;

    selectedRegionId = id;
    selectedRegionName = name;

    // Reset downstream selections
    selectedRouteId = null;
    selectedRouteNumber = null;
    selectedRouteName = null;
    routesList = [];

    selectedSalesman = null;
    selectedSalesmanId = null;
    selectedSalesmanName = null;
    selectedSalesmanPhone = null;
    selectedSalesmanSection = null;
    salesmenList = [];

    allCustomerItems.clear();
    pendingBuildings.clear();
    completedBuildings.clear();

    notifyListeners();

    fetchRoutesForRegion(id);
  }

  // -------------------------------------------------------------
  // 3. FETCH ROUTES FOR REGION
  // -------------------------------------------------------------
  Future<void> fetchRoutesForRegion(String regionId) async {
    try {
      isLoadingRoutes = true;
      notifyListeners();

      final snapshot = await _db.collection('ROUTES').get();

      List<Map<String, dynamic>> list = [];
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final rRegionId = (data['REGION_ID'] ?? '').toString().trim();
        final rRegionName = (data['REGION_NAME'] ?? '').toString().trim().toLowerCase();

        bool match = rRegionId == regionId;
        if (!match && selectedRegionName != null && selectedRegionName!.isNotEmpty) {
          match = rRegionName == selectedRegionName!.trim().toLowerCase();
        }

        if (match) {
          final routeNo = (data['ROUTE_NO'] ?? data['ROUTE_NUMBER'] ?? '').toString().trim();
          final routeName = (data['ROUTE_NAME'] ?? routeNo).toString().trim();
          list.add({
            'id': doc.id,
            'routeNumber': routeNo,
            'routeName': routeName,
            'display': routeName.isNotEmpty && routeName != routeNo
                ? "$routeNo - $routeName"
                : routeNo,
          });
        }
      }

      list.sort((a, b) => (a['routeNumber'] as String).compareTo(b['routeNumber'] as String));
      routesList = list;
      debugPrint("✅ [CONSUMPTION PORTAL] Loaded ${routesList.length} routes for region $regionId");
    } catch (e) {
      debugPrint("Error fetching routes: $e");
    } finally {
      isLoadingRoutes = false;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // 4. ON SELECT ROUTE
  // -------------------------------------------------------------
  void selectRoute(String id, String routeNo, String routeName) {
    if (selectedRouteId == id) return;

    selectedRouteId = id;
    selectedRouteNumber = routeNo;
    selectedRouteName = routeName;

    // Reset salesman & customers
    selectedSalesman = null;
    selectedSalesmanId = null;
    selectedSalesmanName = null;
    selectedSalesmanPhone = null;
    selectedSalesmanSection = null;
    salesmenList = [];

    allCustomerItems.clear();
    pendingBuildings.clear();
    completedBuildings.clear();

    notifyListeners();

    if (selectedRegionId != null) {
      fetchSalesmenForRoute(selectedRegionId!, id, routeNo);
    }
  }

  // -------------------------------------------------------------
  // 5. FETCH SALESMEN FOR REGION & ROUTE
  // -------------------------------------------------------------
  Future<void> fetchSalesmenForRoute(
      String regionId, String routeId, String routeNo) async {
    try {
      isLoadingSalesmen = true;
      notifyListeners();

      // Query strictly filtered by Region ID, Route Number array, and Salesman Job Role
      final snapshot = await _db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeNo)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .get();

      List<Map<String, dynamic>> list = [];

      for (var doc in snapshot.docs) {
        final data = doc.data();

        // Check Active Status
        final status = (data['STATUS'] ?? '').toString().toUpperCase();
        final isDeactivated = data['IS_DEACTIVATED'] == true;
        if (status == 'INACTIVE' || isDeactivated) continue;

        final sName = (data['STAFF_NAME'] ?? data['FIRST_NAME'] ?? 'Salesman').toString().trim();
        final sSec = (data['SECTION'] ?? '').toString().trim();
        final sPhone = (data['STAFF_PHONE_NUMBER'] ?? '').toString().trim();
        final sId = (data['STAFF_ID'] ?? doc.id).toString().trim();

        final displayText = sSec.isNotEmpty ? "$sName - $sSec" : sName;

        list.add({
          'id': sId,
          'docId': doc.id,
          'name': sName,
          'phone': sPhone,
          'section': sSec,
          'display': displayText,
          'data': data,
        });
      }

      list.sort((a, b) =>
          (a['display'] as String).toLowerCase().compareTo((b['display'] as String).toLowerCase()));

      salesmenList = list;
      debugPrint("✅ [CONSUMPTION PORTAL] Loaded ${salesmenList.length} salesmen for region $regionId & route $routeNo");
    } catch (e) {
      debugPrint("Error fetching salesmen: $e");
    } finally {
      isLoadingSalesmen = false;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // 6. ON SELECT SALESMAN
  // -------------------------------------------------------------
  void selectSalesman(Map<String, dynamic> staff) {
    selectedSalesman = staff;
    selectedSalesmanId = staff['id'];
    selectedSalesmanName = staff['name'];
    selectedSalesmanPhone = staff['phone'];
    selectedSalesmanSection = staff['section'];

    allCustomerItems.clear();
    pendingBuildings.clear();
    completedBuildings.clear();

    notifyListeners();
  }

  // Clear selections
  void clearRegion() {
    selectedRegionId = null;
    selectedRegionName = null;
    routesList = [];
    clearRoute();
  }

  void clearRoute() {
    selectedRouteId = null;
    selectedRouteNumber = null;
    selectedRouteName = null;
    clearSalesman();
  }

  void clearSalesman() {
    selectedSalesman = null;
    selectedSalesmanId = null;
    selectedSalesmanName = null;
    selectedSalesmanPhone = null;
    selectedSalesmanSection = null;
    salesmenList = [];
    allCustomerItems.clear();
    pendingBuildings.clear();
    completedBuildings.clear();
    notifyListeners();
  }

  // -------------------------------------------------------------
  // 7. DATE & FILTER CONTROLS
  // -------------------------------------------------------------
  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
    if (selectedRouteNumber != null && selectedRegionId != null) {
      searchCustomers();
    }
  }

  void switchTab(String tab) {
    selectedTab = tab;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  void toggleBuilding(String key) {
    final list = selectedTab == "Pending" ? pendingBuildings : completedBuildings;
    for (var b in list) {
      if (b.buildingKey == key) {
        b.isExpanded = !b.isExpanded;
        break;
      }
    }
    notifyListeners();
  }

  void toggleFloor(String buildingKey, String floorName) {
    final list = selectedTab == "Pending" ? pendingBuildings : completedBuildings;
    for (var b in list) {
      if (b.buildingKey == buildingKey) {
        for (var f in b.floors) {
          if (f.floorName == floorName) {
            f.isExpanded = !f.isExpanded;
            break;
          }
        }
        break;
      }
    }
    notifyListeners();
  }

  // -------------------------------------------------------------
  // 8. SEARCH CUSTOMERS & PARTITION INTO PENDING / COMPLETED
  // -------------------------------------------------------------
  Future<void> searchCustomers() async {
    if (selectedRegionId == null || selectedRouteNumber == null) {
      return;
    }

    try {
      isLoadingCustomers = true;
      allCustomerItems.clear();
      pendingBuildings.clear();
      completedBuildings.clear();
      notifyListeners();

      final String weekday = DateFormat('EEEE').format(selectedDate);
      final String startDateStr =
          "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')} 00:00:00";
      final String endDateStr =
          "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')} 23:59:59";

      // 1. Fetch CUSTOMERS
      Query customerQuery = _db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: selectedRegionId)
          .where('ROUTE_NUMBER', isEqualTo: selectedRouteNumber)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE');

      customerQuery = customerQuery.where('DELIVERY_DAY', arrayContains: weekday);

      if (selectedSalesmanSection != null && selectedSalesmanSection!.isNotEmpty) {
        customerQuery = customerQuery.where('SECTION', isEqualTo: selectedSalesmanSection);
      }

      final customersSnapshot = await customerQuery.get();

      // 2. Fetch BILLS for this route on the selected date
      final billsSnapshot = await _db
          .collection('BILLS')
          .where('ROUTE_NUMBER', isEqualTo: selectedRouteNumber)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .get();

      // Map of billed customer IDs
      Map<String, Map<String, dynamic>> billedMap = {};
      for (var doc in billsSnapshot.docs) {
        final bData = doc.data();
        final cId = (bData['CUSTOMER_ID'] ?? '').toString();
        if (cId.isNotEmpty) {
          billedMap[cId] = bData;
        }
      }

      // Convert docs into CustomerDetailsModel
      List<ConsumptionCustomerItem> pendingItems = [];
      List<ConsumptionCustomerItem> completedItems = [];

      for (var doc in customersSnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final cModel = CustomerDetailsModel.fromMap(data, doc.id);

          final bool isDone = billedMap.containsKey(cModel.customerId);
          final item = ConsumptionCustomerItem(
            model: cModel,
            isCompleted: isDone,
            billData: isDone ? billedMap[cModel.customerId] : null,
          );

          if (isDone) {
            completedItems.add(item);
          } else {
            pendingItems.add(item);
          }
          allCustomerItems.add(item);
        } catch (e) {
          debugPrint("Error parsing customer doc ${doc.id}: $e");
        }
      }

      // 3. Group by Building -> Floor
      pendingBuildings = _groupIntoBuildings(pendingItems);
      completedBuildings = _groupIntoBuildings(completedItems);

      // 4. Sort buildings strictly using the Salesman schedule order from BUILDINGS collection (same as HomeScreenForSalesMan)
      await _sortBuildingsByWeekdayOrder(pendingBuildings, weekday);
      await _sortBuildingsByWeekdayOrder(completedBuildings, weekday);

      // Auto expand first building if only 1-2 buildings exist
      if (pendingBuildings.length <= 2) {
        for (var b in pendingBuildings) {
          b.isExpanded = true;
          for (var f in b.floors) {
            f.isExpanded = true;
          }
        }
      }
      if (completedBuildings.length <= 2) {
        for (var b in completedBuildings) {
          b.isExpanded = true;
          for (var f in b.floors) {
            f.isExpanded = true;
          }
        }
      }
    } catch (e) {
      debugPrint("Error searching customers: $e");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  // In-memory cache for static building ordering data
  final Map<String, Map<String, dynamic>> _buildingOrderCache = {};

  void clearBuildingOrderCache() {
    _buildingOrderCache.clear();
  }

  String _getOrderFieldFromDay(String day) {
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

  Future<void> _sortBuildingsByWeekdayOrder(
      List<ConsumptionBuildingGroup> buildings, String day) async {
    if (buildings.isEmpty) return;

    final String orderField = _getOrderFieldFromDay(day);

    final targetBuildingIds = buildings
        .map((b) => b.buildingId.trim())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();

    if (targetBuildingIds.isEmpty) return;

    final missingBuildingIds = targetBuildingIds
        .where((id) => !_buildingOrderCache.containsKey(id))
        .toList();

    const int chunkSize = 30;
    for (var i = 0; i < missingBuildingIds.length; i += chunkSize) {
      final chunk = missingBuildingIds.sublist(
        i,
        i + chunkSize > missingBuildingIds.length
            ? missingBuildingIds.length
            : i + chunkSize,
      );

      try {
        final snap = await _db
            .collection('BUILDINGS')
            .where('BUILDING_ID', whereIn: chunk)
            .get();

        for (var doc in snap.docs) {
          final data = doc.data();
          final bId = (data['BUILDING_ID'] ?? doc.id).toString().trim();
          if (bId.isNotEmpty) {
            _buildingOrderCache[bId] = data;
          }
          _buildingOrderCache[doc.id] = data;
        }

        // Also check if any IDs in chunk are document IDs in BUILDINGS
        final remainingInChunk = chunk
            .where((id) => !_buildingOrderCache.containsKey(id))
            .toList();

        if (remainingInChunk.isNotEmpty) {
          final docSnap = await _db
              .collection('BUILDINGS')
              .where(FieldPath.documentId, whereIn: remainingInChunk)
              .get();
          for (var doc in docSnap.docs) {
            final data = doc.data();
            _buildingOrderCache[doc.id] = data;
            final bId = (data['BUILDING_ID'] ?? doc.id).toString().trim();
            if (bId.isNotEmpty) {
              _buildingOrderCache[bId] = data;
            }
          }
        }
      } catch (e) {
        debugPrint("Error fetching building order for chunk: $e");
      }
    }

    final Map<String, int> buildingOrderMap = {};
    for (final bId in targetBuildingIds) {
      final data = _buildingOrderCache[bId];
      if (data == null) continue;

      final dynamic rawValue = data[orderField];
      int orderNo = 0;
      if (rawValue != null) {
        if (rawValue is int) {
          orderNo = rawValue;
        } else if (rawValue is String) {
          orderNo = int.tryParse(rawValue) ?? 0;
        }
      }
      buildingOrderMap[bId] = orderNo;
    }

    buildings.sort((a, b) {
      final idA = a.buildingId.trim();
      final idB = b.buildingId.trim();

      final orderA = buildingOrderMap[idA] ?? 0;
      final orderB = buildingOrderMap[idB] ?? 0;

      if (orderA == 0 && orderB == 0) return 0;
      if (orderA == 0) return 1;
      if (orderB == 0) return -1;

      return orderA.compareTo(orderB);
    });
  }

  List<ConsumptionBuildingGroup> _groupIntoBuildings(List<ConsumptionCustomerItem> items) {
    Map<String, Map<String, List<ConsumptionCustomerItem>>> map = {};
    Map<String, CustomerDetailsModel> metaMap = {};

    for (var item in items) {
      final bKey = "${item.model.buildingId}_${item.model.buildingNumber}";
      final fName = item.model.floor.trim().isNotEmpty ? item.model.floor.trim() : 'Ground';

      map.putIfAbsent(bKey, () => {});
      map[bKey]!.putIfAbsent(fName, () => []);
      map[bKey]![fName]!.add(item);

      metaMap.putIfAbsent(bKey, () => item.model);
    }

    List<ConsumptionBuildingGroup> buildings = [];

    map.forEach((bKey, floorsMap) {
      final sample = metaMap[bKey]!;
      List<ConsumptionFloorGroup> floorGroups = [];

      floorsMap.forEach((floorName, custList) {
        // Sort rooms numerically/alphabetically
        custList.sort((a, b) {
          final roomA = int.tryParse(a.model.roomNumber) ?? 0;
          final roomB = int.tryParse(b.model.roomNumber) ?? 0;
          if (roomA != 0 && roomB != 0) return roomA.compareTo(roomB);
          return a.model.roomNumber.compareTo(b.model.roomNumber);
        });

        floorGroups.add(ConsumptionFloorGroup(
          floorName: floorName,
          customers: custList,
          isExpanded: false,
        ));
      });

      // Sort floors
      floorGroups.sort((a, b) => a.floorName.compareTo(b.floorName));

      buildings.add(ConsumptionBuildingGroup(
        buildingKey: bKey,
        buildingId: sample.buildingId,
        buildingName: sample.buildingName,
        buildingNumber: sample.buildingNumber,
        section: sample.section ?? '',
        location: sample.buildingLocation,
        floors: floorGroups,
        isExpanded: false,
      ));
    });

    return buildings;
  }

  // -------------------------------------------------------------
  // 9. FETCH PRODUCTS (FOR OPTIONAL PRODUCTS / PET BOTTLES)
  // -------------------------------------------------------------
  Future<void> fetchAvailableProducts() async {
    try {
      isLoadingProducts = true;
      final snapshot = await _db
          .collection('PRODUCTS')
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();

      List<Map<String, dynamic>> list = [];
      for (var doc in snapshot.docs) {
        final d = doc.data();
        list.add({
          'id': doc.id,
          'name': d['PRODUCT_NAME'] ?? d['NAME'] ?? '',
          'category': d['CATEGORY'] ?? '',
          'price': (d['PRICE'] as num?)?.toDouble() ?? 0.0,
          'itemCode': d['ITEM_CODE'] ?? '',
        });
      }
      availableProducts = list;
    } catch (e) {
      debugPrint("Error fetching products: $e");
    } finally {
      isLoadingProducts = false;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // 10. SUBMIT BACKFILLED DAILY SALE FOR SELECTED CUSTOMER
  // -------------------------------------------------------------
  Future<bool> addConsumptionDailySale({
    required BuildContext context,
    required CustomerDetailsModel customer,
    required int filledBottles,
    required int returnBottles,
    required int focBottles,
    required int mFocBottles,
    required List<String> paymentTypes,
    required double cashAmount,
    required double creditAmount,
    required double cardAmount,
    required double couponAmount,
    required double onlineAmount,
    required Map<String, dynamic> extraProductsMap,
  }) async {
    if (selectedSalesmanId == null || selectedRouteNumber == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please select Route and Salesman before adding sale"),
        backgroundColor: Colors.red,
      ));
      return false;
    }

    try {
      isSubmittingSale = true;
      notifyListeners();

      final String key = DateTime.now().millisecondsSinceEpoch.toString();
      final String billDocId = "${selectedRouteNumber}_$key";

      // 🕒 Format selected past date with current or noon UAE time
      final now = DateTime.now();
      final consumptionDateTime = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        now.hour,
        now.minute,
        now.second,
      );

      final String dateString =
          "${consumptionDateTime.year}-${consumptionDateTime.month.toString().padLeft(2, '0')}-${consumptionDateTime.day.toString().padLeft(2, '0')} "
          "${consumptionDateTime.hour.toString().padLeft(2, '0')}:"
          "${consumptionDateTime.minute.toString().padLeft(2, '0')}:"
          "${consumptionDateTime.second.toString().padLeft(2, '0')}";

      final Timestamp consumptionTimestamp = Timestamp.fromDate(consumptionDateTime);

      // Calculations
      final double unitPrice = customer.customerPrice;
      final double waterTotal = filledBottles * unitPrice;

      // Tax calculation
      final isTaxExcluding = (customer.customerTaxCategory ?? "EXCLUDING") == "EXCLUDING";
      final double vatAmount = isTaxExcluding ? (waterTotal * 0.05) : 0.0;
      final double grandTotal = waterTotal + vatAmount;

      // New DSR bottle balance
      final int initialDsr = customer.dsrBottles;
      final int newDsrBottles = initialDsr + filledBottles - returnBottles;

      // Construct salesMap exactly matching salesman module
      Map<String, dynamic> salesMap = {
        "BILL_ID": billDocId,
        "STATUS": "COMPLETED",
        "BILL_TYPE": "SALE",
        "ADDED_TYPE": "DSR",
        "ADDED_BY_DATE": dateString,
        "ADDED_BY_DATE_MILLIS": consumptionDateTime.millisecondsSinceEpoch,
        "DELIVERED_DATE": dateString,
        "DELIVERY_DATE": consumptionTimestamp,
        "DELIVERY_TIME": dateString,

        // Salesman attribution (crucial: credited to selected salesman)
        "ADDED_BY_ID": selectedSalesmanId ?? "",
        "ADDED_BY_NAME": selectedSalesmanName ?? "",
        "ADDED_BY_PHONE": selectedSalesmanPhone ?? "",
        "ADDED_BY_DESIGNATION": "SALESMAN",
        "SALES_EXECUTIVE_NAME": "",
        "SECTION": selectedSalesmanSection ?? customer.section ?? "",

        // Admin Backfill Audit flags
        "ADMIN_PORTAL_ADDED": true,
        "BACKFILLED_BY_ADMIN": true,
        "ADMIN_ADDED_TIME": Timestamp.now(),

        // Route & Region details
        "ROUTE_NUMBER": selectedRouteNumber,
        "ROUTE_ID": selectedRouteId ?? "",
        "REGION_ID": selectedRegionId ?? customer.regionId,
        "REGION": selectedRegionName ?? customer.region,

        // Customer details
        "CUSTOMER_ID": customer.customerId,
        "CUSTOMER_CODE": customer.customerCode,
        "CUSTOMER_NAME": customer.customerName,
        "CUSTOMER_PHONE": customer.customerPhone,
        "CUSTOMER_CATEGORY": customer.classification,
        "CUSTOMER_STATUS": "ACTIVE",
        "CUSTOMER_TYPE": customer.customerType,
        "BUILDING_NAME": customer.buildingName,
        "BUILDING_NUMBER": customer.buildingNumber,
        "BUILDING_ID": customer.buildingId,
        "BUILDING_LOCATION": customer.buildingLocation,
        "FLOOR": customer.floor,
        "ROOM_NUMBER": customer.roomNumber,
        "DELIVERY_DAY": customer.serviceDay,
        "CUSTOMER_PRICE": unitPrice,
        "TAX_CATEGORY": customer.customerTaxCategory ?? "EXCLUDING",
        "CREDIT_CUSTOMER": customer.isCreditCustomer,
        "APPROVED_CREDIT_CUSTOMER": customer.approvedCreditCustomer,

        // Bottle counts
        "FILLED_FIVE_GALLON_BOTTLE": filledBottles,
        "RETURN_BOTTLES": returnBottles,
        "FOC_BOTTLES": focBottles,
        "M_FOC_BOTTLES": mFocBottles,
        "DSR_BOTTLES": newDsrBottles,
        "INITIAL_DSR_BOTTLES": initialDsr,
        "LAST_SERVICE_QUANTITY": filledBottles,

        // Financials
        "TOTAL_FIVE_GALLON_BOTTLE_PRICE": waterTotal,
        "FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL": vatAmount,
        "VAT_AMOUNT": vatAmount,
        "TAXABLE_TOTAL": waterTotal,
        "GRAND_TOTAL": grandTotal,
        "TOTAL_BILL_AMOUNT": grandTotal,
        "TOTAL_SALES_AMOUNT": grandTotal,
        "SALES_AMOUNT_TOTAL_ONLY": grandTotal,

        // Payment details
        "PAYMENT_TYPE": paymentTypes.isNotEmpty ? paymentTypes : ["CASH"],
        "CASH": cashAmount,
        "CREDIT": creditAmount,
        "CARD": cardAmount,
        "COUPON": couponAmount,
        "BANK_AMOUNT": onlineAmount,

        // Products
        "PRODUCTS": extraProductsMap,
        "PRODUCT_CATEGORIES": ["FILLED_FIVE_GALLON_BOTTLE"],
        "PRODUCT_COUNT": 1,
        "COUPON_BOOK": "NO",
        "COUPON_AMOUNT": 0.0,
      };

      if (customer.joinedDate != null) {
        salesMap["JOINED_DATE"] = Timestamp.fromDate(customer.joinedDate!);
        salesMap["CUSTOMER_JOINED_DATE"] = Timestamp.fromDate(customer.joinedDate!);
      }

      // Write batch / parallel sets to ensure consistency
      final batch = _db.batch();

      // 1. BILLS collection
      final billRef = _db.collection("BILLS").doc(billDocId);
      batch.set(billRef, salesMap);

      // 2. STOCK_TRANSFER collection
      final stockTransferRef = _db.collection("STOCK_TRANSFER").doc(billDocId);
      batch.set(stockTransferRef, salesMap);

      // 3. TRANSACTIONS collection
      final transRef = _db.collection("TRANSACTIONS").doc(billDocId);
      batch.set(transRef, salesMap, SetOptions(merge: true));

      // 4. STOCKS subcollection for the route
      if (selectedRouteId != null && selectedRouteId!.isNotEmpty) {
        final routeStockTransferRef = _db
            .collection("STOCKS")
            .doc(selectedRouteId)
            .collection("STOCK_TRANSFER")
            .doc(billDocId);
        batch.set(routeStockTransferRef, salesMap);

        // Update route stock counts directly in Firestore
        final routeStockDocRef = _db.collection("STOCKS").doc(selectedRouteId);
        batch.set(routeStockDocRef, {
          "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(-filledBottles - focBottles - mFocBottles),
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(returnBottles),
        }, SetOptions(merge: true));
      }

      // 5. Update CUSTOMERS collection
      final customerRef = _db.collection("CUSTOMERS").doc(customer.customerId);
      Map<String, dynamic> customerUpdates = {
        'LAST_SERVICE_DATE': consumptionTimestamp,
        'LAST_SERVICE_QUANTITY': filledBottles,
        'CUSTOMER_STATUS': 'ACTIVE',
        'DSR_BOTTLES': newDsrBottles,
      };

      if (focBottles > 0) {
        customerUpdates['APPROVED_FOC_BOTTLES'] = FieldValue.increment(-focBottles);
      }
      if (mFocBottles > 0) {
        customerUpdates['APPROVED_MARKETING_FOC_BOTTLES'] =
            FieldValue.increment(-mFocBottles);
      }

      batch.update(customerRef, customerUpdates);

      // Commit the batch
      await batch.commit();

      // // Trigger decrementInStocks backend API (fire and forget, same as salesman app)
      // if (selectedRouteId != null && selectedRouteId!.isNotEmpty) {
      //   _decrementInStocks(
      //     routeId: selectedRouteId!,
      //     regionId: selectedRegionId ?? customer.regionId,
      //     routeNumber: selectedRouteNumber ?? customer.route,
      //     billId: billDocId,
      //     userId: selectedSalesmanId ?? "",
      //     customerData: customer,
      //     billDate: dateString,
      //   );
      // }

      // Refresh customers list locally
      await searchCustomers();

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Sale successfully added for ${customer.customerName}!",
                style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ));

      return true;
    } catch (e, stack) {
      debugPrint("Error adding consumption daily sale: $e\n$stack");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Failed to add sale: $e",
                style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ));
      return false;
    } finally {
      isSubmittingSale = false;
      notifyListeners();
    }
  }

  /// Fire-and-forget call to backend decrement-in-stocks API (same as salesmanProvider)
  Future<void> _decrementInStocks({
    required String routeId,
    required String regionId,
    required String routeNumber,
    required String billId,
    required String userId,
    required CustomerDetailsModel customerData,
    required String billDate,
  }) async {
    try {
      final url = Uri.parse("$backendUrl/api/decrement-in-stocks-test");
      final requestBody = {
        "routeId": routeId,
        "regionId": regionId,
        "routeNumber": routeNumber,
        "billId": billId,
        "userId": userId,
        "billDate": billDate,
        "customerData": {
          "extraRequestedCount": customerData.extraRequestedCount ?? 0,
          "extraRequestedMFOCCount": customerData.extraRequestedMFOCCount ?? 0,
        },
      };

      final response = await http
          .post(
            url,
            headers: {
              "Content-Type": "application/json",
              "Accept-Encoding": "gzip",
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 15));

      log("--- CONSUMPTION PORTAL DECREMENT IN STOCK STATUS: ${response.statusCode} ---");
    } catch (e) {
      log("--- CONSUMPTION PORTAL DECREMENT STOCK (Handled Exception): $e ---");
    }
  }
}

