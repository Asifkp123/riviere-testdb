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
  final TextEditingController searchController = TextEditingController();
  List<SupplierModel> _suppliersList = [];
  List<SupplierModel> get suppliersList => _suppliersList;

  List<BuildingsDetails> _buildingsList = [];

  List<BuildingsDetails> _filteredBuildings = [];
  List<BuildingsDetails> get filteredBuildings => _filteredBuildings;
  int? customersCount;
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

  int customerIndex = 0;
  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  List<CustomerDetails> _customersList = [];
  List<int> customersDetail = [];

  List<CustomerDetails> _filteredCustomers = [];
  List<CustomerDetails> get filteredCustomers => _filteredCustomers;
  bool isLoadingCustomers = false;

  List<String> _jobRoles = [];
  List<String> get jobRoles => _jobRoles;

  Future<void> fetchJobRoles() async {
    try {
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();
      _jobRoles.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (data['JOBROLL_TITLE'] != null) {
            _jobRoles.add(data['JOBROLL_TITLE'].toString());
          }
        }
        print('Fetched ${_jobRoles.length} job roles');
      } else {
        print('No job roles found in Firestore');
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching job roles: $e');
      _jobRoles = [];
      notifyListeners();
    }
  }

  List<RegionModel> _regionsList = [];
  List<RegionModel> get regionsList => _regionsList;

  Future<void> fetchRegions() async {
    try {
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        _regionsList.clear();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _regionsList.add(RegionModel(
            doc.id,
            data['REGION_NAME'] ?? '',
          ));
        }
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    }
  }

  List<String> getRegionNames() {
    return _regionsList.map((region) => region.regionName).toList();
  }

  DatabaseFunctionProvider() {
    fetchRegions();
    getRouteDetails();
    getRegionsForAdmin();
    getJobRollForAdmin();
    getLocations(); // Add this line to fetch locations when provider is initialized
    getSuppliers(); // Add this line
    getBuildings(); // Add this line
    getCustomerTypes();
    getCustomers();
    fetchJobRoles();
    _filterCustomers();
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

  String _selectedRegion = 'All';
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
    _selectedRoute = '';
    _selectedLocation = '';
    _filterRoutes();
    _filterLocations();
    _filterBuildings();
    _filterCustomers();
    notifyListeners();
  }

  void updateRoute(String newRoute) {
    _selectedRoute = newRoute;
    _selectedLocation = '';
    _filterLocations();
    _filterBuildings();
    _filterCustomers();
    notifyListeners();
  }

  void updateLocation(String newLocation) {
    _selectedLocation = newLocation;
    _filterBuildings();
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
    if (_selectedRegion.isEmpty || _selectedRoute.isEmpty) {
      return [];
    }

    return _locationsList
        .where((location) =>
            location.regionName == _selectedRegion &&
            location.routeNo == _selectedRoute)
        .map((location) => location.locationName)
        .toList();
  }

  // Optional: Method to get routes for a specific region
  List<String> getRouteNumbersForRegion(String region) {
    if (region.isEmpty) return [];

    if (region == 'All') {
      return routeDetailsList.map((route) => route.routeNo).toList();
    }

    return routeDetailsList
        .where((route) => route.region == region)
        .map((route) => route.routeNo)
        .toList();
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
            data["ROUTE"] ?? '',
            data["LOCATION"] ?? '',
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

    var buildings = _buildingsList
        .where((building) => building.buldingRegion == _selectedRegion)
        .toList();

    if (_selectedRoute.isNotEmpty) {
      buildings = buildings
          .where((building) => building.route == _selectedRoute)
          .toList();
    }

    if (_selectedLocation.isNotEmpty) {
      buildings = buildings
          .where((building) => building.location == _selectedLocation)
          .toList();
    }

    _filteredBuildings = buildings;
  }

  List<String> getBuildingNames() {
    return _filteredBuildings.map((building) => building.buildingName).toList();
  }

  List<String> getBuildingNamesForSelectedLocationRouteAndRegion() {
    if (selectedRegion.isEmpty ||
        selectedRoute.isEmpty ||
        selectedLocation.isEmpty) {
      return [];
    }

    return _buildingsList
        .where((building) =>
            building.buldingRegion == selectedRegion &&
            building.route == selectedRoute &&
            building.location == selectedLocation)
        .map((building) => building.buildingName)
        .toList();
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
    required int requiredBottles,
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
    required String deliveryDay,
    required double currentPrize,
    required double currentWeeklyConsumption,
    required String enquiryId,
    required String addedByName,
    required String addedByPhone,
  }) async {
    try {
      if (_selectedRegion.isEmpty || _selectedRoute.isEmpty) {
        throw Exception('Please select region and route first');
      }

      final String customerId = 'CUST${DateTime.now().millisecondsSinceEpoch}';
      final DateTime now = DateTime.now();

      final Map<String, dynamic> customerData = {
        'CUSTOMER_ID': customerId,
        'NAME': customerName,
        'PHONE': mobileNumber,
        'EMAIL_ID': email,
        'BACHELOR': isBachelor ? "YES" : "NO",
        'EXISTING_CUSTOMER': isExistingCustomer ? "YES" : "NO",
        'SAME_AS_MOBILE': whatsappNumber == mobileNumber,
        'WHATSAPP_NUMBER': whatsappNumber,
        'REGION': _selectedRegion,
        'REGION_ID': _getRegionId(_selectedRegion),
        'ROUTE': _selectedRoute,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'LAND_MARK': landmark,
        'BUILDING_NAME': buildingName,
        'BUILDING_NUMBER': buildingNumber,
        'REQUIRED_BOTTLES': requiredBottles,
        'FLOOR': floor,
        'ROOM_NUMBER': roomNumber,
        'NUMBER_OF_DISPENSER': numberOfDispensers,
        'DND_STATUS': doNotDisturb ? "YES" : "NO",
        'REMARKS': remark,
        'DELIVERY_DAY': deliveryDay,
        'LOCATION': _selectedLocation,
        'BOTTLE_PRIZE': 6.5,
        'CURRENT_WEEKLY_CONSUMPTION': currentWeeklyConsumption,
        'CURRENT_PRIZE': currentPrize,
        'BUILDING_LOCATION': buildingLocation,
        'CURRENT_SUPPLIER': currentSupplier,
        'CUSTOMER_CATEGORY': _selectedCustomerType,
        'ADDED_DATE': now,
        'ADDED_BY_DATE': now,
        'ADDED_ADMIN_TYPE': "ADMIN",
        'ADDED_BY_NAME': addedByName,
        'ADDED_BY_PHONE': addedByPhone,
        'CUSTOMER_STATUS': "ACTIVE",
        'ENQUIRY_ID': enquiryId,
        'ENQUIRY_DATE': now,
      };

      await db.collection('CUSTOMERS').doc(customerId).set(customerData);
      print('Customer added successfully');
    } catch (e) {
      print('Error adding customer: $e');
      rethrow;
    }
  }

  String _getRegionId(String regionName) {
    final region = regionModelList.firstWhere(
      (r) => r.regionName == regionName,
      orElse: () => RegionModel('', ''),
    );
    return region.regionId;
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
            customerId: doc.id, addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '',
            customerName: data['NAME'] ?? '',
            region: data['REGION'] ?? '',
            routeNumber: data['ROUTE'] ?? '', // Changed from ROUTE_NUMBER
            location: data['LOCATION'] ?? '',
            streetName: data['STREET_NAME'] ?? '',
            mainRoad: data['MAIN_ROAD'] ?? '',
            mobileNumber: data['PHONE'] ?? '', // Changed from MOBILE_NUMBER
            whatsappNumber: data['WHATSAPP_NUMBER'] ?? '',
            buildingName: data['BUILDING_NAME'] ?? '',
            buildingNumber: data['BUILDING_NUMBER'] ?? '',
            floor: data['FLOOR'] ?? '',
            roomNumber: data['ROOM_NUMBER'] ?? '',
            email: data['EMAIL_ID'] ?? '', // Changed from EMAIL
            currentSupplier: data['CURRENT_SUPPLIER'] ?? '',
            weeklyConsumption: data['REQUIRED_BOTTLES'] ??
                0, // Changed from WEEKLY_CONSUMPTION
            currentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? 0,
            bottlePrice: (data['BOTTLE_PRIZE'] ?? 0.0)
                .toDouble(), // Changed from BOTTLE_PRICE
            numberOfDispensers: data['NUMBER_OF_DISPENSER'] ??
                0, // Changed from NUMBER_OF_DISPENSERS
            landMark: data['LAND_MARK'] ?? '', // Changed from LANDMARK
            remark: data['REMARKS'] ?? '', // Changed from REMARK
            isBachelor: data['BACHELOR'] == 'YES', // Changed from IS_BACHELOR
            isExistingCustomer: data['EXISTING_CUSTOMER'] ==
                'YES', // Changed from IS_EXISTING_CUSTOMER
            doNotDisturb:
                data['DND_STATUS'] == 'YES', // Changed from DO_NOT_DISTURB
            addedDate:
                (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
            buildingLocation: data['BUILDING_LOCATION'] ?? '',
            customerType:
                data['CUSTOMER_CATEGORY'] ?? '', // Changed from CUSTOMER_TYPE
            status: data['CUSTOMER_STATUS'] ?? 'ACTIVE',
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

  Future<void> deleteCustomer(String customerId) async {
    try {
      // Delete from Firestore
      await db.collection('CUSTOMERS').doc(customerId).delete();

      // Remove from local lists
      _customersList
          .removeWhere((customer) => customer.customerId == customerId);
      _filteredCustomers
          .removeWhere((customer) => customer.customerId == customerId);

      notifyListeners();
    } catch (e) {
      print('Error deleting customer: $e');
      rethrow;
    }
  }

  String _selectedEnquiryBy = '';
  String get selectedEnquiryBy => _selectedEnquiryBy;

  void updateEnquiryBy(String value) {
    _selectedEnquiryBy = value;
    _filterCustomers();
    notifyListeners();
  }

  void _filterCustomers() {
    if (_selectedRegion.isEmpty || _selectedRegion == 'All') {
      _filteredCustomers = List.from(
          _customersList); // Show all customers when 'All' is selected
      return;
    }

    // Start with all customers
    var filtered = _customersList;

    // Filter by region if not 'All'
    if (_selectedRegion != 'All') {
      filtered = filtered
          .where((customer) => customer.region == _selectedRegion)
          .toList();
    }

    // Filter by route if selected
    if (_selectedRoute.isNotEmpty) {
      filtered = filtered
          .where((customer) => customer.routeNumber == _selectedRoute)
          .toList();
    }

    // Filter by ADDED_ADMIN_TYPE if selected
    if (_selectedEnquiryBy.isNotEmpty) {
      String adminType = '';
      switch (_selectedEnquiryBy) {
        case 'Sales Executives':
          adminType = 'SALES_EXECUTIVE';
          break;
        case 'Call Center':
          adminType = 'CUSTOMER_CARE';
          break;
        case 'SalesMan':
          adminType = 'SALESMAN';
          break;
      }

      if (adminType.isNotEmpty) {
        filtered = filtered
            .where((customer) => customer.addedAdminType == adminType)
            .toList();
      }
    }

    _filteredCustomers = filtered;
    print(
        'Filtered ${_filteredCustomers.length} customers for region: $_selectedRegion, route: $_selectedRoute, enquiry by: $_selectedEnquiryBy');
  }

  void _filterRoutes() {
    if (_selectedRegion.isEmpty) {
      _filteredRoutes = [];
    } else if (_selectedRegion == 'All') {
      _filteredRoutes = routeDetailsList;
    } else {
      _filteredRoutes = routeDetailsList
          .where((route) => route.region == _selectedRegion)
          .toList();
    }
    print(
        'Filtered ${_filteredRoutes.length} routes for region $_selectedRegion');
  }

  Future<void> updateCustomer({
    required String customerId,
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
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
  }) async {
    try {
      final Map<String, dynamic> updateData = {
        'NAME': customerName,
        'PHONE': mobileNumber,
        'WHATSAPP_NUMBER': whatsappNumber,
        'EMAIL_ID': email,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'LAND_MARK': landmark,
        'BUILDING_NAME': buildingName,
        'BUILDING_NUMBER': buildingNumber,
        'FLOOR': floor,
        'ROOM_NUMBER': roomNumber,
        'REQUIRED_BOTTLES': weeklyConsumption,
        'NUMBER_OF_DISPENSER': numberOfDispensers,
        'CURRENT_SUPPLIER': currentSupplier,
        'REMARKS': remark,
        'BACHELOR': isBachelor ? "YES" : "NO",
        'EXISTING_CUSTOMER': isExistingCustomer ? "YES" : "NO",
        'DND_STATUS': doNotDisturb ? "YES" : "NO",
        'BUILDING_LOCATION': buildingLocation,
        'LAST_UPDATED': DateTime.now(),
      };

      // Update in Firestore
      await db.collection('CUSTOMERS').doc(customerId).update(updateData);

      // Update in local list
      final index =
          _customersList.indexWhere((c) => c.customerId == customerId);
      if (index != -1) {
        final oldCustomer = _customersList[index];
        _customersList[index] = CustomerDetails(
          customerId: customerId,
          customerName: customerName,
          region: oldCustomer.region,
          routeNumber: oldCustomer.routeNumber,
          location: oldCustomer.location,
          streetName: streetName,
          mainRoad: mainRoad,
          mobileNumber: mobileNumber,
          whatsappNumber: whatsappNumber,
          buildingName: buildingName,
          buildingNumber: buildingNumber,
          floor: floor,
          roomNumber: roomNumber,
          email: email,
          currentSupplier: currentSupplier,
          weeklyConsumption: weeklyConsumption,
          currentWeeklyConsumption: oldCustomer.currentWeeklyConsumption,
          bottlePrice: oldCustomer.bottlePrice,
          numberOfDispensers: numberOfDispensers,
          landMark: landmark,
          remark: remark,
          isBachelor: isBachelor,
          isExistingCustomer: isExistingCustomer,
          doNotDisturb: doNotDisturb,
          addedDate: oldCustomer.addedDate,
          buildingLocation: buildingLocation,
          customerType: oldCustomer.customerType,
          status: oldCustomer.status,
          addedAdminType: oldCustomer.addedAdminType,
        );
      }

      _filterCustomers();
      notifyListeners();
    } catch (e) {
      print('Error updating customer: $e');
      rethrow;
    }
  }

  void searchCustomers(String query) {
    if (query.isEmpty) {
      _filterCustomers(); // Reset to normal filtered list
      return;
    }

    query = query.toLowerCase();
    _filteredCustomers = _customersList.where((customer) {
      return customer.customerName.toLowerCase().contains(query) ||
          customer.customerId.toLowerCase().contains(query) ||
          customer.mobileNumber.toLowerCase().contains(query);
    }).toList();

    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    _filterCustomers(); // Reset filters
    notifyListeners();
  }
}
