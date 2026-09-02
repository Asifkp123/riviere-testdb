import 'package:riviere/Services/firestore_logger.dart';
import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart' as ant;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Cashier(Web)/models/staff.dart';
import '../../Driver/Dialogs/model/modelClass.dart';
import '../../store manager (Web)/modal/damgeReportModel.dart'
    show VehicleDamageModel, CustomerDamageModel;
import '../../store manager (Web)/modal/modalClass.dart';
import '../modals/class.dart';
import '../modals/staffDetails.dart';
import 'authProviderForStoreOperator.dart';
import '../../Salesman/controllers/salesManProvider.dart';
import 'package:flutter/material.dart';

class DbProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  DbProviderForStoreOperator() {
    _initData();
  }

  Future<void> _initData() async {
    await loadSavedStaffDetails();
    await Future.wait([
      getAssignedRoutesForReport(),
      getAllProducts(),
      getAllProductsNameForReport(),
      reloadStockTransferDataLists(),
      getTransferReport(),
      loadProductNames(),
    ]);
    notifyListeners();
  }
  Future<void> resetAllStockValues() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'resetAllStockValues',
    );
    try {
      print("reseting...................... 0");
      final db = FirebaseFirestore.instance;
      QuerySnapshot stocksSnapshot = await db.collection('STOCKS').get();
      session.trackRead('STOCKS', 'query', stocksSnapshot.docs.length);
      WriteBatch batch = db.batch();

      for (QueryDocumentSnapshot doc in stocksSnapshot.docs) {
        Map<String, dynamic> resetData = {
          'TOTAL_FILLED_STOCK': 0,
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
        };

        batch.update(doc.reference, resetData);

        await handleSubCollectionProducts(doc.reference, batch);
      }
      await batch.commit();

      print('stock values 0 reseted...................');
    } catch (e) {
      print('Error: $e');
      throw e;
    } finally {
      session.end();
    }
  }

  Future<void> handleSubCollectionProducts(
      DocumentReference parentDoc, WriteBatch batch) async {
    try {
      QuerySnapshot productsSnapshot =
          await parentDoc.collection('PRODUCTS').get();

      for (QueryDocumentSnapshot productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productResetData = {
          'STOCK': 0,
          'TOTAL_STOCK': 0,
        };

        batch.update(productDoc.reference, productResetData);
      }
    } catch (e) {
      print('Sub collection error: $e');
    }
  }

