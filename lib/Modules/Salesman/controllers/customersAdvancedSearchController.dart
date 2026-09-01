import 'package:riviere/Services/firestore_logger.dart';
import 'dart:async';

import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/models/EnquiryModel.dart';
import 'package:riviere/Modules/Salesman/models/advanceSearchModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/algolia_model.dart';

class CustomersAdvancedSearchProvider extends ChangeNotifier {
  String _indexName="";
   SearchClient _client = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'f164031d32ef57a50209bebddca37df1',
  );
  final FirebaseFirestore db = FirebaseFirestore.instance;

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
  Future<void> initRouteData(String regionId, String routeNumber) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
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
        : routeNumber;
    await Future.wait([
      fetchBuildingsRouteWise(regionId, currentRoute),
      fetchLocationRouteWise(regionId, currentRoute),
      fetchBuildingsFloorsWise(regionId, currentRoute),
      fetchBuildingsRoomsWise(regionId, currentRoute),
    ]);
  }

  Future<void> onRouteChangedForExecutive(String route, String regionId) async {
    selectedRouteForExecutive = route;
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
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    required String fromWhere,
  }) async {
    final bool isLocationEmpty = (location == null || location.trim().isEmpty);
    final bool isServiceDayEmpty = (serviceDayQuery == null ||
        serviceDayQuery.trim().isEmpty ||
        serviceDayQuery == "Service Day");
    final bool isBuildingNameEmpty =
        (buildingName == null || buildingName.trim().isEmpty);
    final bool isBuildingNumberEmpty =
        (buildingNumber == null || buildingNumber.trim().isEmpty);
    final bool isFloorEmpty = (floor == null || floor.trim().isEmpty);
    final bool isRoomEmpty = (room == null || room.trim().isEmpty);

    if (isLocationEmpty &&
        isServiceDayEmpty &&
        isBuildingNameEmpty &&
        isBuildingNumberEmpty &&
        isFloorEmpty &&
        isRoomEmpty) {
      isLoadingCustomers = false;
      isLoadingMoreCustomers = false;
      hasMoreCustomers = false;
      advancedSearchList.clear();
      filterAdvancedSearchList.clear();
      notifyListeners();
      return;
    }

    isLoadingCustomers = true;
    isLoadingMoreCustomers = true;
    hasMoreCustomers = true;

    advancedSearchList.clear();
    filterAdvancedSearchList.clear();
    customersCurrentPageIndex = 0;
    searchFromWhere = fromWhere;

    notifyListeners();

    List<EnquiryModel> results;
    if (fromWhere != 'SALES_EXECUTIVE') {
      results = await searchAllCustomers(
        page: 0,
        location: location,
        serviceDayQuery: serviceDayQuery,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
      );
    } else {
      results = await searchAllCustomersForExecutive(
        page: 0,
        location: location,
        serviceDayQuery: serviceDayQuery,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
      );
    }

    // Filter results locally by Floor and Room
    final filteredResults = _performLocalFiltering(results, floor, room);

    if (results.isEmpty) {
      hasMoreCustomers = false;
    }

    advancedSearchList.addAll(results);
    filterAdvancedSearchList = filteredResults;

    isLoadingMoreCustomers = false;
    isLoadingCustomers = false;
    notifyListeners();
  }

  Future<void> fetchCustomersReportAtPage(
    int pageIndex, {
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
  }) async {
    if (isLoadingMoreCustomers) return;
    if (!hasMoreCustomers) return;
    if (pageIndex >= customersTotalPages) return;

    isLoadingMoreCustomers = true;
    notifyListeners();

    try {
      List<EnquiryModel> results;
      if (searchFromWhere != 'SALES_EXECUTIVE') {
        results = await searchAllCustomers(
          page: pageIndex,
          location: location,
          serviceDayQuery: serviceDayQuery,
          buildingName: buildingName,
          buildingNumber: buildingNumber,
        );
      } else {
        results = await searchAllCustomersForExecutive(
          page: pageIndex,
          location: location,
          serviceDayQuery: serviceDayQuery,
          buildingName: buildingName,
          buildingNumber: buildingNumber,
        );
      }

      if (results.isEmpty) {
        hasMoreCustomers = false;
      } else {
        advancedSearchList.addAll(results);
        // Apply filter to all retrieved hits so far
        filterAdvancedSearchList =
            _performLocalFiltering(advancedSearchList, floor, room);
      }

      customersCurrentPageIndex = pageIndex;
    } catch (e) {
      debugPrint("LoadMore Error in CustomersAdvancedSearchProvider: $e");
    }

    isLoadingMoreCustomers = false;
    notifyListeners();
  }

  Future<List<EnquiryModel>> searchAllCustomers({
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    int page = 0,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? routeNumber = prefs.getString('route');

      final filterableFields = {
        'REGION_ID': regionId,
        'ROUTE_NUMBER': routeNumber,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'BUILDING_NAME': (buildingName == null || buildingName.trim().isEmpty)
            ? null
            : buildingName.trim(),
        'BUILDING_NUMBER':
            (buildingNumber == null || buildingNumber.trim().isEmpty)
                ? null
                : buildingNumber.trim(),
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      final String searchQuery =
          (location != null && location.trim().isNotEmpty)
              ? location.trim()
              : "";

      if (filters == null && searchQuery.isEmpty) {
        return [];
      }

      final searchParams = SearchForHits(
        indexName:_indexName,
        query: searchQuery,
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
        restrictSearchableAttributes: ['LOCATION'],
      );

      final response = await _client.search(
          searchMethodParams: SearchMethodParams(requests: [searchParams]));

      final result = response.results.first;
      final hits = result['hits'] as List;

      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) =>
              EnquiryModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint(
          "Algolia search error in CustomersAdvancedSearchProvider: $e\n$st");
      return [];
    }
  }

  Future<List<EnquiryModel>> searchAllCustomersForExecutive({
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    int page = 0,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      List<String> routes = prefs.getStringList('routeString') ?? [];

      if (routes.isEmpty) {
        return [];
      }

      String routeFilter;
      if (selectedRouteForExecutive.isNotEmpty) {
        routeFilter = 'ROUTE_NUMBER:"$selectedRouteForExecutive"';
      } else {
        routeFilter =
            '(${routes.map((r) => 'ROUTE_NUMBER:"$r"').join(' OR ')})';
      }

      final filterableFields = {
        'REGION_ID': regionId,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'BUILDING_NAME': (buildingName == null || buildingName.trim().isEmpty)
            ? null
            : buildingName.trim(),
        'BUILDING_NUMBER':
            (buildingNumber == null || buildingNumber.trim().isEmpty)
                ? null
                : buildingNumber.trim(),
      };

      List<String> filtersList = [routeFilter];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      final filters = filtersList.join(' AND ');
      final String searchQuery =
          (location != null && location.trim().isNotEmpty)
              ? location.trim()
              : "";

      if (searchQuery.isEmpty && filtersList.length == 1) {
        return [];
      }

      final searchParams = SearchForHits(
        indexName: _indexName,
        query: searchQuery,
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
        restrictSearchableAttributes: ['LOCATION'],
      );

      final response = await _client.search(
          searchMethodParams: SearchMethodParams(requests: [searchParams]));

      final result = response.results.first;
      final hits = result['hits'] as List;

      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) =>
              EnquiryModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint(
          "Algolia executive search error in CustomersAdvancedSearchProvider: $e\n$st");
      return [];
    }
  }
  Future<void> fetchAlgoliaConfig(String docId) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('Algolia')
          .doc('CUSTOMERS')
          .get();

      if (!snapshot.exists || snapshot.data() == null) {
        return null;
      }

      AlgoliaConfigModel config=AlgoliaConfigModel.fromMap(snapshot.data()!);

      _client = SearchClient(
        appId: config.appId,
        apiKey: config.apiKey,
      );
      _indexName = config.index;
    } catch (e) {
      throw Exception('Failed to fetch Algolia config: $e');
    }
  }
}
