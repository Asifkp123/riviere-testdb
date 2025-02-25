import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../models/adminModels.dart';

class DatabaseFunctionProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController addNewRouteController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController currentSupplierController =
      TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  List<SupplierModel> _suppliersList = [];
  List<SupplierModel> get suppliersList => _suppliersList;

  List<BuildingsDetails> _buildingsList = [];
  List<BuildingsDetails> _filteredBuildings = [];
  List<BuildingsDetails> get filteredBuildings => _filteredBuildings;

  String _selectedLocation = '';
  String get selectedLocation => _selectedLocation;

  String _selectedSupplier = '';
  String get selectedSupplier => _selectedSupplier;

  String _selectedBuilding = '';
  String get selectedBuilding => _selectedBuilding;

  String _selectedBuildingLocation = '';
  String get selectedBuildingLocation => _selectedBuildingLocation;

  String _selectedCustomerType = '';
  String get selectedCustomerType => _selectedCustomerType;

  List<CustomerTypeModel> _customerTypes = [];
  List<String> get customerTypeNames =>
      _customerTypes.map((type) => type.custName).toList();

  Future<void> getCustomerTypes() async {
    try {
      final QuerySnapshot snapshot =
          await db.collection("CUSTOMER_TYPES").get();

      if (snapshot.docs.isNotEmpty) {
        _customerTypes.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customerTypes.add(CustomerTypeModel(
            doc.id,
            data['CUSTOMER_NAME'] ?? '',
          ));
        }

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [];
      notifyListeners();
    }
  }

  DatabaseFunctionProvider() {
    getRouteDetails();
    getRegionsForAdmin();
    getJobRollForAdmin();
    getLocations(); // Add this line to fetch locations when provider is initialized
    getSuppliers(); // Add this line
    getBuildings(); // Add this line
    getCustomerTypes(); // Add this line
  }

  /// **Add Route to Firestore**
  void addRoute() {
    String routeId = 'Route${DateTime.now().millisecondsSinceEpoch.toString()}';
    String regionId = '';
    for (RegionModel region in regionModelList) {
      // region id matches the selected region name
      if (region.regionName == _selectedRegion) {
        regionId = region.regionId;
        break;
      }
    }
    Map<String, dynamic> RouteData = {
      "ROUTE_ID": routeId,
      "ROUTE_NO": addNewRouteController.text.trim(),
      "REGION_NAME": _selectedRegion,
      "REGION_ID": regionId,
      "ROUTE_NAME": "",
      "ADDED_BY": "",
      "ADDED_DATE": DateTime.now()
      //"Region_Name": _selectedRegion,
    };
    db.collection("ROUTES").doc(routeId).set(RouteData);
    getRouteDetails();
    notifyListeners();
  }

  String _selectedRegion = '';
  String get selectedRegion => _selectedRegion;

  String _selectedRoute = '';
  String get selectedRoute => _selectedRoute;

  List<RouteDetails> _filteredRoutes = [];
  List<RouteDetails> get filteredRoutes => _filteredRoutes;

  List<LocationsModel> _locationsList = [];
  List<LocationsModel> _filteredLocations = [];
  List<LocationsModel> get filteredLocations => _filteredLocations;

  List<RouteDetails> _routesByRegion = [];
  List<String> get routesByRegion =>
      _routesByRegion.map((r) => r.routeNo).toList();

  // Future<void> fetchRoutesByRegion(String region) async {
  //   try {
  //     _routesByRegion = region == 'All'
  //         ? List.from(routeDetailsList)
  //         : routeDetailsList.where((route) => route.region.toLowerCase() == region.toLowerCase()).toList();

  //     print('Fetched ${_routesByRegion.length} routes for region: $region');
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching routes for region $region: $e');
  //     _routesByRegion = [];
  //     notifyListeners();
  //   }
  // }

  void updateRegion(String newRegion) {
    print('Updating region to: $newRegion');
    _selectedRegion = newRegion;
    _selectedRoute = '';
    //fetchRoutesByRegion(newRegion);
    _filterLocations();
    _filterBuildings();
    notifyListeners();
  }

  void updateRoute(String newRoute) {
    _selectedRoute = newRoute;
    _selectedLocation = '';
    _filterLocations();
    notifyListeners();
  }

  void updateLocation(String newLocation) {
    _selectedLocation = newLocation;
    notifyListeners();
  }

  void updateSupplier(String newSupplier) {
    _selectedSupplier = newSupplier;
    notifyListeners();
  }

  void updateBuilding(String newBuilding) {
    _selectedBuilding = newBuilding;
    notifyListeners();
  }

  void updateBuildingLocation(String location) {
    _selectedBuildingLocation = location;
    notifyListeners();
  }

  void updateCustomerType(String customerType) {
    _selectedCustomerType = customerType;
    notifyListeners();
  }

  void _filterLocations() {
    if (_selectedRegion.isEmpty || _selectedRoute.isEmpty) {
      _filteredLocations = [];
      return;
    }

    _filteredLocations = _locationsList.where((location) {
      bool matches = location.regionName == _selectedRegion &&
          location.routeNo == _selectedRoute;
      return matches;
    }).toList();

    print(
        'Filtered locations: ${_filteredLocations.length} for region: $_selectedRegion and route: $_selectedRoute');
  }

  Future<void> getLocations() async {
    try {
      final QuerySnapshot snapshot = await db.collection("LOCATIONS").get();

      if (snapshot.docs.isNotEmpty) {
        _locationsList.clear(); // Clear existing list first

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _locationsList.add(LocationsModel(
            doc.id,
            data['LOCATION_NAME'] ?? '',
            data['LOCATION_REGION'] ?? '',
            data['LOCATION_ROUTE'] ?? '',
          ));
        }

        print('Fetched ${_locationsList.length} locations'); // Debug log
        _filterLocations();
      } else {
        print('No locations found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching locations: $e');
      _locationsList = [];
      _filteredLocations = [];
      notifyListeners();
    }
  }

  List<String> getLocationNamesForSelectedRouteAndRegion() {
    return _filteredLocations.map((loc) => loc.locationName).toList();
  }

  // Optional: Method to get routes for a specific region
  List<String> getRouteNumbersForRegion(String region) {
    return _filteredRoutes.map((route) => route.routeNo).toList();
  }

  List<RegionModel> regionModelList = [];
  Future<void> getRegionsForAdmin() async {
    try {
      final QuerySnapshot querySnapshot = await db.collection("REGIONS").get();
      print('Fetching regions...');

      if (querySnapshot.docs.isNotEmpty) {
        regionModelList.clear();

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          regionModelList.add(RegionModel(
            doc.id,
            data['REGION_NAME'] ?? '',
          ));
        }
        print('Fetched ${regionModelList.length} regions');
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching regions: $e');
      regionModelList = [];
      notifyListeners();
    }
  }

  String? routeId;
  List<RouteDetails> routeDetailsList = [];

  Future<void> getRouteDetails() async {
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();

      if (querySnapshot.docs.isNotEmpty) {
        routeDetailsList.clear(); // ✅ Clear old data

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          routeDetailsList.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }

        notifyListeners(); // ✅ Notify UI updates
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e) {
      print("Error fetching routes: $e");
    }
    notifyListeners();
  }

  /// **Delete Route from Firestore**
  Future<void> deleteRoute(String routeId) async {
    try {
      await db.collection("ROUTES").doc(routeId).delete();

      // ✅ Remove from local list
      routeDetailsList.removeWhere((route) => route.routeId == routeId);

      notifyListeners(); // ✅ Notify UI to update

      print("Route deleted successfully.");
    } catch (e) {
      print("Error deleting route: $e");
    }
  }

  TextEditingController jobRollNameController = TextEditingController();

  String? editingJobRollId; //editing an existing region or adding a new one.
  String? selectedJobRollId;
  void editJobRollForAdmin(BuildContext context, String jobRollId) {
    db.collection("JOBROLLS").doc(jobRollId).get().then(
      (value) {
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          jobRollNameController.text = region["JOBROLL_TITLE"].toString();
          editingJobRollId = jobRollId;
        }
      },
    );
  }

  List<JobRollModel> jobRollModelList = [];

  void getJobRollForAdmin() {
    db.collection("JOBROLLS").get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          jobRollModelList.clear();
          // print("Fetched Job Roles from Firebase");

          value.docs.forEach((element) {
            Map<String, dynamic> reg = element.data();

            // Add to list
            jobRollModelList.add(JobRollModel(
                element.id, reg["JOBROLL_TITLE"].toString() ?? ""));

            // // Print Each Job Roll
            // print("JobRoll ID: ${element.id}, Title: ${reg["JOBROLL_TITLE"]}");
          });

          // print("Total Job Roles: ${jobRollModelList.length}");
        } else {
          print("No Job Roles found in Firebase.");
        }
      },
    ).catchError((error) {
      print("Error fetching Job Roles: $error");
    });
  }

  void toggleJobRollSelection(String jobRollId) {
    if (selectedJobRollId == jobRollId) {
      selectedJobRollId = null;
    } else {
      selectedJobRollId = jobRollId;
    }
    notifyListeners();
  }

  void deleteJobRoll(String jobRollId) async {
    await db.collection("JOBROLLS").doc(jobRollId).delete();
    getJobRollForAdmin();
    notifyListeners();
  }

  void addJobRollsForAdmin(BuildContext context, String from, String oldId) {
    String id = oldId;
    HashMap<String, Object> addJobRoll = HashMap();

    if (from == "NEW") {
      id = 'JOBROLL${DateTime.now().microsecondsSinceEpoch.toString()}';
      addJobRoll["JOBROLL_ID"] = "R" + id;
      addJobRoll["ADDED_DATE"] = DateTime.now();
    }
    addJobRoll["JOBROLL_TITLE"] = jobRollNameController.text;
    addJobRoll["ADDED_BY"] = "";

    db
        .collection("JOBROLLS")
        .doc(id)
        .set(addJobRoll, SetOptions(merge: true))
        .then(
      (value) {
        if (from == "NEW") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Successfully Added New Job Roll"),
            backgroundColor: Colors.grey,
          ));
        } else {
          HashMap<String, Object> logmap = HashMap();
          logmap["EDITED_BY"] = "";
          logmap["EDITED_TIME"] = DateTime.now();
          db
              .collection("JOBROLLS")
              .doc(oldId)
              .collection("LOGS")
              .doc(id)
              .set(logmap, SetOptions(merge: true));
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Job Roll Edited successfully"),
            backgroundColor: Colors.grey,
          ));
        }
      },
    );

    // getJobRollForAdmin();
    notifyListeners();
  }

  void clearJobRollForAdmin() {
    jobRollNameController.clear();
  }

  Future<void> addNewLocation(String locationName) async {
    try {
      if (_selectedRegion.isEmpty || _selectedRoute.isEmpty) {
        throw Exception('Please select region and route first');
      }

      String locationId =
          'LOC${DateTime.now().millisecondsSinceEpoch.toString()}';

      Map<String, dynamic> locationData = {
        "LOCATION_ID": locationId,
        "LOCATION_NAME": locationName,
        "REGION_NAME": _selectedRegion,
        "ROUTE_NO": _selectedRoute,
        "ADDED_DATE": DateTime.now(),
      };

      await db.collection("LOCATIONS").doc(locationId).set(locationData);

      // Add to local list
      _locationsList.add(LocationsModel(
        locationId,
        locationName,
        _selectedRegion,
        _selectedRoute,
      ));

      // Update filtered locations
      _filterLocations();
      notifyListeners();
    } catch (e) {
      print('Error adding new location: $e');
      rethrow; // Rethrow to handle in UI
    }
  }

  Future<void> getSuppliers() async {
    try {
      final QuerySnapshot snapshot = await db.collection("SUPPLIERS").get();

      if (snapshot.docs.isNotEmpty) {
        _suppliersList.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _suppliersList.add(SupplierModel(
            doc.id,
            data['SUPPLIER_NAME'] ?? '',
          ));
        }

        print('Fetched ${_suppliersList.length} suppliers');
      } else {
        print('No suppliers found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching suppliers: $e');
      _suppliersList = [];
      notifyListeners();
    }
  }

  List<String> getSupplierNames() {
    return _suppliersList.map((supplier) => supplier.SupplierName).toList();
  }

  Future<void> getBuildings() async {
    try {
      final QuerySnapshot snapshot = await db.collection("BUILDINGS").get();

      if (snapshot.docs.isNotEmpty) {
        _buildingsList.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _buildingsList.add(BuildingsDetails(
            doc.id,
            data['REGION'] ?? '',
            data['REGION_ID'] ?? '',
            data['BUILDING_NAME'] ?? '',
            data['BUILDING_NUMBER'] ?? '',
            (data['LATITUDE'] ?? 0.0).toDouble(),
            (data['LONGITUDE'] ?? 0.0).toDouble(),
            data['STREET_NAME'] ?? '',
          ));
        }
        _filterBuildings();
        print('Fetched ${_buildingsList.length} buildings');
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching buildings: $e');
      _buildingsList = [];
      _filteredBuildings = [];
      notifyListeners();
    }
  }

  void _filterBuildings() {
    if (_selectedRegion.isEmpty) {
      _filteredBuildings = [];
      return;
    }

    _filteredBuildings = _buildingsList
        .where((building) => building.buldingRegion == _selectedRegion)
        .toList();
  }

  List<String> getBuildingNames() {
    return _filteredBuildings.map((building) => building.buildingName).toList();
  }

  Future<void> addCustomer({
    required String customerName,
    required String mobileNumber,
    required String whatsappNumber,
    required String email,
    required String streetName,
    required String mainRoad,
    required String landmark,
    required String buildingName,
    required String buildingNumber,
    required String floor,
    required String roomNumber,
    required int weeklyConsumption,
    required int currentWeeklyConsumption,
    required double bottlePrice,
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
  }) async {
    try {
      if (_selectedRegion.isEmpty || _selectedRoute.isEmpty) {
        throw Exception('Please select region and route first');
      }

      final String customerId = 'CUST${DateTime.now().millisecondsSinceEpoch}';

      final Map<String, dynamic> customerData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'REGION': _selectedRegion,
        'ROUTE_NUMBER': _selectedRoute,
        'ROOM_NUMBER': roomNumber,
        'EMAIL': email,
        'CURRENT_SUPPLIER': _selectedSupplier,
        'WEEKLY_CONSUMPTION': weeklyConsumption,
        'CURRENT_WEEKLY_CONSUMPTION': currentWeeklyConsumption,
        'BOTTLE_PRICE': bottlePrice,
        'NUMBER_OF_DISPENSERS': numberOfDispensers,
        'LANDMARK': landmark,
        'REMARK': remark,
        'IS_BACHELOR': isBachelor,
        'IS_EXISTING_CUSTOMER': isExistingCustomer,
        'DO_NOT_DISTURB': doNotDisturb,
        'ADDED_DATE': DateTime.now(),
        'STATUS': 'ACTIVE',
        'BUILDING_LOCATION': buildingLocation, // Add this line
        'CUSTOMER_TYPE': _selectedCustomerType, // Add this line
      };

      await db.collection('CUSTOMERS').doc(customerId).set(customerData);
      print(
          'Customer added with building: $_selectedBuilding'); // Add debug log

      // Show success message or handle response
      print('Customer added successfully');
    } catch (e) {
      print('Error adding customer: $e');
      rethrow;
    }
  }
}