// for home screen routes ...
  final Map<String, List<RouteModel>> _cachedRoutesByRegion = {};
  Future<List<RouteModel>> getRouteNumbersByRegion(String regionName,
      {bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedRoutesByRegion.containsKey(regionName)) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached routes for region $regionName in DbProviderForStoreOperator");
      return _cachedRoutesByRegion[regionName]!;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteNumbersByRegion',
    );
    try {
      // Try querying by REGION_ID first
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      // If no routes found by ID, try by REGION_NAME
      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await FirebaseFirestore.instance
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionName)
            .get();
      }

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<RouteModel> routes = [];
      for (var doc in querySnapshot.docs) {
        routes
            .add(RouteModel.fromFirestore(doc.data() as Map<String, dynamic>));
      }
      _cachedRoutesByRegion[regionName] = routes;
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    } finally {
      session.end();
    }
  }

  // for stcok transfer route dropdown ...
  List<StaffMember> staffList = [];
  final Map<String, List<StaffMember>> _cachedStaffByRoute = {};
  Future<List<StaffMember>> getDriverAndSalesmanByRoute(String routeName,
      {bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedStaffByRoute.containsKey(routeName)) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached staff for route $routeName in DbProviderForStoreOperator");
      staffList = _cachedStaffByRoute[routeName]!;
      return staffList;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? operatorRegionId = prefs.getString('operatorRegionId');
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverAndSalesmanByRoute',
    );
    try {
      final qs = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ROUTE', arrayContains: routeName.trim())
          .where('STAFF_REGION_ID', isEqualTo: operatorRegionId)
          .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead('STAFF_DETAILS', 'query', qs.docs.length);

      staffList.clear();

      for (final doc in qs.docs) {
        final role = doc['STAFF_JOB_ROLE'] ?? '';
        final name = doc['STAFF_NAME'] ?? '';
        final phone = doc['STAFF_PHONE_NUMBER'] ?? '';

        staffList.add(StaffMember(
          name: name,
          phone: phone,
          role: role,
        ));
      }

      _cachedStaffByRoute[routeName] = List.from(staffList);
      print('Found ${staffList.length} staff members');
      return staffList;
    } catch (e) {
      print('Error: $e');
      return [];
    } finally {
      session.end();
    }
  }

  List<StaffMember> staffListByExecutiveroute = [];

  // Future<void> getDriverAndSalesmanByExecutiveName(String execName) async {
  //   print(' Fetching data for executive: $execName');
  //
  //   try {
  //     staffListByExecutiveroute.clear();
  //     final execSnap = await FirebaseFirestore.instance
  //         .collection('STAFF_DETAILS')
  //         .where('STAFF_NAME', isEqualTo:execName)
  //         .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
  //         .get();
  //
  //     print(' Executive docs found: ${execSnap.docs.length}');
  //
  //     if (execSnap.docs.isEmpty) {
  //       // staffListByExecutiveroute.clear();
  //       print('️ No executive found with name: $execName');
  //       return;
  //     }
  //
  //
  //     final Set<String> execRoutes = {};
  //     for (final doc in execSnap.docs) {
  //       final routeField = doc['STAFF_ROUTE'];
  //       if (routeField is String && routeField.trim().isNotEmpty) {
  //         execRoutes.add(routeField.trim());
  //       } else if (routeField is List) {
  //         execRoutes.addAll(routeField.map((e) => e.toString().trim()));
  //       }
  //     }
  //
  //     print('Extracted routes: $execRoutes');
  //
  //     if (execRoutes.isEmpty) {
  //       // staffListByExecutiveroute.clear();
  //       print(' Executive has no assigned routes.');
  //       return;
  //     }
  //
  //
  //     final qs = await FirebaseFirestore.instance
  //         .collection('STAFF_DETAILS')
  //         .where('STAFF_ROUTE', arrayContainsAny: execRoutes.toList())
  //         .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
  //         .get();
  //
  //     print('Matching staff found: ${qs.docs.length}');
  //
  //
  //     staffListByExecutiveroute.clear();
  //     for (final doc in qs.docs) {
  //       staffListByExecutiveroute.add(StaffMember(
  //         name: doc['STAFF_NAME'] ?? '',
  //         phone: doc['STAFF_PHONE_NUMBER'] ?? '',
  //         role: doc['STAFF_JOB_ROLE'] ?? '',
  //       ));
  //     }
  //
  //     print('Saved ${staffListByExecutiveroute.length} staff for executive: $execName');
  //   } on FirebaseException catch (e, s) {
  //     print('FirebaseException [${e.code}]: ${e.message}');
  //     print(s);
  //   } catch (e, s) {
  //     print('Unexpected error: $e');
  //     print(s);
  //   }
  // }

  Future<void> getDriverAndSalesmanByExecutiveName(String execName) async {
    print(' Fetching data for executive: $execName');

    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverAndSalesmanByExecutiveName',
    );
    try {
      staffListByExecutiveroute.clear();
      final execSnap = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_NAME', isEqualTo: execName)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead('STAFF_DETAILS', 'query', execSnap.docs.length);

      print(' Executive docs found: ${execSnap.docs.length}');

      if (execSnap.docs.isEmpty) {
        print('️ No executive found with name: $execName');
        return;
      }

      final Set<String> execRoutes = {};
      for (final doc in execSnap.docs) {
        final routeField = doc['STAFF_ROUTE'];
        if (routeField is String && routeField.trim().isNotEmpty) {
          execRoutes.add(routeField.trim());
        } else if (routeField is List) {
          execRoutes.addAll(routeField.map((e) => e.toString().trim()));
        }
      }

      print('Extracted routes: $execRoutes');

      if (execRoutes.isEmpty) {
        print(' Executive has no assigned routes.');
        return;
      }

      final qs = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ROUTE', arrayContainsAny: execRoutes.toList())
          .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();
      session.trackRead('STAFF_DETAILS', 'query', qs.docs.length);

      // print('Matching staff found: ${qs.docs.length}');
      final Set<String> uniqueStaffIdentifiers = {};
      staffListByExecutiveroute.clear();

      for (final doc in qs.docs) {
        final staffName = doc['STAFF_NAME'] ?? '';
        final staffRole = doc['STAFF_JOB_ROLE'] ?? '';
        final staffPhone = doc['STAFF_PHONE_NUMBER'] ?? '';

        final staffIdentifier = '$staffName-$staffRole';

        if (uniqueStaffIdentifiers.add(staffIdentifier)) {
          staffListByExecutiveroute.add(StaffMember(
            name: staffName,
            phone: staffPhone,
            role: staffRole,
          ));
        }
      }

      // print('Saved ${staffListByExecutiveroute.length} staff for executive: $execName');
    } on FirebaseException catch (e, s) {
      print('FirebaseException [${e.code}]: ${e.message}');
      print(s);
    } catch (e, s) {
      print('Unexpected error: $e');
      print(s);
    } finally {
      session.end();
    }
  }

  List<String> assignedRoutes = [];

  // Future<void> loadRoutesForRegion(String regionName) async {
  //   assignedRoutes = await getRouteNumbersByRegion(regionName);
  //
  //   if (assignedRoutes.isEmpty) {
  //     assignedRoutes = ['No routes found for your region'];
  //   }
  //
  //   notifyListeners();
  // }
  List<RouteModel> routeModels = [];
  // Future<void> loadRoutesForRegion(String regionName) async {
  //   final List<RouteModel> routeModels = await getRouteNumbersByRegion(regionName);
  //
  //   assignedRoutes = routeModels.map((route) => route.routeNo).toList();
  //
  //   if (assignedRoutes.isEmpty) {
  //     assignedRoutes = ['No routes found for your region'];
  //   }
  //
  //   notifyListeners();
  // }

  Future<void> loadRoutesForRegion(String regionName) async {
    final List<RouteModel> fetchedRoutes =
        await getRouteNumbersByRegion(regionName);

    routeModels = fetchedRoutes;

    assignedRoutes = fetchedRoutes.map((route) => route.routeNo).toList();

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  // get route status ...
  Stream<Map<String, String>> watchRouteStatuses(List<String> routeNumbers) {
    if (routeNumbers.isEmpty) {
      return Stream.value({});
    }

    final now = DateTime.now();
    final firstDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final endDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    return FirebaseFirestore.instance
        .collection("STOCK_TRANSFER")
        .where("ROUTE_NUMBER", whereIn: routeNumbers)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("ADDED_BY_TYPE", whereIn: ['Store Operator', "Store Manager"])
        .snapshots()
        .map((querySnapshot) {
          Map<String, String> statusMap = {};

          for (var doc in querySnapshot.docs) {
            String routeNumber = doc.get("ROUTE_NUMBER") ?? "";
            String status = doc.get("DAILY_CLOSING_STATUS") ?? "";
            statusMap[routeNumber] = status;
          }

          return statusMap;
        });
  }

  Stream<String> getRouteStatus(String nameOrRoute,

      {bool isExecutive = false}) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteStatus',
    );
    try {
      Stream<QuerySnapshot> querySnapshotStream;

      if (isExecutive) {
        querySnapshotStream = FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("SALES_EXECUTIVE_NAME", isEqualTo: nameOrRoute)
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where("ADDED_BY_TYPE",
                whereIn: ['Store Operator', "Store Manager"])
            .orderBy('ADDED_DATE', descending: true)
            .snapshots();
      } else {
        querySnapshotStream = FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: nameOrRoute)
            .where("ADDED_BY_TYPE",
                whereIn: ['Store Operator', "Store Manager"])
            .orderBy('ADDED_DATE', descending: true)
            .snapshots();
      }

      // print("region id................" + currentStaffDetails!.staffRegionId!);

      return querySnapshotStream.asyncMap((querySnapshot) async {
        if (querySnapshot.docs.isNotEmpty) {
          DateTime now = DateTime.now();

          print("Current DateTime for testing: $now");

          for (var doc in querySnapshot.docs) {
            String dailyClosingStatus = doc.get("DAILY_CLOSING_STATUS") ?? "";
            DateTime addedDate = (doc.get("ADDED_DATE") as Timestamp).toDate();

            print("Document ADDED_DATE: $addedDate");
            print("Document DAILY_CLOSING_STATUS: $dailyClosingStatus");

            if (dailyClosingStatus == "Closed") {
              DateTime addedDay =
                  DateTime(addedDate.year, addedDate.month, addedDate.day);
              DateTime expiryTime =
                  addedDay.add(const Duration(days: 1, hours: 6));

              print("Added Day (date only): $addedDay");
              print("Expiry Time (next day 6 AM): $expiryTime");
              print(
                  "Is current time before expiry? ${now.isBefore(expiryTime)}");

              if (now.isBefore(expiryTime)) {
                print("Returning: $dailyClosingStatus");
                return dailyClosingStatus;
              } else {
                print("Expiry time passed, continuing to next document...");
              }
            } else {
              if (dailyClosingStatus.isNotEmpty) {
                print("Returning non-closed status: $dailyClosingStatus");
                return dailyClosingStatus;
              }
            }
          }
        }
        if (!isExecutive) {
          QuerySnapshot arraySnapshot = await FirebaseFirestore.instance
              .collection("STOCK_TRANSFER")
              .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
              .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: nameOrRoute)
              .where("ADDED_BY_TYPE",
                  whereIn: ['Store Operator', "Store Manager"])
              .orderBy('ADDED_DATE', descending: true)
              .get();
          session.trackRead('STOCK_TRANSFER', 'query', arraySnapshot.docs.length);

          if (arraySnapshot.docs.isNotEmpty) {
            DateTime now = DateTime.now();

            // TEST PURPOSE - same as above
            // DateTime now = DateTime(2025, 6, 24, 5, 59);
            // DateTime now = DateTime(2025, 6, 24, 6, 1);

            for (var doc in arraySnapshot.docs) {
              String dailyClosingStatus = doc.get("DAILY_CLOSING_STATUS") ?? "";
              DateTime addedDate =
                  (doc.get("ADDED_DATE") as Timestamp).toDate();

              if (dailyClosingStatus == "Closed") {
                DateTime addedDay =
                    DateTime(addedDate.year, addedDate.month, addedDate.day);
                DateTime expiryTime =
                    addedDay.add(const Duration(days: 1, hours: 6));

                if (now.isBefore(expiryTime)) {
                  return dailyClosingStatus;
                }
              } else {
                if (dailyClosingStatus.isNotEmpty) {
                  return dailyClosingStatus;
                }
              }
            }
          }
        }

        // print("No valid status found, returning empty string");
        return "";
      }).handleError((e) {
        print("Error getting route status: $e");
        return "";
      });
    } catch (e) {
      print("Error setting up route status stream: $e");
      return Stream.value("");
    } finally {
      session.end();
    }
  }

  Future<void> clearFirebaseCache() async {
    await FirebaseFirestore.instance.terminate();
    await FirebaseFirestore.instance.clearPersistence();
  }

  List<String> routeNames = [];

  //  dropdown visibility handling.........

  String _selectedRoute = '';
  bool _isRouteSelected = false;
  String selectedRouteId = '';
  bool get isRouteSelected => isRouteSelected;
  String get selectedRouteIdFor => selectedRouteId;
  String get selectedRoute => _selectedRoute;

  void setSelectedRoute(String route, String routeId) {
    print("Setting route: $route, routeId: $routeId");
    _selectedRoute = route;
    selectedRouteId = routeId;
    _isRouteSelected = true;

    notifyListeners();
  }

  String _selected = '';

  String get selectedForStock => _selected;

  void selectType(String value) {
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;

    var matchingRoutes = routeModels.where((route) => route.routeNo == value);

    if (matchingRoutes.isNotEmpty) {
      RouteModel foundRoute = matchingRoutes.first;
      selectedRouteId = foundRoute.routeId;
      print("Route found: ${foundRoute.routeNo}, ID: ${foundRoute.routeId}");
    } else {
      print("Route not found in routeModels: $value");
      print("Available routes: ${routeModels.map((r) => r.routeNo).toList()}");
      selectedRouteId = '';
    }

    notifyListeners();
  }

  bool isRoutesLoading = false;
  bool hasSetDefaultRoute = false;

  // salesExecutive dropdown......

  // void selectExecutive(String name) {
  //   _selectedExecutive = name;
  //
  //   selectedExecutiveForStock = name;
  //   if (name.isNotEmpty && currentStaffDetails != null) {
  //     String region = currentStaffDetails!.staffRegion;
  //     List<StaffDetailsClass> executives = regionSalesExecutives[region] ?? [];
  //
  //     _selectedExecutiveDetails = executives.firstWhere(
  //           (exec) => exec.staffName == name,
  //       orElse: () => null as StaffDetailsClass,
  //     );
  //   } else {
  //     _selectedExecutiveDetails = null;
  //   }
  //
  //   notifyListeners();
  // }
  void selectExecutive(String name) {
    print("Selecting executive: $name");

    _selectedExecutive = '';
    _selectedExecutiveDetails = null;

    _selectedExecutive = name;
    selectedExecutiveForStock = name;

    if (name.isNotEmpty && currentStaffDetails != null) {
      String region = currentStaffDetails!.staffRegion;
      List<StaffDetailsClass> executives = regionSalesExecutives[region] ?? [];

      try {
        _selectedExecutiveDetails = executives.firstWhere(
          (exec) => exec.staffName == name,
          orElse: () => throw StateError('Executive not found'),
        );
        print("Executive details found for: $name");
      } catch (e) {
        print("Executive details not found for: $name");
        _selectedExecutiveDetails = null;
      }
    }

    notifyListeners();
    print("Executive selection completed: $_selectedExecutive");
  }
  //  dropdown visibility handling....

  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;

  bool get isDropdownVisible => _isDropdownVisible;

  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  void ensureDropdownVisible() {
    _isDropdownVisible = true;
    notifyListeners();
  }

  // selection staff type..........

  String _staffType = "Route";
  String _selectedExecutive = '';
  StaffDetailsClass? _selectedExecutiveDetails;

  String get staffType => _staffType;

  String get selectedExecutive => _selectedExecutive;

  StaffDetailsClass? get selectedExecutiveDetails => _selectedExecutiveDetails;
  TextEditingController routeController = TextEditingController();

  void selectStaffType(String value) {
    _staffType = value;
    _selected = '';
    routeController.clear();
    _selectedRoute = '';
    _selectedExecutive = '';
    _selectedExecutiveDetails = null;
    notifyListeners();
  }

  String _currentRouteNumber = "";

  String get currentRouteNumber => _currentRouteNumber;

  void setCurrentRouteNumber(String routeNumber) {
    _currentRouteNumber = routeNumber;
    notifyListeners();
  }

  // get Products............

  List<LoadedClass> loadingList = [];
  List<UnloadedClass> unloadedList = [];
  List<ProductClass> fiveGallonDamageList = [];

  Future<void> reloadStockTransferDataLists() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'reloadStockTransferDataLists',
    );
    try {
      loadingList.clear();

      unloadedList.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'doc', productData.size);

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();

        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          subCategoryId: productMap['SUB_CATEGORY_ID'] ?? '',
          subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
          productImage: productMap['PRODUCT_IMAGE'] ?? '',
          quantity: 0,
          itemCode: productMap['ITEM_CODE'] ?? '',
        );

        UnloadedClass unloadedProduct = UnloadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          subCategoryId: productMap['SUB_CATEGORY_ID'] ?? '',
          subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
          productImage: productMap['PRODUCT_IMAGE'] ?? '',
          quantity: 0,
          itemCode: productMap['ITEM_CODE'] ?? '',
        );

        loadingList.add(loadedProduct);
        unloadedList.add(unloadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    } finally {
      session.end();
    }
  }

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];

  List<ProductClass> filledFiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];

  Future<void> fetchFiveGallonBottles() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFiveGallonBottles',
    );
    try {
      final snapshot = await db.collection('PRODUCTS').get();
      session.trackRead('PRODUCTS', 'query', snapshot.docs.length);

      final allProducts = snapshot.docs.map((doc) {
        return ProductClass.fromFirestore(doc.data());
      }).toList();

      filledFiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("filled") &&
              product.productCategoryName.toLowerCase().contains("five gallon"))
          .toList();

      emptyFiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("empty") &&
              product.productCategoryName.toLowerCase().contains("five gallon"))
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching bottles: $e");
    } finally {
      session.end();
    }
  }

  Future<void> getAllProducts({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        (accessoriesList.isNotEmpty ||
            petBottlesList.isNotEmpty ||
            filledFiveGallonList.isNotEmpty ||
            emptyFiveGallonList.isNotEmpty)) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached products in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProducts',
    );
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      loadingList.clear();
      unloadedList.clear();
      filledFiveGallonList.clear();
      emptyFiveGallonList.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'doc', productData.size);
      // print("Total Products: ${productData.docs.length}");

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();

          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);

          switch (productMap['PRODUCT_CATEGORY_NAME']) {
            case 'Accessories':
            case 'Others':
              ProductClass accessoryProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap["DOC_ID"] ?? "",
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
              );
              accessoriesList.add(accessoryProduct);

              break;

            case 'Pet Bottles':
              ProductClass petBottleProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap["DOC_ID"] ?? "",
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
              );
              petBottlesList.add(petBottleProduct);

              break;

            case 'Five Gallon Bottle':
              ProductClass fiveGallonProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap["DOC_ID"] ?? "",
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
              );

              break;
            case 'Five Gallon Filled Damage Bottle':
              ProductClass damageProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
                productMap["DOC_ID"] ?? "",
                productMap['PRODUCT_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_NAME'] ?? '',
                productMap['PRODUCT_CATEGORY_ID'] ?? '',
                productMap['PRODUCT_IMAGE'] ?? '',
                productMap['PRODUCT_DESCRIPTION'] ?? '',
                productMap['ADDED_BY'] ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
                productMap['ADDED_TIME'] != null
                    ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                    : DateTime.now(),
                regionalPrices,
              );
              fiveGallonDamageList.add(damageProduct);
              break;
          }
        }
      }
      fetchFiveGallonBottles();
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    } finally {
      session.end();
    }
  }

  Map<String, RegionPrice> _extractRegionalPrices(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["REGIONAL_PRICES"] ?? {};
    Map<String, RegionPrice> regionalPrices = {};

    for (String regionName in regionsMap.keys) {
      var regionData = regionsMap[regionName];
      if (regionData is Map) {
        regionalPrices[regionName] = RegionPrice(
          price: _extractDouble(regionData, "PRICE"),
          offerPrice: _extractDouble(regionData, "OFFER_PRICE"),
          offPrice: _extractDouble(regionData, "OFF_PRICE"),
        );
      }
    }
    return regionalPrices;
  }

  double _extractDouble(Map<dynamic, dynamic> data, String key) {
    var value = data[key];
    if (value is double) {
      return value;
    } else if (value is num) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  // Temporarily Store Stock Details.. then continue click time pass the data......

  StockTransferClass _stockTransferData = StockTransferClass();
  StockTransferClass _stockTransferDataForRoute = StockTransferClass();

  StockTransferClass get stockTransferData => _stockTransferData;

  StockTransferClass? get stockTransferDataForRoute =>
      _stockTransferDataForRoute;

  void updateStockTransferData(StockTransferClass data) {
    _stockTransferData = data;

    notifyListeners();
  }

  // check driver Approve for daily closing button ....
  bool isApprovedByNull = true;
  Map<String, dynamic>? transferData;

  Future<void> checkApprovedByStatus(String searchValue,
      {bool isExecutive = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkApprovedByStatus',
    );
    try {
      if (isExecutive) {
        print("Checking approval status for executive: $searchValue");
      } else {
        print("Checking approval status for route number: $searchValue");
      }

      QuerySnapshot querySnapshot;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      if (isExecutive) {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: searchValue)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();
        session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.docs.length);
      } else {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .where("TRANSFER_TO_ROUTE_ID", isEqualTo: searchValue)
            .get();
        session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.docs.length);
      }

      if (querySnapshot.docs.isNotEmpty) {
        bool isDriverApproved = false;
        for (var snapshot in querySnapshot.docs) {
          Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
          transferData = data;

          if (data.containsKey('APPROVED_USER_TYPE') &&
              data['APPROVED_USER_TYPE'] == 'Driver') {
            isDriverApproved = true;
            break;
          }
        }

        isApprovedByNull = isDriverApproved;
      } else {
        if (isExecutive) {
          print("No document found for executive: $searchValue");
        } else {
          print("No document found with ROUTE_NUMBER: $searchValue");
        }
        isApprovedByNull = false;
        transferData = null;
      }
      notifyListeners();
    } catch (e) {
      print("Error checking approval status: $e");
      isApprovedByNull = false;
      transferData = null;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  // Add StockTransfer................
  bool isLoadingStock = false;
  Future<void> addStockTranferStoreOperator() async {
    print("Adding stock transfer for staff type: $staffType");
    if (selectedRoute.isEmpty && selectedExecutive.isEmpty) {
      print("ERROR: No route selected!");
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'addStockTranferStoreOperator',
    );
    try {
      DateTime getLocalTime() {
        final now = DateTime.now();
        return now.subtract(now.timeZoneOffset);
      }

      isLoadingStock = true;
      notifyListeners();

      String currentRoute = selectedRoute;

      // Generate unique IDs
      String LdocumentId = DateTime.now()
          .add(Duration(milliseconds: 5))
          .millisecondsSinceEpoch
          .toString();
      String UdocumentId = DateTime.now()
          .add(Duration(milliseconds: 6))
          .millisecondsSinceEpoch
          .toString();
      String loadedTransferId = DateTime.now()
          .add(Duration(milliseconds: 1))
          .millisecondsSinceEpoch
          .toString();
      String unloadedTransferId = DateTime.now()
          .add(Duration(milliseconds: 2))
          .millisecondsSinceEpoch
          .toString();
      String commonId = DateTime.now()
          .add(Duration(milliseconds: 3))
          .millisecondsSinceEpoch
          .toString();
      String stocksDocumentId = (staffType == 'Sales Executive')
          ? _selectedExecutiveDetails?.staffId ?? ''
          : selectedRouteId;
      List<Map<String, dynamic>> loadedProducts = [];
      List<Map<String, dynamic>> unloadedProducts = [];
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      print("Saving: $addedDate");

      DateTime fromMs = DateTime.fromMillisecondsSinceEpoch(
          ts.millisecondsSinceEpoch,
          isUtc: true);
      print("UTC time: $fromMs");
      if (stockTransferData?.otherProducts != null) {
        Map<String, dynamic> otherProducts =
            stockTransferData!.otherProducts as Map<String, dynamic>;

        if (otherProducts.containsKey('LOADED')) {
          List<dynamic> loadedOthersFromUI =
              otherProducts['LOADED'] as List<dynamic>;
          for (var product in loadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              var productData = {
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'LOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              };

              if (product['remark'] != null &&
                  product['remark'].toString().isNotEmpty) {
                productData['remark'] = product['remark'].toString();
              }

              loadedProducts.add(productData);
            }
          }
        }

        if (otherProducts.containsKey('UNLOADED')) {
          List<dynamic> unloadedOthersFromUI =
              otherProducts['UNLOADED'] as List<dynamic>;
          for (var product in unloadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              var productData = {
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'UNLOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              };

              if (product['remark'] != null &&
                  product['remark'].toString().isNotEmpty) {
                productData['remark'] = product['remark'].toString();
              }

              unloadedProducts.add(productData);
            } else if (product['productCategory'] == 'Service') {
              var productData = {
                'productName': product['productName'],
                'productCategory': 'Service',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'UNLOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              };

              unloadedProducts.add(productData);
            } else if (product['productCategory'] ==
                    'Five Gallon Filled Damage Bottle' ||
                product['productCategory'] == 'Empty Gallon Damage Bottle') {
              var productData = {
                'productName': product['productName'],
                'productCategory': product['productCategory'],
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'UNLOADED',
                'transferId': '',
                'ITEM_CODE': product['ITEM_CODE'] ?? '',
              };

              if (product['productName'] == 'Others' &&
                  product['remark'] != null &&
                  product['remark'].toString().isNotEmpty) {
                productData['remark'] = product['remark'].toString();
              }

              unloadedProducts.add(productData);
            }
          }
        }
      }

      List<LoadedClass> loadedProductsWithQuantity = loadingList
          .where((product) =>
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0 &&
              !(product.productCategory?.toLowerCase() == "others" ||
                  product.subCategoryName?.toLowerCase() == "others" ||
                  (product.productCategory?.toLowerCase() == "accessories" &&
                      product.subCategoryName?.toLowerCase() == "others")))
          .toList();

      List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
          .where((product) =>
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0 &&
              !(product.productCategory?.toLowerCase() == "others" ||
                  product.subCategoryName?.toLowerCase() == "others" ||
                  (product.productCategory?.toLowerCase() == "accessories" &&
                      product.subCategoryName?.toLowerCase() == "others")))
          .toList();

      for (var product in loadedProductsWithQuantity) {
        var productData = {
          'productName': product.productName,
          'productCategory': product.productCategory ?? '',
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId': '',
          'ITEM_CODE': product.itemCode,
        };
        loadedProducts.add(productData);
      }

      for (var product in unloadedProductsWithQuantity) {
        var productData = {
          'productName': product.productName,
          'productCategory': product.productCategory ?? '',
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'UNLOADED',
          'transferId': '',
          'ITEM_CODE': product.itemCode,
        };

        unloadedProducts.add(productData);
      }

      bool hasFiveGallonLoaded = (loadingFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(loadingFiveGallonBottleController.text) != null &&
              int.parse(loadingFiveGallonBottleController.text) > 0) ||
          (loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(loadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(loadedEmptyFiveGallonBottleController.text) > 0);

      bool hasFiveGallonUnloaded = (unloadedFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(unloadedFiveGallonBottleController.text) != null &&
              int.parse(unloadedFiveGallonBottleController.text) > 0) ||
          (unloadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(unloadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(unloadedEmptyFiveGallonBottleController.text) > 0);

      bool hasLoadedItems = loadedProducts.isNotEmpty || hasFiveGallonLoaded;
      bool hasUnloadedItems =
          unloadedProducts.isNotEmpty || hasFiveGallonUnloaded;

      String transferId = (hasLoadedItems && hasUnloadedItems)
          ? commonId
          : (hasLoadedItems ? loadedTransferId : unloadedTransferId);

      for (var product in loadedProducts) {
        product['transferId'] = transferId;
      }
      for (var product in unloadedProducts) {
        product['transferId'] = transferId;
      }
      String sentOperatorId = currentStaffDetails?.staffId ?? '';
      WriteBatch batch = db.batch();

      if (hasLoadedItems) {
        DocumentReference loadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(LdocumentId);
        final now = DateTime.now();
        String timeString =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} "
            "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";

// String → DateTime → Timestamp
        DateTime parsedDate = DateTime.parse(timeString);
        Timestamp finalTimestamp = Timestamp.fromDate(parsedDate);
        var loadedData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": LdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
              int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonList.isNotEmpty
              ? filledFiveGallonList.first.productId
              : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE": filledFiveGallonList.isNotEmpty
              ? filledFiveGallonList.first.itemCode
              : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_NAME": currentStaffDetails?.staffName,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          // "ADDED_DATE": FieldValue.serverTimestamp(),
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
        };
        print(finalTimestamp);
        print("timeString111");

        if (staffType == 'Sales Executive') {
          loadedData["SALES_EXECUTIVE_NAME"] = selectedExecutive;
          loadedData["TRANSFER_TO_EXECUTIVE_ID"] =
              _selectedExecutiveDetails?.staffId ?? '';
        } else {
          loadedData["TRANSFER_TO_ROUTE_NUMBER"] = currentRoute;
          loadedData["TRANSFER_TO_ROUTE_ID"] = selectedRouteId;
        }

        batch.set(loadedTransferRef, loadedData);
        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
        }
        if (sentOperatorId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(sentOperatorId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
        }
      }

      if (hasUnloadedItems) {
        DocumentReference unloadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(UdocumentId);

        var unloadedData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
          "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
                  (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) >
                      0 ||
                  (int.tryParse(loadedEmptyFiveGallonBottleController.text) ??
                          0) >
                      0)
              ? commonId
              : unloadedTransferId,
          "ID": UdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
              int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonList.isNotEmpty
              ? filledFiveGallonList.first.productId
              : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE": filledFiveGallonList.isNotEmpty
              ? filledFiveGallonList.first.itemCode
              : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "OTHER_PRODUCTS": unloadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "ADDED_DATE_NORMAL_TIME": DateTime.now(),
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
        };

        if (staffType == 'Sales Executive') {
          unloadedData["SALES_EXECUTIVE_NAME"] = selectedExecutive;
          unloadedData["TRANSFER_TO_EXECUTIVE_ID"] =
              _selectedExecutiveDetails?.staffId ?? '';
        } else {
          unloadedData["TRANSFER_TO_ROUTE_NUMBER"] = currentRoute;
          unloadedData["TRANSFER_TO_ROUTE_ID"] = selectedRouteId;
        }
        batch.set(unloadedTransferRef, unloadedData);
        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(UdocumentId);

          batch.set(stocksRef, unloadedData);
        }
        if (sentOperatorId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(sentOperatorId)
              .collection("STOCK_TRANSFER")
              .doc(UdocumentId);

          batch.set(stocksRef, unloadedData);
        }
      }

      try {
        await batch.commit();
        if (hasUnloadedItems) {
          print("Unloaded stock transfer added with ID: $UdocumentId");
          await linkDamageItemsToTransfer(
            transferId: transferId,
            transferTo: staffType,
            executiveId: staffType == 'Sales Executive'
                ? (_selectedExecutiveDetails?.staffId ?? '')
                : null,
            routeNumber: staffType == 'Route' ? currentRoute : null,
            regionId: currentStaffDetails?.staffRegionId,
          );
          print("Linked damage items to unloaded transfer ID: $UdocumentId");
        }
        if (staffType == 'Sales Executive') {
          await pendingStatusAddExe(
              _selectedExecutiveDetails?.staffId ?? '', selectedExecutive);
        } else {
          await pendingStatusAddRoute(selectedRouteId, currentRoute);
        }

        if (_selectedExecutiveDetails == null ||
            _selectedExecutiveDetails!.staffId.isEmpty) {
          if (selectedRouteId != null && selectedRouteId.isNotEmpty) {
            await statusSetting(routeId: selectedRouteId);
          }
        } else {
          await statusSetting(executiveId: _selectedExecutiveDetails!.staffId);
        }

        String savedStaffType = _staffType;
        await resetSelections();
        _staffType = savedStaffType;
        clearControllers();

        isLoadingStock = false;
        notifyListeners();
      } catch (e) {
        print("Batch write error: $e");
        isLoadingStock = false;
        notifyListeners();
      }
    } catch (e) {
      print(" Route stock transfer unexpected error: $e");
      isLoadingStock = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> linkDamageItemsToTransfer({
    required String transferId,
    required String transferTo,
    String? executiveId,
    String? routeNumber,
    String? regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'linkDamageItemsToTransfer',
    );
    try {
      print(" Starting damage link process...");
      print("TRANSFER_ID: $transferId");
      print("TRANSFER_TO: $transferTo");

      final now = DateTime.now();
      final startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Query damageQuery = FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('UNLOADED', isEqualTo: 'NO');

      if (transferTo == 'Sales Executive') {
        if (executiveId == null || executiveId.isEmpty) {
          print("ERROR: Executive ID is required");
          return;
        }
        damageQuery = damageQuery.where('ADDED_BY', isEqualTo: executiveId);
        print("Searching damage for Executive: $executiveId");
      } else {
        if (routeNumber == null || routeNumber.isEmpty) {
          print(" ERROR: Route number is required");
          return;
        }
        if (regionId == null || regionId.isEmpty) {
          print(" ERROR: Region ID is required");
          return;
        }

        damageQuery = damageQuery.where('REGION_ID', isEqualTo: regionId);

        print("Searching damage for Route: $routeNumber, Region: $regionId");
      }

      final damageSnapshot = await damageQuery.get();

      if (damageSnapshot.docs.isEmpty) {
        print("No matching damage documents found");
        return;
      }

      print(" Found ${damageSnapshot.docs.length} damage document(s)");

      List<QueryDocumentSnapshot> filteredDocs = [];

      if (transferTo == 'Route') {
        for (final doc in damageSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final routeNumbers = data['ROUTE_NUMBER'] as List<dynamic>?;

          if (routeNumbers != null && routeNumbers.contains(routeNumber)) {
            filteredDocs.add(doc);
            print("Matched route number: ${doc.id}");
          }
        }
      } else {
        filteredDocs = damageSnapshot.docs;
      }

      if (filteredDocs.isEmpty) {
        print("No damage documents after route number filtering");
        return;
      }

      WriteBatch damageBatch = FirebaseFirestore.instance.batch();
      int updateCount = 0;

      for (final damageDoc in filteredDocs) {
        damageBatch.set(
          damageDoc.reference,
          {'TRANSFER_ID': transferId},
          SetOptions(merge: true),
        );
        updateCount++;
        print("Linked damage doc ${damageDoc.id} → TRANSFER_ID: $transferId");
      }

      if (updateCount > 0) {
        await damageBatch.commit();
        print(
            "Successfully linked $updateCount damage document(s) to TRANSFER_ID: $transferId");
      }
    } catch (e) {
      print("Error linking damage items to transfer: $e");
    } finally {
      session.end();
    }
  }

  Future<void> resetSelections() async {
    print(
        "Resetting all selections: executive=$_selectedExecutive, route=$_selectedRoute");

    // Clear all selection variables
    _selectedRoute = '';
    selectedRouteId = '';
    _isRouteSelected = false;
    _selected = '';
    _selectedExecutive = '';
    _selectedExecutiveDetails = null;
    _staffType = 'Route';
    selectedExecutiveForStock = '';

    routeController.clear();

    notifyListeners();

    await Future.delayed(Duration(milliseconds: 10));

    print("After reset: executive=$_selectedExecutive, route=$_selectedRoute");
  }

  Future<void> resetSelectionsExe() async {
    print(
        "Resetting all selections: executive=$_selectedExecutive, route=$_selectedRoute");
    _selectedExecutive = '';
    _selectedExecutiveDetails = null;
    notifyListeners();

    await Future.delayed(Duration(milliseconds: 10));

    print("After reset: executive=$_selectedExecutive, route=$_selectedRoute");
  }

  void clearControllers() {
    loadingList.forEach((product) => product.controller.clear());
    unloadedList.forEach((product) => product.controller.clear());
    unloadedList.forEach((product) => product.additionalController?.clear());

    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();

    // _selectedRoute = '';
    // selectedRouteId = '';
    // _selectedExecutive = '';
    // _selectedExecutiveDetails = null;
    // routeController?.clear();

    if (stockTransferData != null) {
      _stockTransferData = StockTransferClass(
        fiveGallonBottle: 0,
        emptyFiveGallonBottle: 0,
        unloadedFiveGallonBottle: 0,
        unloadedEmptyFiveGallonBottle: 0,
        otherProducts: {'LOADED': [], 'UNLOADED': []},
      );
    }

    // Also clear any expansion states for Others section
    // If you have expansion tracking for "Other" items, reset them here
    // For example:
    // clearItemExpansion("Other", sectionType: "loaded");
    // clearItemExpansion("Other", sectionType: "unloaded");

    // Notify listeners to refresh UI
    notifyListeners();
  }

  String formatDateClose(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    } else if (timestamp is String) {
      try {
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ');
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('dd/MM/yy').format(date);
      } catch (e) {
        return timestamp.split(' ').first;
      }
    }
    return 'No Date';
  }

  String formatTimeClose(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    } else if (timestamp is String) {
      try {
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ');
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('hh:mm a').format(date);
      } catch (e) {
        List<String> parts = timestamp.split('  ');
        if (parts.length > 1) return parts.last;
        return timestamp;
      }
    }
    return 'No Time';
  }

  // get salesExecutive Stock Detaila......................

  List<Map<String, dynamic>> petBottlesBalanceList = [];
  List<Map<String, dynamic>> accessoriesBalanceList = [];
  List<LoadedClass> petBottlesBalanceListUI = [];
  List<LoadedClass> accessoriesBalanceListUI = [];
  Map<String, dynamic> _originalLoadedData = {};
  Map<String, dynamic> _originalUnloadedData = {};

  Map<String, dynamic> get originalLoadedData => _originalLoadedData;

  Map<String, dynamic> get originalUnloadedData => _originalUnloadedData;

  Future<void> getStockTransferForExecutive(String executiveName) async {
    try {
      _stockTransferData = StockTransferClass(
        fiveGallonBottle: 0,
        emptyFiveGallonBottle: 0,
        unloadedFiveGallonBottle: 0,
        unloadedEmptyFiveGallonBottle: 0,
      );
      isLoading = true;
      print("Starting to fetch data for executive: $executiveName");

      fiveGallonLoadingListt.clear();
      fiveGallonUnloadingListt.clear();
      petBottlesLoadingList.clear();
      petBottlesUnloadingList.clear();
      accessoriesLoadingList.clear();
      accessoriesUnloadingList.clear();
      petBottlesBalanceList.clear();
      accessoriesBalanceList.clear();
      petBottlesBalanceListUI.clear();
      accessoriesBalanceListUI.clear();
      notifyListeners();

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      var querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("SALES_EXECUTIVE_NAME", isEqualTo: executiveName)
          .get();

      print("Query returned ${querySnapshot.docs.length} documents");

      if (querySnapshot.docs.isEmpty) {
        print("No stock transfer data found for executive: $executiveName");
        isLoading = false;
        notifyListeners();
        return;
      }

      int totalFiveGallon = 0;
      int totalEmptyFiveGallon = 0;
      int totalUnloadedFiveGallon = 0;
      int totalUnloadedEmptyFiveGallon = 0;

      Map<String, int> petBottleLoaded = {};
      Map<String, int> accessoriesLoaded = {};
      Map<String, int> petBottleUnloaded = {};
      Map<String, int> accessoriesUnloaded = {};

      // Process each document
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;
        String transferId = docData["TRANSFER_ID"] ?? "";
        String transferType = docData["TRANSFER_TYPE"] ?? "";

        // Process five gallon bottles
        if (transferType == "LOADED") {
          int loadedFiveGallon =
              int.tryParse(docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ??
                  0;
          int loadedEmptyFiveGallon =
              int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;

          totalFiveGallon += loadedFiveGallon;
          totalEmptyFiveGallon += loadedEmptyFiveGallon;

          // Add to UI lists
          if (loadedFiveGallon > 0) {
            fiveGallonLoadingListt.add({
              'productName': "Five Gallon Bottle",
              'quantity': loadedFiveGallon,
              'transferType': 'LOADED',
              'transferId': transferId
            });
          }

          if (loadedEmptyFiveGallon > 0) {
            fiveGallonLoadingListt.add({
              'productName': "Empty Five Gallon",
              'quantity': loadedEmptyFiveGallon,
              'transferType': 'LOADED',
              'isEmpty': true,
              'transferId': transferId
            });
          }

          // Process PET bottles and accessories for LOADED
          var otherProducts = docData["OTHER_PRODUCTS"];
          if (otherProducts is List) {
            for (var product in otherProducts) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";
                String productName = product["productName"] ?? "";
                int quantity = product["quantity"] ?? 0;

                if (category.toLowerCase() == "pet bottles") {
                  // Add to loaded pet bottles map
                  petBottleLoaded[productName] =
                      (petBottleLoaded[productName] ?? 0) + quantity;

                  // Add to UI loading list
                  loadingList.add(LoadedClass(
                      productId: product["productId"] ?? "",
                      productName: productName,
                      productCategory: "Pet Bottles",
                      quantity: quantity,
                      transferType: "LOADED",
                      itemCode: product["ITEM_CODE"] ?? "",
                      transferId: transferId));

                  // Add to pet bottles loading list
                  petBottlesLoadingList.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId,
                    'itemCode': product["ITEM_CODE"] ?? "",
                  });
                } else if (category.toLowerCase() == "accessories") {
                  // Add to loaded accessories map
                  accessoriesLoaded[productName] =
                      (accessoriesLoaded[productName] ?? 0) + quantity;

                  // Add to UI loading list
                  loadingList.add(LoadedClass(
                      productId: product["productId"] ?? "",
                      productName: productName,
                      productCategory: "Accessories",
                      quantity: quantity,
                      transferType: "LOADED",
                      itemCode: product["ITEM_CODE"] ?? "",
                      transferId: transferId));

                  // Add to accessories loading list
                  accessoriesLoadingList.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId,
                    'itemCode': product["ITEM_CODE"] ?? "",
                  });
                }
              }
            }
          }
        } else if (transferType == "UNLOADED") {
          int unloadedFiveGallon =
              int.tryParse(docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ??
                  0;
          int unloadedEmptyFiveGallon =
              int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;

          totalUnloadedFiveGallon += unloadedFiveGallon;
          totalUnloadedEmptyFiveGallon += unloadedEmptyFiveGallon;

          // Add to UI lists
          if (unloadedFiveGallon > 0) {
            fiveGallonUnloadingListt.add({
              'productName': "Five Gallon Bottle",
              'quantity': unloadedFiveGallon,
              'transferType': 'UNLOADED',
              'transferId': transferId
            });
          }

          if (unloadedEmptyFiveGallon > 0) {
            fiveGallonUnloadingListt.add({
              'productName': "Empty Five Gallon",
              'quantity': unloadedEmptyFiveGallon,
              'transferType': 'UNLOADED',
              'isEmpty': true,
              'transferId': transferId
            });
          }

          // Process accessories and PET bottles for UNLOADED
          var otherProducts = docData["OTHER_PRODUCTS"];
          if (otherProducts is List) {
            for (var product in otherProducts) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";
                String productName = product["productName"] ?? "";
                int quantity = product["quantity"] ?? 0;

                if (category.toLowerCase() == "pet bottles") {
                  // FIXED: Add unloaded quantities for PET bottles (using positive values)
                  petBottleUnloaded[productName] =
                      (petBottleUnloaded[productName] ?? 0) + quantity;

                  // Check if product already exists in unloading list
                  var existingProductIndex = petBottlesUnloadingList
                      .indexWhere((item) => item['productName'] == productName);

                  if (existingProductIndex == -1) {
                    // If product doesn't exist, add to unloading list
                    petBottlesUnloadingList.add({
                      'productId': product["productId"] ?? "",
                      'productName': productName,
                      'quantity': quantity,
                      'transferType': 'UNLOADED',
                      'transferId': transferId
                    });

                    unloadedList.add(UnloadedClass(
                        productId: product["productId"] ?? "",
                        productName: productName,
                        productCategory: "Pet Bottles",
                        quantity: quantity,
                        transferType: "UNLOADED",
                        itemCode: product["ITEM_CODE"] ?? "",
                        transferId: transferId));
                  } else {
                    // FIXED: If product exists, add its quantity
                    petBottlesUnloadingList[existingProductIndex]['quantity'] +=
                        quantity;

                    // Update UI unloaded list
                    for (var i = 0; i < unloadedList.length; i++) {
                      if (unloadedList[i].productName == productName) {
                        unloadedList[i].quantity += quantity;
                        break;
                      }
                    }
                  }
                } else if (category.toLowerCase() == "accessories") {
                  // FIXED: Add unloaded quantities for accessories (using positive values)
                  accessoriesUnloaded[productName] =
                      (accessoriesUnloaded[productName] ?? 0) + quantity;

                  // Check if product already exists in unloading list
                  var existingProductIndex = accessoriesUnloadingList
                      .indexWhere((item) => item['productName'] == productName);

                  if (existingProductIndex == -1) {
                    // If product doesn't exist, add to unloading list
                    accessoriesUnloadingList.add({
                      'productId': product["productId"] ?? "",
                      'productName': productName,
                      'quantity': quantity,
                      'transferType': 'UNLOADED',
                      'transferId': transferId
                    });

                    unloadedList.add(UnloadedClass(
                        productId: product["productId"] ?? "",
                        productName: productName,
                        productCategory: "Accessories",
                        quantity: quantity,
                        transferType: "UNLOADED",
                        itemCode: product["ITEM_CODE"] ?? "",
                        transferId: transferId));
                  } else {
                    // FIXED: If product exists, add its quantity
                    accessoriesUnloadingList[existingProductIndex]
                        ['quantity'] += quantity;

                    // Update UI unloaded list
                    for (var i = 0; i < unloadedList.length; i++) {
                      if (unloadedList[i].productName == productName) {
                        unloadedList[i].quantity += quantity;
                        break;
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

      // Calculate balances for PET bottles
      petBottleLoaded.forEach((productName, loadedQuantity) {
        int unloadedQuantity = petBottleUnloaded[productName] ?? 0;
        int balance = loadedQuantity - unloadedQuantity;

        if (balance > 0) {
          // Find product ID from one of the loaded items
          String productId = "";
          String itemCode = "";
          for (var item in petBottlesLoadingList) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
              itemCode = item['itemCode'] ?? "";
              break;
            }
          }

          petBottlesBalanceList.add({
            'productId': productId,
            'productName': productName,
            'quantity': balance,
          });

          petBottlesBalanceListUI.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Pet Bottles",
              quantity: balance,
              itemCode: itemCode,
              transferType: "BALANCE"));
        }
      });

      // Calculate balances for accessories
      accessoriesLoaded.forEach((productName, loadedQuantity) {
        int unloadedQuantity = accessoriesUnloaded[productName] ?? 0;
        int balance = loadedQuantity - unloadedQuantity;

        if (balance > 0) {
          // Find product ID from one of the loaded items
          String productId = "";
          String itemCode = "";
          for (var item in accessoriesLoadingList) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
              itemCode = item['itemCode'] ?? "";
              break;
            }
          }

          accessoriesBalanceList.add({
            'productId': productId,
            'productName': productName,
            'quantity': balance,
          });

          accessoriesBalanceListUI.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Accessories",
              quantity: balance,
              itemCode: itemCode,
              transferType: "BALANCE"));
        }
      });

      // Set stock transfer data with totals
      _stockTransferData = StockTransferClass(
        fiveGallonBottle: totalFiveGallon,
        emptyFiveGallonBottle: totalEmptyFiveGallon,
        unloadedFiveGallonBottle: totalUnloadedFiveGallon,
        unloadedEmptyFiveGallonBottle: totalUnloadedEmptyFiveGallon,
      );

      // Store original data for reference
      _originalLoadedData = {
        'fiveGallon': totalFiveGallon,
        'emptyFiveGallon': totalEmptyFiveGallon,
        'petBottles': petBottlesLoadingList,
        'accessories': accessoriesLoadingList
      };

      _originalUnloadedData = {
        'fiveGallon': totalUnloadedFiveGallon,
        'emptyFiveGallon': totalUnloadedEmptyFiveGallon,
        'petBottles': petBottlesUnloadingList,
        'accessories': accessoriesUnloadingList
      };

      // Set view mode based on available data
      if (petBottlesBalanceListUI.isNotEmpty ||
          accessoriesBalanceListUI.isNotEmpty) {
        setViewMode(loaded: false, unloaded: false, balance: true);
      } else if (petBottlesLoadingList.isNotEmpty ||
          accessoriesLoadingList.isNotEmpty) {
        setViewMode(loaded: true, unloaded: false, balance: false);
      } else if (petBottlesUnloadingList.isNotEmpty ||
          accessoriesUnloadingList.isNotEmpty) {
        setViewMode(loaded: false, unloaded: true, balance: false);
      } else {
        setViewMode(loaded: true, unloaded: false, balance: false);
      }

      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      isLoading = false;
      notifyListeners();
      print("Error getting stock transfers for executive $executiveName: $e");
      print("Stack trace: $stackTrace");
    }
  }

  // hiding........
  bool showLoaded = true;
  bool showUnloaded = false;
  bool showBalance = false;
  bool dataInitialized = false;

  void setDataInitialized(bool value) {
    dataInitialized = value;
    notifyListeners();
  }

  void setViewMode(
      {required bool loaded, required bool unloaded, required bool balance}) {
    showLoaded = loaded;
    showUnloaded = unloaded;
    showBalance = balance;
    notifyListeners();
  }

  Future<void> updateRouteStatus(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateRouteStatus',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      print(
          "Starting update for route: $routeNumber, region: $operatorRegionId");
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int documentsFound = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("REGION_ID", isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.docs.length);

      print(
          "Found ${querySnapshot.docs.length} documents for route: $routeNumber, region: $operatorRegionId");

      if (querySnapshot.docs.isNotEmpty) {
        for (DocumentSnapshot doc in querySnapshot.docs) {
          // Fix: Use doc.data() to access field values
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String transferId = data['TRANSFER_ID'] ?? 'Unknown';

          print("Updating document with TRANSFER_ID: $transferId");
          batch.update(
            doc.reference,
            {
              "DAILY_CLOSING_STATUS": "Closed",
              "DAILY_CLOSING_UPDATED_BY_DATE": Timestamp.now(),
              "DAILY_CLOSING_UPDATED_BY_TYPE":
                  currentStaffDetails?.staffJobRole ?? '',
              "DAILY_CLOSING_UPDATED_BY_NAME":
                  currentStaffDetails?.staffName ?? '',
            },
          );
          documentsFound++;
        }
      } else {
        print(
            "No documents found for route: $routeNumber, region: $operatorRegionId");
      }

      if (documentsFound > 0) {
        await batch.commit();
        print(
            "Batch update completed successfully for $documentsFound documents");
      } else {
        print("ℹNo documents to update, skipping batch commit");
      }

      notifyListeners();
    } catch (e) {
      print("Error updating executive status: $e");
      throw e;
    } finally {
      session.end();
    }
  }

  Future<void> updateExecutiveStatus(
    String executiverid,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateExecutiveStatus',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      print(
          "Starting update for route: $executiverid, region: $operatorRegionId");
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int documentsFound = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("SALES_EXECUTIVE_NAME", isEqualTo: executiverid)
          // .where("TRANSFER_STATUS", isEqualTo: 'Approved')
          .where("REGION_ID", isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.docs.length);

      print(
          "Found ${querySnapshot.docs.length} documents for executive: $executiverid, region: $operatorRegionId");

      if (querySnapshot.docs.isNotEmpty) {
        for (DocumentSnapshot doc in querySnapshot.docs) {
          print("Updating document with TRANSFER_ID: ${doc['TRANSFER_ID']}");
          batch.update(
            doc.reference,
            {
              "DAILY_CLOSING_STATUS": "Closed",
              "DAILY_CLOSING_UPDATED_BY_DATE": Timestamp.now(),
              "DAILY_CLOSING_UPDATED_BY_TYPE":
                  currentStaffDetails?.staffJobRole ?? '',
            },
          );
          documentsFound++;
        }
      } else {
        print(
            "No documents found for executive: $executiverid, region: $operatorRegionId");
      }

      if (documentsFound > 0) {
        await batch.commit();
        print(
            "Batch update completed successfully for $documentsFound documents");
      } else {
        print("ℹNo documents to update, skipping batch commit");
      }

      notifyListeners();
    } catch (e) {
      print("Error updating executive status: $e");
      throw e;
    } finally {
      session.end();
    }
  }

  List<Map<String, dynamic>> fiveGallonLoadingListt = [];
  List<Map<String, dynamic>> fiveGallonUnloadingListt = [];
  List<Map<String, dynamic>> petBottlesLoadingListt = [];
  List<Map<String, dynamic>> petBottlesUnloadingListt = [];
  List<Map<String, dynamic>> accessoriesLoadingListt = [];
  List<Map<String, dynamic>> accessoriesUnloadingListt = [];
  List<String> _transferIds = [];

  void updateLists({
    required List<Map<String, dynamic>> fiveGallonLoadingList,
    required List<Map<String, dynamic>> fiveGallonUnloadingList,
    required List<Map<String, dynamic>> petBottlesLoadingList,
    required List<Map<String, dynamic>> petBottlesUnloadingList,
    required List<Map<String, dynamic>> accessoriesLoadingList,
    required List<Map<String, dynamic>> accessoriesUnloadingList,
  }) {
    this.fiveGallonLoadingListt =
        List<Map<String, dynamic>>.from(fiveGallonLoadingList);
    this.fiveGallonUnloadingListt =
        List<Map<String, dynamic>>.from(fiveGallonUnloadingList);

    this.petBottlesLoadingListt =
        List<Map<String, dynamic>>.from(petBottlesLoadingList);
    this.petBottlesUnloadingListt =
        List<Map<String, dynamic>>.from(petBottlesUnloadingList);
    this.accessoriesLoadingListt =
        List<Map<String, dynamic>>.from(accessoriesLoadingList);
    this.accessoriesUnloadingListt =
        List<Map<String, dynamic>>.from(accessoriesUnloadingList);

    _originalLoadedData = {
      'fiveGallon': _calculateTotalFiveGallon(this.fiveGallonLoadingListt),
      'emptyFiveGallon':
          _calculateTotalEmptyFiveGallon(this.fiveGallonLoadingListt),
      'petBottles': this.petBottlesLoadingListt,
      'accessories': this.accessoriesLoadingListt
    };

    _originalUnloadedData = {
      'fiveGallon': _calculateTotalFiveGallon(this.fiveGallonUnloadingListt),
      'emptyFiveGallon':
          _calculateTotalEmptyFiveGallon(this.fiveGallonUnloadingListt),
      'petBottles': this.petBottlesUnloadingListt,
      'accessories': this.accessoriesUnloadingListt
    };

    // Make sure to notify listeners
    notifyListeners();
  }

  int _calculateTotalFiveGallon(List<Map<String, dynamic>> list) {
    for (var item in list) {
      if (item['productName'] == "Five Gallon Bottle") {
        return item['quantity'] ?? 0;
      }
    }
    return 0;
  }

  int _calculateTotalEmptyFiveGallon(List<Map<String, dynamic>> list) {
    for (var item in list) {
      if (item['productName'] == "Empty Five Gallon") {
        return item['quantity'] ?? 0;
      }
    }
    return 0;
  }

  List<String> getAllTransferIdsss() {
    return _transferIds;
  }

  // Add a method to get a list of all unique transfer IDs
  List<String> getAllTransferIds() {
    Set<String> transferIds = {};

    // Collect all transfer IDs from all lists
    for (var item in petBottlesLoadingListt) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in petBottlesUnloadingListt) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesLoadingListt) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesUnloadingListt) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    print("Found ${transferIds.length} unique transfer IDs: $transferIds");
    return transferIds.toList();
  }

  // get Route Stock Detaila......................

  List<Map<String, dynamic>> petBottlesBalanceListForRoute = [];
  List<Map<String, dynamic>> accessoriesBalanceListForRoute = [];
  List<LoadedClass> petBottlesBalanceListUIForRoute = [];
  List<LoadedClass> accessoriesBalanceListUIForRoute = [];
  Map<String, dynamic> _originalLoadedDataForRoute = {};
  Map<String, dynamic> _originalUnloadedDataForRoute = {};

  Map<String, dynamic> get originalLoadedDataForRoute =>
      _originalLoadedDataForRoute;

  Map<String, dynamic> get originalUnloadedDataForRoute =>
      _originalUnloadedDataForRoute;
  List<LoadedClass> routeLoadingList = [];
  List<UnloadedClass> routeUnloadedList = [];

  Future<void> getStockTransferForRouteStockFromStocks(
      String routeNumber, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferForRouteStockFromStocks',
    );  
    try {
      _stockTransferDataForRoute = StockTransferClass(
        fiveGallonBottle: 0,
        emptyFiveGallonBottle: 0,
        unloadedFiveGallonBottle: 0,
        unloadedEmptyFiveGallonBottle: 0,
      );

      isLoading = true;
      // print("Starting to fetch data from STOCKS collection for route: $routeNumber");

      // Clear all lists
      routeLoadingList.clear();
      routeUnloadedList.clear();
      fiveGallonLoadingListForRoute.clear();
      fiveGallonUnloadingListForRoute.clear();
      petBottlesLoadingListForRoute.clear();
      petBottlesUnloadingListForRoute.clear();
      accessoriesLoadingListForRoute.clear();
      accessoriesUnloadingListForRoute.clear();
      petBottlesBalanceListForRoute.clear();
      accessoriesBalanceListForRoute.clear();
      petBottlesBalanceListUIForRoute.clear();
      accessoriesBalanceListUIForRoute.clear();

      notifyListeners();

      var querySnapshot = await db
          .collection("STOCKS")
          .where("ROUTE", arrayContains: routeNumber)
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead('STOCKS', 'query', querySnapshot.docs.length);

      // print("Query returned ${querySnapshot.docs.length} documents from STOCKS");

      if (querySnapshot.docs.isEmpty) {
        // print("No stock data found for route: $routeNumber");
        isLoading = false;
        notifyListeners();
        return;
      }

      int totalFiveGallon = 0;
      int totalEmptyFiveGallon = 0;

      Map<String, int> petBottleStocks = {};
      Map<String, int> accessoriesStocks = {};
      Map<String, String> productIds = {}; // To store product IDs
      Map<String, String> productItemCodes = {}; // To store product item codes

      // Process each document
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;

        // DEBUG: Print document ID and data
        // print("Processing document ID: ${doc.id}");
        // print("Document data keys: ${docData.keys.toList()}");

        // Get five gallon bottle stocks
        int filledFiveGallon = docData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        int emptyFiveGallon = docData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        // print("Filled Five Gallon: $filledFiveGallon, Empty Five Gallon: $emptyFiveGallon");

        totalFiveGallon += filledFiveGallon;
        totalEmptyFiveGallon += emptyFiveGallon;

        // Add five gallon bottles to loading list
        if (filledFiveGallon > 0) {
          fiveGallonLoadingListForRoute.add({
            'productName': "Five Gallon Bottle",
            'quantity': filledFiveGallon,
            'transferType': 'LOADED',
            'transferId': doc.id
          });
        }

        if (emptyFiveGallon > 0) {
          fiveGallonLoadingListForRoute.add({
            'productName': "Empty Five Gallon",
            'quantity': emptyFiveGallon,
            'transferType': 'LOADED',
            'isEmpty': true,
            'transferId': doc.id
          });
        }

        // TRY DIFFERENT APPROACHES FOR SUBCOLLECTION ACCESS
        // print("Attempting to fetch PRODUCTS subcollection for doc: ${doc.id}");

        try {
          // Method 1: Direct subcollection query
          var productsSnapshot = await db
              .collection("STOCKS")
              .doc(doc.id)
              .collection("PRODUCTS")
              .get();

          // print("Method 1 - Products subcollection has ${productsSnapshot.docs.length} products");

          if (productsSnapshot.docs.isEmpty) {
            // print("No products found in subcollection for doc: ${doc.id}");

            // Method 2: Try alternative collection structure
            try {
              var alternativeSnapshot = await db
                  .collection("STOCKS")
                  .doc(doc.id)
                  .collection("PRODUCTS") // lowercase
                  .get();

              // print("Method 2 - Alternative products collection has ${alternativeSnapshot.docs.length} products");
              productsSnapshot = alternativeSnapshot;
            } catch (e) {
              print("Method 2 failed: $e");
            }
          }

          // Process each product
          for (var productDoc in productsSnapshot.docs) {
            Map<String, dynamic> productData =
                productDoc.data() as Map<String, dynamic>;

            // print("Product data: $productData");

            String productName =
                productData["NAME"] ?? productData["PRODUCT_NAME"] ?? "";
            String productCategory = productData["PRODUCT_CATEGORY_NAME"] ??
                productData["CATEGORY"] ??
                "";
            String productId =
                productData["PRODUCT_ID"] ?? productData["ID"] ?? "";
            int stock = productData["STOCK"] ?? productData["QUANTITY"] ?? 0;
            String itemCode = productData["ITEM_CODE"] ?? productData["itemCode"] ?? "";

            // print("Processing product: $productName, Category: $productCategory, Stock: $stock");

            // Store product ID for later use
            if (productName.isNotEmpty) {
              productIds[productName] = productId;
              productItemCodes[productName] = itemCode;
            }

            if (stock > 0) {
              if (productCategory.toLowerCase().contains("pet") ||
                  productCategory.toLowerCase().contains("bottle")) {
                // Add to pet bottles map
                petBottleStocks[productName] =
                    (petBottleStocks[productName] ?? 0) + stock;

                // Add to UI loading list
                routeLoadingList.add(LoadedClass(
                    productId: productId,
                    productName: productName,
                    productCategory: "Pet Bottles",
                    quantity: stock,
                    transferType: "LOADED",
                    itemCode: itemCode,
                    transferId: doc.id));

                // Add to pet bottles loading list
                petBottlesLoadingListForRoute.add({
                  'productId': productId,
                  'productName': productName,
                  'quantity': stock,
                  'transferType': 'LOADED',
                  'transferId': doc.id,
                  'itemCode': itemCode,
                });
              } else if (productCategory
                      .toLowerCase()
                      .contains("accessories") ||
                  productCategory.toLowerCase().contains("dispenser") ||
                  productCategory.toLowerCase().contains("pump") ||
                  productCategory.toLowerCase().contains("stand")) {
                // Add to accessories map
                accessoriesStocks[productName] =
                    (accessoriesStocks[productName] ?? 0) + stock;

                // Add to UI loading list
                routeLoadingList.add(LoadedClass(
                    productId: productId,
                    productName: productName,
                    productCategory: "Accessories",
                    quantity: stock,
                    transferType: "LOADED",
                    itemCode: itemCode,
                    transferId: doc.id));

                // Add to accessories loading list
                accessoriesLoadingListForRoute.add({
                  'productId': productId,
                  'productName': productName,
                  'quantity': stock,
                  'transferType': 'LOADED',
                  'transferId': doc.id,
                  'itemCode': itemCode,
                });
              } else {
                // Handle "Others" category
                accessoriesStocks[productName] =
                    (accessoriesStocks[productName] ?? 0) + stock;

                routeLoadingList.add(LoadedClass(
                    productId: productId,
                    productName: productName,
                    productCategory: "Others",
                    quantity: stock,
                    transferType: "LOADED",
                    itemCode: itemCode,
                    transferId: doc.id));

                accessoriesLoadingListForRoute.add({
                  'productId': productId,
                  'productName': productName,
                  'quantity': stock,
                  'transferType': 'LOADED',
                  'transferId': doc.id,
                  'itemCode': itemCode,
                });
              }
            }
          }
        } catch (e) {
          print("Error fetching products for doc ${doc.id}: $e");

          // FALLBACK: Check if products are stored directly in the document
          if (docData.containsKey("PRODUCTS") && docData["PRODUCTS"] is List) {
            List<dynamic> products = docData["PRODUCTS"];
            print("Found ${products.length} products in document field");

            for (var product in products) {
              if (product is Map<String, dynamic>) {
                String productName =
                    product["NAME"] ?? product["PRODUCT_NAME"] ?? "";
                String productCategory = product["PRODUCT_CATEGORY_NAME"] ??
                    product["CATEGORY"] ??
                    "";
                String productId = product["PRODUCT_ID"] ?? product["ID"] ?? "";
                int stock = product["STOCK"] ?? product["QUANTITY"] ?? 0;

                if (productName.isNotEmpty && stock > 0) {
                  productIds[productName] = productId;

                  // Process same as above...
                  if (productCategory.toLowerCase().contains("pet") ||
                      productCategory.toLowerCase().contains("bottle")) {
                    petBottleStocks[productName] =
                        (petBottleStocks[productName] ?? 0) + stock;
                    // Add to lists...
                  } else if (productCategory
                      .toLowerCase()
                      .contains("accessories")) {
                    accessoriesStocks[productName] =
                        (accessoriesStocks[productName] ?? 0) + stock;
                    // Add to lists...
                  }
                }
              }
            }
          }
        }
      }

      // print("Total Five Gallon: $totalFiveGallon");
      // print("Total Empty Five Gallon: $totalEmptyFiveGallon");
      // print("Pet Bottle Stocks: $petBottleStocks");
      // print("Accessories Stocks: $accessoriesStocks");

      // Create balance lists
      petBottleStocks.forEach((productName, stock) {
        if (stock > 0) {
          String productId = productIds[productName] ?? "";
          String itemCode = productItemCodes[productName] ?? "";

          petBottlesBalanceListForRoute.add({
            'productId': productId,
            'productName': productName,
            'quantity': stock,
          });

          petBottlesBalanceListUIForRoute.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Pet Bottles",
              quantity: stock,
              itemCode: itemCode,
              transferType: "BALANCE"));
        }
      });

      accessoriesStocks.forEach((productName, stock) {
        if (stock > 0) {
          String productId = productIds[productName] ?? "";
          String itemCode = productItemCodes[productName] ?? "";

          accessoriesBalanceListForRoute.add({
            'productId': productId,
            'productName': productName,
            'quantity': stock,
          });

          accessoriesBalanceListUIForRoute.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Accessories",
              quantity: stock,
              itemCode: itemCode,
              transferType: "BALANCE"));
        }
      });

      // Set stock transfer data
      _stockTransferDataForRoute = StockTransferClass(
        fiveGallonBottle: totalFiveGallon,
        emptyFiveGallonBottle: totalEmptyFiveGallon,
        unloadedFiveGallonBottle: 0,
        unloadedEmptyFiveGallonBottle: 0,
      );

      // Set original loaded data
      _originalLoadedDataForRoute = {
        'fiveGallon': totalFiveGallon,
        'emptyFiveGallon': totalEmptyFiveGallon,
        'petBottles': petBottlesLoadingListForRoute,
        'accessories': accessoriesLoadingListForRoute
      };

      // Set view mode based on available data
      if (petBottlesBalanceListUIForRoute.isNotEmpty ||
          accessoriesBalanceListUIForRoute.isNotEmpty ||
          totalFiveGallon > 0 ||
          totalEmptyFiveGallon > 0) {
        setViewModeForRoute(loaded: false, unloaded: false, balance: true);
      } else if (petBottlesLoadingListForRoute.isNotEmpty ||
          accessoriesLoadingListForRoute.isNotEmpty ||
          totalFiveGallon > 0 ||
          totalEmptyFiveGallon > 0) {
        setViewModeForRoute(loaded: true, unloaded: false, balance: false);
      } else {
        setViewModeForRoute(loaded: true, unloaded: false, balance: false);
      }

      // print("Final loading lists sizes:");
      // print("Pet Bottles Loading: ${petBottlesLoadingListForRoute.length}");
      // print("Accessories Loading: ${accessoriesLoadingListForRoute.length}");
      // print("Five Gallon Loading: ${fiveGallonLoadingListForRoute.length}");

      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      isLoading = false;
      notifyListeners();
      print("Error getting stock data for route $routeNumber: $e");
      print("Stack trace: $stackTrace");
    } finally {
      session.end();
    }
  }

  bool showLoadedForRoute = true;
  bool showUnloadedForRoute = false;
  bool showBalanceForRoute = false;
  bool dataInitializedForRoute = false;

  void setDataInitializedForRoute(bool value) {
    dataInitializedForRoute = value;
  }

  void setViewModeForRoute(
      {required bool loaded, required bool unloaded, required bool balance}) {
    showLoadedForRoute = loaded;
    showUnloadedForRoute = unloaded;
    showBalanceForRoute = balance;
    notifyListeners();
  }

