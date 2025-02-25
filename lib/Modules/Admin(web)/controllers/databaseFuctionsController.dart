import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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

  List<CustomerDetails> _customersList = [];
  List<CustomerDetails> _filteredCustomers = [];
  List<CustomerDetails> get filteredCustomers => _filteredCustomers;
  bool isLoadingCustomers = false;

  DatabaseFunctionProvider() {
    getRouteDetails();
    getRegionsForAdmin();
    getJobRollForAdmin();
    getLocations(); // Add this line to fetch locations when provider is initialized
    getSuppliers(); // Add this line
    getBuildings(); // Add this line
    getCustomerTypes();
    getCustomers();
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

  void updateRegion(String newRegion) {
    _selectedRegion = newRegion;
    if (newRegion == 'All') {
      _selectedRoute = ''; // Clear route selection when 'All' is selected
    }
    _filterRoutes();
    _filterLocations();
    _filterCustomers();
    notifyListeners();
  }

  void updateRoute(String newRoute) {
    _selectedRoute = newRoute;
    _selectedLocation = '';
    _filterLocations();
    _filterCustomers(); // Add this line to filter customers when route changes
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
    if (region.isEmpty || region == 'All') {
      return routeDetailsList.map((route) => route.routeNo).toList();
    }
    return _filteredRoutes.map((route) => route.routeNo).toList();
  }

  List<RegionModel> regionModelList = [];
  void getRegionsForAdmin() {
    db.collection("REGIONS").get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          regionModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> reg = element.data();
            regionModelList.add(
                RegionModel(element.id, reg["REGION_NAME"].toString() ?? ""));
          }
        }
        notifyListeners();
      },
    );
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
        _filterRoutes(); // Add this line to filter routes after fetching
        notifyListeners(); // ✅ Notify UI updates
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e) {
      print("Error fetching routes: $e");
    }
    notifyListeners();
  }

  // for SalesManager.. AddCustomer.......

  void updateSelectedRoute(String newRoute) {
    _selectedRoute = newRoute;
    _filterLocations();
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
        'LOCATION': _selectedLocation,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'MOBILE_NUMBER': mobileNumber,
        'WHATSAPP_NUMBER': whatsappNumber,
        'BUILDING_NAME': _selectedBuilding,
        'BUILDING_NUMBER': buildingNumber,
        'FLOOR': floor,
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
        'BUILDING_LOCATION': _selectedBuildingLocation, // Add this line
      };

      await db.collection('CUSTOMERS').doc(customerId).set(customerData);

      // Show success message or handle response
      print('Customer added successfully');
    } catch (e) {
      print('Error adding customer: $e');
      rethrow;
    }
  }

  Future<void> getCustomers() async {
    try {
      isLoadingCustomers = true;
      notifyListeners();

      final QuerySnapshot snapshot = await db.collection("CUSTOMERS").get();

      if (snapshot.docs.isNotEmpty) {
        _customersList.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customersList.add(CustomerDetails(
            customerId: doc.id,
            customerName: data['CUSTOMER_NAME'] ?? '',
            region: data['REGION'] ?? '',
            routeNumber: data['ROUTE_NUMBER'] ?? '',
            location: data['LOCATION'] ?? '',
            streetName: data['STREET_NAME'] ?? '',
            mainRoad: data['MAIN_ROAD'] ?? '',
            mobileNumber: data['MOBILE_NUMBER'] ?? '',
            whatsappNumber: data['WHATSAPP_NUMBER'] ?? '',
            buildingName: data['BUILDING_NAME'] ?? '',
            buildingNumber: data['BUILDING_NUMBER'] ?? '',
            floor: data['FLOOR'] ?? '',
            roomNumber: data['ROOM_NUMBER'] ?? '',
            email: data['EMAIL'] ?? '',
            currentSupplier: data['CURRENT_SUPPLIER'] ?? '',
            weeklyConsumption: data['WEEKLY_CONSUMPTION'] ?? 0,
            currentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? 0,
            bottlePrice: (data['BOTTLE_PRICE'] ?? 0.0).toDouble(),
            numberOfDispensers: data['NUMBER_OF_DISPENSERS'] ?? 0,
            landMark: data['LANDMARK'] ?? '',
            remark: data['REMARK'] ?? '',
            isBachelor: data['IS_BACHELOR'] ?? false,
            isExistingCustomer: data['IS_EXISTING_CUSTOMER'] ?? false,
            doNotDisturb: data['DO_NOT_DISTURB'] ?? false,
            addedDate:
                (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
            buildingLocation: data['BUILDING_LOCATION'] ?? '',
            customerType: data['CUSTOMER_TYPE'] ?? 'Residence Customer',
            status: data['STATUS'] ?? 'ACTIVE',
          ));
        }
        _filterCustomers();
        print('Fetched ${_customersList.length} customers');
      }
    } catch (e) {
      print('Error fetching customers: $e');
      _customersList = [];
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  void _filterCustomers() {
    if (_selectedRegion.isEmpty || _selectedRegion == 'All') {
      // Show all customers when 'All' is selected
      _filteredCustomers = _customersList;
    } else if (_selectedRoute.isNotEmpty) {
      // Filter by both region and route when route is selected
      _filteredCustomers = _customersList
          .where((customer) =>
              customer.region == _selectedRegion &&
              customer.routeNumber == _selectedRoute)
          .toList();
    } else {
      // Filter by region only when no route is selected
      _filteredCustomers = _customersList
          .where((customer) => customer.region == _selectedRegion)
          .toList();
    }

    print(
        'Filtered ${_filteredCustomers.length} customers for region: $_selectedRegion, route: $_selectedRoute');
  }

  void _filterRoutes() {
    if (_selectedRegion.isEmpty || _selectedRegion == 'All') {
      _filteredRoutes = routeDetailsList; // Show all routes
    } else {
      _filteredRoutes = routeDetailsList
          .where((route) => route.region == _selectedRegion)
          .toList();
    }
    print(
        'Filtered ${_filteredRoutes.length} routes for region $_selectedRegion');
  }
}
