import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Sales%20Executive/models/cancelDeliveriesModel.dart';
import 'package:riviere/Modules/Salesman/models/advanceSearchModel.dart';

class CancelledDeliveriesAdvancedSearchProvider extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // Search Controllers
  final TextEditingController buildingSearchCt = TextEditingController();
  final TextEditingController locationSearchCt = TextEditingController();
  final TextEditingController buildingNumberSearchCt = TextEditingController();
  final TextEditingController floorSearchCt = TextEditingController();
  final TextEditingController roomSearchCt = TextEditingController();
  final TextEditingController serviceDayCt = TextEditingController();

  // Search State
  List<CancelDeliveryModel> filterAdvancedSearchList = [];
  List<CancelDeliveryModel> advancedSearchList = [];

  bool isLoading = false;
  String selectedServiceDay = "";
  String selectedRoute = "";

  List<String> executiveRoutes = [];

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
    if (executiveRoutes.isNotEmpty && selectedRoute.isEmpty) {
      if (routeNumber.isNotEmpty && executiveRoutes.contains(routeNumber)) {
        selectedRoute = routeNumber;
      } else {
        selectedRoute = executiveRoutes.first;
      }
    }



    String currentRoute = selectedRoute.isNotEmpty
        ? selectedRoute
        : routeNumber;

    if (currentRoute.isNotEmpty) {
      await Future.wait([
        fetchBuildingsRouteWise(regionId, currentRoute),
        fetchLocationRouteWise(regionId, currentRoute),
        fetchBuildingsFloorsWise(regionId, currentRoute),
        fetchBuildingsRoomsWise(regionId, currentRoute),
      ]);
    }
  }

  Future<void> onRouteChanged(String route, String regionId) async {
    selectedRoute = route;
    buildingSearchCt.clear();
    locationSearchCt.clear();
    buildingNumberSearchCt.clear();
    floorSearchCt.clear();
    roomSearchCt.clear();

    filterRouteFloorNumbersList.clear();
    filterRouteRoomNumbersList.clear();
    filterRouteBuildingNumberList.clear();

    notifyListeners();

    if (route.isNotEmpty) {
      await Future.wait([
        fetchBuildingsRouteWise(regionId, route),
        fetchLocationRouteWise(regionId, route),
        fetchBuildingsFloorsWise(regionId, route),
        fetchBuildingsRoomsWise(regionId, route),
      ]);
    }
  }



  void filterBuildingNumbers(String buildingId) {
    buildingNumberSearchCt.clear();
    filterRouteBuildingNumberList = routeBuildingNumberList
        .where((e) => e.buildingId == buildingId)
        .toList();
    notifyListeners();
  }

  void filterBuildingFloors(String buildingId) {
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
      selectedServiceDay = "";
      selectedRoute = "";
      notifyListeners();
    } catch (e) {
      debugPrint("Error clearing search controllers: $e");
    }
  }

  void setSelectedServiceDay(String day) {
    selectedServiceDay = day;
    serviceDayCt.text = day;
    notifyListeners();
  }

  // Cache Maps
  final Map<String, List<AdvanceSearchModel>> _cachedSearchRouteBuildingList = {};
  final Map<String, List<AdvanceSearchModel>> _cachedSearchRouteBuildingNumList = {};
  final Map<String, List<AdvanceLocationModel>> _cachedRouteLocationList = {};
  final Map<String, List<AdvanceSearchFloorModel>> _cachedRouteFloorNumbersList = {};
  final Map<String, List<AdvanceSearchRoomModel>> _cachedRouteRoomNumbersList = {};

  // Firestore Fetch Autocomplete Lists
  Future<void> fetchBuildingsRouteWise(
      String regionId, String routeNumber, {bool forceRefresh = false}) async {
    final String cacheKey = "$regionId:$routeNumber";
    if (!forceRefresh && _cachedSearchRouteBuildingList.containsKey(cacheKey)) {
      routeBuildingList = List.from(_cachedSearchRouteBuildingList[cacheKey]!);
      routeBuildingNumberList = List.from(_cachedSearchRouteBuildingNumList[cacheKey]!);
      filterRouteBuildingNumberList = List.from(routeBuildingNumberList);
      notifyListeners();
      return;
    }

    try {
      routeBuildingList.clear();
      routeBuildingNumberList.clear();

      final querySnapshot = await db
          .collection("BUILDINGS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();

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

        _cachedSearchRouteBuildingList[cacheKey] = List.from(routeBuildingList);
        _cachedSearchRouteBuildingNumList[cacheKey] = List.from(routeBuildingNumberList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching buildings: $e");
    }
  }

  Future<void> fetchLocationRouteWise(
      String regionId, String routeNumber, {bool forceRefresh = false}) async {
    final String cacheKey = "$regionId:$routeNumber";
    if (!forceRefresh && _cachedRouteLocationList.containsKey(cacheKey)) {
      routeLocationList = List.from(_cachedRouteLocationList[cacheKey]!);
      notifyListeners();
      return;
    }

    try {
      routeLocationList.clear();

      final querySnapshot = await db
          .collection("LOCATIONS")
          .where("LOCATION_REGION_ID", isEqualTo: regionId)
          .where("LOCATION_ROUTE", isEqualTo: routeNumber)
          .get();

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
        _cachedRouteLocationList[cacheKey] = List.from(routeLocationList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching locations: $e");
    }
  }

  Future<void> fetchBuildingsFloorsWise(
      String regionId, String routeNumber, {bool forceRefresh = false}) async {
    final String cacheKey = "$regionId:$routeNumber";
    if (!forceRefresh && _cachedRouteFloorNumbersList.containsKey(cacheKey)) {
      routeFloorNumbersList = List.from(_cachedRouteFloorNumbersList[cacheKey]!);
      filterRouteFloorNumbersList = List.from(routeFloorNumbersList);
      notifyListeners();
      return;
    }

    try {
      filterRouteFloorNumbersList.clear();
      routeFloorNumbersList.clear();
      final querySnapshot = await db
          .collection("FLOOR_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();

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
        filterRouteFloorNumbersList = List.from(routeFloorNumbersList);
        _cachedRouteFloorNumbersList[cacheKey] = List.from(routeFloorNumbersList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching floors: $e");
    }
  }

  Future<void> fetchBuildingsRoomsWise(
      String regionId, String routeNumber, {bool forceRefresh = false}) async {
    final String cacheKey = "$regionId:$routeNumber";
    if (!forceRefresh && _cachedRouteRoomNumbersList.containsKey(cacheKey)) {
      routeRoomNumbersList = List.from(_cachedRouteRoomNumbersList[cacheKey]!);
      notifyListeners();
      return;
    }

    try {
      routeRoomNumbersList.clear();

      final querySnapshot = await db
          .collection("ROOM_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();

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
        _cachedRouteRoomNumbersList[cacheKey] = List.from(routeRoomNumbersList);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching rooms: $e");
    }
  }



  // Cancelled Deliveries fetch & filter
  Future<void> fetchCancelledDeliveriesReport({
    required String regionId,
    required String status,
  }) async {
    isLoading = true;
    advancedSearchList.clear();
    filterAdvancedSearchList.clear();
    notifyListeners();

    try {
      Query<Map<String, dynamic>> query = db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("RESPONSE_STATUS", isEqualTo: status)
          .where("STATUS", isEqualTo: 'CANCELLED');

      if (selectedRoute.isNotEmpty && selectedRoute != 'All' && selectedRoute != 'Route') {
        query = query.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
      }



      final snapshot = await query.get();

      List<CancelDeliveryModel> results = [];
      for (var doc in snapshot.docs) {
        try {
          results.add(CancelDeliveryModel.fromMap(doc.data()));
        } catch (e) {
          debugPrint("Error parsing CancelDeliveryModel: $e");
        }
      }

      // Filter locally based on advanced options
      final filtered = _performLocalFiltering(
        results,
        locationSearchCt.text,
        buildingSearchCt.text,
        buildingNumberSearchCt.text,
        selectedServiceDay,
        floorSearchCt.text,
        roomSearchCt.text,
      );

      advancedSearchList = results;
      filterAdvancedSearchList = filtered;
    } catch (e) {
      debugPrint("Error in fetchCancelledDeliveriesReport: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  List<CancelDeliveryModel> _performLocalFiltering(
    List<CancelDeliveryModel> list,
    String locationQuery,
    String buildingNameQuery,
    String buildingNumberQuery,
    String serviceDayQuery,
    String floorQuery,
    String roomQuery,
  ) {
    final cleanLocation = locationQuery.trim().toLowerCase();
    final cleanBuildingName = buildingNameQuery.trim().toLowerCase();
    final cleanBuildingNumber = buildingNumberQuery.trim().toLowerCase();
    final cleanServiceDay = serviceDayQuery.trim().toLowerCase();
    final cleanFloor = floorQuery.trim().toLowerCase();
    final cleanRoom = roomQuery.trim().toLowerCase();

    return list.where((item) {
      if (cleanLocation.isNotEmpty) {
        if (!item.location.trim().toLowerCase().contains(cleanLocation)) {
          return false;
        }
      }

      if (cleanBuildingName.isNotEmpty) {
        if (!item.buildingName.trim().toLowerCase().contains(cleanBuildingName)) {
          return false;
        }
      }

      if (cleanBuildingNumber.isNotEmpty) {
        if (item.buildingNumber.trim().toLowerCase() != cleanBuildingNumber) {
          return false;
        }
      }

      if (cleanServiceDay.isNotEmpty) {
        final matchesDay = item.serviceDay.any((day) =>
            day.toString().trim().toLowerCase() == cleanServiceDay);
        if (!matchesDay) {
          return false;
        }
      }

      if (cleanFloor.isNotEmpty) {
        if (item.floor.trim().toLowerCase() != cleanFloor) {
          return false;
        }
      }

      if (cleanRoom.isNotEmpty) {
        if (item.roomNumber.trim().toLowerCase() != cleanRoom) {
          return false;
        }
      }

      return true;
    }).toList();
  }
}