// for passing the route loaded and unloaded to dailyClosing page....
  List<Map<String, dynamic>> fiveGallonLoadingListForRoute = [];
  List<Map<String, dynamic>> fiveGallonUnloadingListForRoute = [];
  List<Map<String, dynamic>> petBottlesLoadingListForRoute = [];
  List<Map<String, dynamic>> petBottlesUnloadingListForRoute = [];
  List<Map<String, dynamic>> accessoriesLoadingListForRoute = [];
  List<Map<String, dynamic>> accessoriesUnloadingListForRoute = [];
  List<String> _transferIdsForRoute = [];

  // Add this method to your DbProviderForStoreOperator class
  void updateListsForRoute({
    required List<Map<String, dynamic>> fiveGallonLoadingList,
    required List<Map<String, dynamic>> fiveGallonUnloadingList,
    required List<Map<String, dynamic>> petBottlesLoadingList,
    required List<Map<String, dynamic>> petBottlesUnloadingList,
    required List<Map<String, dynamic>> accessoriesLoadingList,
    required List<Map<String, dynamic>> accessoriesUnloadingList,
  }) {
    this.fiveGallonLoadingListForRoute = fiveGallonLoadingList;
    this.fiveGallonUnloadingListForRoute = fiveGallonUnloadingList;
    this.petBottlesLoadingListForRoute = petBottlesLoadingList;
    this.petBottlesUnloadingListForRoute = petBottlesUnloadingList;
    this.accessoriesLoadingListForRoute = accessoriesLoadingList;
    this.accessoriesUnloadingListForRoute = accessoriesUnloadingList;

    _originalLoadedDataForRoute = {
      'fiveGallon': _calculateTotalFiveGallonForRoute(fiveGallonLoadingList),
      'emptyFiveGallon':
          _calculateTotalEmptyFiveGallonForRoute(fiveGallonLoadingList),
      'petBottles': petBottlesLoadingList,
      'accessories': accessoriesLoadingList
    };

    _originalUnloadedDataForRoute = {
      'fiveGallon': _calculateTotalFiveGallonForRoute(fiveGallonUnloadingList),
      'emptyFiveGallon':
          _calculateTotalEmptyFiveGallonForRoute(fiveGallonUnloadingList),
      'petBottles': petBottlesUnloadingList,
      'accessories': accessoriesUnloadingList
    };

    notifyListeners();
  }

  int _calculateTotalFiveGallonForRoute(List<Map<String, dynamic>> list) {
    for (var item in list) {
      if (item['productName'] == "Five Gallon Bottle") {
        return item['quantity'] ?? 0;
      }
    }
    return 0;
  }

  int _calculateTotalEmptyFiveGallonForRoute(List<Map<String, dynamic>> list) {
    for (var item in list) {
      if (item['productName'] == "Empty Five Gallon") {
        return item['quantity'] ?? 0;
      }
    }
    return 0;
  }

  ///////////////

  // calculation for route closing page click time ...........

  List<Map<String, dynamic>> calculateTotalStockForDailyClosingRoute(
      List<Map<String, dynamic>> loadingList,
      List<Map<String, dynamic>> unloadingList) {
    // Create a map to store total quantities with unique identifier
    Map<String, Map<String, dynamic>> totalQuantityMap = {};

    // First, collect all unique product names from both lists
    Set<String> allProducts = {
      ...loadingList.map((item) => item['productName'].toString()),
      ...unloadingList.map((item) => item['productName'].toString())
    };

    // Process each unique product
    for (String productName in allProducts) {
      // Calculate total loaded quantity with UNIQUE transaction tracking
      int loadedQuantity = loadingList
          .where((item) => item['productName'].toString() == productName)
          .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
          .fold<int>(0, (prev, quantity) => prev + quantity);

      // Calculate total unloaded quantity with UNIQUE transaction tracking
      int unloadedQuantity = unloadingList
          .where((item) => item['productName'].toString() == productName)
          .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
          .fold<int>(0, (prev, quantity) => prev + quantity);

      // Calculate final quantity
      int finalQuantity = (loadedQuantity - unloadedQuantity).abs();

      // Add to map, ensuring all products are included
      totalQuantityMap[productName] = {
        'productName': productName,
        'quantity': finalQuantity,
        'loadedQuantity': loadedQuantity,
        'unloadedQuantity': unloadedQuantity
      };
    }

    // Convert to list, including zero and negative quantities
    return totalQuantityMap.values
        .map((value) => Map<String, dynamic>.from(value))
        .toList();
  }

  // calculation for closing page executive ...........

  List<Map<String, dynamic>> calculateTotalStockForDailyClosingExecutive(
      List<Map<String, dynamic>> loadingList,
      List<Map<String, dynamic>> unloadingList) {
    // Create a map to store total quantities with unique identifier
    Map<String, Map<String, dynamic>> totalQuantityMap = {};

    // First, collect all unique product names from both lists
    Set<String> allProducts = {
      ...loadingList.map((item) => item['productName'].toString()),
      ...unloadingList.map((item) => item['productName'].toString())
    };

    // Process each unique product
    for (String productName in allProducts) {
      // Calculate total loaded quantity with UNIQUE transaction tracking
      int loadedQuantity = loadingList
          .where((item) => item['productName'].toString() == productName)
          .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
          .fold<int>(0, (prev, quantity) => prev + quantity);

      // Calculate total unloaded quantity with UNIQUE transaction tracking
      int unloadedQuantity = unloadingList
          .where((item) => item['productName'].toString() == productName)
          .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
          .fold<int>(0, (prev, quantity) => prev + quantity);

      // Calculate final quantity
      int finalQuantity = loadedQuantity - unloadedQuantity;

      // Add to map, ensuring all products are included
      totalQuantityMap[productName] = {
        'productName': productName,
        'quantity': finalQuantity,
        'loadedQuantity': loadedQuantity,
        'unloadedQuantity': unloadedQuantity
      };
    }

    // Convert to list, including zero and negative quantities
    return totalQuantityMap.values
        .map((value) => Map<String, dynamic>.from(value))
        .toList();
  }

  // Add a method to get a list of all unique transfer IDs
  List<String> getAllTransferIdsForRoute() {
    Set<String> transferIds = {};

    // Collect all transfer IDs from all lists
    for (var item in petBottlesLoadingListForRoute) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in petBottlesUnloadingListForRoute) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesLoadingListForRoute) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesUnloadingListForRoute) {
      if (item.containsKey("transferId") &&
          item["transferId"] != null &&
          item["transferId"] != "") {
        transferIds.add(item["transferId"]);
      }
    }

    print("Found ${transferIds.length} unique transfer IDs: $transferIds");
    return transferIds.toList();
  }

  Future<void> getProductsForTransfer(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getProductsForTransfer',
    );
    try {
      // Clear existing lists
      petBottlesLoadingList.clear();
      accessoriesLoadingList.clear();
      petBottlesUnloadingList.clear();
      accessoriesUnloadingList.clear();

      // Query loaded products
      final loadedProductsSnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .doc(transferId)
          .collection("LOADED_PRODUCTS")
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', loadedProductsSnapshot.size);

      for (var doc in loadedProductsSnapshot.docs) {
        final data = doc.data();
        final category = data['PRODUCT_CATEGORY'] ?? '';

        Map<String, dynamic> productMap = {
          "productId": data['PRODUCT_ID'] ?? '',
          "productName": data['PRODUCT_NAME'] ?? '',
          "productImage": data['PRODUCT_IMAGE'] ?? '',
          "quantity": data['QUANTITY'] ?? 0,
          "productCategory": category,
        };

        if (category == "Pet Bottles") {
          petBottlesLoadingList.add(productMap);
        } else if (category == "Accessories") {
          accessoriesLoadingList.add(productMap);
        }
      }

      // Query unloaded products
      final unloadedProductsSnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .doc(transferId)
          .collection("UNLOADED_PRODUCTS")
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', unloadedProductsSnapshot.size);

      for (var doc in unloadedProductsSnapshot.docs) {
        final data = doc.data();
        final category = data['PRODUCT_CATEGORY'] ?? '';

        Map<String, dynamic> productMap = {
          "productId": data['PRODUCT_ID'] ?? '',
          "productName": data['PRODUCT_NAME'] ?? '',
          "productImage": data['PRODUCT_IMAGE'] ?? '',
          "quantity": data['QUANTITY'] ?? 0,
          "productCategory": category,
        };

        if (category == "Pet Bottles") {
          petBottlesUnloadingList.add(productMap);
        } else if (category == "Accessories") {
          accessoriesUnloadingList.add(productMap);
        }
      }

      notifyListeners();
    } catch (e) {
      print("Error loading products for transfer $transferId: $e");
    } finally {
      session.end();
    }
  }

// just show for user selected procudt calculation...........

  List<Map<String, dynamic>> calculateProductRemaining(
      List<Map<String, dynamic>> loadedProducts,
      List<Map<String, dynamic>> unloadedProducts) {
    // Create a map to track products by NAME (not ID)
    Map<String, Map<String, dynamic>> productMap = {};

    // First, process all loaded products
    for (var product in loadedProducts) {
      // Use productName as the key instead of productId
      String productName = product['productName'] ?? 'Unknown';
      int quantity = product['quantity'] ?? 0;
      String category = product['productCategory'] ?? '';

      productMap[productName] = {
        'productName': productName,
        'quantity': quantity,
        'productCategory': category,
      };
    }

    // Then, subtract unloaded quantities
    for (var product in unloadedProducts) {
      // Use productName as the key instead of productId
      String productName = product['productName'] ?? 'Unknown';
      int unloadedQty = product['quantity'] ?? 0;

      if (productMap.containsKey(productName)) {
        // Product was both loaded and unloaded - update quantity
        int currentQty = productMap[productName]!['quantity'] ?? 0;
        productMap[productName]!['quantity'] = currentQty - unloadedQty;
      } else {
        // This product wasn't loaded, but somehow was unloaded
        // Add to the map with negative quantity
        productMap[productName] = {
          'productName': productName,
          'quantity': -unloadedQty,
          'productCategory': product['productCategory'] ?? '',
        };
      }
    }

    // Filter out products with zero quantities
    productMap.removeWhere((key, value) => (value['quantity'] ?? 0) <= 0);

    // Convert to list
    List<Map<String, dynamic>> result = productMap.values.toList();

    // Sort the list if needed
    result.sort(
        (a, b) => (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }

  Map<String, dynamic> calculateRemainingInventory(
      dynamic stockDetails,
      List<Map<String, dynamic>> loadedPetBottles,
      List<Map<String, dynamic>> unloadedPetBottles,
      List<Map<String, dynamic>> loadedAccessories,
      List<Map<String, dynamic>> unloadedAccessories,
      List<Map<String, dynamic>> loadedOthers,
      List<Map<String, dynamic>> unloadedOthers,
      [List<Map<String, dynamic>>? unloadedDamage]) {
    int filledBottlesRemaining = (stockDetails.fiveGallonBottle ?? 0) -
        (stockDetails.unloadedFiveGallonBottle ?? 0);

    int emptyBottlesRemaining = (stockDetails.emptyFiveGallonBottle ?? 0) -
        (stockDetails.unloadedEmptyFiveGallonBottle ?? 0);

    List<Map<String, dynamic>> remainingPetBottles =
        calculateProductRemaining(loadedPetBottles, unloadedPetBottles);

    List<Map<String, dynamic>> remainingAccessories =
        calculateProductRemaining(loadedAccessories, unloadedAccessories);

    List<Map<String, dynamic>> remainingOthers =
        calculateProductRemaining(loadedOthers, unloadedOthers);
    List<Map<String, dynamic>> remainingDamage = unloadedDamage ?? [];

    return {
      'filledBottlesRemaining': filledBottlesRemaining,
      'emptyBottlesRemaining': emptyBottlesRemaining,
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories,
      'remainingOthers': remainingOthers,
      'remainingDamage': remainingDamage,
    };
  }

  /// Store operator checking function.....................

  StaffDetailsClass? currentStaffDetails;
  List<StaffDetailsClass> loginStoreOperatorList = [];
  Map<String, List<StaffDetailsClass>> regionSalesExecutives = {};

  // home screen route salseExecutive status count fetch.....

  Future<Map<String, int>> getStatusCounts(
      {bool isExecutiveView = false}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      QuerySnapshot querySnapshot;

      if (isExecutiveView) {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO", isEqualTo: "Sales Executive")
            .where("REGION_ID", isEqualTo: operatorRegionId)
            .get();
      } else {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO", isEqualTo: "Route")
            .where("REGION_ID", isEqualTo: operatorRegionId)
            .get();
      }

      // Initialize counters
      int total = 0;
      int pending = 0;
      int closed = 0;
      int approvalPending = 0;

      for (var doc in querySnapshot.docs) {
        total++;
        String status = doc.get("DAILY_CLOSING_STATUS") ?? "";

        // print("Document ID: ${doc.id}, DAILY_CLOSING_STATUS: $status");

        if (status == "Pending") {
          pending++;
        } else if (status == "Closed") {
          closed++;
        } else if (status == "Approval Pending") {
          approvalPending++;
        }
      }

      return {
        isExecutiveView ? 'Total Executive' : 'Total Routes': total,
        'Pending': pending,
        'Closed': closed,
        'Approval Pending': approvalPending,
      };
    } catch (e) {
      return {
        isExecutiveView ? 'Total Executive' : 'Total Routes': 0,
        'Pending': 0,
        'Closed': 0,
        'Approval Pending': 0,
      };
    }
  }

  Future<String> _fetchExecutiveStatus(String executiveName) async {
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("SALES_EXECUTIVE_NAME", isEqualTo: executiveName)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return "Pending";
      }

      String firstStatus =
          querySnapshot.docs.first.data()["TRANSFER_STATUS"] ?? "Pending";

      bool allSameStatus = querySnapshot.docs.every((doc) {
        String docStatus = doc.data()["TRANSFER_STATUS"] ?? "Pending";
        return docStatus == firstStatus;
      });

      return allSameStatus ? firstStatus : "Pending";
    } catch (e) {
      print("Error fetching status for $executiveName: $e");
      return "Pending";
    }
  }

  Future<Map<String, int>> getStatusCountsRoute(List<String> routes) async {
    Map<String, int> statusCounts = {
      'Total Routes': routes.length,
      'Closed': 0,
      'Pending': 0,
      'Approval Pending': 0
    };

    // Fetch status for each route from Firestore
    for (var routeName in routes) {
      String status = await _fetchRouteStatus(routeName);

      switch (status) {
        case 'Closed':
          statusCounts['Closed'] = (statusCounts['Closed'] ?? 0) + 1;
          break;
        case 'Pending':
          statusCounts['Pending'] = (statusCounts['Pending'] ?? 0) + 1;
          break;
        case 'Approval Pending':
          statusCounts['Approval Pending'] =
              (statusCounts['Approval Pending'] ?? 0) + 1;
          break;
      }
    }

    return statusCounts;
  }

// Fetch individual route status from Firestore

  Future<String> _fetchRouteStatus(String routeName) async {
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return "";
      }

      bool isApprovedByDriver = false;
      for (var doc in querySnapshot.docs) {
        if (doc.data()["APPROVED_BY"] == "Driver") {
          isApprovedByDriver = true;
          break;
        }
      }

      if (isApprovedByDriver) {
        return "Pending";
      } else {
        String firstStatus =
            querySnapshot.docs.first.data()["DAILY_CLOSING_STATUS"] ?? "";

        bool allSameStatus = querySnapshot.docs.every((doc) {
          String docStatus = doc.data()["DAILY_CLOSING_STATUS"] ?? "";
          return docStatus == firstStatus;
        });

        return allSameStatus ? firstStatus : "";
      }
    } catch (e) {
      print("Error fetching status for $routeName: $e");
      return "";
    }
  }

// Helper function to safely convert to List<String>

  List<String> getStringList(dynamic value) {
    if (value == null) {
      return [];
    } else if (value is String) {
      return [value];
    } else if (value is Iterable) {
      return List<String>.from(value);
    }
    return [];
  }

  Future<void> getAllStaffDetails({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        loginStoreOperatorList.isNotEmpty &&
        regionSalesExecutives.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached staff details in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllStaffDetails',
    );
    try {
      // First get all Store Operators
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .where('STATUS', isEqualTo: "ACTIVE")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', operatorsSnapshot.size);

      loginStoreOperatorList = [];
      Set<String> regions = {};

      for (var doc in operatorsSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }
// In SalesManagerMainProvider
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
        StaffDetailsClass operator = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          (data['FIRST_NAME'] != null && data['FIRST_NAME'].toString().trim().isNotEmpty)
              ? data['FIRST_NAME'].toString().trim()
              : (data['STAFF_NAME'] ?? ''),
          data['STAFF_IMAGE_BASE64'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          (data['CREDIT_LIMIT'] ?? 0).toDouble(),
        );

        loginStoreOperatorList.add(operator);

        if (operator.staffRegion.isNotEmpty) {
          regions.add(operator.staffRegion);
        }
      }

      print("Found regions: $regions");

      // ⚡ Single Query for all Active Sales Executives across regions
      final salesExecSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STATUS', isEqualTo: "ACTIVE")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', salesExecSnapshot.size);

      regionSalesExecutives.clear();

      for (var doc in salesExecSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        String region = data['STAFF_REGION'] ?? '';
        if (region.isEmpty || !regions.contains(region)) continue;

        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        StaffDetailsClass execStaff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          (data['FIRST_NAME'] != null && data['FIRST_NAME'].toString().trim().isNotEmpty)
              ? data['FIRST_NAME'].toString().trim()
              : (data['STAFF_NAME'] ?? ''),
          data['STAFF_IMAGE_BASE64'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          (data['CREDIT_LIMIT'] ?? 0).toDouble(),
        );

        regionSalesExecutives.putIfAbsent(region, () => []).add(execStaff);
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      session.end();
    }
  }

  // check id user exist.......
  Future<void> loadSavedStaffDetails({bool forceRefresh = false}) async {
    if (!forceRefresh && currentStaffDetails != null) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached staff details in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedPhone = prefs.getString('staffPhoneNumber') ??
          prefs.getString('operatorPhoneNumber');
      String? savedRegionId = prefs.getString('staffRegionId') ??
          prefs.getString('operatorRegionId');
      String? staffRegion = prefs.getString('staffRegionName') ??
          prefs.getString('operatorRegion');
      String? staffName =
          prefs.getString('staffName') ?? prefs.getString('operatorName');
      String? staffImage =
          prefs.getString('staffImage') ?? prefs.getString('operatorImage');
      String? staffId =
          prefs.getString('staffId') ?? prefs.getString('operatorId');
      List<String>? savedStaffRoute = prefs.getStringList('staffRoute') ?? [];
      List<String>? savedStaffRouteId =
          prefs.getStringList('staffRouteId') ?? [];

      print("Saved Phone: $savedPhone");
      print("Saved Region ID: $savedRegionId");
      print("Saved Region Name: $staffRegion");
      print("Saved Staff Name: $staffName");

      if (savedPhone != null && savedPhone.isNotEmpty) {
        currentStaffDetails = StaffDetailsClass(
          "",
          "",
          "",
          'Store Operator',
          staffId ?? '',
          staffRegion ?? '',
          savedRegionId ?? '',
          '',
          '',
          staffName ?? '',
          staffImage ?? '',
          savedPhone,
          '',
          '',
          '',
          savedStaffRoute,
          savedStaffRouteId,
          'YES',
          '',
          '',
          '',
          '',
          0,
        );

        await fetchSalesExecutives();
        String userRegion = currentStaffDetails?.staffRegionId ?? "";
        if (userRegion.isEmpty) {
          userRegion = currentStaffDetails?.staffRegion ?? "";
        }
        if (userRegion.isNotEmpty) {
          await loadRoutesForRegionForReport(userRegion);
        }
      }
    } catch (e) {
      print('Error loading saved staff details: $e');
    }
  }

  Future<bool> checkStoreOperatorExists(
      BuildContext context, String phoneNumber) async {
    final authValue =
        Provider.of<AuthProviderForStoreOperator>(context, listen: false);
    String enteredPhoneNumber = phoneNumber;
    //authValue.mobileController.text.trim();

    try {
      if (loginStoreOperatorList.isEmpty) {
        await getAllStaffDetails();
      }

      bool isExists = false;

      for (StaffDetailsClass staff in loginStoreOperatorList) {
        if (staff.staffPhoneNumber == enteredPhoneNumber &&
            staff.staffJobRole == "Store Operator") {
          currentStaffDetails = staff;
          isExists = true;

          notifyListeners();
          break;
        }
      }

      if (isExists) {
        print("Store Operator Found ${currentStaffDetails?.staffName}");
        print("Store Operator Region ${currentStaffDetails?.staffRegion}");

        await fetchSalesExecutives();
        String userRegion = currentStaffDetails?.staffRegionId ?? "";
        if (userRegion.isEmpty) {
          userRegion = currentStaffDetails?.staffRegion ?? "";
        }
        if (userRegion.isNotEmpty) {
          await loadRoutesForRegionForReport(userRegion);
        }

        return true;
      } else {
        print("Store Operator not found!");
        return false;
      }
    } catch (e) {
      print("Error checking store operator: $e");
      return false;
    }
  }

