import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:riviere/Modules/Sales%20Executive/models/EnquiryModel.dart';
import 'package:riviere/Modules/Salesman/models/advanceSearchModel.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomersAdvancedSearchProvider extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  String currentRegionId = '';
  String currentRegionName = '';
  String currentRouteNumber = '';

  // Search Controllers
  final TextEditingController buildingSearchCt = TextEditingController();
  final TextEditingController locationSearchCt = TextEditingController();
  final TextEditingController buildingNumberSearchCt = TextEditingController();
  final TextEditingController floorSearchCt = TextEditingController();
  final TextEditingController roomSearchCt = TextEditingController();
  final TextEditingController serviceDayCt = TextEditingController();

  // Search State
  List<EnquiryModel> filterAdvancedSearchList = [];
  List<EnquiryModel> advancedSearchList = [];

  int customersPageSize = 50;
  int customersCurrentPageIndex = 0;
  int customersTotalPages = 0;
  int customersDocCount = 0;

  bool isLoadingCustomers = false;
  bool isLoadingMoreCustomers = false;
  bool hasMoreCustomers = true;
  String selectedServiceDayForReport = "";
  String searchFromWhere = '';

  List<String> executiveRoutes = [];
  String selectedRouteForExecutive = "";

  // Active filters saved for pagination requests
  String activeLocation = '';
  String activeServiceDay = '';
  String activeBuildingName = '';
  String activeBuildingNumber = '';
  String activeFloor = '';
  String activeRoom = '';

  // Autocomplete Options
  List<AdvanceSearchModel> routeBuildingList = [];
  List<AdvanceLocationModel> routeLocationList = [];
  List<AdvanceSearchModel> routeBuildingNumberList = [];
  List<AdvanceSearchFloorModel> routeFloorNumbersList = [];
  List<AdvanceSearchRoomModel> routeRoomNumbersList = [];

  List<AdvanceSearchModel> filterRouteBuildingNumberList = [];
  List<AdvanceSearchFloorModel> filterRouteFloorNumbersList = [];
  List<AdvanceSearchRoomModel> filterRouteRoomNumbersList = [];

  // Initialize Route Metadata
  Future<void> initRouteData(String regionId, String routeNumber,
      {String? regionName}) async {
    currentRegionId = regionId;
    currentRouteNumber = routeNumber;
    if (regionName != null && regionName.trim().isNotEmpty) {
      currentRegionName = regionName.trim();
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (currentRegionName.isEmpty) {
      currentRegionName = prefs.getString('region') ?? '';
    }
    if (currentRegionId.isEmpty) {
      currentRegionId = prefs.getString('regionId') ?? '';
    }
    if (currentRouteNumber.isEmpty) {
      currentRouteNumber = prefs.getString('route') ?? '';
    }
    executiveRoutes = prefs.getStringList('routeString') ?? [];
    if (executiveRoutes.isNotEmpty && selectedRouteForExecutive.isEmpty) {
      if (routeNumber.isNotEmpty && executiveRoutes.contains(routeNumber)) {
        selectedRouteForExecutive = routeNumber;
      } else {
        selectedRouteForExecutive = executiveRoutes.first;
      }
    }

    String currentRoute = selectedRouteForExecutive.isNotEmpty
        ? selectedRouteForExecutive
        : currentRouteNumber;
    await Future.wait([
      fetchBuildingsRouteWise(currentRegionId, currentRoute),
      fetchLocationRouteWise(currentRegionId, currentRoute),
      fetchBuildingsFloorsWise(currentRegionId, currentRoute),
      fetchBuildingsRoomsWise(currentRegionId, currentRoute),
    ]);
  }

  Future<void> onRouteChangedForExecutive(String route, String regionId) async {
    selectedRouteForExecutive = route;
    currentRouteNumber = route;
    buildingSearchCt.clear();
    locationSearchCt.clear();
    buildingNumberSearchCt.clear();
    floorSearchCt.clear();
    roomSearchCt.clear();

    filterRouteFloorNumbersList.clear();
    filterRouteRoomNumbersList.clear();
    filterRouteBuildingNumberList.clear();

    notifyListeners();

    await Future.wait([
      fetchBuildingsRouteWise(regionId, route),
      fetchLocationRouteWise(regionId, route),
      fetchBuildingsFloorsWise(regionId, route),
      fetchBuildingsRoomsWise(regionId, route),
    ]);
  }

  void filterBuildingNumbers(String buildingId) {
    buildingNumberSearchCt.clear();
    filterRouteBuildingNumberList = routeBuildingNumberList
        .where((e) => e.buildingId == buildingId)
        .toList();
    notifyListeners();
  }

  void filterBuildingFloors(String buildingId) {
    advancedSearchList.clear();
    floorSearchCt.clear();
    roomSearchCt.clear();
    filterRouteRoomNumbersList.clear();
    filterRouteFloorNumbersList =
        routeFloorNumbersList.where((e) => e.buildingId == buildingId).toList();
    notifyListeners();
  }

  void filterBuildingRooms(String buildingId, String floor) {
    roomSearchCt.clear();
    filterRouteRoomNumbersList = routeRoomNumbersList
        .where((e) => e.buildingId == buildingId && e.floor == floor)
        .toList();
    notifyListeners();
  }

  void clearSearchControllers(
      TextEditingController controller, String fromWhere) {
    controller.clear();
    switch (fromWhere) {
      case "location":
        buildingSearchCt.clear();
        buildingNumberSearchCt.clear();
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "building":
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "buildingNumber":
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "floor":
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "room":
        roomSearchCt.clear();
        break;
      default:
        break;
    }
    notifyListeners();
  }

  void clearAdvanceSearchControllers() {
    try {
      locationSearchCt.clear();
      buildingSearchCt.clear();
      buildingNumberSearchCt.clear();
      floorSearchCt.clear();
      roomSearchCt.clear();
      serviceDayCt.clear();

      advancedSearchList.clear();
      filterAdvancedSearchList.clear();
      filterRouteFloorNumbersList.clear();
      filterRouteBuildingNumberList.clear();
      filterRouteRoomNumbersList.clear();
      selectedServiceDayForReport = "";
      selectedRouteForExecutive = "";

      activeLocation = '';
      activeServiceDay = '';
      activeBuildingName = '';
      activeBuildingNumber = '';
      activeFloor = '';
      activeRoom = '';

      customersCurrentPageIndex = 0;
      customersTotalPages = 0;
      customersDocCount = 0;
      hasMoreCustomers = true;
      isLoadingCustomers = false;
      isLoadingMoreCustomers = false;

      notifyListeners();
    } catch (e) {
      debugPrint("Error clearing search controllers: $e");
    }
  }

  void setSelectedServiceDayForCustomerReport(String day) {
    selectedServiceDayForReport = day;
    serviceDayCt.text = day;
    notifyListeners();
  }

  String? _lastSearchRegionId;
  String? _lastSearchRouteNumber;
  List<AdvanceSearchModel> _cachedSearchRouteBuildingList = [];
  List<AdvanceSearchModel> _cachedSearchRouteBuildingNumberList = [];

  // Firestore Fetch Autocomplete Lists
  Future<void> fetchBuildingsRouteWise(
      String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _lastSearchRegionId == regionId &&
        _lastSearchRouteNumber == routeNumber &&
        _cachedSearchRouteBuildingList.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached buildings in customersAdvancedSearchController");
      routeBuildingList = List.from(_cachedSearchRouteBuildingList);
      routeBuildingNumberList = List.from(_cachedSearchRouteBuildingNumberList);
      filterRouteBuildingNumberList = List.from(routeBuildingNumberList);
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsRouteWise',
    );
    try {
      routeBuildingList.clear();
      routeBuildingNumberList.clear();

      final querySnapshot = await db
          .collection("BUILDINGS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('BUILDINGS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, AdvanceSearchModel> uniqueBuildingsMap = {};

        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          String buildingName = map["BUILDING_NAME"] ?? '';
          String uniqueKey = buildingName;

          final model = AdvanceSearchModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            buildingName,
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          );

          if (!uniqueBuildingsMap.containsKey(uniqueKey)) {
            uniqueBuildingsMap[uniqueKey] = model;
          }
          routeBuildingNumberList.add(model);
        }

        routeBuildingList = uniqueBuildingsMap.values.toList();
        routeBuildingList
            .sort((a, b) => a.buildingName.compareTo(b.buildingName));
        routeBuildingNumberList
            .sort((a, b) => a.buildingNumber.compareTo(b.buildingNumber));
        filterRouteBuildingNumberList = List.from(routeBuildingNumberList);

        _lastSearchRegionId = regionId;
        _lastSearchRouteNumber = routeNumber;
        _cachedSearchRouteBuildingList = List.from(routeBuildingList);
        _cachedSearchRouteBuildingNumberList =
            List.from(routeBuildingNumberList);

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching buildings: $e");
    } finally {
      session.end();
    }
  }

  String? _lastLocRegionId;
  String? _lastLocRouteNumber;
  List<AdvanceLocationModel> _cachedRouteLocationList = [];

  Future<void> fetchLocationRouteWise(
      String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _lastLocRegionId == regionId &&
        _lastLocRouteNumber == routeNumber &&
        _cachedRouteLocationList.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached locations in customersAdvancedSearchController");
      routeLocationList = List.from(_cachedRouteLocationList);
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchLocationRouteWise',
    );
    try {
      routeLocationList.clear();

      final querySnapshot = await db
          .collection("LOCATIONS")
          .where("LOCATION_REGION_ID", isEqualTo: regionId)
          .where("LOCATION_ROUTE", isEqualTo: routeNumber)
          .get();
      session.trackRead('LOCATIONS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, AdvanceLocationModel> uniqueBuildingsMap = {};

        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          String locationName = map["LOCATION_NAME"] ?? '';
          String uniqueKey = locationName;

          if (!uniqueBuildingsMap.containsKey(uniqueKey)) {
            uniqueBuildingsMap[uniqueKey] = AdvanceLocationModel(
              map["LOCATION_REGION"] ?? '',
              map["LOCATION_REGION_ID"] ?? '',
              map["LOCATION_ROUTE"] ?? '',
              locationName,
            );
          }
        }

        routeLocationList = uniqueBuildingsMap.values.toList();
        routeLocationList.sort((a, b) => a.location.compareTo(b.location));
        _lastLocRegionId = regionId;
        _lastLocRouteNumber = routeNumber;
        _cachedRouteLocationList = List.from(routeLocationList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching locations: $e");
    } finally {
      session.end();
    }
  }

  String? _lastFloorRegionId;
  String? _lastFloorRouteNumber;
  List<AdvanceSearchFloorModel> _cachedRouteFloorNumbersList = [];

  Future<void> fetchBuildingsFloorsWise(
      String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _lastFloorRegionId == regionId &&
        _lastFloorRouteNumber == routeNumber &&
        _cachedRouteFloorNumbersList.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached floors in customersAdvancedSearchController");
      routeFloorNumbersList = List.from(_cachedRouteFloorNumbersList);
      filterRouteFloorNumbersList = List.from(routeFloorNumbersList);
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsFloorsWise',
    );
    try {
      filterRouteFloorNumbersList.clear();
      routeFloorNumbersList.clear();
      final querySnapshot = await db
          .collection("FLOOR_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('FLOOR_NUMBERS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          routeFloorNumbersList.add(AdvanceSearchFloorModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          ));
        }
        _lastFloorRegionId = regionId;
        _lastFloorRouteNumber = routeNumber;
        _cachedRouteFloorNumbersList = List.from(routeFloorNumbersList);
        filterRouteFloorNumbersList = List.from(routeFloorNumbersList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching floors: $e");
    } finally {
      session.end();
    }
  }

  String? _lastRoomRegionId;
  String? _lastRoomRouteNumber;
  List<AdvanceSearchRoomModel> _cachedRouteRoomNumbersList = [];

  Future<void> fetchBuildingsRoomsWise(
      String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _lastRoomRegionId == regionId &&
        _lastRoomRouteNumber == routeNumber &&
        _cachedRouteRoomNumbersList.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached rooms in customersAdvancedSearchController");
      routeRoomNumbersList = List.from(_cachedRouteRoomNumbersList);
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsRoomsWise',
    );
    try {
      routeRoomNumbersList.clear();

      final querySnapshot = await db
          .collection("ROOM_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('ROOM_NUMBERS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        routeRoomNumbersList = querySnapshot.docs.map((element) {
          final map = element.data();
          return AdvanceSearchRoomModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          );
        }).toList();
        _lastRoomRegionId = regionId;
        _lastRoomRouteNumber = routeNumber;
        _cachedRouteRoomNumbersList = List.from(routeRoomNumbersList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching rooms: $e");
    } finally {
      session.end();
    }
  }

  // Local filtering helper for floor and room
  List<EnquiryModel> _performLocalFiltering(
    List<EnquiryModel> list,
    String? floorQuery,
    String? roomQuery,
  ) {
    final cleanFloor = (floorQuery ?? "").trim().toLowerCase();
    final cleanRoom = (roomQuery ?? "").trim().toLowerCase();

    return list.where((enquiry) {
      if (cleanFloor.isNotEmpty) {
        if (enquiry.floor.trim().toLowerCase() != cleanFloor) {
          return false;
        }
      }

      if (cleanRoom.isNotEmpty) {
        if (enquiry.roomNumber.trim().toLowerCase() != cleanRoom) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  // Search API Calls
  Future<void> fetchInitialCustomersReport({
    BuildContext? context,
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    required String fromWhere,
  }) async {
    activeLocation = (location ?? locationSearchCt.text).trim();
    activeServiceDay = (serviceDayQuery ?? selectedServiceDayForReport).trim();
    activeBuildingName = (buildingName ?? buildingSearchCt.text).trim();
    activeBuildingNumber = (buildingNumber ?? buildingNumberSearchCt.text).trim();
    activeFloor = (floor ?? floorSearchCt.text).trim();
    activeRoom = (room ?? roomSearchCt.text).trim();

    final bool isLocationEmpty = activeLocation.isEmpty;
    final bool isServiceDayEmpty = (activeServiceDay.isEmpty ||
        activeServiceDay == "Service Day");
    final bool isBuildingNameEmpty = activeBuildingName.isEmpty;
    final bool isBuildingNumberEmpty = activeBuildingNumber.isEmpty;
    final bool isFloorEmpty = activeFloor.isEmpty;
    final bool isRoomEmpty = activeRoom.isEmpty;

    final bool isRouteEmpty = (fromWhere != 'SALES_EXECUTIVE' ||
        selectedRouteForExecutive.trim().isEmpty);

    if (isLocationEmpty &&
        isServiceDayEmpty &&
        isBuildingNameEmpty &&
        isBuildingNumberEmpty &&
        isFloorEmpty &&
        isRoomEmpty &&
        isRouteEmpty) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select at least one filter"),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
      }
      isLoadingCustomers = false;
      isLoadingMoreCustomers = false;
      hasMoreCustomers = false;
      advancedSearchList.clear();
      filterAdvancedSearchList.clear();
      notifyListeners();
      return;
    }

    isLoadingCustomers = true;
    isLoadingMoreCustomers = false;
    hasMoreCustomers = true;

    advancedSearchList.clear();
    filterAdvancedSearchList.clear();
    customersCurrentPageIndex = 0;
    searchFromWhere = fromWhere;

    notifyListeners();

    List<EnquiryModel> results;
    if (fromWhere != 'SALES_EXECUTIVE') {
      results = await searchAllCustomers(
        context: context,
        page: 0,
        location: activeLocation,
        serviceDayQuery: activeServiceDay,
        buildingName: activeBuildingName,
        buildingNumber: activeBuildingNumber,
        floor: activeFloor,
        room: activeRoom,
      );
    } else {
      results = await searchAllCustomersForExecutive(
        context: context,
        page: 0,
        location: activeLocation,
        serviceDayQuery: activeServiceDay,
        buildingName: activeBuildingName,
        buildingNumber: activeBuildingNumber,
        floor: activeFloor,
        room: activeRoom,
      );
    }

    // Filter results locally by Floor and Room as secondary safeguard
    final filteredResults = _performLocalFiltering(results, activeFloor, activeRoom);

    advancedSearchList = List.from(results);
    filterAdvancedSearchList = List.from(filteredResults);

    if (results.isEmpty ||
        results.length < customersPageSize ||
        (customersTotalPages > 0 && customersCurrentPageIndex + 1 >= customersTotalPages)) {
      hasMoreCustomers = false;
    } else {
      hasMoreCustomers = true;
    }

    isLoadingMoreCustomers = false;
    isLoadingCustomers = false;
    notifyListeners();
  }

  Future<void> fetchCustomersReportAtPage(
    int pageIndex, {
    BuildContext? context,
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
  }) async {
    if (isLoadingCustomers) return;
    if (isLoadingMoreCustomers) return;
    if (!hasMoreCustomers) return;
    if (customersTotalPages > 0 && pageIndex >= customersTotalPages) {
      hasMoreCustomers = false;
      notifyListeners();
      return;
    }

    isLoadingMoreCustomers = true;
    notifyListeners();

    final queryLocation = (location != null && location.trim().isNotEmpty) ? location.trim() : activeLocation;
    final queryServiceDay = (serviceDayQuery != null && serviceDayQuery.trim().isNotEmpty) ? serviceDayQuery.trim() : activeServiceDay;
    final queryBuildingName = (buildingName != null && buildingName.trim().isNotEmpty) ? buildingName.trim() : activeBuildingName;
    final queryBuildingNumber = (buildingNumber != null && buildingNumber.trim().isNotEmpty) ? buildingNumber.trim() : activeBuildingNumber;
    final queryFloor = (floor != null && floor.trim().isNotEmpty) ? floor.trim() : activeFloor;
    final queryRoom = (room != null && room.trim().isNotEmpty) ? room.trim() : activeRoom;

    try {
      List<EnquiryModel> results;
      if (searchFromWhere != 'SALES_EXECUTIVE') {
        results = await searchAllCustomers(
          context: context,
          page: pageIndex,
          location: queryLocation,
          serviceDayQuery: queryServiceDay,
          buildingName: queryBuildingName,
          buildingNumber: queryBuildingNumber,
          floor: queryFloor,
          room: queryRoom,
        );
      } else {
        results = await searchAllCustomersForExecutive(
          context: context,
          page: pageIndex,
          location: queryLocation,
          serviceDayQuery: queryServiceDay,
          buildingName: queryBuildingName,
          buildingNumber: queryBuildingNumber,
          floor: queryFloor,
          room: queryRoom,
        );
      }

      if (results.isEmpty) {
        hasMoreCustomers = false;
      } else {
        final existingIds = advancedSearchList.map((e) => e.customerId).toSet();
        final newItems = results.where((e) => !existingIds.contains(e.customerId)).toList();
        advancedSearchList.addAll(newItems);

        // Apply filter to all retrieved hits so far
        filterAdvancedSearchList =
            _performLocalFiltering(advancedSearchList, queryFloor, queryRoom);

        customersCurrentPageIndex = pageIndex;

        if (results.length < customersPageSize ||
            (customersTotalPages > 0 && customersCurrentPageIndex + 1 >= customersTotalPages)) {
          hasMoreCustomers = false;
        }
      }
    } catch (e) {
      debugPrint("LoadMore Error in CustomersAdvancedSearchProvider: $e");
    } finally {
      isLoadingMoreCustomers = false;
      notifyListeners();
    }
  }

  // Convenient helper to trigger the next 50 records on scroll
  Future<void> loadMoreCustomers({BuildContext? context}) async {
    if (isLoadingCustomers || isLoadingMoreCustomers || !hasMoreCustomers) return;
    if (customersTotalPages > 0 && customersCurrentPageIndex + 1 >= customersTotalPages) {
      hasMoreCustomers = false;
      notifyListeners();
      return;
    }
    await fetchCustomersReportAtPage(
      customersCurrentPageIndex + 1,
      context: context,
      location: activeLocation,
      serviceDayQuery: activeServiceDay,
      buildingName: activeBuildingName,
      buildingNumber: activeBuildingNumber,
      floor: activeFloor,
      room: activeRoom,
    );
  }

  // BigQuery backend search API implementation
  Future<List<EnquiryModel>> searchCustomersBigQuery({
    BuildContext? context,
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    int page = 0,
    required String fromWhere,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String effectiveRegion = currentRegionName.trim().isNotEmpty
          ? currentRegionName.trim()
          : (prefs.getString('region') ?? '');

      final Map<String, dynamic> body = {
        'page': page,
        'pageSize': customersPageSize,
        'limit': customersPageSize,
      };

      if (effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        body['region'] = effectiveRegion;
      }

      List<String> routes = [];
      if (fromWhere == 'SALES_EXECUTIVE') {
        routes = prefs.getStringList('routeString') ?? [];
        if (selectedRouteForExecutive.isNotEmpty) {
          body['routeNumber'] = selectedRouteForExecutive;
        } else if (routes.isNotEmpty) {
          body['routes'] = routes;
        }
      } else {
        String routeNumber = currentRouteNumber.trim().isNotEmpty
            ? currentRouteNumber.trim()
            : (prefs.getString('route') ?? '');
        if (routeNumber.isNotEmpty &&
            routeNumber != 'All' &&
            routeNumber != 'Route') {
          body['routeNumber'] = routeNumber;
        }
      }

      if (location != null && location.trim().isNotEmpty) {
        body['location'] = location.trim();
        body['customerLocation'] = location.trim();
      }

      if (buildingName != null && buildingName.trim().isNotEmpty) {
        body['buildingName'] = buildingName.trim();
      }

      if (buildingNumber != null && buildingNumber.trim().isNotEmpty) {
        body['buildingNumber'] = buildingNumber.trim();
      }

      if (floor != null && floor.trim().isNotEmpty) {
        body['floor'] = floor.trim();
      }

      if (room != null && room.trim().isNotEmpty) {
        body['room'] = room.trim();
      }

      if (serviceDayQuery != null &&
          serviceDayQuery.trim().isNotEmpty &&
          serviceDayQuery != "Service Day") {
        body['serviceDay'] = serviceDayQuery.trim();
      }

      final primaryUri = Uri.parse('$backendUrl/api/customers-advanced-search');
      http.Response response = await http.post(
        primaryUri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      // Fallback if dedicated endpoint is not yet deployed on remote Cloud Run
      if (response.statusCode == 404) {
        final fallbackUri =
            Uri.parse('$backendUrl/api/admin/search-customers-bigquery');
        response = await http.post(
          fallbackUri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        );
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          customersDocCount = decoded['totalCount'] ?? 0;
          final dynamic rawTotalPages = decoded['totalPages'];
          if (rawTotalPages is num) {
            customersTotalPages = rawTotalPages.toInt();
          } else {
            customersTotalPages = customersDocCount > 0
                ? (customersDocCount / customersPageSize).ceil()
                : 0;
          }
          customersCurrentPageIndex = decoded['currentPage'] ?? page;

          final rawList = (decoded['data'] as List<dynamic>?) ??
              (decoded['customersList'] as List<dynamic>?) ??
              (decoded['results'] as List<dynamic>?) ??
              [];

          List<EnquiryModel> results = rawList.map((item) {
            final mapData = Map<String, dynamic>.from(item as Map);
            if (!mapData.containsKey('ROUTE') && mapData.containsKey('ROUTE_NUMBER')) {
              mapData['ROUTE'] = mapData['ROUTE_NUMBER'];
            }
            if (!mapData.containsKey('SERVICE_DAY') && mapData.containsKey('DELIVERY_DAY')) {
              mapData['SERVICE_DAY'] = mapData['DELIVERY_DAY'];
            }
            if (!mapData.containsKey('ENQUIRY_ID') && mapData.containsKey('CUSTOMER_ID')) {
              mapData['ENQUIRY_ID'] = mapData['CUSTOMER_ID'];
            }
            if (!mapData.containsKey('ENQUIRY_DATE') && mapData.containsKey('ADDED_DATE_MILLIS')) {
              mapData['ENQUIRY_DATE'] = mapData['ADDED_DATE_MILLIS'];
            }
            return EnquiryModel.fromMap(mapData);
          }).toList();

          if (fromWhere == 'SALES_EXECUTIVE' &&
              selectedRouteForExecutive.isEmpty &&
              routes.isNotEmpty) {
            results = results.where((e) => routes.contains(e.route)).toList();
          }

          return results;
        } else {
          const errorMsg = "Unable to connect to server";
          if (context != null && context.mounted) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(errorMsg),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: 4),
              ),
            );
          }
        }
      } else {
        const errorMsg = "Unable to connect to server";
        debugPrint(
            'searchCustomersBigQuery HTTP error: ${response.statusCode}, body: ${response.body}');
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
      return [];
    } catch (e, st) {
      debugPrint("BigQuery search error in CustomersAdvancedSearchProvider: $e\n$st");
      const errorMsg = "Unable to connect to server";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
      return [];
    }
  }

  Future<List<EnquiryModel>> searchAllCustomers({
    BuildContext? context,
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    int page = 0,
  }) async {
    return searchCustomersBigQuery(
      context: context,
      location: location,
      serviceDayQuery: serviceDayQuery,
      buildingName: buildingName,
      buildingNumber: buildingNumber,
      floor: floor,
      room: room,
      page: page,
      fromWhere: 'SALESMAN',
    );
  }

  Future<List<EnquiryModel>> searchAllCustomersForExecutive({
    BuildContext? context,
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    int page = 0,
  }) async {
    return searchCustomersBigQuery(
      context: context,
      location: location,
      serviceDayQuery: serviceDayQuery,
      buildingName: buildingName,
      buildingNumber: buildingNumber,
      floor: floor,
      room: room,
      page: page,
      fromWhere: 'SALES_EXECUTIVE',
    );
  }

  Future<void> fetchAlgoliaConfig(String docId) async {
    // Deprecated: Migrated to BigQuery via backend API
  }
}
