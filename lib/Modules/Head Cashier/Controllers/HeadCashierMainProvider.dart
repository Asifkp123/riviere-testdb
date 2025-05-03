import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorpurateCustomerListModel.dart';


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;


  /// lode Details............
  Future<void> loadCurrentUserHeadCashierData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId != null && savedRegionId.isNotEmpty) {
        await getCashiers(savedRegionId);
        await getExecutives(savedRegionId);
        await getRoutes(savedRegionId);
      }
    } catch (e) {
      print("Error loading head cashier data: $e");
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Head cashier fetch function ........

  List<StaffDetailsClass> headCashierList = [];
  List<StaffDetailsClass> filteredList = [];

  String searchText = '';
  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';

  void searchHeadCashier(String text, {bool executeSearch = false}) {
    if (executeSearch) {
      searchText = text.toLowerCase();

      if (searchText.isEmpty) {
        filteredList = List.from(headCashierList);
      } else {
        filteredList = headCashierList.where((staff) =>
        staff.staffName.toLowerCase().contains(searchText) ||
            staff.staffEmployeeId.toLowerCase().contains(searchText) ||
            staff.staffPhoneNumber.toLowerCase().contains(searchText)
        ).toList();
      }

      notifyListeners();

    }
  }

  Future<void> getCashiers(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      headCashierList.clear();
      filteredList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${staffSnapshot.docs.length} head cashiers");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE'] ?? '',
          data['STAFF_LONGITUDE'] ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          addedDate,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
        );


        headCashierList.add(staff);
      }

      filteredList = List.from(headCashierList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error fetching head cashiers: $e");
      notifyListeners();
    }
  }

  /// cashiers details page search ...........

  List<StaffDetailsClass> executivesList = [];
  List<StaffDetailsClass> filteredExecutivesList = [];

  void setSearchMode(bool value,TextEditingController controller) {
    isSearchingExecutive = value;
    if (isSearchingExecutive) {
      filteredExecutivesList = List.from(executivesList);
      clearSalesmen();
    } else {
      filteredRoutesList = List.from(routesList);
      clearSalesmen();
    }
    controller.clear();
    setHasSearched(false);
    setModeSelected(true);
    notifyListeners();
  }
  void clearSalesmen() {
    sectionASalesmanName = '';
    sectionBSalesmanName = '';
    selectedSalesmanSection = "Section A";
    notifyListeners();
  }


  List<RouteDetails> routesList = [];
  List<RouteDetails> filteredRoutesList = [];
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;
  bool isSearchingExecutive = true;
  bool _isModeSelected = false;
  bool get isModeSelected => _isModeSelected;
  String selectedSalesmanSection = "Section A";

  void setHasSearched(bool value) {
    _hasSearched = value;
    notifyListeners();
  }
  void setModeSelected(bool value) {
    _isModeSelected = value;
    notifyListeners();
  }

  Future<void> getExecutives(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      executivesList.clear();
      filteredExecutivesList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${staffSnapshot.docs.length} executives");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          addedDate,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
        );

        executivesList.add(staff);
      }

      filteredExecutivesList = List.from(executivesList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error fetching executives: $e");
      notifyListeners();
    }
  }

  Future<void> getRoutes(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      routesList.clear();
      filteredRoutesList.clear();

      final QuerySnapshot routesSnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${routesSnapshot.docs.length} routes");

      for (var doc in routesSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] != null) {
          if (data['ADDED_DATE'] is Timestamp) {
            Timestamp timestamp = data['ADDED_DATE'] as Timestamp;
            addedDate = timestamp.toDate();
          }
        }

        RouteDetails route = RouteDetails(
          doc.id,
          data['ROUTE_NO'] ?? '',
          data['REGION_NAME'] ?? '',
          data['REGION_ID'] ?? '',
          data['ROUTE_NAME'] ?? '',
          data['ADDED_BY'] ?? '',
          addedDate,
        );

        routesList.add(route);
      }

      filteredRoutesList = List.from(routesList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error fetching routes: $e");
      notifyListeners();
    }
  }


  void searchExecutives(String query) {
    if (query.isEmpty) {
      filteredExecutivesList = List.from(executivesList);
    } else {
      filteredExecutivesList = executivesList.where((executive) {
        return executive.staffName.toLowerCase().contains(query.toLowerCase()) ||
            executive.staffEmployeeId.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void searchRoutes(String query) {
    if (query.isEmpty) {
      filteredRoutesList = List.from(routesList);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredRoutesList = routesList.where((route) {
        return route.routeNo.toLowerCase().contains(lowerQuery) ||
            route.routeName.toLowerCase().contains(lowerQuery);
      }).toList();
    }
    notifyListeners();
  }

  /// get salesMen........

  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';

  Future<void> getSalesmen(String route, String routeId) async {
    try {
      print("Querying with route: $route and routeId: $routeId");


      sectionASalesmanName = '';
      sectionBSalesmanName = '';
      selectedSalesmanSection = "Section A";

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_ROUTE', arrayContains: route)
          .where('SECTION', whereIn: ['Section A', 'Section B'])
          .get();

      print("Query returned ${querySnapshot.docs.length} documents");




      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        List<dynamic> staffRouteIds = data['STAFF_ROUTE_ID'] ?? [];


        if (!staffRouteIds.contains(routeId)) {
          continue;
        }

        print("Document data: ${data['STAFF_NAME']} - ${data['SECTION']}");

        String section = data['SECTION'] ?? '';
        String name = data['STAFF_NAME'] ?? '';

        if (section == 'Section A' && sectionASalesmanName.isEmpty) {
          sectionASalesmanName = name;
          print("Set Section A: $name");
        } else if (section == 'Section B' && sectionBSalesmanName.isEmpty) {
          sectionBSalesmanName = name;
          print("Set Section B: $name");
        }

        if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
          break;
        }
      }

      print("FINAL Section A: '$sectionASalesmanName'");
      print("FINAL Section B: '$sectionBSalesmanName'");
      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
      print('Stack trace: ${StackTrace.current}');
    }
  }

  void switchSalesmanSection() {
    if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
      selectedSalesmanSection =
      selectedSalesmanSection == "Section A" ? "Section B" : "Section A";
      notifyListeners();
    }
  }














  /// fetch corpurate customer list


  List<CorporateCustomerModel> corporatesCustomerModelList=[];
  List<CorporateCustomerModel> filteredCorporateCustomerList=[];





  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end = DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      print("Fetching corporate customers...");
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();

      final snapshot = await db.collection("CUSTOMERS")
          .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
          .where('timestamp', isGreaterThanOrEqualTo: start)
          .where('timestamp', isLessThan: end)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          List<FiveGallonBottleModel> bottleList = [];

          // ✅ Correct handling when FIVE_GALLON_BOTTLE is a Map
          if (map["FIVE_GALLON_BOTTLE"] is Map) {
            var item = map["FIVE_GALLON_BOTTLE"] as Map;

            double parseToDouble(dynamic value) {
              if (value == null) return 0.0;
              if (value is double) return value;
              if (value is int) return value.toDouble();
              if (value is String) return double.tryParse(value) ?? 0.0;
              return 0.0;
            }

            bottleList.add(
              FiveGallonBottleModel(
                parseToDouble(item["DEPOSIT_COUNT"]),
                parseToDouble(item["DEPOSIT_PRICE"]),
                parseToDouble(item["FACILITY_COUNT"]),
                parseToDouble(item["FACILITY_PRICE"]),
                parseToDouble(item["TOTAL_COUNT"]),
                parseToDouble(item["TOTAL_PRICE"]),
              ),
            );
          }

          corporatesCustomerModelList.add(
            CorporateCustomerModel(
              element.id,
              map["CUSTOMER_NAME"]?.toString() ?? '',
              map["CUSTOMER_PHONE"]?.toString() ?? '',
              map["CUSTOMER_CATEGORY"]?.toString() ?? '',
              map["BUILDING_NAME"]?.toString() ?? '',
              map["BUILDING_NUMBER"]?.toString() ?? '',
              bottleList,
            ),
          );
        }
        filteredCorporateCustomerList = corporatesCustomerModelList;
        notifyListeners();
      } else {
        print("No corporate customers found in this date range.");
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
  }


/// search


  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input);
    }).toList();
    notifyListeners();
  }





}