// get details for home screen.... route click time details page .... pet bottle and assesories

  bool isLoading = true;

  Future<void> getStockTransferForRoute(String routeName) async {
    try {
      isLoading = true;
      print("Starting to fetch data for route: $routeName");

      loadingList.clear();
      notifyListeners();

      var querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .where("TRANSFER_TYPE", whereIn: ["LOADED", "UNLOADED"]).get();

      print("Query returned ${querySnapshot.docs.length} documents");

      if (querySnapshot.docs.isEmpty) {
        print("No stock transfer data found for route: $routeName");
        isLoading = false;
        notifyListeners();
        return;
      }

      for (var doc in querySnapshot.docs) {
        print("Processing document: ${doc.id}");

        // Get the document data
        var docData = doc.data() as Map<String, dynamic>;

        int fiveGallonBottle = docData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyFiveGallonBottle = docData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        print(
            "Extracted values - Five Gallon: $fiveGallonBottle, Empty: $emptyFiveGallonBottle");

        // Use the doc data, not the querySnapshot
        _stockTransferData = StockTransferClass(
          fiveGallonBottle: fiveGallonBottle,
          emptyFiveGallonBottle: emptyFiveGallonBottle,
        );

        List otherProducts = docData["OTHER_PRODUCTS"] ?? [];
        print("Found ${otherProducts.length} other products");

        for (var product in otherProducts) {
          var loadedItem = LoadedClass(
            productName: product['productName'] ?? '',
            productCategory: product['productCategory'] ?? '',
            productId: product['productId'] ?? '',
            quantity: product['quantity'] ?? 0,
            itemCode: product['ITEM_CODE'] ?? product['itemCode'] ?? '',
          );

          loadedItem.controller.text = loadedItem.quantity.toString();
          loadingList.add(loadedItem);
        }
      }
      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      isLoading = false;
      notifyListeners();
      print("Error getting stock transfers for route $routeName: $e");
      print("Stack trace: $stackTrace");
    }
  }

  // for loaded and unloded data calculation for the home page route select time............
  void calculateAndUpdateRemainingStock() {
    if (stockTransferData == null) return;

    // Extract loaded and unloaded products
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];

    if (stockTransferData?.otherProducts != null) {
      Map<String, dynamic> otherProducts =
          stockTransferData!.otherProducts as Map<String, dynamic>;

      // Extract LOADED products
      if (otherProducts.containsKey('LOADED')) {
        List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;
        for (var product in loadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              loadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              loadedAccessories.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }

      // Extract UNLOADED products
      if (otherProducts.containsKey('UNLOADED')) {
        List<dynamic> unloadedProducts =
            otherProducts['UNLOADED'] as List<dynamic>;
        for (var product in unloadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              unloadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              unloadedAccessories.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }
    }

    // Retain the full lists but reset their quantities
    for (var item in loadingList) {
      item.controller.text = '0';
    }

    for (var item in unloadedList) {
      item.controller.text = '0';
    }

    // Update quantities for previously loaded products
    for (var bottle in loadedPetBottles) {
      var matchingItem = loadingList.firstWhere(
        (item) =>
            item.productName == bottle['productName'] &&
            item.productCategory == 'Pet Bottles',
        orElse: () => loadingList.first,
      );
      matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
    }

    for (var accessory in loadedAccessories) {
      var matchingItem = loadingList.firstWhere(
        (item) =>
            item.productName == accessory['productName'] &&
            item.productCategory == 'Accessories',
        orElse: () => loadingList.first,
      );
      matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
    }

    // Update quantities for previously unloaded products
    for (var bottle in unloadedPetBottles) {
      var matchingItem = unloadedList.firstWhere(
        (item) =>
            item.productName == bottle['productName'] &&
            item.productCategory == 'Pet Bottles',
        orElse: () => unloadedList.first,
      );
      matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
    }

    for (var accessory in unloadedAccessories) {
      var matchingItem = unloadedList.firstWhere(
        (item) =>
            item.productName == accessory['productName'] &&
            item.productCategory == 'Accessories',
        orElse: () => unloadedList.first,
      );
      matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
    }

    notifyListeners();
  }

  List<Map<String, dynamic>> petBottlesLoadingList = [];
  List<Map<String, dynamic>> petBottlesUnloadingList = [];
  List<Map<String, dynamic>> accessoriesLoadingList = [];
  List<Map<String, dynamic>> accessoriesUnloadingList = [];

  Future<void> getDailyClosingData(String routeName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDailyClosingData',
    );
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.size);

      petBottlesLoadingList.clear();
      petBottlesUnloadingList.clear();
      accessoriesLoadingList.clear();
      accessoriesUnloadingList.clear();

      for (var doc in querySnapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;
        if (!data.containsKey("OTHER_PRODUCTS")) continue;

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"];
        for (var product in otherProducts) {
          if (product is! Map<String, dynamic>) continue;

          String? productCategory = product["productCategory"];
          String? transferType = product["transferType"];
          String? productName = product["productName"];
          int? quantity = product["quantity"];

          String transferStatus = data["TRANSFER_STATUS"] ?? "Pending";

          if (productCategory == "Pet Bottles") {
            if (transferType == "LOADED") {
              petBottlesLoadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id,
                "transferStatus": transferStatus,
              });
            } else if (transferType == "UNLOADED") {
              petBottlesUnloadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id,
                "transferStatus": transferStatus,
              });
            }
          } else if (productCategory == "Accessories") {
            if (transferType == "LOADED") {
              accessoriesLoadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id,
                "transferStatus": transferStatus,
              });
            } else if (transferType == "UNLOADED") {
              accessoriesUnloadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id,
                "transferStatus": transferStatus,
              });
            }
          }
        }
      }

      notifyListeners(); // Ensure UI Updates
    } catch (e) {
      print("Error fetching data: $e");
    } finally {
      session.end();
    }
  }

  // void updateTransferStatus(String documentId, String newStatus) async {
  //   try {
  //     await FirebaseFirestore.instance
  //         .collection("STOCK_TRANSFER")
  //         .doc(documentId)
  //         .update({"TRANSFER_STATUS": newStatus});
  //
  //     print("Status updated successfully to $newStatus");
  //
  //     await getDailyClosingData("YourRouteName");
  //   } catch (error) {
  //     print("Error updating status: $error");
  //   }
  // }

  String selectedExecutiveForStock = '';

  // Notification Fetch ...........
  List<NotificationModel> notificationList = [];
  int notificationCount = 0;
  StreamSubscription<QuerySnapshot>? _notificationSubscription;
  // Future<void> getNotification() async {
  //   try {
  //     notificationList.clear();
  //     //  get login user routes.........
  //     List<String> currentUserRoutes = [];
  //     if (currentStaffDetails != null &&
  //         currentStaffDetails!.staffRoute != null) {
  //       currentUserRoutes = List<String>.from(currentStaffDetails!.staffRoute!);
  //     }
  //
  //     var notificationsQuery = db
  //         .collection("NOTIFICATIONS")
  //         .where("NOTIFICATION_JOB_ROLE", whereIn: ["Store Operator", "All"]);
  //
  //     var querySnapshot = await notificationsQuery.get();
  //
  //     for (var doc in querySnapshot.docs) {
  //       var data = doc.data();
  //
  //       // Get notification routes
  //       List<String> notificationRoutes = [];
  //       if (data["NOTIFICATION_ROUTES"] != null) {
  //         notificationRoutes = List<String>.from(data["NOTIFICATION_ROUTES"]);
  //       }
  //
  //       // Check if any of the notification routes match the current user's routes
  //       bool routeMatches = false;
  //       for (String route in notificationRoutes) {
  //         if (currentUserRoutes.contains(route)) {
  //           routeMatches = true;
  //           break;
  //         }
  //       }
  //
  //       if (routeMatches) {
  //         DateTime notificationTime;
  //         if (data["NOTIFICATION_TIME"] != null) {
  //           notificationTime =
  //               (data["NOTIFICATION_TIME"] as Timestamp).toDate();
  //         } else {
  //           notificationTime = DateTime.now();
  //         }
  //
  //         NotificationModel notification = NotificationModel(
  //           doc.id,
  //           data["NOTIFICATION_TITLE"] ?? "",
  //           data["NOTIFICATION_DESCRIPTION"] ?? "",
  //           notificationTime,
  //           notificationRoutes,
  //         );
  //
  //         notificationList.add(notification);
  //       }
  //     }
  //
  //     notificationList.sort((a, b) => b.time!.compareTo(a.time!));
  //     notificationList = notificationList;
  //
  //     print("Found ${notificationList.length} notifications for the operator");
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error fetching notifications: $e");
  //   }
  // }

  Future<void> getNotification() async {
    try {
      await _notificationSubscription?.cancel();
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('operatorId');
      String? regionId = prefs.getString('operatorRegionId');

      print(" getNotification() called");
      print(" userId: $userId");
      print(" regionId: $regionId");

      if (userId == null || regionId == null || regionId.trim().isEmpty) {
        print(" EARLY RETURN - userId or regionId null/empty");
        return;
      }

      final String rid = regionId.trim();
      print(" rid: $rid");

      notificationList.clear();
      notifyListeners();

      print(
          " Starting Firestore listener with NOTIFICATION_REGION_ID arrayContainsAny: [$rid]");

      _notificationSubscription = db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_REGION_ID", arrayContainsAny: [rid])
          .snapshots()
          .listen((snapshot) {
            try {
              print(
                  " Snapshot received - total docs: ${snapshot.docs.length}");

              List<NotificationModel> newList = [];
              int unseenCount = 0;

              for (var doc in snapshot.docs) {
                final data = doc.data();

                print(" Doc ID: ${doc.id}");
                print(
                    "  NOTIFICATION_JOB_ROLE: ${data['NOTIFICATION_JOB_ROLE']}");
                print(
                    "   NOTIFICATION_REGION_ID: ${data['NOTIFICATION_REGION_ID']}");
                print("   NOTIFICATION_TITLE: ${data['NOTIFICATION_TITLE']}");

                // ✅ job role client-side check
                final jobRoles =
                    List<String>.from(data["NOTIFICATION_JOB_ROLE"] ?? []);
                final hasRole = jobRoles.contains("Store Operator") ||
                    jobRoles.contains("All");
                print("   jobRoles: $jobRoles | hasRole: $hasRole");
                if (!hasRole) continue;

                // ✅ region client-side check
                final regions =
                    List<String>.from(data["NOTIFICATION_REGION_ID"] ?? []);
                final regionMatch = regions.any((r) => r.trim() == rid);
                print("   regionMatch: $regionMatch");
                if (!regionMatch) continue;

                // ✅ parse timestamp
                final dynamic tAdded = data["NOTIFICATION_ADDED_TIME"];
                final dynamic tLegacy = data["NOTIFICATION_TIME"];
                DateTime added = DateTime.now();
                if (tAdded is Timestamp) {
                  added = tAdded.toDate();
                } else if (tLegacy is Timestamp) {
                  added = tLegacy.toDate();
                }
                print("  added time: $added");

                final viewedBy = List<String>.from(data["VIEWED_BY"] ?? []);
                final alreadyViewed = viewedBy.contains(userId);
                print(
                    "   viewedBy: $viewedBy | alreadyViewed: $alreadyViewed");

                newList.add(
                  NotificationModel(
                    doc.id,
                    data["NOTIFICATION_TITLE"] ?? "",
                    data["NOTIFICATION_DESCRIPTION"] ?? "",
                    added,
                    ['fg'],
                  ),
                );

                if (!alreadyViewed) {
                  unseenCount++;
                }
              }

              print(
                  " Final list count: ${newList.length}, unseenCount: $unseenCount");

              newList.sort((a, b) => (b.time ?? DateTime.now())
                  .compareTo(a.time ?? DateTime.now()));

              notificationList = newList;
              notificationCount = unseenCount;
              notifyListeners();
            } catch (e, st) {
              print(" Error processing notifications: $e");
              print(st);
            }
          });
    } catch (e, st) {
      print(" Error setting up notification listener: $e");
      print(st);
    }
  }

  Future<void> markAllNotificationsAsViewed() async {
    final prefs = await SharedPreferences.getInstance();
    final String? userId = prefs.getString('operatorId');
    final String? regionId = prefs.getString('operatorRegionId');

    print(" userId: $userId");
    print(" regionId: $regionId");

    if (userId == null || regionId == null) {
      print(" RETURNING EARLY - userId or regionId is null");
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'markAllNotificationsAsViewed',
    );
    try {
      final querySnapshot = await db.collection("NOTIFICATIONS").where(
          "NOTIFICATION_JOB_ROLE",
          whereIn: ["Store Operator", "All"]).get();
      session.trackRead('NOTIFICATIONS', 'query', querySnapshot.size);

      print(" Total docs fetched: ${querySnapshot.docs.length}");

      final batch = db.batch();
      int updateCount = 0;

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        final regionIds =
            List<String>.from(data["NOTIFICATION_REGION_ID"] ?? []);
        print(
            " Doc regionIds: $regionIds  |  operatorRegionId: '$regionId'  |  match: ${regionIds.contains(regionId)}");

        if (!regionIds.contains(regionId)) continue;

        final viewedBy = List<String>.from(data["VIEWED_BY"] ?? []);
        print(
            " viewedBy: $viewedBy  |  alreadyViewed: ${viewedBy.contains(userId)}");

        if (viewedBy.contains(userId)) continue;

        batch.update(doc.reference, {
          "VIEWED_BY": FieldValue.arrayUnion([userId])
        });
        updateCount++;
      }

      print(" Updating $updateCount docs");
      await batch.commit();
      notificationCount = 0;
      notifyListeners();
    } catch (e) {
      print(" error marking notifications: $e");
    } finally {
      session.end();
    }
  }

  /// Transfer Log Pending AND Aproved ...........

  // get the Pending list .........
  List<TransferModel> loadedOnlyPendingList = [];
  List<TransferModel> unloadedOnlyPendingList = [];
  List<TransferModel> loadedAndUnloadedPendingList = [];

  String _searchQueryTransferLog = '';
  DateTime? transferLogStartDate;
  DateTime? transferLogEndDate;

  String get searchQueryTransferLog => _searchQueryTransferLog;

  void setSearchQueryTransferLog(String query) {
    _searchQueryTransferLog = query;
    notifyListeners();
  }

  void setTransferLogDateRange(DateTime start, DateTime end) {
    transferLogStartDate = start;
    transferLogEndDate = end;
    notifyListeners();
    getPendingData();
    getApprovedData();
    getRejectedData();
  }

  void clearTransferLogDateRange() {
    transferLogStartDate = null;
    transferLogEndDate = null;
    notifyListeners();
    getPendingData();
    getApprovedData();
    getRejectedData();
  }

  bool _matchesTransferLogSearch(TransferModel transfer) {
    if (_searchQueryTransferLog.isEmpty) return true;
    final query = _searchQueryTransferLog.toLowerCase();
    final staffName = transfer.transferToStaffName?.toLowerCase() ?? '';
    final execName = transfer.executiveName?.toLowerCase() ?? '';
    final route = transfer.routeNumber?.toLowerCase() ?? '';
    final transferRoute = transfer.transferToRoute?.toLowerCase() ?? '';
    final addedBy = transfer.addedBy?.toLowerCase() ?? '';
    return staffName.contains(query) ||
        execName.contains(query) ||
        route.contains(query) ||
        transferRoute.contains(query) ||
        addedBy.contains(query);
  }

  List<TransferModel> get filteredLoadedOnlyPendingList =>
      loadedOnlyPendingList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyPendingList =>
      unloadedOnlyPendingList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedPendingList =>
      loadedAndUnloadedPendingList.where(_matchesTransferLogSearch).toList();

  bool _isLoadingTransferData = false;

  bool get isLoadingTransferData => _isLoadingTransferData;

  final Map<String, List<TransferModel>> _cachedPendingLoadedOnly = {};
  final Map<String, List<TransferModel>> _cachedPendingUnloadedOnly = {};
  final Map<String, List<TransferModel>> _cachedPendingLoadedAndUnloaded = {};

  final Map<String, List<TransferModel>> _cachedApprovedLoadedOnly = {};
  final Map<String, List<TransferModel>> _cachedApprovedUnloadedOnly = {};
  final Map<String, List<TransferModel>> _cachedApprovedLoadedAndUnloaded = {};

  final Map<String, List<TransferModel>> _cachedRejectedLoadedOnly = {};
  final Map<String, List<TransferModel>> _cachedRejectedUnloadedOnly = {};
  final Map<String, List<TransferModel>> _cachedRejectedLoadedAndUnloaded = {};

  void clearStockTransferCache() {
    _cachedPendingLoadedOnly.clear();
    _cachedPendingUnloadedOnly.clear();
    _cachedPendingLoadedAndUnloaded.clear();
    _cachedApprovedLoadedOnly.clear();
    _cachedApprovedUnloadedOnly.clear();
    _cachedApprovedLoadedAndUnloaded.clear();
    _cachedRejectedLoadedOnly.clear();
    _cachedRejectedUnloadedOnly.clear();
    _cachedRejectedLoadedAndUnloaded.clear();
    print("🧹 [STOCK TRANSFER CACHE CLEARED] Invalidated all stock transfer caches.");
  }

  Future<void> getPendingData({bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getPendingData',
    );
    try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('operatorRegionId');

    final start = transferLogStartDate ?? DateTime.now();
    final firstDate =
        "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
    final end = transferLogEndDate ?? DateTime.now();
    final endDate =
        "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
    final String cacheKey = "$regionId:$firstDate:$endDate";

    if (!forceRefresh && _cachedPendingLoadedOnly.containsKey(cacheKey)) {
      loadedOnlyPendingList = List.from(_cachedPendingLoadedOnly[cacheKey]!);
      unloadedOnlyPendingList = List.from(_cachedPendingUnloadedOnly[cacheKey]!);
      loadedAndUnloadedPendingList = List.from(_cachedPendingLoadedAndUnloaded[cacheKey]!);
      print("🚀 [STOCK TRANSFER PENDING CACHE HIT] Reusing cached pending stock transfers for key '$cacheKey'");
      _isLoadingTransferData = false;
      notifyListeners();
      return;
    }

    if (_isLoadingTransferData) return;

    print("🔥 [STOCK TRANSFER PENDING FIRESTORE READ] Fetching pending stock transfers for key '$cacheKey'");
    _isLoadingTransferData = true;
    notifyListeners();
    loadedOnlyPendingList.clear();
    unloadedOnlyPendingList.clear();
    loadedAndUnloadedPendingList.clear();

    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Pending")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"])
        .orderBy('ADDED_DATE', descending: true)
        .get();
    session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);
    print("Documents found: ${snapshot.docs.length}");

    for (var doc in snapshot.docs) {
      TransferModel transfer =
          TransferModel.fromJson(doc.data() as Map<String, dynamic>);

      if (transfer.transferType == "LOADED") {
        if (unloadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedPendingList.add(transfer);
          loadedAndUnloadedPendingList.add(unloadedItems[transfer.transferId]!);

          unloadedItems.remove(transfer.transferId);
        } else {
          loadedItems[transfer.transferId!] = transfer;
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (loadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedPendingList.add(loadedItems[transfer.transferId]!);
          loadedAndUnloadedPendingList.add(transfer);

          loadedItems.remove(transfer.transferId);
        } else {
          unloadedItems[transfer.transferId!] = transfer;
        }
      }
    }

    loadedOnlyPendingList.addAll(loadedItems.values);
    unloadedOnlyPendingList.addAll(unloadedItems.values);

    _cachedPendingLoadedOnly[cacheKey] = List.from(loadedOnlyPendingList);
    _cachedPendingUnloadedOnly[cacheKey] = List.from(unloadedOnlyPendingList);
    _cachedPendingLoadedAndUnloaded[cacheKey] = List.from(loadedAndUnloadedPendingList);

    _isLoadingTransferData = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  // get Approved list .......
  List<TransferModel> loadedOnlyApprovedList = [];
  List<TransferModel> unloadedOnlyApprovedList = [];
  List<TransferModel> loadedAndUnloadedApprovedList = [];

  List<TransferModel> get filteredLoadedOnlyApprovedList =>
      loadedOnlyApprovedList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyApprovedList =>
      unloadedOnlyApprovedList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedApprovedList =>
      loadedAndUnloadedApprovedList.where(_matchesTransferLogSearch).toList();
  bool isLoadingApproved = false;
  Future<void> getApprovedData({bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getApprovedData',
    );
    try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('operatorRegionId');
    final start = transferLogStartDate ?? DateTime.now();
    final firstDate =
        "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
    final end = transferLogEndDate ?? DateTime.now();
    final endDate =
        "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
    final String cacheKey = "$regionId:$firstDate:$endDate";

    if (!forceRefresh && _cachedApprovedLoadedOnly.containsKey(cacheKey)) {
      loadedOnlyApprovedList = List.from(_cachedApprovedLoadedOnly[cacheKey]!);
      unloadedOnlyApprovedList = List.from(_cachedApprovedUnloadedOnly[cacheKey]!);
      loadedAndUnloadedApprovedList = List.from(_cachedApprovedLoadedAndUnloaded[cacheKey]!);
      print("🚀 [STOCK TRANSFER APPROVED CACHE HIT] Reusing cached approved stock transfers for key '$cacheKey'");
      isLoadingApproved = false;
      notifyListeners();
      return;
    }

    print("🔥 [STOCK TRANSFER APPROVED FIRESTORE READ] Fetching approved stock transfers for key '$cacheKey'");
    isLoadingApproved = true;
    notifyListeners();
    loadedOnlyApprovedList.clear();
    unloadedOnlyApprovedList.clear();
    loadedAndUnloadedApprovedList.clear();
    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: regionId)
        .orderBy('ADDED_DATE', descending: true)
        .get();
    session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

    for (var doc in snapshot.docs) {
      TransferModel transfer =
          TransferModel.fromJson(doc.data() as Map<String, dynamic>);

      if (transfer.transferType == "LOADED") {
        if (unloadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedApprovedList.add(transfer);
          loadedAndUnloadedApprovedList
              .add(unloadedItems[transfer.transferId]!);

          unloadedItems.remove(transfer.transferId);
        } else {
          loadedItems[transfer.transferId!] = transfer;
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (loadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedApprovedList.add(loadedItems[transfer.transferId]!);
          loadedAndUnloadedApprovedList.add(transfer);

          loadedItems.remove(transfer.transferId);
        } else {
          unloadedItems[transfer.transferId!] = transfer;
        }
      }
    }

    loadedOnlyApprovedList.addAll(loadedItems.values);
    unloadedOnlyApprovedList.addAll(unloadedItems.values);

    _cachedApprovedLoadedOnly[cacheKey] = List.from(loadedOnlyApprovedList);
    _cachedApprovedUnloadedOnly[cacheKey] = List.from(unloadedOnlyApprovedList);
    _cachedApprovedLoadedAndUnloaded[cacheKey] = List.from(loadedAndUnloadedApprovedList);

    isLoadingApproved = false;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  List<TransferModel> loadedOnlyRejectedList = [];
  List<TransferModel> unloadedOnlyRejectedList = [];
  List<TransferModel> loadedAndUnloadedRejectedList = [];

  List<TransferModel> get filteredLoadedOnlyRejectedList =>
      loadedOnlyRejectedList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyRejectedList =>
      unloadedOnlyRejectedList.where(_matchesTransferLogSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedRejectedList =>
      loadedAndUnloadedRejectedList.where(_matchesTransferLogSearch).toList();
  bool isLoadingRejected = false;

  Future<void> getRejectedData({bool forceRefresh = false}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('operatorRegionId');

    final start = transferLogStartDate ?? DateTime.now();
    final firstDate =
        "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
    final end = transferLogEndDate ?? DateTime.now();
    final endDate =
        "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
    final String cacheKey = "$regionId:$firstDate:$endDate";

    if (!forceRefresh && _cachedRejectedLoadedOnly.containsKey(cacheKey)) {
      loadedOnlyRejectedList = List.from(_cachedRejectedLoadedOnly[cacheKey]!);
      unloadedOnlyRejectedList = List.from(_cachedRejectedUnloadedOnly[cacheKey]!);
      loadedAndUnloadedRejectedList = List.from(_cachedRejectedLoadedAndUnloaded[cacheKey]!);
      print("🚀 [STOCK TRANSFER REJECTED CACHE HIT] Reusing cached rejected stock transfers for key '$cacheKey'");
      isLoadingRejected = false;
      notifyListeners();
      return;
    }

    print("🔥 [STOCK TRANSFER REJECTED FIRESTORE READ] Fetching rejected stock transfers for key '$cacheKey'");
    isLoadingRejected = true;
    notifyListeners();

    loadedOnlyRejectedList.clear();
    unloadedOnlyRejectedList.clear();
    loadedAndUnloadedRejectedList.clear();

    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    final session = FirestoreLogger.I.startSession(
      functionName: 'getRejectedData',
    );
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Rejected")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      for (var doc in snapshot.docs) {
        TransferModel transfer =
            TransferModel.fromJson(doc.data() as Map<String, dynamic>);

        if (transfer.transferType == "LOADED") {
          if (unloadedItems.containsKey(transfer.transferId)) {
            // Found matching unloaded
            loadedAndUnloadedRejectedList.add(transfer);
            loadedAndUnloadedRejectedList
                .add(unloadedItems[transfer.transferId]!);
            unloadedItems.remove(transfer.transferId);
          } else {
            loadedItems[transfer.transferId!] = transfer;
          }
        } else if (transfer.transferType == "UNLOADED") {
          if (loadedItems.containsKey(transfer.transferId)) {
            // Found matching loaded
            loadedAndUnloadedRejectedList
                .add(loadedItems[transfer.transferId]!);
            loadedAndUnloadedRejectedList.add(transfer);
            loadedItems.remove(transfer.transferId);
          } else {
            unloadedItems[transfer.transferId!] = transfer;
          }
        }
      }

      loadedOnlyRejectedList.addAll(loadedItems.values);
      unloadedOnlyRejectedList.addAll(unloadedItems.values);

      _cachedRejectedLoadedOnly[cacheKey] = List.from(loadedOnlyRejectedList);
      _cachedRejectedUnloadedOnly[cacheKey] = List.from(unloadedOnlyRejectedList);
      _cachedRejectedLoadedAndUnloaded[cacheKey] = List.from(loadedAndUnloadedRejectedList);
    } catch (e) {
      print("Error fetching rejected transfers: $e");
    } finally {
      session.end();
    }

    isLoadingRejected = false;
    notifyListeners();
  }

  String formatDate(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    } else if (timestamp is String) {
      try {
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ');
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('dd/MM/yy').format(date);
      } catch (e) {
        return timestamp.split(' ').first;
      }
    }
    return 'No Date';
  }

  String formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    } else if (timestamp is String) {
      try {
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ');
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('hh:mm a').format(date);
      } catch (e) {
        List<String> parts = timestamp.split('  ');
        if (parts.length > 1) return parts.last;
        return timestamp;
      }
    }
    return 'No Time';
  }

// controllers ........
  TextEditingController loadingFiveGallonBottleController =
      TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController =
      TextEditingController();
  TextEditingController othersValue = TextEditingController();
  TextEditingController othersSub = TextEditingController();

// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController =
      TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController =
      TextEditingController();

  /// For Reports.................

  List<String> productNamesListForReport = [];
  TextEditingController productController = TextEditingController();
  bool isDefaultSet = false;
  void clearAllControllers() {
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
    // loadingList.clear();
    // unloadedList.clear();

    for (var item in loadingList) {
      item.controller.clear();
    }
    for (var item in unloadedList) {
      item.controller.clear();
    }

    notifyListeners();
  }

  Future<void> getAllProductsNameForReport({bool forceRefresh = false}) async {
    if (!forceRefresh && productNamesListForReport.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached productNamesListForReport in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsNameForReport',
    );
    try {
      final productData =
          await FirebaseFirestore.instance.collection("PRODUCTS").get();
      Set<String> uniqueProductNames = {};

      for (var doc in productData.docs) {
        if (doc.data().containsKey('PRODUCT_NAME')) {
          uniqueProductNames.add(doc['PRODUCT_NAME']);
        }
      }

      productNamesListForReport = ["All", ...uniqueProductNames];

      // Set default product if available
      if (!isDefaultSet) {
        productController.text = "All";
        selectedProduct = "";
        isDefaultSet = true;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      session.end();
    }
  }

  void setSelectedProduct(String productName) {
    productController.text = productName;
    selectedProduct = productName == "All" ? "" : productName;
    notifyListeners();
  }

  // DropDown..........

  // List<String> assignedRoutesForReport = ['Sales Executive', 'Routes'];
  // String selectedOptionForReport = 'Routes';
  //

  /// Report function...................

  List<List<String>> tableData = [];
  List<String> salesExecutiveListForReport = [];

  bool get hasError => errorMessage.isNotEmpty;
  bool isLoadinggg = true;
  String errorMessage = '';
  String selected = '';

  List<String> salesExecutiveNames = [];

  Future<void> fetchSalesExecutives({bool forceRefresh = false}) async {
    if (!forceRefresh && salesExecutiveNames.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached Sales Executives in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutives',
    );
    try {
      notifyListeners();

      salesExecutiveNames.clear();

      var snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID",
              isEqualTo: currentStaffDetails?.staffRegionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .where("STATUS", isEqualTo: "ACTIVE")
          .orderBy("STAFF_NAME")
          .get();
      print(
          "Fetching sales executives for region: ${currentStaffDetails?.staffRegionId}");

      List<StaffDetailsClass> salesExecs = [];

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          if (data["STAFF_JOB_ROLE"]?.toString() == "Sales Executive") {
            String staffName = data["STAFF_NAME"]?.toString() ?? '';
            if (staffName.isNotEmpty) {
              salesExecutiveNames.add(staffName);
            }

            String addedDate = '';
            if (data['ADDED_TIME'] != null) {
              if (data['ADDED_TIME'] is Timestamp) {
                addedDate = DateFormat('dd-MM-yyyy')
                    .format((data['ADDED_TIME'] as Timestamp).toDate());
              } else if (data['ADDED_TIME'] is String) {
                addedDate = data['ADDED_TIME'];
              }
            }
            String vacationFrom = '';
            String vacationTo = '';

            if (data['VACATION_FROM'] != null &&
                data['VACATION_FROM'] is Timestamp) {
              vacationFrom = DateFormat('dd-MM-yyyy')
                  .format((data['VACATION_FROM'] as Timestamp).toDate());
            }

            if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
              vacationTo = DateFormat('dd-MM-yyyy')
                  .format((data['VACATION_TO'] as Timestamp).toDate());
            }

            salesExecs.add(StaffDetailsClass(
              data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
              data['SECTION'] ?? '',
              data['TRANSFER_TO_ROUTE_ID'] ?? '',
              data['STAFF_JOB_ROLE'] ?? '',
              data['STAFF_ID'] ?? '',
              data['STAFF_REGION'] ?? '',
              data['STAFF_REGION_ID'] ?? '',
              data['STAFF_EMPLOYEE_ID'] ?? '',
              data['STAFF_EMIRATES_ID'] ?? '',
              (data['FIRST_NAME'] != null && data['FIRST_NAME'].toString().trim().isNotEmpty)
                  ? data['FIRST_NAME'].toString().trim()
                  : (data['STAFF_NAME'] ?? ''),
              data['STAFF_IMAGE_BASE64'] ?? '',
              data['STAFF_PHONE_NUMBER'] ?? '',
              data['STAFF_WHATSAPP_NUMBER'] ?? '',
              data['STAFF_LATITUDE']?.toString() ?? '',
              data['STAFF_LONGITUDE']?.toString() ?? '',
              getStringList(data['STAFF_ROUTE']),
              getStringList(data['STAFF_ROUTE_ID']),
              data['ACTIVE_CUSTOMER'] ?? 'NO',
              data['VACATION_STATUS'] ?? '',
              addedDate,
              vacationFrom,
              vacationTo,
              (data['CREDIT_LIMIT'] ?? 0).toDouble(),
            ));
          }
        }
      }

      if (currentStaffDetails != null &&
          currentStaffDetails!.staffRegion.isNotEmpty) {
        regionSalesExecutives[currentStaffDetails!.staffRegion] = salesExecs;
      }
    } catch (e) {
      print("Error fetching sales executives: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  // Get assigned routes from Firebase
  Future<void> getAssignedRoutesForReport({bool forceRefresh = false}) async {
    if (!forceRefresh && assignedRoutes.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached assigned routes for report in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAssignedRoutesForReport',
    );
    try {
      String currentOperatorId = currentStaffDetails?.staffId ?? '';
      if (currentOperatorId.isEmpty) {
        assignedRoutes = [];
        notifyListeners();
        return;
      }

      final routeData = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where('ASSIGNED_OPERATORS', arrayContains: currentOperatorId)
          .get();
      session.trackRead('ROUTES', 'query', routeData.docs.length);
      Set<String> uniqueRoutes = {};

      for (var doc in routeData.docs) {
        final data = doc.data();
        if (data.containsKey('ROUTE_NUMBER') && data['ROUTE_NUMBER'] != null) {
          uniqueRoutes.add(data['ROUTE_NUMBER'].toString());
        }
      }

      assignedRoutes = uniqueRoutes.toList();

      if (assignedRoutes.isNotEmpty && selected.isEmpty) {
        selected = assignedRoutes.first;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
    } finally {
      session.end();
    }
  }

  void setSelectedOptionForReport(String option) {
    // selectedOptionForReport = option;
    // getTransferReport();
    notifyListeners();
  }

// priffrence ...
  Future<bool> loginWithMobile(String mobile) async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: mobile)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> userData =
            querySnapshot.docs.first.data() as Map<String, dynamic>;

        await saveUserDataToPrefs(
            userData['staffId'], userData['staffName'], userData['staffPhone']);

        return true;
      }
      return false;
    } catch (e) {
      print('erorrorr: $e');
      return false;
    }
  }

  Future<void> saveUserDataToPrefs(
      String staffId, String staffName, String staffPhone) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLoggedIn', true);

    await prefs.setString('userId', staffId);
    await prefs.setString('userName', staffName);
    await prefs.setString('userPhone', staffPhone);
  }

  Future<Map<String, dynamic>> getUserDataFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return {
      'isLoggedIn': prefs.getBool('isLoggedIn') ?? false,
      'userId': prefs.getString('userId'),
      'userName': prefs.getString('userName'),
      'userPhone': prefs.getString('userPhone'),
    };
  }

  List<Map<String, dynamic>> specialOrderItems = [];
  List<SpecialOrderModelClass> specialOrderList = [];
  bool isLoadingSpecialOrders = false;

  Future<void> getOperatorSpecialOrders(String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getOperatorSpecialOrders',
    );
    try {
      isLoadingSpecialOrders = true;
      notifyListeners();

      specialOrderItems = [];
      specialOrderList = [];

      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final querySnapshot = await db
          .collection("SPECIAL_ORDER_REQUEST")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .where("ROUTE_NUMBER", arrayContains: routeNo)
          .get();
      session.trackRead('SPECIAL_ORDER_REQUEST', 'query', querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        // convert to model
        final orderModel = SpecialOrderModelClass.fromFirestore(doc.id, data);
        specialOrderList.add(orderModel);

        final filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          specialOrderItems.add({
            'label': '5 Gallon Bottle',
            'count': filledBottles,
            'icons': 'assets/manual pump.png'
          });
        }

        final otherProducts =
            List<Map<String, dynamic>>.from(data['OTHER_PRODUCTS'] ?? []);
        final mappedProducts = otherProducts.map((p) => {
              'label': p['productName'],
              'count': p['quantity'],
              'icons': 'assets/manual pump.png'
            });

        specialOrderItems.addAll(mappedProducts);
      }
    } catch (e) {
      print("Error fetching special orders: $e");
    } finally {
      session.end();
      isLoadingSpecialOrders = false;
      notifyListeners();
    }
  }

  int _totalFilledDamage = 0;
  int _totalEmptyDamage = 0;
  int _totalDamagedCount = 0;
  int _stockTransferDamageSum = 0;
  int _finalDamagedCount = 0;

  int get totalFilledDamage => _totalFilledDamage;
  int get totalEmptyDamage => _totalEmptyDamage;
  int get totalDamagedCount => _totalDamagedCount;
  int get stockTransferDamageSum => _stockTransferDamageSum;
  int get finalDamagedCount => _finalDamagedCount;

  Future<void> fetchDamageDataForOperator(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageDataForOperator',
    );
    try {
      _totalDamagedCount = 0;
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('operatorRegionId');
      print("regionid $regionId");
      print("route $routeNumber");

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();
      session.trackRead("MARK_DAMAGE", "query", querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
          totalFilledDamage +=
              (data['FILLED_FIVE_GALLON_BOTTLE'] as num).toInt();
        }

        if (data['EMPTY_FIVE_GALLON_BOTTLE'] != null) {
          totalEmptyDamage += (data['EMPTY_FIVE_GALLON_BOTTLE'] as num).toInt();
        }
      }

      int totalDamagedBottles = totalFilledDamage + totalEmptyDamage;

      _totalFilledDamage = totalFilledDamage;
      _totalEmptyDamage = totalEmptyDamage;
      _totalDamagedCount = totalDamagedBottles;

      print("total damage $totalDamagedBottles");

      await getStockTransferDamageSum(routeNumber);

      notifyListeners();
    } catch (e) {
      print("Error fetching damage data for operator: $e");
    } finally {
      session.end();
    }
  }

  Future<void> getStockTransferDamageSum(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferDamageSum',
    );
    try {
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('operatorRegionId');

      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.size);

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              Map<String, dynamic> productData =
                  product as Map<String, dynamic>;

              if (productData['productCategory'] ==
                      "Five Gallon Filled Damage Bottle" ||
                  productData['productCategory'] ==
                      "Empty Gallon Damage Bottle") {
                if (productData['quantity'] != null) {
                  _stockTransferDamageSum +=
                      (productData['quantity'] as num).toInt();
                }
              }
            }
          }
        }
        _finalDamagedCount = _totalDamagedCount - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCount;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCount");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCount");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCount;
    } finally {
      session.end();
    }
  }

  Future<void> getStockTransferDamageSumExe(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferDamageSumExe',
    );
    try {
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: executiveId)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.size);

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              Map<String, dynamic> productData =
                  product as Map<String, dynamic>;

              if (productData['productCategory'] ==
                      "Five Gallon Filled Damage Bottle" ||
                  productData['productCategory'] ==
                      "Empty Gallon Damage Bottle") {
                if (productData['quantity'] != null) {
                  _stockTransferDamageSum +=
                      (productData['quantity'] as num).toInt();
                }
              }
            }
          }
        }
        _finalDamagedCount = _totalDamagedCount - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCount;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCount");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCount");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCount;
    } finally {
      session.end();
    }
  }

  Future<void> fetchDamageDataForOperatorExe(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageDataForOperatorExe',
    );
    try {
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY", isEqualTo: executiveId)
          .get();
      session.trackRead('MARK_DAMAGE', 'query', querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
          totalFilledDamage +=
              (data['FILLED_FIVE_GALLON_BOTTLE'] as num).toInt();
        }

        if (data['EMPTY_FIVE_GALLON_BOTTLE'] != null) {
          totalEmptyDamage += (data['EMPTY_FIVE_GALLON_BOTTLE'] as num).toInt();
        }
      }

      int totalDamagedBottles = totalFilledDamage + totalEmptyDamage;

      _totalFilledDamage = totalFilledDamage;
      _totalEmptyDamage = totalEmptyDamage;
      _totalDamagedCount = totalDamagedBottles;
      await getStockTransferDamageSumExe(executiveId);
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data for operator: $e");
    } finally {
      session.end();
    }
  }

  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  bool isLoadingExcessShortage = false;
  Future<void> getExcessShortageData(String route) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageData',
    );
    try {
      print("route........$route");
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];
      excessItems = [];

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .where("ROUTE_NUMBER", arrayContains: route)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final type = data['TYPE'] ?? "Excess";
        final products =
            List<Map<String, dynamic>>.from(data['OTHER_PRODUCTS'] ?? []);

        final mappedProducts = products.map((p) => {
              'name': p['productName'],
              'count': p['quantity'],
            });

        if (type == "Shortage") {
          shortageItems.addAll(mappedProducts);
        } else {
          excessItems.addAll(mappedProducts);
        }
      }

      shortageItems.addAll(excessItems);
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
    } finally {
      session.end();
      isLoadingExcessShortage = false;
      notifyListeners();
    }
  }

  Future<void> getExcessShortageDataExe(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageDataExe',
    );
    try {
      print("route........" + executiveId);
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];
      excessItems = [];

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final db = FirebaseFirestore.instance;
      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY", isEqualTo: executiveId)
          .get();
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String type = data['TYPE'] ?? "Excess";

        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          Map<String, dynamic> item = {
            'name': 'Five Gallon Bottle',
            'count': filledBottles
          };

          if (type == "Shortage") {
            shortageItems.add(item);
          } else {
            excessItems.add(item);
          }
        }
        int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        if (emptyBottles > 0) {
          Map<String, dynamic> item = {
            'name': 'Empty Five Gallon',
            'count': emptyBottles,
            'type': type
          };

          if (type == "Shortage") {
            shortageItems.add(item);
          } else {
            excessItems.add(item);
          }
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          Map<String, dynamic> item = {
            'name': product['productName'],
            'count': product['quantity']
          };

          if (type == "Shortage") {
            shortageItems.add(item);
          } else {
            excessItems.add(item);
          }
        }
      }
      shortageItems.addAll(excessItems);
      isLoadingExcessShortage = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  // Transfer Report.........
  bool isChangingExecutive = false;
  DateTime _fromDateForReport = DateTime.now();
  DateTime _toDateForReport = DateTime.now();
  bool _isForReport = false;

  DateTime get fromDateForReport => _fromDateForReport;

  DateTime get toDateForReport => _toDateForReport;

  bool get isForReport => _isForReport;

  void setFromDateForReport(DateTime date) {
    _fromDateForReport = date;
    notifyListeners();
    if (_toDateForReport != null) {
      getTransferReport();
    }
  }

  void setToDateForReport(DateTime date) {
    _toDateForReport = date;
    notifyListeners();
    getTransferReport();
  }

  void updateDatesWithoutFetch(DateTime from, DateTime to) {
    _fromDateForReport = from;
    _toDateForReport = to;
    notifyListeners();
  }

  Future<List<StockTransferClass>> getTransferReport() async {
    List<StockTransferClass> stockTransfers = [];
    try {
      DateTime from = activeFromDate ?? _fromDateForReport;
      DateTime to = activeToDate ?? _toDateForReport;

      String startDate = "${from.year}-${from.month.toString().padLeft(2, '0')}-${from.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate = "${to.year}-${to.month.toString().padLeft(2, '0')}-${to.day.toString().padLeft(2, '0')} 23:59:59";

      // Timestamp startTimestamp = Timestamp.fromDate(startDate);
      // Timestamp endTimestamp = Timestamp.fromDate(endDate);

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: [
        "Store Manager",
        "Store Operator",
        "Driver",
        "Sales Executive"
      ]);
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('TRANSFER_STATUS', isLessThanOrEqualTo: 'Approved');

      final QuerySnapshot querySnapshot = await query.get();
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        StockTransferClass transfer = StockTransferClass(
          transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
          executiveName: data['SALES_EXECUTIVE_NAME'],
          routeNumber: data['ROUTE_NUMBER'] != null
              ? (data['ROUTE_NUMBER'] is List
                  ? (data['ROUTE_NUMBER'] as List).join(', ')
                  : data['ROUTE_NUMBER'].toString())
              : '',
          regionName: data['REGION_NAME'],
          regionId: data['REGION_ID'],
          transferType: data['TRANSFER_TYPE'],
          transferId: data['TRANSFER_ID'],
          id: data['ID'],
          fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'],
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
          otherProducts: data['OTHER_PRODUCTS'] is List
              ? {'OTHER_PRODUCTS': data['OTHER_PRODUCTS']}
              : data['OTHER_PRODUCTS'],
          addedBy: data['ADDED_BY'],
          addedByType: data['ADDED_BY_TYPE'],
          addedDate: data['ADDED_DATE'] is Timestamp
              ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
              : data['ADDED_DATE'],
          transferTo: data['TRANSFER_TO'],
          transferStatus: data['TRANSFER_STATUS'],
          approvedDate: data['APPROVED_DATE'] is Timestamp
              ? (data['APPROVED_DATE'] as Timestamp).toDate().toString()
              : data['APPROVED_DATE'],
          approvedBy: data['APPROVED_BY'],
          approvedUserType: data['APPROVED_USER_TYPE'],
        );

        stockTransfers.add(transfer);
      }
    } catch (e) {
      print('eerror fetch inventory reports,..... $e');
    }

    return stockTransfers;
  }

  List<List<String>> prepareRouteData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    final routeFilter = activeRoute;
    final productFilter = activeProduct;
    for (var transfer in transfers) {
      if (transfer.transferTo == "Route" &&
          (routeFilter.isEmpty ||
              transfer.routeNumber == routeFilter ||
              transfer.transferToRouteNumber == routeFilter)) {
        final date = transfer.addedDate != null
            ? DateFormat('dd/MM/yyyy')
                .format(DateTime.parse(transfer.addedDate!))
            : '';
        final time = transfer.addedDate != null
            ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
            : '';
        final routeName = transfer.transferToRouteNumber != null &&
                transfer.transferToRouteNumber!.isNotEmpty
            ? " ${transfer.transferToRouteNumber}"
            : " ${transfer.routeNumber ?? ''}";

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == emptyFiveGallonProductName) {
              loadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (productFilter.isEmpty ||
                  productFilter == product['productName']) {
                loadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  routeName,
                  loadedValue,
                  unloadedValue,
                ]);
              }
            }
          }
        } else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == fiveGallonProductName) {
              unloadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == emptyFiveGallonProductName) {
              unloadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (productFilter.isEmpty ||
                  productFilter == product['productName']) {
                unloadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  routeName,
                  loadedValue,
                  unloadedValue,
                ]);
              }
            }
          }
        }
      }
    }
    return rows;
  }

  List<List<String>> prepareExecutiveData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];
    final execFilter = activeExecutive;
    final productFilter = activeProduct;

    for (var transfer in transfers) {
      if (transfer.transferTo == "Sales Executive" &&
          (execFilter.isEmpty ||
              transfer.executiveName == execFilter)) {
        final date = transfer.addedDate != null
            ? DateFormat('dd/MM/yyyy')
                .format(DateTime.parse(transfer.addedDate!))
            : '';
        final time = transfer.addedDate != null
            ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
            : '';

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == emptyFiveGallonProductName) {
              loadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (productFilter.isEmpty ||
                  productFilter == product['productName']) {
                loadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  " ${transfer.executiveName}",
                  loadedValue,
                  unloadedValue,
                ]);
              }
            }
          }
        } else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == fiveGallonProductName) {
              unloadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            if (productFilter.isEmpty ||
                productFilter == emptyFiveGallonProductName) {
              unloadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (productFilter.isEmpty ||
                  productFilter == product['productName']) {
                unloadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  " ${transfer.executiveName}",
                  loadedValue,
                  unloadedValue,
                ]);
              }
            }
          }
        }
      }
    }
    return rows;
  }

  DateTime? activeFromDate;
  DateTime? activeToDate;
  String activeProduct = '';
  String activeRoute = '';
  String activeExecutive = '';
  String activeOption = 'Routes';

  void applySearchFilters() {
    activeFromDate = _fromDateForReport;
    activeToDate = _toDateForReport;
    activeProduct = selectedProduct;
    activeRoute = selectedRouteForReport;
    activeExecutive = selectedExecutiveForStock;
    activeOption = selectedOptionForReport.isEmpty ? 'Routes' : selectedOptionForReport;
    notifyListeners();
  }

  String selectedRouteForReport = '';
  List<String> assignedRoutesForReport = [];

  void setSelectedRouteForReport(String route) {
    selectedRouteForReport = route.trim();
    print("Selected Route Set: '$selectedRouteForReport'");
    notifyListeners();
  }

  String selectedFilter = '';
  String selectedProduct = '';
  String fiveGallonProductName = "";
  String emptyFiveGallonProductName = "";

  void setSelectedFilterAndResetProduct(String filter) {
    selectedFilter = filter;
    selectedProduct = "";
    productController.text = "All";
    notifyListeners();
  }

  void setSelectedProductFilter(String productName) {
    productController.text = productName;
    selectedProduct = productName == "All" ? "" : productName;
    notifyListeners();
  }

  Future<void> selectDateForReport(
    BuildContext context,
    DateTime initialDate,
    Function(DateTime) onDateSelected,
  ) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      onDateSelected(pickedDate);
    }
  }

  // Future<void> loadRoutesForRegionForReport(String regionName) async {
  //   assignedRoutesForReport = await getRouteNumbersByRegion(regionName);
  //
  //   if (assignedRoutesForReport.isEmpty) {
  //     assignedRoutesForReport = ['No routes found for your region'];
  //   }
  //
  //   notifyListeners();
  // }
  Future<void> loadRoutesForRegionForReport(String regionName) async {
    final List<RouteModel> routeModels =
        await getRouteNumbersByRegion(regionName);

    assignedRoutesForReport =
        routeModels.map((route) => route.routeNo).toList();

    if (assignedRoutesForReport.isEmpty) {
      assignedRoutesForReport = ['No routes found for your region'];
    }

    notifyListeners();
  }

  List<String> assignedRoutesForReportt = ['Sales Executive', 'Routes'];
  String selectedOptionForReport = 'Routes';

  void selectTypeReport(String route) {
    if (selectedOptionForReport != route) {
      selectedOptionForReport = route;
      selected = '';

      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  Future<void> loadProductNames({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        fiveGallonProductName.isNotEmpty &&
        emptyFiveGallonProductName.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached product names in DbProviderForStoreOperator");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadProductNames',
    );
    try {
      QuerySnapshot fiveGallonSnapshot = await FirebaseFirestore.instance
          .collection("PRODUCTS")
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Bottle')
          .get();
      session.trackRead('PRODUCTS', 'query', fiveGallonSnapshot.size);

      if (fiveGallonSnapshot.docs.isNotEmpty) {
        for (var doc in fiveGallonSnapshot.docs) {
          if (doc.data() is Map<String, dynamic>) {
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            if (data['PRODUCT_NAME'].toString().contains('Filled')) {
              fiveGallonProductName = data['PRODUCT_NAME'];
            } else if (data['PRODUCT_NAME'].toString().contains('Empty')) {
              emptyFiveGallonProductName = data['PRODUCT_NAME'];
            }
          }
        }
      }

      if (fiveGallonProductName.isNotEmpty) {
        selectedProduct = "";
        productController.text = "All";
      }

      notifyListeners();
    } catch (e) {
      print('Error loading product names: $e');
    } finally {
      session.end();
    }
  }

  /// Stock transfer new Design and functions ................
  Set<String> _expandedItems = {};

  String _getUniqueKey(String productId, String sectionType) {
    return "$productId:$sectionType";
  }

  bool isItemExpanded(String productId, {String sectionType = 'unloaded'}) {
    final uniqueKey = _getUniqueKey(productId, sectionType);
    return _expandedItems.contains(uniqueKey);
  }

  void toggleItemExpansion(String productId,
      {String sectionType = 'unloaded'}) {
    final uniqueKey = _getUniqueKey(productId, sectionType);

    if (_expandedItems.contains(uniqueKey)) {
      _expandedItems.remove(uniqueKey);
    } else {
      _expandedItems.add(uniqueKey);
    }

    notifyListeners();
  }

  /// fetch daily closing report for route.................

  int totalLoadedCount = 0;
  int totalEmptyCount = 0;
  int totalEmptybottleCount = 0;
  int damagedCount = 0;
  int shortageCount = 0;
  int excessCount = 0;
  int totalSalesCount = 0;
  int newAgreementCount = 0;
  int extraAgreementCount = 0;
  int cancelAgreementCount = 0;
  int returnAgreementCount = 0;
  int lostAgreementCount = 0;
  int balance = 0;
  int totalDepositCount = 0;
  int depositBottles = 0;
  int depositBottlesCount = 0;
  int cancelFocBottle = 0;
  int newCustomerCount = 0;
  int customerDamage = 0;
  int newPetBottleCustomerCount = 0;

  bool isLoadingDailyClosingRoute = false;
  List<ProductSummary> dailyProductSummaryList = [];
  Future<void> fetchDailyFinalClosingCounts({
    required String routeNumber,
  })
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyFinalClosingCounts',
    );
    isLoadingDailyClosingRoute = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? operatorRegionId = prefs.getString('operatorRegionId');
    print("Starting update for route: $routeNumber, region: $operatorRegionId");

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    final String startOfDayStr =
        "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
    final String endOfDayStr =
        "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
    int empty = 0;
    int emptybottle = 0;
    int damaged = 0;
    int shortage = 0;
    int excess = 0;
    int sales = 0;
    int newAgreement = 0;
    int extraAgreement = 0;
    int returnAgreement = 0;
    int cancelAgreement = 0;
    int lostAgreement = 0;
    int? customerCount = 0;
    int? petBottleCustomerCount = 0;
    totalDepositCount = 0;
    depositBottles = 0;
    cancelFocBottle = 0;
    customerDamage = 0;
    // print('===== DEBUG VALUES =====');
    // print('empty = $empty');
    // print('emptybottle = $emptybottle');
    // print('damaged = $damaged');
    // print('shortage = $shortage');
    // print('excess = $excess');
    // print('sales = $sales');
    // print('newAgreement = $newAgreement');
    // print('extraAgreement = $extraAgreement');
    // print('returnAgreement = $returnAgreement');
    // print('cancelAgreement = $cancelAgreement');
    // print('lostAgreement = $lostAgreement');
    // print('balance = $balance');
    // print('=========================');
    // ── Run all 7 independent query futures in parallel ─────────────────────
    final results = await Future.wait([
      FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ROUTE_NUMBER', arrayContains: routeNumber)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where("FROM", isEqualTo: "SALESMAN_REPLACE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ROUTE_NUMBER', arrayContains: routeNumber)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
      FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("RECENTLY_ADDED", isEqualTo: "YES")
          .where(
        'ADDED_DATE',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
      )
          .where(
        'ADDED_DATE',
        isLessThanOrEqualTo: Timestamp.fromDate(endOfDay),
      )
          .count()
          .get(),
      FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("RECENTLY_ADDED", isEqualTo: "YES")
          .where("PET_BOTTLE_CUSTOMER", isEqualTo: "YES")
          .where(
        'ADDED_DATE',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
      )
          .where(
        'ADDED_DATE',
        isLessThanOrEqualTo: Timestamp.fromDate(endOfDay),
      )
          .count()
          .get(),
      FirebaseFirestore.instance
          .collection('SHORTAGE_OR_EXCESS')
          .where('ROUTE_NUMBER', arrayContains: routeNumber)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .get(),
      db
          .collection('BILLS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
      FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_ADMIN_TYPE', whereIn: ["DRIVER", "SALESMAN"])
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
    ]);

    final customerDamageSnapshot = results[0] as AggregateQuerySnapshot;
    final damageSnapshot = results[1] as QuerySnapshot<Map<String, dynamic>>;
    final totalCustomerSnapshot = results[2] as AggregateQuerySnapshot;
    final petBottleCustomerSnapshot = results[3] as AggregateQuerySnapshot;
    final shortageOrExcessSnapshot =
        results[4] as QuerySnapshot<Map<String, dynamic>>;
    final salesSnapshot = results[5] as QuerySnapshot<Map<String, dynamic>>;
    final agreementSnapshot = results[6] as QuerySnapshot<Map<String, dynamic>>;

    session.trackRead('MARK_DAMAGE', 'aggregate', 1);
    session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);
    session.trackRead(
        'SHORTAGE_OR_EXCESS', 'query', shortageOrExcessSnapshot.docs.length);
    session.trackRead('BILLS', 'query', salesSnapshot.docs.length);
    session.trackRead(
        'SERVICE_AGREEMENTS', 'query', agreementSnapshot.docs.length);

    customerDamage =
        customerDamageSnapshot.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ??
            0;

    final totalCustomerCount = totalCustomerSnapshot.count ?? 0;
    petBottleCustomerCount = petBottleCustomerSnapshot.count ?? 0;
    customerCount = totalCustomerCount - petBottleCustomerCount;

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      if (data['FROM']?.toString() != "SALESMAN_REPLACE") {
        final filled =
            int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        final emptyVal =
            int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        damaged += filled + emptyVal;
      }
    }

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final status = data['TYPE']?.toString() ?? '';

      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final category = product['productCategory']?.toString() ?? '';
          if (category == "Five Gallon Bottle") {
            final quantity = (product['quantity'] is num)
                ? (product['quantity'] as num).toInt()
                : int.tryParse(product['quantity'].toString()) ?? 0;
            otherProductsCount += quantity;
          }
        }
      }

      final totalCount = otherProductsCount;
      if (status == 'Shortage') {
        shortage += totalCount;
      }

      if (status == 'Excess') {
        excess += totalCount;
      }
    }

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles =
          int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      sales += bottles;
      final cancelFoc =
          int.tryParse(data['CANCEL_FOC_BOTTLES']?.toString() ?? '0') ?? 0;
      cancelFocBottle += cancelFoc;
    }

    for (var doc in agreementSnapshot.docs) {
      final data = doc.data();
      final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';
      final fiveGallonBottle =
          data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
      final totalCount = (fiveGallonBottle?['TOTAL_COUNT'] is num)
          ? (fiveGallonBottle!['TOTAL_COUNT'] as num).toInt()
          : 0;
      final totalCountForNewAndExtra = (fiveGallonBottle?['FACILITY'] is num)
          ? (fiveGallonBottle!['FACILITY'] as num).toInt()
          : 0;

      final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
          ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
          : 0;

      if (type == 'EXTRA') {
        depositBottles += depositCount;
        extraAgreement += totalCountForNewAndExtra;
      } else if (type == 'NEW') {
        newAgreement += totalCountForNewAndExtra;
        depositBottles += depositCount;
      } else if (type == 'RETURN') {
        final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
            ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
            : 0;

        totalDepositCount += depositCount;
        returnAgreement += totalCount;
      } else if (type == 'CANCEL') {
        cancelAgreement += totalCount;
      } else if (type == 'LOST') {
        lostAgreement += totalCount;
      }
    }
    print("Agreement Summary:");
    print("   EXTRA   : $extraAgreement");
    print("   NEW     : $newAgreement");
    print("   RETURN  : $returnAgreement");
    print("   CANCEL  : $cancelAgreement");
    print("   LOST    : $lostAgreement");

    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount = sales;
    newAgreementCount = newAgreement;
    depositBottlesCount = depositBottles;
    extraAgreementCount = extraAgreement;
    returnAgreementCount = returnAgreement;
    cancelAgreementCount = cancelAgreement;
    lostAgreementCount = lostAgreement;
    totalEmptybottleCount = emptybottle;
    newCustomerCount = customerCount!;
    newPetBottleCustomerCount = petBottleCustomerCount!;

    isLoadingDailyClosingRoute = false;
    notifyListeners();
    session.end();
  }

  Future<void> fetchDailyFinalClosingCountsExecutive({
    required String executiveId,
  })
  async {
    final session = await FirestoreLogger.I.startSession(functionName: "fetchDailyFinalClosingCountsExecutive");
    isLoadingDailyClosingRoute = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? operatorRegionId = prefs.getString('operatorRegionId');
    print(
        "Starting update for executive: $executiveId, region: $operatorRegionId");

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    final String startOfDayStr =
        "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
    final String endOfDayStr =
        "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
    int loaded = 0;
    int empty = 0;
    int emptybottle = 0;
    int damaged = 0;
    int shortage = 0;
    int excess = 0;
    int sales = 0;
    int newAgreement = 0;
    int extraAgreement = 0;
    int returnAgreement = 0;
    int cancelAgreement = 0;
    int lostAgreement = 0;
    int? customerCount = 0;
    int? petBottleCustomerCount = 0;
    totalDepositCount = 0;
    depositBottles = 0;
    customerDamage = 0;
    // print('===== DEBUG VALUES =====');
    // print('loaded = $loaded');
    // print('empty = $empty');
    // print('emptybottle = $emptybottle');
    // print('damaged = $damaged');
    // print('shortage = $shortage');
    // print('excess = $excess');
    // print('sales = $sales');
    // print('newAgreement = $newAgreement');
    // print('extraAgreement = $extraAgreement');
    // print('returnAgreement = $returnAgreement');
    // print('cancelAgreement = $cancelAgreement');
    // print('lostAgreement = $lostAgreement');
    // print(    // ── Run all 6 independent query futures in parallel ─────────────────────
    final results = await Future.wait([
      FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ADDED_BY', isEqualTo: executiveId)
          .where("FROM", isEqualTo: "SALES_EXECUTIVE_REPLACE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),
      FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ADDED_BY', isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
      FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where("ADDED_BY_ID", isEqualTo: executiveId)
          .where("RECENTLY_ADDED", isEqualTo: "YES")
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .count()
          .get(),
      FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where("ADDED_BY_ID", isEqualTo: executiveId)
          .where("RECENTLY_ADDED", isEqualTo: "YES")
          .where("PET_BOTTLE_CUSTOMER", isEqualTo: "YES")
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .count()
          .get(),
      FirebaseFirestore.instance
          .collection('SHORTAGE_OR_EXCESS')
          .where('ADDED_BY', isEqualTo: executiveId)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .get(),
      db
          .collection('BILLS')
          .where('ADDED_BY_ID', isEqualTo: executiveId)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
      FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('ADDED_BY_ID', isEqualTo: executiveId)
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr)
          .get(),
    ]);

    final customerDamageSnapshot = results[0] as AggregateQuerySnapshot;
    final damageSnapshot = results[1] as QuerySnapshot<Map<String, dynamic>>;
    final totalCustomerSnapshot = results[2] as AggregateQuerySnapshot;
    final petBottleCustomerSnapshot = results[3] as AggregateQuerySnapshot;
    final shortageOrExcessSnapshot =
        results[4] as QuerySnapshot<Map<String, dynamic>>;
    final salesSnapshot = results[5] as QuerySnapshot<Map<String, dynamic>>;
    final agreementSnapshot = results[6] as QuerySnapshot<Map<String, dynamic>>;

    session.trackRead('MARK_DAMAGE', 'agg', 1);
    session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);
    session.trackRead('CUSTOMERS', 'count', 1);
    session.trackRead(
        'SHORTAGE_OR_EXCESS', 'query', shortageOrExcessSnapshot.docs.length);
    session.trackRead('BILLS', 'query', salesSnapshot.docs.length);
    session.trackRead(
        'SERVICE_AGREEMENTS', 'query', agreementSnapshot.docs.length);

    customerDamage =
        customerDamageSnapshot.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ??
            0;

    final totalCustomerCount = totalCustomerSnapshot.count ?? 0;
    petBottleCustomerCount = petBottleCustomerSnapshot.count ?? 0;
    customerCount = totalCustomerCount - petBottleCustomerCount!;

    for (var doc in damageSnapshot.docs) {
      final data = doc.data();
      if (data['FROM']?.toString() != "SALES_EXECUTIVE_REPLACE") {
        final filled =
            int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        final emptyVal =
            int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
        damaged += filled + emptyVal;
      }
    }

    for (var doc in shortageOrExcessSnapshot.docs) {
      final data = doc.data();
      final filled = 0;
      final status = data['TYPE']?.toString() ?? '';

      int otherProductsCount = 0;
      if (data['OTHER_PRODUCTS'] != null) {
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>;
        for (var product in otherProducts) {
          final category = product['productCategory']?.toString() ?? '';
          if (category == "Five Gallon Bottle") {
            final quantity = (product['quantity'] is num)
                ? (product['quantity'] as num).toInt()
                : int.tryParse(product['quantity'].toString()) ?? 0;
            otherProductsCount += quantity;
          }
        }
      }

      final totalCount = filled + otherProductsCount;

      if (status == 'Shortage') {
        shortage += totalCount;
      }

      if (status == 'Excess') {
        excess += totalCount;
      }
    }

    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final bottles =
          int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE'].toString()) ?? 0;
      sales += bottles;
    }

    for (var doc in agreementSnapshot.docs) {
      final data = doc.data();
      final type = data['AGREEMENT_TYPE']?.toString().toUpperCase() ?? '';
      final fiveGallonBottle =
          data['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
      final totalCount = (fiveGallonBottle?['TOTAL_COUNT'] is num)
          ? (fiveGallonBottle!['TOTAL_COUNT'] as num).toInt()
          : 0;
      final totalCountForNewAndExtra = (fiveGallonBottle?['FACILITY'] is num)
          ? (fiveGallonBottle!['FACILITY'] as num).toInt()
          : 0;

      final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
          ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
          : 0;

      if (type == 'EXTRA') {
        depositBottles += depositCount;
        extraAgreement += totalCountForNewAndExtra;
      } else if (type == 'NEW') {
        newAgreement += totalCountForNewAndExtra;
        depositBottles += depositCount;
      } else if (type == 'RETURN') {
        final depositCount = (fiveGallonBottle?['DEPOSIT'] is num)
            ? (fiveGallonBottle!['DEPOSIT'] as num).toInt()
            : 0;

        totalDepositCount += depositCount;
        returnAgreement += totalCount;
      } else if (type == 'CANCEL') {
        cancelAgreement += totalCount;
      } else if (type == 'LOST') {
        lostAgreement += totalCount;
      }
    }

    totalLoadedCount = loaded;
    totalEmptyCount = empty;
    damagedCount = damaged;
    shortageCount = shortage;
    excessCount = excess;
    totalSalesCount = sales;
    newAgreementCount = newAgreement;
    depositBottlesCount = depositBottles;
    extraAgreementCount = extraAgreement;
    returnAgreementCount = returnAgreement;
    cancelAgreementCount = cancelAgreement;
    lostAgreementCount = lostAgreement;
    totalEmptybottleCount = emptybottle;
    newCustomerCount = customerCount!;
    newPetBottleCustomerCount = petBottleCustomerCount!;

    print("Total Loaded: $totalLoadedCount");
    print("Total Empty: $totalEmptyCount");
    print("Total Damaged: $damagedCount");
    print("Total shortage: $shortageCount");
    print("Total add: $excessCount");
    print("Total sales: $totalSalesCount");

    isLoadingDailyClosingRoute = false;
    notifyListeners();
    session.end();
  }

  Future<void> fetchDailyFinalProductsDetails({
    String? routeNumber,
    String? executiveId,
    required String regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyFinalProductsDetails',
    );
    try {
    print("Regeionid for closing report" + regionId);
    if (routeNumber != null) print("route" + routeNumber);
    if (executiveId != null) print("executiveId" + executiveId);

    dailyProductSummaryList.clear();

    final now = DateTime.now();
    final String startOfDayStr =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final String endOfDayStr =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    Query query = FirebaseFirestore.instance.collection('STOCK_TRANSFER');

    if (executiveId != null) {
      query = query.where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId);
    } else if (routeNumber != null) {
      query = query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber);
    }

    query = query
        .where('REGION_ID', isEqualTo: regionId)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDayStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDayStr);
    final snapshot = await query.get();
    session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName =
              item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType =
              item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint(
                "Invalid or zero quantity: $quantityStr for product $productName");
          }

          if (transferType == 'LOADED') {
            productLoadedCountMap[productName] =
                (productLoadedCountMap[productName] ?? 0) + quantity;
          } else if (transferType == 'UNLOADED') {
            productUnloadedCountMap[productName] =
                (productUnloadedCountMap[productName] ?? 0) + quantity;
          }
        }
      }
    }

    final allProductNames = {
      ...productLoadedCountMap.keys,
      ...productUnloadedCountMap.keys,
    };

    for (var name in allProductNames) {
      final loaded = productLoadedCountMap[name] ?? 0;
      final unloaded = productUnloadedCountMap[name] ?? 0;
      dailyProductSummaryList.add(
        ProductSummary(name: name, loaded: loaded, unloaded: unloaded),
      );
    }

    notifyListeners();
    } finally {
      session.end();
    }
  }

  /// for new table ..........

  List<StockTransferClassForReport> allTransferDocuments = [];
  List<StockTransferClassForReport> loadedTransfers = [];
  List<StockTransferClassForReport> unloadedTransfers = [];
  bool _isLoadingStockTransfer = false;
  bool get isLoadingStockTransfer => _isLoadingStockTransfer;

  Future<void> fetchAllStockTransferData(
      {String? routeNumber, String? executiveId})
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllStockTransferData',
    );
    _isLoadingStockTransfer = true;
    notifyListeners();

    try {
      allTransferDocuments.clear();
      loadedTransfers.clear();
      unloadedTransfers.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');

      final now = DateTime.now();
      final String startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final String endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      Query baseQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay);

      if (executiveId != null) {
        baseQuery =
            baseQuery.where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId);
      } else if (routeNumber != null) {
        baseQuery =
            baseQuery.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber);
      }

      final snapshot = await baseQuery.get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      Set<String> processedIds = {};

      for (var doc in snapshot.docs) {
        if (processedIds.contains(doc.id)) continue;

        final data = doc.data() as Map<String, dynamic>;
        final transferModel = StockTransferClassForReport.fromMap(data);

        processedIds.add(doc.id);
        allTransferDocuments.add(transferModel);

        if (transferModel.transferType?.toUpperCase() == 'LOADED') {
          loadedTransfers.add(transferModel);
        } else if (transferModel.transferType?.toUpperCase() == 'UNLOADED') {
          unloadedTransfers.add(transferModel);
        }
      }

      /// Extra unload query for executive
      if (executiveId != null) {
        final extraSnapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('ADDED_BY', isEqualTo: executiveId)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get();
        session.trackRead('STOCK_TRANSFER', 'query', extraSnapshot.docs.length);

        for (var doc in extraSnapshot.docs) {
          if (processedIds.contains(doc.id)) continue;

          final data = doc.data() as Map<String, dynamic>;
          final model = StockTransferClassForReport.fromMap(data);

          processedIds.add(doc.id);
          unloadedTransfers.add(model);
          allTransferDocuments.add(model);
        }
      }

      /// Extra unload query for route
      if (routeNumber != null) {
        final extraSnapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('ROUTE_NUMBER', arrayContains: routeNumber)
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('REGION_ID', isEqualTo: operatorRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get();
        session.trackRead('STOCK_TRANSFER', 'query', extraSnapshot.docs.length);

        for (var doc in extraSnapshot.docs) {
          if (processedIds.contains(doc.id)) continue;

          final data = doc.data() as Map<String, dynamic>;
          final model = StockTransferClassForReport.fromMap(data);

          processedIds.add(doc.id);
          unloadedTransfers.add(model);
          allTransferDocuments.add(model);
        }
      }

      /// Sorting
      unloadedTransfers.sort((a, b) => a.addedDate!.compareTo(b.addedDate!));
      loadedTransfers.sort((a, b) => a.addedDate!.compareTo(b.addedDate!));
      allTransferDocuments.sort((a, b) => a.addedDate!.compareTo(b.addedDate!));

      _calculateAllCounts();

      if (executiveId != null) {
        await fetchDailyFinalProductsDetails(
            executiveId: executiveId, regionId: operatorRegionId!);
        await fetchSalesData(executiveId: executiveId);
      } else if (routeNumber != null) {
        await fetchDailyFinalProductsDetails(
            routeNumber: routeNumber, regionId: operatorRegionId!);
        await fetchSalesData(routeNumber: routeNumber);
      }
    } catch (e) {
      print("Error fetching stock transfer data: $e");
    }

    _isLoadingStockTransfer = false;
    notifyListeners();
    session.end();
  }

  void _calculateAllCounts() {
    totalLoadedCount = 0;
    totalEmptyCount = 0;
    totalEmptybottleCount = 0;
    for (var transfer in loadedTransfers) {
      totalLoadedCount += transfer.fiveGallonBottle ?? 0;
      totalEmptyCount += transfer.emptyFiveGallonBottle ?? 0;
    }
    for (var transfer in unloadedTransfers) {
      totalEmptybottleCount += transfer.unloadedEmptyFiveGallonBottle ?? 0;
    }
  }

  int getProductCountFromTransfer(StockTransferClassForReport transfer,
      String productName, String transferType) {
    if (productName.toUpperCase() == "FILLED FIVE GALLON BOTTLE" ||
        productName.toUpperCase() == "FILLED 5 GALLON") {
      if (transferType.toUpperCase() == 'LOADED') {
        return transfer.fiveGallonBottle ?? 0;
      } else if (transferType.toUpperCase() == 'UNLOADED') {
        return transfer.fiveGallonBottle ?? 0;
      }
    }
    if (productName.toUpperCase() == "EMPTY FIVE GALLON BOTTLE" ||
        productName.toUpperCase() == "EMPTY 5 GALLON") {
      if (transferType.toUpperCase() == 'LOADED') {
        return transfer.emptyFiveGallonBottle ?? 0;
      } else if (transferType.toUpperCase() == 'UNLOADED') {
        return transfer.emptyFiveGallonBottle ?? 0;
      }
    }
    if (transfer.otherProducts != null) {
      final products =
          transfer.otherProducts!['OTHER_PRODUCTS'] as List<dynamic>?;
      if (products != null) {
        for (var product in products) {
          final pName =
              product['productName']?.toString().trim().toUpperCase() ?? '';
          final pTransferType =
              product['transferType']?.toString().trim().toUpperCase() ?? '';

          if (pName == productName.toUpperCase() &&
              pTransferType == transferType.toUpperCase()) {
            return int.tryParse(product['quantity'].toString()) ?? 0;
          }
        }
      }
    }

    return 0;
  }

  int getLoadedProductCount(String productName, int documentIndex) {
    if (documentIndex >= loadedTransfers.length) return 0;
    return getProductCountFromTransfer(
        loadedTransfers[documentIndex], productName, 'LOADED');
  }

  int getUnloadedProductCount(String productName, int documentIndex) {
    if (documentIndex >= unloadedTransfers.length) return 0;
    return getProductCountFromTransfer(
        unloadedTransfers[documentIndex], productName, 'UNLOADED');
  }

  int getTotalProductCount(String productName, String transferType) {
    int total = 0;
    List<StockTransferClassForReport> transfers =
        transferType.toUpperCase() == 'LOADED'
            ? loadedTransfers
            : unloadedTransfers;

    for (var transfer in transfers) {
      total += getProductCountFromTransfer(transfer, productName, transferType);
    }

    return total;
  }

  /// fetch today sales.....

  List<Map<String, dynamic>> salesDataList = [];

  Future<void> fetchSalesData(
      {String? routeNumber, String? executiveId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesData',
    );
    try {
      print("started..........................");
      salesDataList.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');

      final now = DateTime.now();
      final String startOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final String endOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      Query query = FirebaseFirestore.instance.collection('BILLS');
      if (executiveId != null) {
        query = query.where('ADDED_BY_ID', isEqualTo: executiveId);
      } else if (routeNumber != null) {
        query = query
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
      }

      query = query
          .where('REGION_ID', isEqualTo: operatorRegionId)
          .where('BILL_TYPE', isEqualTo: 'SALE')
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDayStr);

      final snapshot = await query.get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);

      Map<String, int> productQuantities = {};
      Map<String, Map<String, dynamic>> productData = {};

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        // FILLED FIVE GALLON BOTTLE

        // ---- FIVE GALLON BOTTLE ----
        final int filled = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
        final int coupon = (data["COUPON_COUNT"] ?? 0).toInt();
        final int foc = (data["FOC_BOTTLES"] ?? 0).toInt();
        final int mfoc = (data["M_FOC_BOTTLES"] ?? 0).toInt();
        final double waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
        final String taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
        final double fiveGallonVat =
            (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

        final int netFilled = filled - coupon;
        // double waterLineAmount = netFilled * waterPrice;
        double waterLineAmount =
            (taxCategory == "EXCLUDING" && fiveGallonVat > 0)
                ? fiveGallonVat
                : netFilled * waterPrice;

// Total = paid + foc + mfoc all under one entry
        final int totalWaterQty = netFilled + foc + mfoc;

        if (totalWaterQty > 0 || filled > 0) {
          productData.putIfAbsent(
              "Filled Five Gallon Bottle",
              () => {
                    'totalQuantity': 0,
                    'facilityQuantity': 0,
                    'normalQuantity': 0,
                    'totalAmount': 0.0,
                  });

          // Total = paid + free
          productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
              totalWaterQty;

          // Normal = paid bottles only
          productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
              netFilled;

          // Facility = foc + mfoc (free bottles)
          productData["Filled Five Gallon Bottle"]!['facilityQuantity'] +=
              (foc + mfoc);

          // Amount = only paid bottles
          productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
              waterLineAmount;
        }

// Coupon bottles — add count + amount back into same entry
        if (data["PAYMENT_TYPE"] != null &&
            (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
          final List<dynamic> couponDetailsList =
              (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is Map<String, dynamic>) {
              final int redeemedCount =
                  (couponEntry["redeemed_count"] ?? 0) as int;
              final double couponEntryAmount =
                  (couponEntry["total_amount"] ?? 0).toDouble();

              if (redeemedCount <= 0) continue;

              productData.putIfAbsent(
                  "Filled Five Gallon Bottle",
                  () => {
                        'totalQuantity': 0,
                        'facilityQuantity': 0,
                        'normalQuantity': 0,
                        'totalAmount': 0.0,
                      });

              productData["Filled Five Gallon Bottle"]!['totalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['normalQuantity'] +=
                  redeemedCount;
              productData["Filled Five Gallon Bottle"]!['totalAmount'] +=
                  couponEntryAmount;
            }
          }
        }

        // if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
        //   int totalCount = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt();
        //   if (totalCount > 0) {
        //     productQuantities["Filled Five Gallon Bottle"] =
        //         (productQuantities["Filled Five Gallon Bottle"] ?? 0) + totalCount;
        //   }
        // }
        // if (data['FOC_BOTTLES'] != null) {
        //   int focCount = (data['FOC_BOTTLES'] ?? 0).toInt();
        //   if (focCount > 0) {
        //     productQuantities["Filled Five Gallon Bottle"] =
        //         (productQuantities["Filled Five Gallon Bottle"] ?? 0) + focCount;
        //   }
        // }

        if (data['PRODUCTS'] != null) {
          final products = data['PRODUCTS'] as Map<String, dynamic>;
          products.forEach((key, value) {
            if (value is Map<String, dynamic>) {
              String? type = value['AGREEMENT_TYPE']?.toString();
              final double vatAmount =
                  (value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
              final String taxCategory =
                  (data["TAX_CATEGORY"] ?? "").toString();
              if (type == 'NEW' || type == 'EXTRA' || type == 'NIL') {
                String productName = value['NAME']?.toString().trim() ?? key;
                int quantity = value['QUANTITY'] ?? 0;
                String plan = value['PLAN']?.toString() ?? "";
                double price = (value['PRICE'] ?? 0).toDouble();
                final int petfoc = (value["FOC_QUANTITY"] ?? 0).toInt();
                if (quantity > 0) {
                  productData.putIfAbsent(
                      productName,
                      () => {
                            'totalQuantity': 0,
                            'facilityQuantity': 0,
                            'normalQuantity': 0,
                            'totalAmount': 0.0,
                          });
                  // Total count
                  productData[productName]!['totalQuantity'] +=
                      (quantity + petfoc);
                  double itemTotal = 0.0;
                  if (plan == "Facility") {
                    productData[productName]!['facilityQuantity'] +=
                        (quantity + petfoc);
                    itemTotal = 0.0;
                  } else {
                    productData[productName]!['normalQuantity'] += quantity;
                    productData[productName]!['facilityQuantity'] += petfoc;

                    // itemTotal = quantity * price;
                    itemTotal = (taxCategory == "EXCLUDING" && vatAmount > 0)
                        ? vatAmount
                        : quantity * price;
                  }

                  productData[productName]!['totalAmount'] += itemTotal;

                  // productQuantities[productName] =
                  //     (productQuantities[productName] ?? 0) + quantity;
                }
              }
            }
          });
        }
        if (data['COUPON_DATA'] != null) {
          final couponData = data['COUPON_DATA'] as Map<String, dynamic>;

          couponData.forEach((couponKey, couponValue) {
            if (couponValue is Map<String, dynamic>) {
              String name = couponValue['NAME']?.toString() ?? couponKey;
              int quantity = couponValue['QUANTITY'] ?? 0;

              final String couponId = couponValue['COUPON_ID']?.toString() ?? '';
              if (SalesManProvider.coolerCouponIds.contains(couponId) ||
                  name.toLowerCase().contains('cooler')) {
                productQuantities["Fresh Hot & Cool Dispenser"] =
                    (productQuantities["Fresh Hot & Cool Dispenser"] ?? 0) +
                        quantity;

                print(
                    "COUPON SALE - $name: $quantity added to Fresh Hot & Cool Dispenser");
              }
            }
          });
        }
      }

      salesDataList.clear();
      // productQuantities.forEach((productName, quantity) {
      //   salesDataList.add({
      //     'productName': productName,
      //     'quantity': quantity,
      //   });
      // });
      productData.forEach((productName, value) {
        salesDataList.add({
          'productName': productName,
          'totalQuantity': value['totalQuantity'],
          'facilityQuantity': value['facilityQuantity'],
          'normalQuantity': value['normalQuantity'],
          'totalAmount': value['totalAmount'],
        });
      });
      salesDataList
          .sort((a, b) => a['productName'].compareTo(b['productName']));

      notifyListeners();
    } catch (e) {
      print("Error fetching sales data: $e");
    } finally {
      session.end();
    }
  }

  int getSalesQuantity(String productName) {
    final product = salesDataList.firstWhere(
      (item) => item['productName'] == productName,
      orElse: () => {'quantity': 0},
    );
    return product['quantity'] ?? 0;
  }

  Future<void> fetchDailyFinalProductsDetailsExecutive({
    required String executiveId,
    required String regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyFinalProductsDetailsExecutive',
    );
    try {
    dailyProductSummaryList.clear();

    final now = DateTime.now();
    final String startOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

    final String endOfDay =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    Map<String, int> productLoadedCountMap = {};
    Map<String, int> productUnloadedCountMap = {};

    final snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
        .where('REGION_ID', isEqualTo: regionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
        .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
        .get();
    session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

    for (var doc in snapshot.docs) {
      final data = doc.data();

      if (data.containsKey('OTHER_PRODUCTS')) {
        final List<dynamic> products = data['OTHER_PRODUCTS'];

        for (var item in products) {
          final productName =
              item['productName']?.toString().trim().toUpperCase() ?? 'UNKNOWN';
          final transferType =
              item['transferType']?.toString().trim().toUpperCase() ?? '';
          final quantityStr = item['quantity']?.toString() ?? '0';
          final quantity = int.tryParse(quantityStr) ?? 0;

          if (quantity == 0) {
            debugPrint(
                "Invalid or zero quantity: $quantityStr for product $productName");
          }

          if (transferType == 'LOADED') {
            productLoadedCountMap[productName] =
                (productLoadedCountMap[productName] ?? 0) + quantity;
          } else if (transferType == 'UNLOADED') {
            productUnloadedCountMap[productName] =
                (productUnloadedCountMap[productName] ?? 0) + quantity;
          }
        }
      }
    }

    final allProductNames = {
      ...productLoadedCountMap.keys,
      ...productUnloadedCountMap.keys,
    };

    for (var name in allProductNames) {
      final loaded = productLoadedCountMap[name] ?? 0;
      final unloaded = productUnloadedCountMap[name] ?? 0;
      dailyProductSummaryList.add(
        ProductSummary(name: name, loaded: loaded, unloaded: unloaded),
      );
    }

    notifyListeners();
    } catch (_) { } finally {
      session.end();
    }
  }

  DriverStock? _currentDriverStock;
  DriverStock? get currentDriverStock => _currentDriverStock;

  List<ProductStock> petBottleStockList = [];
  List<ProductStock> accessoryStockList = [];
  List<ProductStock> otherStockList = [];
  List<ProductStock> serviceStockList = [];
  int totalFilledCount = 0;
  int totalEmptyCountt = 0;
  Future<bool> fetchRouteStocks(String routeId, String routeNumber) async {
    petBottleStockList.clear();
    accessoryStockList.clear();
    otherStockList.clear();
    serviceStockList.clear();
    totalFilledCount = 0;
    totalEmptyCountt = 0;
    print("kksksksksks");
    if (routeId.isEmpty) {
      print("Error: Route ID empty");
      return false;
    }

    print("Driver stock fetch ...");
    print("routeId: $routeId");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRouteStocks',
    );
    try {
      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where('TYPE', isEqualTo: "Route")
          .where('TYPE_ID', isEqualTo: routeId)
          .where('TYPE_NAME', isEqualTo: routeNumber)
          .get();
      session.trackRead('STOCKS','query',stockSnapshot.docs.length);

      print("Total drivers found: ${stockSnapshot.docs.length}");

      if (stockSnapshot.docs.isEmpty) {
        print("No drivers found for route ID $routeId");
        return false;
      }

      DocumentSnapshot? correctDriverDoc = stockSnapshot.docs.first;

      // print("Driver found: ${(correctDriverDoc.data() as Map<String, dynamic>)['TYPE_NAME']}");

      print("Products fetch ...");

      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(correctDriverDoc.id)
          .collection("PRODUCTS")
          .get();
      session.trackRead('STOCKS.PRODUCTS', 'query', productsSnapshot.docs.length);

      print("Total products: ${productsSnapshot.docs.length}");

      for (var productDoc in productsSnapshot.docs) {
        print("Product doc: $productDoc");
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          print(
              "Product: $productName | Category: $categoryName | Stock: $stock");
          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockList.add(product);
              // print("Pet Bottles list add");
              break;
            case "Accessories":
              accessoryStockList.add(product);
              print("Accessories list add");
              break;
            case "Others":
              otherStockList.add(product);
              print("Others list add");
              break;
            case "Service":
              serviceStockList.add(product);
              break;
            case "Five Gallon Bottle":
              if (productName.contains("Filled")) {
                totalFilledCount += stock;
                print("Added to totalFilledCount: $totalFilledCount");
              } else if (productName.contains("Empty")) {
                totalEmptyCountt += stock;
                print("Added to totalEmptyCountt: $totalEmptyCountt");
              }
              break;
            default:
              // otherStockList.add(product);
              print("Unknown category '$categoryName' - Others add");
              break;
          }
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }

      print("Lists Final Count:");
      print("Pet Bottles: ${petBottleStockList.length}");
      print("Accessories: ${accessoryStockList.length}");
      print("Others: ${otherStockList.length}");
      petBottleStockList = petBottleStockList;
      accessoryStockList = accessoryStockList;
      otherStockList = otherStockList;
      serviceStockList = serviceStockList;
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      print("Fetch error: $e");
      print("StackTrace: $stackTrace");
      return false;
    } finally {
      session.end();
    }
  }

  /// not able to dailyclosing with out stock clearing .......
  Future<bool> checkStockValidation(DbProviderForStoreOperator provider,
      String routeNumber, String routeid) async {
    await provider.fetchRouteStocks(routeid, routeNumber);
    bool hasPetBottleStock =
        provider.petBottleStockList.any((product) => product.stock > 0);
    bool hasAccessoryStock =
        provider.accessoryStockList.any((product) => product.stock > 0);
    bool hasOtherStock =
        provider.otherStockList.any((product) => product.stock > 0);
    bool hasFiveGallonStock =
        provider.totalFilledCount > 0 || provider.totalEmptyCountt > 0;
    return hasPetBottleStock ||
        hasAccessoryStock ||
        hasOtherStock ||
        hasFiveGallonStock;
  }

  List<ProductStock> petBottleStockListExe = [];
  List<ProductStock> accessoryStockListExe = [];
  List<ProductStock> otherStockListExe = [];
  int totalFilledCountExe = 0;
  int totalEmptyCountExe = 0;
  Future<bool> fetchExecutiveStocks(String regionId, String staffId) async {
    petBottleStockListExe.clear();
    accessoryStockListExe.clear();
    otherStockListExe.clear();
    totalFilledCountExe = 0;
    totalEmptyCountExe = 0;

    if (staffId.isEmpty || regionId.isEmpty) {
      print("Error: Staff ID or Region ID is empty");
      return false;
    }

    print("Fetching Executive stock...");
    print("Staff ID: $staffId, Region ID: $regionId");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutiveStocks',
    );
    try {
      // Query STOCKS collection for Sales Executive with matching REGION_ID and TYPE_ID
      QuerySnapshot stockSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where('TYPE', isEqualTo: "Sales Executive")
          .where('REGION_ID', isEqualTo: regionId)
          .where('TYPE_ID', isEqualTo: staffId)
          .get();
      session.trackRead("STOCKS", "query", stockSnapshot.docs.length);

      print("Total documents found: ${stockSnapshot.docs.length}");

      if (stockSnapshot.docs.isEmpty) {
        print(
            "No Sales Executive found for REGION_ID: $regionId and TYPE_ID: $staffId");
        return false;
      }

      // Get the first matching document (assuming TYPE_ID is unique)
      DocumentSnapshot executiveDoc = stockSnapshot.docs.first;
      Map<String, dynamic> data = executiveDoc.data() as Map<String, dynamic>;

      // Fetch Five Gallon Bottle stock directly from the document
      totalFilledCountExe = data['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
      totalEmptyCountExe = data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
      print("Filled Five Gallon Bottles: $totalFilledCountExe");
      print("Empty Five Gallon Bottles: $totalEmptyCountExe");

      // Fetch products from the PRODUCTS subcollection
      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(executiveDoc.id)
          .collection("PRODUCTS")
          .get();
      session.trackRead("STOCKS.PRODUCTS", "query", productsSnapshot.docs.length);

      print("Total products found: ${productsSnapshot.docs.length}");

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          print(
              "Product: $productName | Category: $categoryName | Stock: $stock");
          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockListExe.add(product);
              print("Added to Pet Bottles list");
              break;
            case "Accessories":
              accessoryStockListExe.add(product);
              print("Added to Accessories list");
              break;
            case "Others":
              otherStockListExe.add(product);
              print("Added to Others list");
              break;
            default:
              // otherStockListExe.add(product);
              print("Unknown category '$categoryName' - Added to Others list");
              break;
          }
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }

      print("Final Counts:");
      print("Pet Bottles: ${petBottleStockList.length}");
      print("Accessories: ${accessoryStockList.length}");
      print("Others: ${otherStockList.length}");

      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      print("Fetch error: $e");
      print("StackTrace: $stackTrace");
      return false;
    } finally {
      session.end();
    }
  }
  // Future<bool> fetchExecutiveStocks(String regionId, String staffId) async {
  //
  //   petBottleStockListExe.clear();
  //   accessoryStockListExe.clear();
  //   otherStockListExe.clear();
  //
  //   totalFilledCountExe = 0;
  //   totalEmptyCountExe = 0;
  //
  //   if (staffId.isEmpty || regionId.isEmpty) {
  //     print("❌ Error: Staff ID or Region ID is empty");
  //     return false;
  //   }
  //
  //   print("🚀 Fetching Executive stock...");
  //   print("Staff ID: $staffId, Region ID: $regionId");
  //
  //   try {
  //
  //     QuerySnapshot stockSnapshot = await FirebaseFirestore.instance
  //         .collection("STOCKS")
  //         .where('TYPE', isEqualTo: "Sales Executive")
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('TYPE_ID', isEqualTo: staffId)
  //         .limit(1)
  //         .get();
  //
  //     print("📦 Total documents found: ${stockSnapshot.docs.length}");
  //
  //     if (stockSnapshot.docs.isEmpty) {
  //       print("❌ No Sales Executive stock found");
  //       return false;
  //     }
  //
  //     DocumentSnapshot executiveDoc = stockSnapshot.docs.first;
  //     Map<String, dynamic> data =
  //     executiveDoc.data() as Map<String, dynamic>;
  //
  //     totalFilledCountExe =
  //     (data['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
  //
  //     totalEmptyCountExe =
  //     (data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
  //
  //     print("💧 Filled Five Gallon Bottles: $totalFilledCountExe");
  //     print("🫙 Empty Five Gallon Bottles: $totalEmptyCountExe");
  //
  //     QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
  //         .collection("STOCKS")
  //         .doc(executiveDoc.id)
  //         .collection("PRODUCTS")
  //         .get();
  //
  //     print("🛒 Total products found: ${productsSnapshot.docs.length}");
  //
  //     for (var productDoc in productsSnapshot.docs) {
  //
  //       print("📄 Doc ID: ${productDoc.id}");
  //
  //       try {
  //
  //         Map<String, dynamic> productData =
  //         productDoc.data() as Map<String, dynamic>;
  //
  //         String categoryName =
  //         (productData['PRODUCT_CATEGORY_NAME'] ?? '')
  //             .toString()
  //             .trim();
  //
  //         /// ✅ FIXED HERE
  //         String productName =
  //         (productData['PRODUCT_NAME'] ??
  //             productData['NAME'] ??
  //             '').toString();
  //
  //         int stock =
  //         (productData['STOCK'] ?? 0) is int
  //             ? productData['STOCK']
  //             : int.tryParse(productData['STOCK'].toString()) ?? 0;
  //
  //         print("➡ Product: $productName | "
  //             "Category: $categoryName | Stock: $stock");
  //
  //         ProductStock product =
  //         ProductStock.fromMap(productData);
  //
  //         switch (categoryName) {
  //
  //           case "Pet Bottles":
  //             petBottleStockListExe.add(product);
  //             break;
  //
  //           case "Accessories":
  //             accessoryStockListExe.add(product);
  //             break;
  //
  //           default:
  //             otherStockListExe.add(product);
  //             break;
  //         }
  //
  //       } catch (e) {
  //         print("⚠️ Product processing error: $e");
  //       }
  //     }
  //
  //     print("📊 Final Counts:");
  //     print("Pet Bottles: ${petBottleStockListExe.length}");
  //     print("Accessories: ${accessoryStockListExe.length}");
  //     print("Others: ${otherStockListExe.length}");
  //
  //     notifyListeners();
  //     return true;
  //
  //   } catch (e, stackTrace) {
  //     print("❌ Fetch error: $e");
  //     print("StackTrace: $stackTrace");
  //     return false;
  //   }
  // }

  /// Approvel pending update funciton ..

  /// route
  Future<void> addApprovalStatusForRoute(String routeId, String route) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addApprovalStatusForRoute',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String? operatorRegion = prefs.getString('operatorRegion');
      String? operatorId = prefs.getString('operatorId');
      String? operatorName = prefs.getString('operatorName');
      String? operatorPhone = prefs.getString('operatorPhoneNumber');

      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .where("STATUS", isEqualTo: "Pending")
          .get();
      session.trackRead('DAILY_CLOSING', 'query', existingEntries.docs.length);

      if (existingEntries.docs.isNotEmpty) {
        String existingDocId = existingEntries.docs.first.id;

        await db.collection("DAILY_CLOSING").doc(existingDocId).update({
          "CLOSED_BY_REGION_ID": operatorRegionId,
          "CLOSED_BY_REGION": operatorRegion,
          "CLOSED_BY_ID": operatorId,
          "CLOSED_BY_NAME": operatorName,
          "CLOSED_BY_PHONE": operatorPhone,
          "CLOSED_BY_DATE": Timestamp.now(),
          "STATUS": "Closed",
        });

        print(
            "Route approval status updated for existing document: $existingDocId");
      } else {
        print("No pending document found for route $routeId today.");
      }
    } catch (e) {
      print("Error updating approval status for route: $e");
    } finally {
      session.end();
    }
  }

  Future<void> pendingStatusAddRoute(String routeId, String route) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'pendingStatusAddRoute',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String? operatorRegion = prefs.getString('operatorRegion');
      String? operatorId = prefs.getString('operatorId');
      String? operatorName = prefs.getString('operatorName');
      String? operatorPhone = prefs.getString('operatorPhoneNumber');

      final db = FirebaseFirestore.instance;
      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();
      session.trackRead('DAILY_CLOSING', 'query', existingEntries.docs.length);

      if (existingEntries.docs.isNotEmpty) {
        print(
            "Daily closing entry already exists for route $route today. Skipping...");
        return;
      }

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      final docRef = db.collection("DAILY_CLOSING").doc(id);

      final data = {
        "ID": id,
        "ADDED_BY_REGION_ID": operatorRegionId,
        "ADDED_BY_ID": operatorId,
        "ADDED_NAME": operatorName,
        "ADDED_BY_PHONE": operatorPhone,
        "ADDED_DATE": addedDate,
        "STATUS": "Pending",
        "ADDED_ROUTE_ID": routeId,
        "ADDED_ROUTE_NUMBER": route,
      };

      await docRef.set(data, SetOptions(merge: true));
      print("Daily closing entry added successfully for route: $route");
    } catch (_) {} finally {
      session.end();
    }
  }

  /// executive
  Future<void> addApprovalStatusForExe(String exeId, String exeName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addApprovalStatusForExe',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String? operatorRegion = prefs.getString('operatorRegion');
      String? operatorId = prefs.getString('operatorId');
      String? operatorName = prefs.getString('operatorName');
      String? operatorPhone = prefs.getString('operatorPhoneNumber');

      final db = FirebaseFirestore.instance;
      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_EXECUTIVE_ID", isEqualTo: exeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .where("STATUS", isEqualTo: "Pending")
          .get();
      session.trackRead('DAILY_CLOSING', 'query', existingEntries.docs.length);

      if (existingEntries.docs.isNotEmpty) {
        String existingDocId = existingEntries.docs.first.id;

        await db.collection("DAILY_CLOSING").doc(existingDocId).update({
          "CLOSED_BY_REGION_ID": operatorRegionId,
          "CLOSED_REGION": operatorRegion,
          "CLOSED_ID": operatorId,
          "CLOSED_PHONE": operatorPhone,
          "CLOSED_BY_NAME": operatorName,
          "CLOSED_DATE": Timestamp.now(),
          "STATUS": "Closed",
        });

        print(
            "Executive approval status updated for existing document: $existingDocId");
      } else {
        print("No pending document found for executive $exeId today.");
      }
    } catch (e) {
      print("Error updating approval status for executive: $e");
    } finally {
      session.end();
    }
  }

  Future<void> pendingStatusAddExe(String exeId, String exeName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'pendingStatusAddExe',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String? operatorRegion = prefs.getString('operatorRegion');
      String? operadtorId = prefs.getString('operatorId');
      String? operatorName = prefs.getString('operatorName');
      String? operatorPhone = prefs.getString('operatorPhoneNumber');

      String id = DateTime.now().millisecondsSinceEpoch.toString();

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_EXECUTIVE_ID", isEqualTo: exeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();
      session.trackRead('DAILY_CLOSING', 'query', existingEntries.docs.length);

      if (existingEntries.docs.isNotEmpty) {
        print(
            "Daily closing entry already exists for executive $exeId today. Skipping...");
        return;
      }
      final docRef = db.collection("DAILY_CLOSING").doc(id);
      final data = {
        "ID": id,
        "ADDED_BY_REGION_ID": operatorRegionId,
        "ADDED_BY_REGION": operatorRegion,
        "ADDED_BY_ID": operadtorId,
        "ADDED_BY_PHONE": operatorPhone,
        "ADDED_BY_NAME": operatorName,
        "ADDED_DATE": addedDate,
        "ADDED_EXECUTIVE_ID": exeId,
        "STATUS": "Pending",
        "ADDED_EXECUTIVE_NAME": exeName,
      };

      await docRef.set(data, SetOptions(merge: true));
      print("Daily closing entry added successfully for executive: $exeId");
    } catch (e) {
      print("Error adding approval status: $e");
    } finally {
      session.end();
    }
  }

  Map<String, bool> hasShownStockWarning = {};
  Timer? stockCheckTimer;
// Bottle stock checking function
  Future<void> checkBottleStockRealTime(
      String bottleType, String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkBottleStockRealTime',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String warningKey = "${bottleType}_${enteredQuantity}";

      if (hasShownStockWarning[warningKey] == true) {
        return;
      }

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) {
        return;
      }

      int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQuantity <= 0) {
        return;
      }

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: operatorRegionId)
          .get();
      session.trackRead("STOCKS", "query", warehouseQuery.docs.length);

      if (warehouseQuery.docs.isEmpty) {
        return;
      }

      String warehouseId = warehouseQuery.docs.first.id;

      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .get();
      session.trackRead("STOCKS", "get", 1);

      Map<String, dynamic>? warehouseData =
          warehouseDoc.data() as Map<String, dynamic>?;

      int currentStock = 0;
      String bottleName = "";

      if (bottleType == "FILLED") {
        currentStock = warehouseData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Filled 5 Gallon Bottle";
      } else if (bottleType == "EMPTY") {
        currentStock = warehouseData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Empty 5 Gallon Bottle";
      }

      if (currentStock < requestedQuantity) {
        hasShownStockWarning[warningKey] = true;

        Timer(Duration(seconds: 5), () {
          hasShownStockWarning.remove(warningKey);
        });

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Bottle Stock Warning!\n"
                "Item: $bottleName\n"
                "Current Stock: $currentStock\n"
                "Requested Quantity: $requestedQuantity\n",
                // "Shortage: ${requestedQuantity - currentStock}",
                style: TextStyle(fontSize: 14),
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      }
    } catch (e) {
      print("Error in checkBottleStockRealTime: $e");
    } finally {
      session.end();
    }
  }

  /// Real-time stock checking function
  Future<void> checkProductStockRealTime(String productId, String productName,
      String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkProductStockRealTime',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      String warningKey = "${productId}_${enteredQuantity}";
      if (hasShownStockWarning[warningKey] == true) {
        return;
      }

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) {
        return;
      }

      int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQuantity <= 0) {
        return;
      }

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: operatorRegionId)
          .get();
      session.trackRead("STOCKS", "query", warehouseQuery.docs.length);

      if (warehouseQuery.docs.isEmpty) {
        return;
      }

      String warehouseId = warehouseQuery.docs.first.id;

      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> productData =
            productQuery.docs.first.data() as Map<String, dynamic>;
        int currentStock = productData["STOCK"] ?? 0;

        if (currentStock < requestedQuantity) {
          hasShownStockWarning[warningKey] = true;
          Timer(Duration(seconds: 5), () {
            hasShownStockWarning.remove(warningKey);
          });

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Stock Warning!\n"
                  "Product: $productName\n"
                  "Current Stock: $currentStock\n"
                  "Requested Quantity: $requestedQuantity\n",
                  // "Shortage: ${requestedQuantity - currentStock}",
                  style: TextStyle(fontSize: 14),
                ),
                backgroundColor: Colors.orange,
                duration: Duration(seconds: 4),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      print("Error in checkProductStockRealTime: $e");
    } finally {
      session.end();
    }
  }

  /// current stock automaticaly fetcing ............

  Future<bool> fetchCurrentStocks(BuildContext context) async {
    if (staffType.isEmpty) {
      print("Error: Staff type not selected");
      return false;
    }

    String typeId = '';
    String typeName = '';
    if (staffType == 'Route') {
      if (selectedRouteId.isEmpty || selectedRoute.isEmpty) {
        print("Error: Route not selected");
        return false;
      }
      typeId = selectedRouteId;
      typeName = selectedRoute;
    } else if (staffType == 'Sales Executive') {
      if (_selectedExecutiveDetails == null || selectedExecutive.isEmpty) {
        print("Error: Executive not selected");
        return false;
      }
      typeId = _selectedExecutiveDetails!.staffId;
      typeName = selectedExecutive;
    }

    petBottleStockList.clear();
    accessoryStockList.clear();
    otherStockList.clear();
    totalFilledCount = 0;
    totalEmptyCountt = 0;

    print("Fetching current stocks for $staffType...");
    print("TypeId: $typeId, TypeName: $typeName");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCurrentStocks',
    );
    try {
      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where('TYPE', isEqualTo: staffType)
          .where('TYPE_ID', isEqualTo: typeId)
          // .where('TYPE_NAME', isEqualTo: typeName)
          .get();
      session.trackRead("STOCKS", "query", stockSnapshot.docs.length);  

      if (stockSnapshot.docs.isEmpty) {
        print("No stocks found for $staffType: $typeName");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("No stocks found for $staffType: $typeName"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      DocumentSnapshot correctStockDoc = stockSnapshot.docs.first;
      print(correctStockDoc.id);
      print("correctStockDoc.id");
      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(correctStockDoc.id)
          .collection("PRODUCTS")
          .get();
      session.trackRead("STOCKS.PRODUCTS", "query", productsSnapshot.docs.length);    

      if (productsSnapshot.docs.isEmpty) {
        print("No products found in stock document");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("No products found in stock"),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      bool hasNonZeroStock = false;
      int totalProductsProcessed = 0;

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String subCategoryName =
              productData['PRODUCT_SUB_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          totalProductsProcessed++;
          if (stock > 0) {
            hasNonZeroStock = true;
          }

          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockList.add(product);
              break;

            case "Accessories":
              accessoryStockList.add(product);
              break;

            case "Others":
              otherStockList.add(product);
              break;

            case "Five Gallon Bottle":
              if (productName.contains("Filled")) {
                totalFilledCount += stock;
                unloadedFiveGallonBottleController.text = stock.toString();
              } else if (productName.contains("Empty")) {
                totalEmptyCountt += stock;
                unloadedEmptyFiveGallonBottleController.text = stock.toString();
              }
              break;

            case "Five Gallon Filled Damage Bottle":
              otherStockList.add(product);
              break;

            default:
              otherStockList.add(product);
              print(
                  "Unknown category '$categoryName' - Added to Others: $productName (Stock: $stock)");
              break;
          }

          _populateUnloadedFields(product, categoryName, subCategoryName);
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }
      await fetchAndApplyDamageData(typeId, typeName, staffType);
      await fetchSalesmanReplaceDamage(typeId, typeName, staffType);
      notifyListeners();

      if (!hasNonZeroStock && totalProductsProcessed > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("All stocks are zero for $staffType: $typeName"),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      return true;
    } catch (e, stackTrace) {
      print("Fetch current stocks error: $e");
      print("StackTrace: $stackTrace");
      return false;
    } finally {
      session.end();
    }
  }

  Future<void> fetchAndApplyDamageData(
      String typeId, String typeName, String staffType) async {
      final session = FirestoreLogger.I.startSession(
        functionName: 'fetchAndApplyDamageData',
      );
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('operatorRegionId');

      Query query = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("UNLOADED", isEqualTo: "NO")
          .where("REGION_ID", isEqualTo: regionId);

      if (staffType == "Route") {
        query = query
            .where("ROUTE_NUMBER", arrayContains: typeName)
            .where("ADDED_BY_TYPE", isEqualTo: "Driver");
      } else if (staffType == "Sales Executive") {
        query = query
            .where("ADDED_BY", isEqualTo: typeId)
            .where("ADDED_BY_TYPE", isEqualTo: "Sales Executive");
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('MARK_DAMAGE', 'query', querySnapshot.docs.length);
      Map<String, int> damageQuantityMap = {};

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        List<dynamic> damageItems = data['DAMAGE_ITEMS'] ?? [];

        for (var damageItem in damageItems) {
          String productId = damageItem['productId'] ?? '';
          int quantity = (damageItem['quantity'] ?? 0) as int;

          if (productId.isNotEmpty) {
            damageQuantityMap[productId] =
                (damageQuantityMap[productId] ?? 0) + quantity;
          }
        }
      }

      for (var item in unloadedList) {
        if (item.productCategory == "Five Gallon Filled Damage Bottle" ||
            item.productCategory == "Empty Gallon Damage Bottle") {
          item.controller.text =
              damageQuantityMap[item.productId]?.toString() ?? "0";

          if (damageQuantityMap.containsKey(item.productId)) {
            print(
                "Applied damage for ${item.productName} (${item.productId}): ${damageQuantityMap[item.productId]}");
          }
        }
      }

      notifyListeners();
      print(
          "Damage data applied successfully. Total unique damaged products: ${damageQuantityMap.length}");
    } catch (e, stackTrace) {
      print("Error fetching damage data: $e");
      print("StackTrace: $stackTrace");
    } finally {
      session.end();
    }
  }

  Future<void> fetchSalesmanReplaceDamage(
      String typeId, String typeName, String staffType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesmanReplaceDamage',
    );
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('operatorRegionId');

      Query salesmanQuery = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("UNLOADED", isEqualTo: "NO")
          .where("FROM", isEqualTo: "SALESMAN_REPLACE");

      if (staffType == "Route") {
        salesmanQuery =
            salesmanQuery.where("ROUTE_NUMBER", arrayContains: typeName);
      } else if (staffType == "Sales Executive") {
        salesmanQuery = salesmanQuery.where("ADDED_BY", isEqualTo: typeId);
      }

      QuerySnapshot salesmanSnapshot = await salesmanQuery.get();
      session.trackRead("MARK_DAMAGE", "query", salesmanSnapshot.docs.length); 

      Query executiveQuery = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("UNLOADED", isEqualTo: "NO")
          .where("FROM", isEqualTo: "SALES_EXECUTIVE_REPLACE");

      if (staffType == "Route") {
        executiveQuery =
            executiveQuery.where("ROUTE_NUMBER", arrayContains: typeName);
      } else if (staffType == "Sales Executive") {
        executiveQuery = executiveQuery.where("ADDED_BY", isEqualTo: typeId);
      }

      QuerySnapshot executiveSnapshot = await executiveQuery.get();
      session.trackRead("MARK_DAMAGE", "query", executiveSnapshot.docs.length); 

      int totalBottleLeakCount = 0;

      totalBottleLeakCount += salesmanSnapshot.docs.fold<int>(
          0,
          (sum, doc) => sum +
              ((doc.data()
                      as Map<String, dynamic>)['FILLED_FIVE_GALLON_BOTTLE'] ??
                  0) as int);

      totalBottleLeakCount += executiveSnapshot.docs.fold<int>(
          0,
          (sum, doc) => sum +
              ((doc.data()
                      as Map<String, dynamic>)['FILLED_FIVE_GALLON_BOTTLE'] ??
                  0) as int);

      print("Salesman Replace count: ${salesmanSnapshot.docs.length}");
      print("Executive Replace count: ${executiveSnapshot.docs.length}");
      print("Total Bottle Leak count: $totalBottleLeakCount");

      for (var item in unloadedList) {
        if (item.productCategory == "Five Gallon Filled Damage Bottle" &&
            item.productName == "Bottle Leak") {
          int currentValue = int.tryParse(item.controller.text) ?? 0;
          int newTotal = currentValue + totalBottleLeakCount;

          item.controller.text = newTotal.toString();
          item.quantity = newTotal;

          print(
              "Bottle Leak - Previous: $currentValue, Added: $totalBottleLeakCount, Total: $newTotal");
          break;
        }
      }

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error fetching salesman replace damage: $e");
      print("StackTrace: $stackTrace");
    } finally {
      session.end();
    }
  }

  void _populateUnloadedFields(
      ProductStock product, String categoryName, String subCategoryName) {
    for (var unloadedItem in unloadedList) {
      if (unloadedItem.productId == product.productId) {
        unloadedItem.controller.text = product.stock.toString();
        unloadedItem.quantity = product.stock;
        break;
      }
    }
  }

  void onCurrentStockButtonPressed(BuildContext context) async {
    if (staffType.isEmpty) {
      print("Please select staff tySpe first");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Please select staff type first"),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ));
      return;
    }

    if ((staffType == 'Route' && selectedRoute.isEmpty) ||
        (staffType == 'Sales Executive' && selectedExecutive.isEmpty)) {
      print("Please select ${staffType.toLowerCase()} first");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select ${staffType.toLowerCase()} first"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    isLoadingStock = true;
    notifyListeners();

    bool success = await fetchCurrentStocks(context);

    isLoadingStock = false;
    notifyListeners();

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Current stocks loaded successfully"),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to load current stocks"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  Future<bool> isRouteClosedToday(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'isRouteClosedToday',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = prefs.getString('operatorRegionId');
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      QuerySnapshot result = await FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('STATUS', isEqualTo: 'Closed')
          .where('ADDED_BY_REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('DAILY_CLOSING', 'query', result.docs.length);  

      return result.docs.isNotEmpty;
    } catch (e) {
      return false;
    } finally {
      session.end();
    }
  }

  Future<bool> isExecutiveClosedToday(String executiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'isExecutiveClosedToday',
    );
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot result = await FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
          .where('STATUS', isEqualTo: 'Closed')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('DAILY_CLOSING', 'query', result.docs.length);  

      return result.docs.isNotEmpty;
    } catch (e) {
      return false;
    } finally {
      session.end();
    }
  }

  /// on of closing logic ...............

  String closedStatus = "Closed";
  String pendingStatus = "Pending";
  String noStatus = "";

  /// 🔹 TOTAL COUNT
  int _pendingCount = 0;
  int _closedCount = 0;

  /// 🔹 ROUTE COUNT
  Map<String, int> _routePendingCount = {};
  Map<String, int> _routeClosedCount = {};

  /// 🔹 EXECUTIVE COUNT
  Map<String, int> _executivePendingCount = {};
  Map<String, int> _executiveClosedCount = {};

  /// 🔹 GETTERS
  int get pendingCount => _pendingCount;
  int get closedCount => _closedCount;

  Map<String, int> get routePendingCount => _routePendingCount;
  Map<String, int> get routeClosedCount => _routeClosedCount;

  Map<String, int> get executivePendingCount => _executivePendingCount;
  Map<String, int> get executiveClosedCount => _executiveClosedCount;
  int get executivePendingTotal {
    return _executivePendingCount.entries
        .where((e) => e.key != "UNKNOWN")
        .length;
  }

  int get executiveClosedTotal {
    return _executiveClosedCount.entries
        .where((e) => e.key != "UNKNOWN")
        .length;
  }

  int get routePendingTotal {
    return _routePendingCount.entries
        .where((e) => e.key != "UNKNOWN")
        .length; // ✅ count routes (not values)
  }

  int get routeClosedTotal {
    return _routeClosedCount.entries
        .where((e) => e.key != "UNKNOWN")
        .length; // ✅ count routes (not values)
  }

  /// 🔥 MAIN FUNCTION
  // Future<void> fetchDailyClosingCounts({
  //   required String regionId,
  // })
  // async {
  //   try {
  //     DateTime now = DateTime.now();
  //
  //     /// 🔹 Start & End of today
  //     String startDate =
  //         "${_fromDateForReport.year}-${_fromDateForReport.month.toString().padLeft(2, '0')}-${_fromDateForReport.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     String endDate =
  //         "${_toDateForReport.year}-${_toDateForReport.month.toString().padLeft(2, '0')}-${_toDateForReport.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     /// 🔥 FIRESTORE QUERY
  //     final snapshot = await FirebaseFirestore.instance
  //         .collection('DAILY_CLOSING')
  //         .where('ADDED_BY_REGION_ID', isEqualTo: regionId)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     /// 🔄 RESET COUNTS
  //     _pendingCount = 0;
  //     _closedCount = 0;
  //
  //     _routePendingCount.clear();
  //     _routeClosedCount.clear();
  //     _executivePendingCount.clear();
  //     _executiveClosedCount.clear();
  //
  //     /// 🔁 LOOP DATA
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //
  //       String status = (data['STATUS'] ?? "").toString().trim();
  //       String routeId = (data['ADDED_ROUTE_ID'] ?? "UNKNOWN").toString();
  //       String? executiveId = data['ADDED_EXECUTIVE_ID'];
  //
  //       String normalizedStatus = status.toLowerCase();
  //
  //       bool isPending = normalizedStatus.contains("pending");
  //       bool isClosed = normalizedStatus.contains("clos");
  //
  //       /// ✅ TOTAL COUNT
  //       if (isPending) {
  //         _pendingCount++;
  //       } else if (isClosed) {
  //         _closedCount++;
  //       }
  //
  //       /// ✅ ROUTE COUNT
  //       if (isPending) {
  //         _routePendingCount[routeId] = (_routePendingCount[routeId] ?? 0) + 1;
  //       } else if (isClosed) {
  //         _routeClosedCount[routeId] = (_routeClosedCount[routeId] ?? 0) + 1;
  //       }
  //
  //       /// ✅ EXECUTIVE COUNT
  //       if (executiveId != null && executiveId.isNotEmpty) {
  //         if (isPending) {
  //           _executivePendingCount[executiveId] =
  //               (_executivePendingCount[executiveId] ?? 0) + 1;
  //         } else if (isClosed) {
  //           _executiveClosedCount[executiveId] =
  //               (_executiveClosedCount[executiveId] ?? 0) + 1;
  //         }
  //       }
  //     }
  //
  //     /// 🔍 DEBUG
  //     print("✅ Total Pending: $_pendingCount");
  //     print("✅ Total Closed: $_closedCount");
  //     print("✅ Route Pending: $_routePendingCount");
  //     print("✅ Route Closed: $_routeClosedCount");
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ Error: $e");
  //   }
  // }
  StreamSubscription? _dailyClosingSubscription;

  Future<void> fetchDailyClosingCounts({
    required String regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyClosingCounts',
    );
    try {
    _dailyClosingSubscription?.cancel();

    DateTime now = DateTime.now();

    /// 🔹 Start & End of today
    String startDate =
        "${_fromDateForReport.year}-${_fromDateForReport.month.toString().padLeft(2, '0')}-${_fromDateForReport.day.toString().padLeft(2, '0')} 00:00:00";

    String endDate =
        "${_toDateForReport.year}-${_toDateForReport.month.toString().padLeft(2, '0')}-${_toDateForReport.day.toString().padLeft(2, '0')} 23:59:59";

    /// 🔥 FIRESTORE QUERY
    _dailyClosingSubscription = FirebaseFirestore.instance
        .collection('DAILY_CLOSING')
        .where('ADDED_BY_REGION_ID', isEqualTo: regionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .snapshots()
        .listen((snapshot) {
      /// 🔄 RESET COUNTS
      _pendingCount = 0;
      _closedCount = 0;

      _routePendingCount.clear();
      _routeClosedCount.clear();
      _executivePendingCount.clear();
      _executiveClosedCount.clear();

      /// 🔁 LOOP DATA
      for (var doc in snapshot.docs) {
        final data = doc.data();

        String status = (data['STATUS'] ?? "").toString().trim();
        String routeId = (data['ADDED_ROUTE_ID'] ?? "UNKNOWN").toString();
        String? executiveId = data['ADDED_EXECUTIVE_ID'];

        String normalizedStatus = status.toLowerCase();

        bool isPending = normalizedStatus.contains("pending");
        bool isClosed = normalizedStatus.contains("clos");

        /// ✅ TOTAL COUNT
        if (isPending) {
          _pendingCount++;
        } else if (isClosed) {
          _closedCount++;
        }

        /// ✅ ROUTE COUNT
        if (isPending) {
          _routePendingCount[routeId] = (_routePendingCount[routeId] ?? 0) + 1;
        } else if (isClosed) {
          _routeClosedCount[routeId] = (_routeClosedCount[routeId] ?? 0) + 1;
        }

        /// ✅ EXECUTIVE COUNT
        if (executiveId != null && executiveId.isNotEmpty) {
          if (isPending) {
            _executivePendingCount[executiveId] =
                (_executivePendingCount[executiveId] ?? 0) + 1;
          } else if (isClosed) {
            _executiveClosedCount[executiveId] =
                (_executiveClosedCount[executiveId] ?? 0) + 1;
          }
        }
      }

      /// 🔍 DEBUG
      print("✅ Total Pending: $_pendingCount");
      print("✅ Total Closed: $_closedCount");
      print("✅ Route Pending: $_routePendingCount");
      print("✅ Route Closed: $_routeClosedCount");

      notifyListeners();
    }, onError: (e) {
      print("❌ Error: $e");
    });
    } finally {
      session.end();
    }
  }

  void cancelDailyClosingListener() {
    _dailyClosingSubscription?.cancel();
    _dailyClosingSubscription = null;
  }
  Stream<String> dailyClosingStatusChange(
      {String? routeNo, String? executiveId}) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'dailyClosingStatusChange',
    );
    try {
      if (routeNo != null) {
        return FirebaseFirestore.instance
            .collection("ROUTES")
            .where("ROUTE_NO", isEqualTo: routeNo)
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .snapshots()
            .map((snapshot) {
          if (snapshot.docs.isNotEmpty) {
            final data = snapshot.docs.first.data() as Map<String, dynamic>;
            if (data.containsKey("DAILY_CLOSING")) {
              final String dailyClosing = data["DAILY_CLOSING"] ?? "NO";
              return dailyClosing == "YES" ? closedStatus : pendingStatus;
            } else {
              return noStatus;
            }
          }
          return noStatus;
        });
      } else if (executiveId != null) {
        return FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where("STAFF_ID", isEqualTo: executiveId)
            .snapshots()
            .map((snapshot) {
          if (snapshot.docs.isNotEmpty) {
            final data = snapshot.docs.first.data() as Map<String, dynamic>;

            if (data.containsKey("DAILY_CLOSING")) {
              final String dailyClosing = data["DAILY_CLOSING"] ?? "NO";
              return dailyClosing == "YES" ? closedStatus : pendingStatus;
            } else {
              return noStatus;
            }
          }
          return noStatus;
        });
      } else {
        return Stream.value(noStatus);
      }
    } catch (e) {
      print("Error in dailyClosingStatusChange: $e");
      return Stream.value(noStatus);
    } finally {
      session.end();
    }
  }

  Future<void> statusSetting({
    String? routeId,
    String? executiveId,
    String from = "default",
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'statusSetting',
    );
    try {
      print(
          "Updating status for routeId: $routeId, executiveId: $executiveId, from: $from");
      if (from == "closing") {
        if (routeId != null && routeId.isNotEmpty) {
          await db.collection("ROUTES").doc(routeId).set({
            "DAILY_CLOSING": "YES",
            "CLOSING_STATUS": "Closed",
            "CLOSING_TIME": DateTime.now(),
          }, SetOptions(merge: true));
        }

        if (executiveId != null && executiveId.isNotEmpty) {
          await db.collection("STAFF_DETAILS").doc(executiveId).set({
            "DAILY_CLOSING": "YES",
            "CLOSING_STATUS": "Closed",
            "CLOSING_TIME": DateTime.now(),
          }, SetOptions(merge: true));
        }
      } else {
        if (routeId != null && routeId.isNotEmpty) {
          await db.collection("ROUTES").doc(routeId).set({
            "DAILY_CLOSING": "NO",
            "CLOSING_STATUS": "Pending",
          }, SetOptions(merge: true));
        }

        if (executiveId != null && executiveId.isNotEmpty) {
          await db.collection("STAFF_DETAILS").doc(executiveId).set({
            "DAILY_CLOSING": "NO",
            "CLOSING_STATUS": "Pending",
          }, SetOptions(merge: true));
        }
      }
    } catch (e) {
      print("Error updating status: $e");
    } finally {
      session.end();
    }
  }

  /// fetch dashBoard datas.......

  num totalLoaded = 0;
  num totalUnloaded = 0;
  num totalFilledDamaged = 0;
  num totalSold = 0;
  num totalEmpty = 0;
  num focBottle = 0;
  num totalEmptyDamaged = 0;
  bool isDashLoading = false;
  Future<void> fetchDashboardData() async {
    isDashLoading = true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final regionId = prefs.getString('operatorRegionId');

    final DateTime now = DateTime.now();

    final String startOfToday =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

    final String startOfTomorrow =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
    try {
      final futures = await Future.wait([
        // 1️ Loaded bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 2️ Unloaded bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 3️ Damaged bottles
        db
            .collection('MARK_DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('UNLOADED', isEqualTo: "YES")
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 4 Sold bottles
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 5 Unloaded empty bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
            .get(),
        // 6 Damaged bottles empty
        db
            .collection('MARK_DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('UNLOADED', isEqualTo: "YES")
            .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
            .get(),
        // foc
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FOC_BOTTLES'))
            .get(),
        db
            .collection('SCRAP_DETAILS')
            .where('REGION_ID', isEqualTo: regionId)
            .aggregate(sum('SCRAPPED_COUNT'))
            .get(),
      ]);

      num sold = 0;
      num foc = 0;
      totalLoaded = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalUnloaded = futures[1].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalFilledDamaged = futures[2].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      sold = futures[3].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalEmpty = futures[4].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
      totalEmptyDamaged = futures[5].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
      foc = futures[6].getSum('FOC_BOTTLES') ?? 0;
      num totalScrapped = futures[7].getSum('SCRAPPED_COUNT') ?? 0;
      totalSold = sold + foc;

      debugPrint('Filled Damaged: $totalFilledDamaged');
      debugPrint('Empty Damaged: $totalEmptyDamaged');
      debugPrint('Total Scrapped: $totalScrapped');
      totalFilledDamaged =
          (totalFilledDamaged + totalEmptyDamaged) - totalScrapped;

      debugPrint('Final Damage (filled + empty - scrap): $totalFilledDamaged');
      isDashLoading = false;
      notifyListeners();
      debugPrint(
          'Loaded: $totalLoaded | Returned: $totalUnloaded | Damaged: $totalFilledDamaged | Sold: $totalSold');
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
    }
  }

  Future<void> fetchDashboardDataStoreManager(String regionId) async {
    isDashLoading = true;
    notifyListeners();
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // final regionId = prefs.getString('operatorRegionId');

    final DateTime now = DateTime.now();
    final String startOfToday =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

    final String startOfTomorrow =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    try {
      final futures = await Future.wait([
        // 1️ Loaded bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 2️ Unloaded bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 3️ Damaged bottles
        db
            .collection('MARK_DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 4 Sold bottles
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        // 5 Unloaded empty bottles
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: 'Approved')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
            .get(),
        // 6 Damaged bottles empty
        db
            .collection('MARK_DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
            .get(),
        // foc
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfToday)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: startOfTomorrow)
            .aggregate(sum('FOC_BOTTLES'))
            .get(),
      ]);

      num sold = 0;
      num foc = 0;
      totalLoaded = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalUnloaded = futures[1].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalFilledDamaged = futures[2].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      sold = futures[3].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      totalEmpty = futures[4].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
      totalEmptyDamaged = futures[5].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
      foc = futures[6].getSum('FOC_BOTTLES') ?? 0;
      totalSold = sold + foc;
      isDashLoading = false;
      notifyListeners();
      debugPrint(
          'Loaded: $totalLoaded | Returned: $totalUnloaded | Damaged: $totalFilledDamaged | Sold: $totalSold');
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
    }
  }

  /// fetch current status..........

  bool isLoadingCurrent = false;
  Map<String, int> fiveGallonData = {
    'filled': 0,
    'empty': 0,
    'damaged': 0,
  };
  Map<String, Map<String, dynamic>> petBottlesData = {};
  Map<String, Map<String, dynamic>> accessoriesData = {};
  List<ProductClass> allProducts = [];
  Map<String, Map<String, dynamic>> othersData = {};
  Map<String, Map<String, dynamic>> serviceData = {};
  StreamSubscription<QuerySnapshot>? warehouseStockSubscription;
  StreamSubscription<QuerySnapshot>? productsStockSubscription;
  Future<void> fetchCurrentStockStatus() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      final regionId = prefs.getString('operatorRegionId');
      isLoadingCurrent = true;
      notifyListeners();

      await warehouseStockSubscription?.cancel();
      await productsStockSubscription?.cancel();

      warehouseStockSubscription = db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .snapshots()
          .listen((QuerySnapshot warehouseSnapshot) async {
        if (warehouseSnapshot.docs.isEmpty) {
          errorMessage = "Warehouse not found for your region";
          isLoadingCurrent = false;
          notifyListeners();
          return;
        }

        try {
          String warehouseId = warehouseSnapshot.docs.first.id;
          Map<String, dynamic> warehouseData =
              warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

          fiveGallonData['filled'] =
              warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
          fiveGallonData['empty'] =
              warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

          _setupProductsSubscription(warehouseId);
          notifyListeners();
        } catch (e) {
          print("Error processing warehouse stock data: $e");
          errorMessage = "Error processing warehouse stock data: $e";
          isLoadingCurrent = false;
          notifyListeners();
        }
      });

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    }
  }

  void _setupProductsSubscription(String warehouseId) {
    productsStockSubscription = db
        .collection("STOCKS")
        .doc(warehouseId)
        .collection("PRODUCTS")
        .snapshots()
        .listen((QuerySnapshot productsSnapshot) {
      petBottlesData.clear();
      accessoriesData.clear();
      othersData.clear();
      serviceData.clear();

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;

        String productId = (productData['PRODUCT_ID'] ?? '').toString();
        String productName =
            (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
        String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
        String productImage = productData['PRODUCT_IMAGE'] ?? '';
        int stock = productData['STOCK'] ?? 0;

        Map<String, dynamic> productInfo = {
          'productId': productId,
          'productName': productName,
          'quantity': stock,
          'category': productCategory,
          'imageUrl': productImage,
        };

        if (productCategory == "Pet Bottles") {
          petBottlesData[productId] = productInfo;
        } else if (productCategory == "Accessories") {
          accessoriesData[productId] = productInfo;
        } else if (productCategory == "Others") {
          othersData[productId] = productInfo;
        } else if (productCategory == "Service") {
          serviceData[productId] = productInfo;
        }
      }

      print(
          "Products Data Updated: Pet Bottles=${petBottlesData.length}, Accessories=${accessoriesData.length}");
      notifyListeners();
    });
  }

  /// route wise fetch ,,,,,,,,,,,,,

  List<RouteStatsModel> routeStatsList = [];
  String? regionId;

  Future<void> fetchRouteDataForTable() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRouteDataForTable',
    );
    isLoading = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      regionId = prefs.getString('operatorRegionId');

      if (regionId == null) {
        debugPrint('Region ID not found');
        isLoading = false;
        notifyListeners();
        return;
      }
      final routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead("ROUTES", "query", routesSnapshot.docs.length);

      final salesExecutiveSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: "ACTIVE")
          .get();
      session.trackRead("STAFF_DETAILS", "query", salesExecutiveSnapshot.docs.length); 

      routeStatsList.clear();

      final DateTime now = DateTime.now();
      final String startOfToday =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String startOfTomorrow =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      for (var routeDoc in routesSnapshot.docs) {
        final routeData = routeDoc.data();
        final routeNumber = routeData['ROUTE_NO'] ?? '';
        final routeId = routeDoc.id;

        final futures = await Future.wait([
          // 1️ Loaded bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 2️ Unloaded (Returned) bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 3️ Damaged filled bottles
          db
              .collection('MARK_DAMAGE')
              .where('ADDED_BY_TYPE', isNotEqualTo: "Sales Executive")
              .where('ROUTE_NUMBER', arrayContains: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 4️ Empty bottles returned
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
          // 5️ Empty damaged bottles
          db
              .collection('MARK_DAMAGE')
              .where('ADDED_BY_TYPE', isNotEqualTo: "Sales Executive")
              .where('ROUTE_NUMBER', arrayContains: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
        ]);

        final totalLoaded = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final totalReturned =
            futures[1].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final damageFilled =
            futures[2].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyReturned =
            futures[3].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyDamaged = futures[4].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final totalDamage = (damageFilled + emptyDamaged).toInt();

        routeStatsList.add(RouteStatsModel(
          routeNumber: routeNumber,
          totalLoaded: totalLoaded.toInt(),
          totalReturned: totalReturned.toInt(),
          damage: totalDamage,
          emptyBottles: emptyReturned.toInt(),
        ));
      }

      for (var executiveDoc in salesExecutiveSnapshot.docs) {
        final executiveData = executiveDoc.data();
        final executiveId = executiveData['STAFF_ID'] ?? '';
        final executiveName = executiveData['STAFF_NAME'] ?? '';

        final futures = await Future.wait([
          // 1️ Loaded bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
              .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 2️ Unloaded (Returned) bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 3️ Damaged filled bottles
          db
              .collection('MARK_DAMAGE')
              .where('ADDED_BY_TYPE', isEqualTo: "Sales Executive")
              .where('ADDED_BY', isEqualTo: executiveId)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 4️ Empty bottles returned
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
          // 5️ Empty damaged bottles
          db
              .collection('MARK_DAMAGE')
              .where('ADDED_BY_TYPE', isEqualTo: "Sales Executive")
              .where('ADDED_BY', isEqualTo: executiveId)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
        ]);

        final totalLoaded = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final totalReturned =
            futures[1].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final damageFilled =
            futures[2].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyReturned =
            futures[3].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyDamaged = futures[4].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final totalDamage = (damageFilled + emptyDamaged).toInt();

        routeStatsList.add(RouteStatsModel(
          routeNumber: executiveName,
          totalLoaded: totalLoaded.toInt(),
          totalReturned: totalReturned.toInt(),
          damage: totalDamage,
          emptyBottles: emptyReturned.toInt(),
        ));
      }

      // routeStatsList.sort((a, b) => a.routeNumber.compareTo(b.routeNumber));

      debugPrint('Fetched stats for ${routeStatsList.length} routes');
    } catch (e) {
      debugPrint('Error fetching route-wise stats: $e');
    } finally {
      session.end();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchRouteDataForTableManager(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRouteDataForTableManager',
    );
    isLoading = true;
    notifyListeners();

    try {
      if (regionId == null) {
        debugPrint('Region ID not found');
        isLoading = false;
        notifyListeners();
        return;
      }
      final routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead("ROUTES", "query", routesSnapshot.docs.length);

      routeStatsList.clear();

      final DateTime now = DateTime.now();
      final String startOfToday =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";

      final String startOfTomorrow =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      for (var routeDoc in routesSnapshot.docs) {
        final routeData = routeDoc.data();
        final routeNumber = routeData['ROUTE_NO'] ?? '';
        final routeId = routeDoc.id;

        final futures = await Future.wait([
          // 1️ Loaded bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 2️ Unloaded (Returned) bottles
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 3️ Damaged filled bottles
          db
              .collection('MARK_DAMAGE')
              .where('ROUTE_NUMBER', arrayContains: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
              .get(),

          // 4️ Empty bottles returned
          db
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
          // 5️ Empty damaged bottles
          db
              .collection('MARK_DAMAGE')
              .where('ROUTE_NUMBER', arrayContains: routeNumber)
              .where('REGION_ID', isEqualTo: regionId)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfToday)
              .where('ADDED_DATE', isLessThanOrEqualTo: startOfTomorrow)
              .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
              .get(),
        ]);

        final totalLoaded = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final totalReturned =
            futures[1].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final damageFilled =
            futures[2].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyReturned =
            futures[3].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final emptyDamaged = futures[4].getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0;
        final totalDamage = (damageFilled + emptyDamaged).toInt();

        routeStatsList.add(RouteStatsModel(
          routeNumber: routeNumber,
          totalLoaded: totalLoaded.toInt(),
          totalReturned: totalReturned.toInt(),
          damage: totalDamage,
          emptyBottles: emptyReturned.toInt(),
        ));
      }

      routeStatsList.sort((a, b) => a.routeNumber.compareTo(b.routeNumber));

      debugPrint('Fetched stats for ${routeStatsList.length} routes');
    } catch (e) {
      debugPrint('Error fetching route-wise stats: $e');
    } finally {
      session.end();
    }

    isLoading = false;
    notifyListeners();
  }

  /// block continue button no stock .....................
  bool isValidating = false;
  Future<bool> validateAllStocksBeforeContinue(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateAllStocksBeforeContinue',
    );
    try {
      isValidating = true;
      notifyListeners();
      List<Map<String, dynamic>> stockErrors = [];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('operatorRegionId');
      print('regionId.........');
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead("STOCKS", "query", warehouseQuery.docs.length);  

      if (warehouseQuery.docs.isEmpty) {
        return true;
      }

      String warehouseId = warehouseQuery.docs.first.id;
      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .get();
      session.trackRead("STOCKS", "doc", 1);  

      Map<String, dynamic>? warehouseData =
          warehouseDoc.data() as Map<String, dynamic>?;

      int filledBottleQty =
          int.tryParse(loadingFiveGallonBottleController.text.trim()) ?? 0;
      if (filledBottleQty > 0) {
        int filledStock =
            warehouseData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        if (filledBottleQty > filledStock) {
          stockErrors.add({
            'name': 'Filled 5 Gallon Bottle',
            'available': filledStock,
            'entered': filledBottleQty,
            'shortage': filledBottleQty - filledStock,
          });
        }
      }

      int emptyBottleQty =
          int.tryParse(loadedEmptyFiveGallonBottleController.text.trim()) ?? 0;
      if (emptyBottleQty > 0) {
        int emptyStock = warehouseData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        if (emptyBottleQty > emptyStock) {
          stockErrors.add({
            'name': 'Empty 5 Gallon Bottle',
            'available': emptyStock,
            'entered': emptyBottleQty,
            'shortage': emptyBottleQty - emptyStock,
          });
        }
      }

      for (var item in loadingList) {
        int enteredQty = int.tryParse(item.controller.text.trim()) ?? 0;
        if (enteredQty > 0) {
          QuerySnapshot productQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: item.productId)
              .get();

          int availableStock = 0;
          if (productQuery.docs.isNotEmpty) {
            availableStock = productQuery.docs.first.get("STOCK") ?? 0;
          }

          if (enteredQty > availableStock) {
            stockErrors.add({
              'name': item.productName,
              'available': availableStock,
              'entered': enteredQty,
              'shortage': enteredQty - availableStock,
            });
          }
        }
      }

      if (stockErrors.isNotEmpty) {
        isValidating = false;
        notifyListeners();
        showStockErrorDialog(context, stockErrors);
        return false;
      }
      isValidating = false;
      notifyListeners();
      return true;
    } catch (e) {
      print("Error in validateAllStocksBeforeContinue: $e");
      return true;
    } finally {
      session.end();
    }
  }

  void showStockErrorDialog(
      BuildContext context, List<Map<String, dynamic>> errors) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: Colors.red, size: 30),
            const SizedBox(width: 10),
            Text(
              'Stock Shortage!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade700,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Following items have insufficient stock:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 15),
              ...errors
                  .map((error) => Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              error['name'],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Available:',
                                    style: TextStyle(
                                        fontSize: 13, color: Colors.black54)),
                                Text('${error['available']}',
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Entered:',
                                    style: TextStyle(
                                        fontSize: 13, color: Colors.black54)),
                                Text('${error['entered']}',
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.red)),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Shortage:',
                                    style: TextStyle(
                                        fontSize: 13, color: Colors.black54)),
                                Text('${error['shortage']}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red.shade700)),
                              ],
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF008ED0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// chek stocks .... for daily closing .....

  Future<List<Map<String, dynamic>>> checkRouteStock(String routeId) async {
    List<Map<String, dynamic>> productsWithStock = [];

    final session = FirestoreLogger.I.startSession(
      functionName: 'checkRouteStock',
    );

    try {
      QuerySnapshot stocksSnapshot = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: routeId)
          .get();
      session.trackRead("STOCKS", "query", stocksSnapshot.docs.length);

      if (stocksSnapshot.docs.isEmpty) {
        return productsWithStock;
      }

      DocumentSnapshot stockDoc = stocksSnapshot.docs.first;

      QuerySnapshot products =
          await stockDoc.reference.collection('PRODUCTS').get();
      session.trackRead("PRODUCTS", "query", products.docs.length);

      for (var product in products.docs) {
        final productData = product.data() as Map<String, dynamic>;

        // if COUPON_ID exists
        if (productData.containsKey('COUPON_ID') &&
            productData['COUPON_ID'] != null &&
            productData['COUPON_ID'].toString().trim().isNotEmpty) {
          print("🚫 Skipping product because COUPON_ID exists");
          continue;
        }
        int stock = product.get('STOCK') ?? 0;
        if (stock > 0) {
          productsWithStock.add({
            'name': product.get('NAME') ?? 'Unknown Product',
            'available': stock,
          });
        }
      }

      return productsWithStock;
    } catch (e) {
      print("Error in checkRouteStock: $e");
      return productsWithStock;
    } finally {
      session.end();
    }
  }

  Future<List<Map<String, dynamic>>> checkExecutiveStock(
      String executiveId) async {
    List<Map<String, dynamic>> productsWithStock = [];

    final session = FirestoreLogger.I.startSession(
      functionName: 'checkExecutiveStock',
    );

    try {
      QuerySnapshot stocksSnapshot = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: executiveId)
          .get();
      session.trackRead("STOCKS", "query", stocksSnapshot.docs.length);

      if (stocksSnapshot.docs.isEmpty) {
        return productsWithStock;
      }

      DocumentSnapshot stockDoc = stocksSnapshot.docs.first;

      QuerySnapshot products =
          await stockDoc.reference.collection('PRODUCTS').get();
      session.trackRead("PRODUCTS", "query", products.docs.length);

      for (var product in products.docs) {
        final productData = product.data() as Map<String, dynamic>;
        //  if COUPON_ID exists
        if (productData.containsKey('COUPON_ID') &&
            productData['COUPON_ID'] != null &&
            productData['COUPON_ID'].toString().trim().isNotEmpty) {
          print("🚫 Skipping product because COUPON_ID exists");
          continue;
        }
        int stock = product.get('STOCK') ?? 0;
        if (stock > 0) {
          productsWithStock.add({
            'name': product.get('NAME') ?? 'Unknown Product',
            'available': stock,
          });
        }
      }

      return productsWithStock;
    } catch (e) {
      print("Error in checkExecutiveStock: $e");
      return productsWithStock;
    } finally {
      session.end();
    }
  }

  /// check the stock closed yesterday ...................

  Future<bool> checkYesterdayStockClosed(BuildContext context, String staffType,
      String? routeId, String? executiveId) async {
    try {
      DateTime today = DateTime.now();
      DateTime yesterday = today.subtract(Duration(days: 1));

      String yesterdayStart =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 00:00:00";
      String yesterdayEnd =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot? querySnapshot;

      if (staffType == 'Sales Executive' &&
          executiveId != null &&
          executiveId.isNotEmpty) {
        querySnapshot = await db
            .collection('DAILY_CLOSING')
            .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("Checking yesterday for Executive: $executiveId");
      } else if (routeId != null && routeId.isNotEmpty) {
        querySnapshot = await db
            .collection('DAILY_CLOSING')
            .where('ADDED_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("Checking yesterday for Route: $routeId");
      } else {
        return false;
      }

      if (querySnapshot == null || querySnapshot.docs.isEmpty) {
        print(" No records for yesterday - First time loading, allowed");
        return true;
      }

      var latestDoc = querySnapshot.docs.first;
      String status = latestDoc.get('STATUS') ?? 'Pending';

      print("Latest yesterday document status: $status");

      if (status != 'Closed') {
        String errorMessage = staffType == 'Sales Executive'
            ? "Yesterday's Executive closing is pending!\n"
                "Please change the date and complete the closing."
            : "Yesterday's Route closing is pending!\n"
                "Please change the date and complete the closing.";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            duration: Duration(seconds: 5),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );

        print("Yesterday NOT closed. Document ID: ${latestDoc.id}");
        return false;
      }

      print("Yesterday is closed. Can proceed.");
      return true;
    } catch (e) {
      print("Error checking yesterday status: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Status check error: $e"),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 4),
        ),
      );
      return false;
    }
  }

  Future<bool> checkYesterdayStockClosedStaff(
    BuildContext context, {
    String? routeId,
    String? executiveId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkYesterdayStockClosedStaff',
    );
    try {
      if ((routeId == null || routeId.isEmpty) &&
          (executiveId == null || executiveId.isEmpty)) {
        print("Neither route nor executive provided");
        return false;
      }

      DateTime today = DateTime.now();
      DateTime yesterday = today.subtract(Duration(days: 1));

      String yesterdayStart =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 00:00:00";
      String yesterdayEnd =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot? querySnapshot;

      if (executiveId != null && executiveId.isNotEmpty) {
        querySnapshot = await FirebaseFirestore.instance
            .collection('DAILY_CLOSING')
            .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("✓ Checking yesterday for Executive ID: $executiveId");
      } else if (routeId != null && routeId.isNotEmpty) {
        querySnapshot = await FirebaseFirestore.instance
            .collection('DAILY_CLOSING')
            .where('ADDED_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("✓ Checking yesterday for Route ID: $routeId");
      }

      if (querySnapshot == null || querySnapshot.docs.isEmpty) {
        print(" No records for yesterday - First time loading, allowed");
        return true;
      }
      var latestDoc = querySnapshot.docs.first;
      String status = latestDoc.get('STATUS') ?? 'Pending';

      print("Latest yesterday document status: $status");

      if (status != 'Closed') {
        String errorMessage = executiveId != null
            ? "Yesterday's Executive closing is pending!\n"
                "Please change the date and complete the closing."
            : "Yesterday's Route closing is pending!\n"
                "Please change the date and complete the closing.";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            duration: Duration(seconds: 5),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );

        print("Yesterday NOT closed. Document ID: ${latestDoc.id}");
        return false;
      }

      print("Yesterday is closed. Can proceed.");
      return true;
    } catch (e) {
      print(" Error checking yesterday status: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Status check error: $e"),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 4),
        ),
      );
      return false;
    } finally {
      session.end();
    }
  }

  // ═══════════════════════════════════════════════════════════════════════
  // DAMAGE REPORT
  // ═══════════════════════════════════════════════════════════════════════

  // -- state --
  int damageSelectedTabIndex = 0; // 0 = Route, 1 = Sales Executive
  bool isDamageLoading = false;
  List<VehicleDamageModel> vehicleDamageList = [];
  List<CustomerDamageModel> customerDamageList = [];

  // damage filter models
  List<DamageRouteSimple> damageRoutes = [];
  List<StaffModel> damageStaffList = [];
  DamageRouteSimple? damageSelectedRoute;
  StaffModel? damageSelectedStaff;
  String damageSelectedCategory = 'All';
  DateTime? damageStartDate;
  DateTime? damageEndDate;
  int totalDamageReportCount = 0;

  final List<String> damageCategoryOptions = [
    'All',
    'Vehicle Damage',
    'Customer Damage',
  ];

  // -- helpers --
  Future<String?> _getDamageRegionId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('operatorRegionId');
  }

  // -- init --
  Future<void> initializeDamageReport() async {
    final now = DateTime.now();
    damageStartDate ??= DateTime(now.year, now.month, now.day);
    damageEndDate ??= DateTime(now.year, now.month, now.day);
    String startDateStr =
        "${damageStartDate!.year}-${damageStartDate!.month.toString().padLeft(2, '0')}-${damageStartDate!.day.toString().padLeft(2, '0')} 00:00:00";
    String endDateStr =
        "${damageEndDate!.year}-${damageEndDate!.month.toString().padLeft(2, '0')}-${damageEndDate!.day.toString().padLeft(2, '0')} 23:59:59";

    print("Start Date Stringsdssdssdsddsd: $startDateStr");
    print("End Date String: $endDateStr");
    await Future.wait([fetchDamageRoutes(), fetchDamageStaff()]);
    await fetchDamageData();
  }

  Future<void> fetchDamageRoutes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageRoutes',
    );
    try {
    final regionId = await _getDamageRegionId();
    if (regionId == null || regionId.isEmpty) return;
    final snapshot = await FirebaseFirestore.instance
        .collection('ROUTES')
        .where('REGION_ID', isEqualTo: regionId)
        .get();
    final routes = snapshot.docs.map((d) {
      final data = d.data();
      return DamageRouteSimple(
        routeId: data['ROUTE_ID'] ?? '',
        routeNo: data['ROUTE_NO'] ?? '',
        routeDescription: data['ROUTE_DESCRIPTION'] ?? '',
        regionName: data['REGION_NAME'] ?? '',
      );
    }).toList();
    damageRoutes = routes;
    notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchDamageStaff() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStaff',
    );
    try {
    final regionId = await _getDamageRegionId();
    if (regionId == null || regionId.isEmpty) return;
    final snapshot = await FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_REGION_ID', isEqualTo: regionId)
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
        .where('STATUS', isEqualTo: 'ACTIVE')
        .get();
    session.trackRead("STAFF_DETAILS", "query", snapshot.docs.length);
    damageStaffList =
        snapshot.docs.map((d) => StaffModel.fromJson(d.data())).toList();
    notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchDamageData() async {
    isDamageLoading = true;
    vehicleDamageList = [];
    customerDamageList = [];
    notifyListeners();

    final regionId = await _getDamageRegionId();
    if (regionId == null || regionId.isEmpty) {
      isDamageLoading = false;
      notifyListeners();
      return;
    }

    if (damageSelectedTabIndex == 0) {
      await _fetchRouteBasedDamage(regionId);
    } else {
      await _fetchExecutiveBasedDamage(regionId);
    }

    totalDamageReportCount =
        vehicleDamageList.length + customerDamageList.length;
    isDamageLoading = false;
    notifyListeners();
  }

  Future<void> _fetchRouteBasedDamage(String regionId) async {
    Query query = FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('REGION_ID', isEqualTo: regionId);

    if (damageSelectedRoute != null) {
      query = query.where(
        'ROUTE_NUMBER',
        arrayContains: damageSelectedRoute!.routeNo,
      );
    }

    if (damageStartDate != null && damageEndDate != null) {
      final start =
          "${damageStartDate!.year}-${damageStartDate!.month.toString().padLeft(2, '0')}-${damageStartDate!.day.toString().padLeft(2, '0')} 00:00:00";
      final end =
          "${damageEndDate!.year}-${damageEndDate!.month.toString().padLeft(2, '0')}-${damageEndDate!.day.toString().padLeft(2, '0')} 23:59:59";
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_DATE', isLessThanOrEqualTo: end);
    }

    final snapshot = await query.get();
    for (final doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (damageSelectedCategory == 'All' ||
            damageSelectedCategory == 'Vehicle Damage') {
          vehicleDamageList.add(VehicleDamageModel.fromJson(data));
        }
      } else if (data.containsKey('FROM')) {
        final fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALESMAN_REPLACE') {
          if (damageSelectedCategory == 'All' ||
              damageSelectedCategory == 'Customer Damage') {
            customerDamageList.add(CustomerDamageModel.fromJson(data));
          }
        }
      }
    }
  }

  Future<void> _fetchExecutiveBasedDamage(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchExecutiveBasedDamage',
    );
    Query query = FirebaseFirestore.instance
        .collection('MARK_DAMAGE')
        .where('REGION_ID', isEqualTo: regionId);

    if (damageSelectedStaff != null) {
      query = query.where('ADDED_BY', isEqualTo: damageSelectedStaff!.staffId);
    } else {
      query = query.where('ADDED_BY_TYPE', isEqualTo: 'Sales Executive');
    }

    if (damageStartDate != null && damageEndDate != null) {
      final start =
          "${damageStartDate!.year}-${damageStartDate!.month.toString().padLeft(2, '0')}-${damageStartDate!.day.toString().padLeft(2, '0')} 00:00:00";
      final end =
          "${damageEndDate!.year}-${damageEndDate!.month.toString().padLeft(2, '0')}-${damageEndDate!.day.toString().padLeft(2, '0')} 23:59:59";
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_DATE', isLessThanOrEqualTo: end);
    }

    final snapshot = await query.get();
    session.trackRead("MARK_DAMAGE", "query", snapshot.docs.length);
    for (final doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (damageSelectedCategory == 'All' ||
            damageSelectedCategory == 'Vehicle Damage') {
          vehicleDamageList.add(VehicleDamageModel.fromJson(data));
        }
      } else if (data.containsKey('FROM')) {
        final fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALES_EXECUTIVE_REPLACE') {
          if (damageSelectedCategory == 'All' ||
              damageSelectedCategory == 'Customer Damage') {
            customerDamageList.add(CustomerDamageModel.fromJson(data));
          }
        }
      }
    }
    session.end();
  }

  void setDamageTab(int index) {
    damageSelectedTabIndex = index;
    damageSelectedRoute = null;
    damageSelectedStaff = null;
    damageSelectedCategory = 'All';
    notifyListeners();
    fetchDamageData();
  }

  void setDamageRoute(DamageRouteSimple? route) {
    damageSelectedRoute = route;
    notifyListeners();
    fetchDamageData();
  }

  void setDamageStaff(StaffModel? staff) {
    damageSelectedStaff = staff;
    notifyListeners();
    fetchDamageData();
  }

  void setDamageCategory(String category) {
    damageSelectedCategory = category;
    notifyListeners();
    fetchDamageData();
  }

  void setDamageDateRange(DateTime start, DateTime end) {
    damageStartDate = start;
    damageEndDate = end;
    notifyListeners();
    fetchDamageData();
  }

  void clearDamageFilters() {
    damageSelectedRoute = null;
    damageSelectedStaff = null;
    damageSelectedCategory = 'All';
    final now = DateTime.now();
    damageStartDate = DateTime(now.year, now.month, now.day);
    damageEndDate = DateTime(now.year, now.month, now.day);
    notifyListeners();
    fetchDamageData();
  }
}

/// Lightweight route model used only by the Damage Report section.
class DamageRouteSimple {
  final String routeId;
  final String routeNo;
  final String routeDescription;
  final String regionName;
  DamageRouteSimple({
    required this.routeId,
    required this.routeNo,
    required this.routeDescription,
    required this.regionName,
  });
}
