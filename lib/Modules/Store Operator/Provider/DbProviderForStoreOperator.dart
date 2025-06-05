import 'package:ant_design_flutter/ant_design_flutter.dart' as ant;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Driver/Dialogs/model/modelClass.dart';
import '../modals/class.dart';
import '../modals/staffDetails.dart';
import 'authProviderForStoreOperator.dart';
import 'package:flutter/material.dart';


class DbProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  DbProviderForStoreOperator() {
    fetchSalesExecutives();
    getAssignedRoutesForReport();
    getAllProducts();
    getAllStaffDetails();
    // getPendingData();
    // getApprovedData();
    getAllProductsNameForReport();
    reloadStockTransferDataLists();
    getTransferReport();
    loadProductNames();
    // getNotification();
    // getStockTranfer();
  }

// for home screen routes ...
  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  // for stcok transfer route dropdown ...
  List<StaffMember> staffList = [];
  Future<List<StaffMember>> getDriverAndSalesmanByRoute(String routeName) async {
    try {
      final qs = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ROUTE', arrayContains: routeName.trim())
          .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
          .get();


      for (final doc in qs.docs) {
        final role  = doc['STAFF_JOB_ROLE'] ?? '';
        final name  = doc['STAFF_NAME'] ?? '';
        final phone = doc['STAFF_PHONE_NUMBER'] ?? '';

        staffList.add(StaffMember(
          name: name,
          phone: phone,
          role: role,
        ));
      }

      return staffList;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }
  List<StaffMember> staffListByExecutiveroute = [];


  Future<void> getDriverAndSalesmanByExecutiveName(String execName) async {
    print(' Fetching data for executive: $execName');

    try {

      final execSnap = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_NAME', isEqualTo:execName)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();

      print(' Executive docs found: ${execSnap.docs.length}');

      if (execSnap.docs.isEmpty) {
        staffListByExecutiveroute.clear();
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
        staffListByExecutiveroute.clear();
        print(' Executive has no assigned routes.');
        return;
      }


      final qs = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ROUTE', arrayContainsAny: execRoutes.toList())
          .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
          .get();

      print('Matching staff found: ${qs.docs.length}');


      staffListByExecutiveroute.clear();
      for (final doc in qs.docs) {
        staffListByExecutiveroute.add(StaffMember(
          name: doc['STAFF_NAME'] ?? '',
          phone: doc['STAFF_PHONE_NUMBER'] ?? '',
          role: doc['STAFF_JOB_ROLE'] ?? '',
        ));
      }

      print('Saved ${staffListByExecutiveroute.length} staff for executive: $execName');
    } on FirebaseException catch (e, s) {
      print('FirebaseException [${e.code}]: ${e.message}');
      print(s);
    } catch (e, s) {
      print('Unexpected error: $e');
      print(s);
    }
  }







  List<String> assignedRoutes = [];

  Future<void> loadRoutesForRegion(String regionName) async {
    assignedRoutes = await getRouteNumbersByRegion(regionName);

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  // get route status ...

  Future<String> getRouteStatus(String nameOrRoute,
      {bool isExecutive = false}) async {
    try {
      QuerySnapshot querySnapshot;

      if (isExecutive) {
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(
            const Duration(hours: 23, seconds: 59, minutes: 59));
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("SALES_EXECUTIVE_NAME", isEqualTo: nameOrRoute)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .where(
            "ADDED_BY_TYPE", whereIn: ['Store Operator', "Store Manager"])
            .get();
      } else {
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(
            const Duration(hours: 23, seconds: 59, minutes: 59));
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("ROUTE_NUMBER", isEqualTo: nameOrRoute)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .where(
            "ADDED_BY_TYPE", whereIn: ['Store Operator', "Store Manager"])
            .get();

        if (querySnapshot.docs.isEmpty) {
          DateTime day = DateTime.now();
          DateTime firstDate = DateTime(day.year, day.month, day.day);
          DateTime endDate = firstDate.add( Duration(hours: 23, seconds: 59, minutes: 59));
          querySnapshot = await FirebaseFirestore.instance
              .collection("STOCK_TRANSFER")
              .where("ROUTE_NUMBER", arrayContains: nameOrRoute)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where(
              "ADDED_BY_TYPE", whereIn: ['Store Operator', "Store Manager"])
              .get();
        }
      }

      if (querySnapshot.docs.isEmpty) {
        return "";
      }

      String dailyClosingStatus = querySnapshot.docs.first.get(
          "DAILY_CLOSING_STATUS") ?? "";
      return dailyClosingStatus;
    } catch (e) {
      print("Error getting route status: $e");
      return "";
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

  String get selectedRoute => _selectedRoute;

  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  String _selected = '';

  String get selectedForStock => _selected;

  void selectType(String value) {
    _selected = value;
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    notifyListeners();
  }

  bool isRoutesLoading = false;
  bool hasSetDefaultRoute = false;

  void resetSelections() {
    _staffType = "";
    _selectedRoute = "";
    _selectedExecutive = "";
    _selected = "";
    _isRouteSelected = false;
    _selectedExecutiveDetails = null;

    notifyListeners();
  }

  // salesExecutive dropdown......

  void selectExecutive(String name) {
    _selectedExecutive = name;

    selectedExecutiveForStock = name;
    if (name.isNotEmpty && currentStaffDetails != null) {
      String region = currentStaffDetails!.staffRegion;
      List<StaffDetailsClass> executives = regionSalesExecutives[region] ?? [];

      _selectedExecutiveDetails = executives.firstWhere(
            (exec) => exec.staffName == name,
        orElse: () => null as StaffDetailsClass,
      );
    } else {
      _selectedExecutiveDetails = null;
    }

    notifyListeners();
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

  String _staffType = "Sales Executive";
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

  Future<void> reloadStockTransferDataLists() async {
    try {
      loadingList.clear();

      unloadedList.clear();

      var productData = await db.collection("SUBCATEGORY_PRODUCTS").get();

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();

        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          subCategoryId:  productMap['SUB_CATEGORY_ID'] ?? '',
          subCategoryName:  productMap['SUB_CATEGORY_NAME'] ?? '',

          quantity: 0,
        );

        UnloadedClass unloadedProduct = UnloadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          subCategoryId:  productMap['SUB_CATEGORY_ID'] ?? '',
          subCategoryName:  productMap['SUB_CATEGORY_NAME'] ?? '',
          quantity: 0,
        );

        loadingList.add(loadedProduct);
        unloadedList.add(unloadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    }
  }
  // // get Staf details........
  // Future<void> copyProductsToSubcategory() async {
  //   try {
  //     final productsSnapshot = await db.collection('PRODUCTS').get();
  //
  //     for (var doc in productsSnapshot.docs) {
  //       final data = doc.data();
  //
  //       // Use custom doc ID based on current time
  //       String customDocId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //       await db
  //           .collection('SUBCATEGORY_PRODUCTS')
  //           .doc(customDocId)
  //           .set(data);
  //
  //       // Small delay to ensure different timestamps
  //       await Future.delayed(Duration(milliseconds: 1));
  //     }
  //
  //     print('Data copied successfully with custom doc IDs!');
  //   } catch (e) {
  //     print('Error copying data: $e');
  //   }
  // }
  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];

  List<ProductClass> filledFiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];

  Future<void> fetchFiveGallonBottles() async {
    try {
      final snapshot = await db
          .collection('SUBCATEGORY_PRODUCTS')
          .get();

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
    }
  }
  Future<void> getAllProducts() async {
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      loadingList.clear();
      unloadedList.clear();
      filledFiveGallonList.clear();
      emptyFiveGallonList.clear();

      var productData = await db.collection("SUBCATEGORY_PRODUCTS").get();
      print("Total Products: ${productData.docs.length}");

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();

          Map<String, RegionPrice> regionalPrices =
          _extractRegionalPrices(productMap);


          switch (productMap['PRODUCT_CATEGORY_NAME']) {
            case 'Accessories':
              ProductClass accessoryProduct = ProductClass(
                productMap['PRODUCT_ID'] ?? '',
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
          }
        }
      }
      fetchFiveGallonBottles();
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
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
    try {
      if (isExecutive) {
        print("Checking approval status for executive: $searchValue");
      } else {
        print("Checking approval status for route number: $searchValue");
      }

      QuerySnapshot querySnapshot;


      if (isExecutive) {
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(
            const Duration(hours: 23, seconds: 59, minutes: 59));

        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("SALES_EXECUTIVE_NAME", isEqualTo: searchValue)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get();
      } else {
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(
            const Duration(hours: 23, seconds: 59, minutes: 59));
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .where("ROUTE_NUMBER", isEqualTo: searchValue)
            .get();
      }

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot snapshot = querySnapshot.docs.first;
        Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;


        transferData = data;
        // print("APPROVED_BY value: ${data['APPROVED_BY']}");

        isApprovedByNull = !data.containsKey('APPROVED_BY') ||
            data['APPROVED_BY'] == null ||
            data['APPROVED_BY']
                .toString()
                .isEmpty;

        // print("isApprovedByNull: $isApprovedByNull");
      } else {
        if (isExecutive) {
          print("No document found for executive: $searchValue");
        } else {
          print("No document found with ROUTE_NUMBER: $searchValue");
        }
        isApprovedByNull = true;
        transferData = null;
      }
      notifyListeners();
    } catch (e) {
      print("Error checking approval status: $e");
      isApprovedByNull = true;
      transferData = null;
      notifyListeners();
    }
  }

  // Add StockTransfer................
  bool isLoadingStock = false;

  // Future<void> addStockTransfer() async {
  //   isLoadingStock = true;
  //   notifyListeners();
  //   String currentRoute = this.selectedRoute;
  //
  //   // Generate all IDs at once at the beginning
  //   String LdocumentId = DateTime.now()
  //       .add(Duration(milliseconds: 5))
  //       .millisecondsSinceEpoch
  //       .toString();
  //   String UdocumentId = DateTime.now()
  //       .add(Duration(milliseconds: 6))
  //       .millisecondsSinceEpoch
  //       .toString();
  //   String loadedTransferId = DateTime.now()
  //       .add(Duration(milliseconds: 1))
  //       .millisecondsSinceEpoch
  //       .toString();
  //   String unloadedTransferId = DateTime.now()
  //       .add(Duration(milliseconds: 2))
  //       .millisecondsSinceEpoch
  //       .toString();
  //   String commonId = DateTime.now()
  //       .add(Duration(milliseconds: 3))
  //       .millisecondsSinceEpoch
  //       .toString();
  //
  //   // Prepare batch write
  //   WriteBatch batch = db.batch();
  //
  //   // Prepare cached variables for DB queries to avoid repeated lookups
  //   DocumentReference? productionUnitDocRef;
  //   DocumentReference? warehouseDocRef;
  //   DocumentReference? routeDocRef;
  //   DocumentReference? execDocRef;
  //   DocumentReference? inventoryDocRef;
  //   String? filledBottleProductId;
  //
  //   List<Map<String, dynamic>> loadedProducts = [];
  //   List<Map<String, dynamic>> unloadedProducts = [];
  //
  //   // Filter products with valid quantities - one single loop
  //   List<LoadedClass> loadedProductsWithQuantity = loadingList
  //       .where((product) =>
  //           product.controller.text.isNotEmpty &&
  //           int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
  //       .where((product) =>
  //           product.controller.text.isNotEmpty &&
  //           int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   bool hasFiveGallonBottleOperations =
  //       (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //           (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) >
  //               0 ||
  //           (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //           (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) >
  //               0;
  //
  //   // 1. Get Production Unit doc
  //   QuerySnapshot productionUnitSnapshot = await db
  //       .collection("STOCKS")
  //       .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //       .get();
  //
  //   if (productionUnitSnapshot.docs.isNotEmpty) {
  //     productionUnitDocRef =
  //         db.collection("STOCKS").doc(productionUnitSnapshot.docs.first.id);
  //   }
  //
  //   // 2. Get Warehouse doc
  //   QuerySnapshot warehouseSnapshot = await db
  //       .collection("STOCKS")
  //       .where("TYPE", isEqualTo: "WAREHOUSE")
  //       .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //       .get();
  //
  //   if (warehouseSnapshot.docs.isNotEmpty) {
  //     warehouseDocRef =
  //         db.collection("STOCKS").doc(warehouseSnapshot.docs.first.id);
  //   }
  //
  //   // 3. Get inventory doc
  //   QuerySnapshot inventorySnapshot = await db
  //       .collection("STOCK_TRANSFER")
  //       .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //       .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
  //       .get();
  //
  //   if (inventorySnapshot.docs.isNotEmpty) {
  //     inventoryDocRef =
  //         db.collection("STOCK_TRANSFER").doc(inventorySnapshot.docs.first.id);
  //   }
  //
  //   // 4. Get recipient stock doc (Route or Sales Executive)
  //   if (staffType == 'Route') {
  //     QuerySnapshot routeSnapshot = await db
  //         .collection("STOCKS")
  //         .where("TYPE", isEqualTo: "Route")
  //         .where("TYPE_NAME", isEqualTo: selectedRoute)
  //         .get();
  //
  //     if (routeSnapshot.docs.isNotEmpty) {
  //       routeDocRef = db.collection("STOCKS").doc(routeSnapshot.docs.first.id);
  //     }
  //   } else if (staffType == 'Sales Executive') {
  //     QuerySnapshot execSnapshot = await db
  //         .collection("STOCKS")
  //         .where("TYPE", isEqualTo: "Sales Executive")
  //         .where("TYPE_NAME", isEqualTo: selectedExecutive)
  //         .get();
  //
  //     if (execSnapshot.docs.isNotEmpty) {
  //       execDocRef = db.collection("STOCKS").doc(execSnapshot.docs.first.id);
  //     }
  //   }
  //
  //   // 5. Get filled bottle product ID if needed for bottle operations
  //   if (hasFiveGallonBottleOperations) {
  //     QuerySnapshot filledBottleQuery = await db
  //         .collection("PRODUCTS")
  //         .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
  //         .get();
  //
  //     String emptyBottleProductId = "1743759795190";
  //
  //     for (var doc in filledBottleQuery.docs) {
  //       String id = doc.get("PRODUCT_ID");
  //       if (id != emptyBottleProductId) {
  //         filledBottleProductId = id;
  //         break;
  //       }
  //     }
  //   }
  //
  //   print("Required documents fetched, preparing batch operations...");
  //
  //   // Process loaded products
  //   if (loadedProductsWithQuantity.isNotEmpty) {
  //     for (var product in loadedProductsWithQuantity) {
  //       int quantityToTransfer = int.parse(product.controller.text);
  //
  //       loadedProducts.add({
  //         'productName': product.productName,
  //         'productCategory': product.productCategory,
  //         'productId': product.productId,
  //         'quantity': quantityToTransfer,
  //         'transferType': 'LOADED',
  //         'transferId': (unloadedProductsWithQuantity.isNotEmpty)
  //             ? commonId
  //             : loadedTransferId,
  //       });
  //
  //       // Update inventory products
  //       if (inventoryDocRef != null) {
  //         // Must get inventory product data first
  //         DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
  //         List<dynamic> otherProducts =
  //             inventoryDoc.get("OTHER_PRODUCTS") ?? [];
  //         int productIndex = otherProducts
  //             .indexWhere((item) => item['productId'] == product.productId);
  //
  //         List<dynamic> updatedProducts = List.from(otherProducts);
  //
  //         if (productIndex >= 0) {
  //           // Update existing product
  //           int currentQuantity =
  //               updatedProducts[productIndex]['quantity'] ?? 0;
  //           updatedProducts[productIndex] = {
  //             ...updatedProducts[productIndex],
  //             'quantity': currentQuantity - quantityToTransfer
  //           };
  //         }
  //
  //         batch.update(inventoryDocRef, {"OTHER_PRODUCTS": updatedProducts});
  //       }
  //
  //       // Update Production Unit stock
  //       if (productionUnitDocRef != null) {
  //         DocumentReference prodRef = productionUnitDocRef
  //             .collection("PRODUCTS")
  //             .doc(product.productId);
  //         // Note we can't use FieldValue.increment in batches, need to get value first
  //         DocumentSnapshot prodDoc = await prodRef.get();
  //
  //         if (prodDoc.exists) {
  //           int currentStock = prodDoc.get("STOCK") ?? 0;
  //           batch.update(prodRef, {"STOCK": currentStock - quantityToTransfer});
  //         }
  //       }
  //
  //       // Update Warehouse stock
  //       if (warehouseDocRef != null) {
  //         DocumentReference warehouseProdRef =
  //             warehouseDocRef.collection("PRODUCTS").doc(product.productId);
  //         DocumentSnapshot warehouseProdDoc = await warehouseProdRef.get();
  //
  //         if (warehouseProdDoc.exists) {
  //           int currentStock = warehouseProdDoc.get("STOCK") ?? 0;
  //           batch.update(warehouseProdRef, {
  //             "STOCK": currentStock - quantityToTransfer,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //         }
  //       }
  //
  //       // Update recipient stock
  //       DocumentReference? recipientRef =
  //           (staffType == 'Route') ? routeDocRef : execDocRef;
  //       if (recipientRef != null) {
  //         DocumentReference recipientProdRef =
  //             recipientRef.collection("PRODUCTS").doc(product.productId);
  //         DocumentSnapshot recipientProdDoc = await recipientProdRef.get();
  //
  //         if (recipientProdDoc.exists) {
  //           int currentStock = recipientProdDoc.get("STOCK") ?? 0;
  //           batch.update(
  //               recipientProdRef, {"STOCK": currentStock + quantityToTransfer});
  //         } else {
  //           batch.set(recipientProdRef, {
  //             "STOCK": quantityToTransfer,
  //             "PRODUCT_NAME": product.productName,
  //             "PRODUCT_CATEGORY": product.productCategory
  //           });
  //         }
  //       }
  //     }
  //   }
  //
  //   // Process unloaded products
  //   if (unloadedProductsWithQuantity.isNotEmpty) {
  //     for (var product in unloadedProductsWithQuantity) {
  //       int quantityToTransfer = int.parse(product.controller.text);
  //
  //       unloadedProducts.add({
  //         'productName': product.productName,
  //         'productCategory': product.productCategory,
  //         'productId': product.productId,
  //         'quantity': quantityToTransfer,
  //         'transferType': 'UNLOADED',
  //         'transferId': (loadedProductsWithQuantity.isNotEmpty)
  //             ? commonId
  //             : unloadedTransferId,
  //       });
  //
  //       // Decrease stock from source (Route or Sales Executive)
  //       DocumentReference? recipientRef =
  //           (staffType == 'Route') ? routeDocRef : execDocRef;
  //       if (recipientRef != null) {
  //         DocumentReference recipientProdRef =
  //             recipientRef.collection("PRODUCTS").doc(product.productId);
  //         DocumentSnapshot recipientProdDoc = await recipientProdRef.get();
  //
  //         if (recipientProdDoc.exists) {
  //           int currentStock = recipientProdDoc.get("STOCK") ?? 0;
  //           batch.update(
  //               recipientProdRef, {"STOCK": currentStock - quantityToTransfer});
  //         }
  //       }
  //
  //       // Update Production Unit stock
  //       if (productionUnitDocRef != null) {
  //         DocumentReference prodRef = productionUnitDocRef
  //             .collection("PRODUCTS")
  //             .doc(product.productId);
  //         DocumentSnapshot prodDoc = await prodRef.get();
  //
  //         if (prodDoc.exists) {
  //           int currentStock = prodDoc.get("STOCK") ?? 0;
  //           batch.update(prodRef, {"STOCK": currentStock + quantityToTransfer});
  //         } else {
  //           QuerySnapshot productQuery = await db
  //               .collection("PRODUCTS")
  //               .where("PRODUCT_ID", isEqualTo: product.productId)
  //               .get();
  //           String productName = "";
  //           String productCategory = "";
  //
  //           if (productQuery.docs.isNotEmpty) {
  //             productName = productQuery.docs.first.get("PRODUCT_NAME") ?? "";
  //             productCategory =
  //                 productQuery.docs.first.get("PRODUCT_CATEGORY_NAME") ?? "";
  //           }
  //
  //           batch.set(prodRef, {
  //             "STOCK": quantityToTransfer,
  //             "PRODUCT_NAME": productName,
  //             "PRODUCT_CATEGORY": productCategory
  //           });
  //         }
  //       }
  //
  //       // Update inventory
  //       if (inventoryDocRef != null) {
  //         DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
  //         List<dynamic> otherProducts =
  //             inventoryDoc.get("OTHER_PRODUCTS") ?? [];
  //         int productIndex = otherProducts
  //             .indexWhere((item) => item['productId'] == product.productId);
  //
  //         List<dynamic> updatedProducts = List.from(otherProducts);
  //
  //         if (productIndex >= 0) {
  //           int currentQuantity =
  //               updatedProducts[productIndex]['quantity'] ?? 0;
  //           updatedProducts[productIndex] = {
  //             ...updatedProducts[productIndex],
  //             'quantity': currentQuantity + quantityToTransfer
  //           };
  //         } else {
  //           updatedProducts.add({
  //             'productName': product.productName,
  //             'productId': product.productId,
  //             'quantity': quantityToTransfer
  //           });
  //         }
  //
  //         batch.update(inventoryDocRef, {"OTHER_PRODUCTS": updatedProducts});
  //       }
  //
  //       // Update warehouse stock
  //       if (warehouseDocRef != null) {
  //         DocumentReference warehouseProdRef =
  //             warehouseDocRef.collection("PRODUCTS").doc(product.productId);
  //         DocumentSnapshot warehouseProdDoc = await warehouseProdRef.get();
  //
  //         if (warehouseProdDoc.exists) {
  //           int currentStock = warehouseProdDoc.get("STOCK") ?? 0;
  //           batch.update(warehouseProdRef, {
  //             "STOCK": currentStock + quantityToTransfer,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //         } else {
  //           QuerySnapshot productQuery = await db
  //               .collection("PRODUCTS")
  //               .where("PRODUCT_ID", isEqualTo: product.productId)
  //               .get();
  //           String productName = "";
  //           String productCategory = "";
  //
  //           if (productQuery.docs.isNotEmpty) {
  //             productName = productQuery.docs.first.get("PRODUCT_NAME") ?? "";
  //             productCategory =
  //                 productQuery.docs.first.get("PRODUCT_CATEGORY_NAME") ?? "";
  //           }
  //
  //           batch.set(warehouseProdRef, {
  //             "STOCK": quantityToTransfer,
  //             "PRODUCT_NAME": productName,
  //             "PRODUCT_CATEGORY": productCategory,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //         }
  //       }
  //     }
  //   }
  //
  //   // Process Five Gallon Bottle operations
  //   if (hasFiveGallonBottleOperations) {
  //     int loadedFilledBottles =
  //         int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
  //     int loadedEmptyBottles =
  //         int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
  //     int unloadedFilledBottles =
  //         int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
  //     int unloadedEmptyBottles =
  //         int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;
  //
  //     String emptyBottleProductId = "1743759795190";
  //
  //     // Handle inventory updates for bottles
  //     if (inventoryDocRef != null) {
  //       DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
  //       int currentFilledBottles =
  //           (inventoryDoc.get("FILLED_FIVE_GALLON_BOTTLE") ?? 0).toInt();
  //       int currentEmptyBottles =
  //           (inventoryDoc.get("EMPTY_FIVE_GALLON_BOTTLE") ?? 0).toInt();
  //
  //       // Calculate net changes
  //       int netFilledBottles =
  //           currentFilledBottles - loadedFilledBottles + unloadedFilledBottles;
  //       int netEmptyBottles =
  //           currentEmptyBottles - loadedEmptyBottles + unloadedEmptyBottles;
  //
  //       batch.update(inventoryDocRef, {
  //         'FILLED_FIVE_GALLON_BOTTLE': netFilledBottles,
  //         'EMPTY_FIVE_GALLON_BOTTLE': netEmptyBottles,
  //         'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
  //       });
  //     }
  //
  //     // Handle warehouse updates for bottles
  //     if (warehouseDocRef != null) {
  //       DocumentSnapshot warehouseDoc = await warehouseDocRef.get();
  //       int currentFilledBottles =
  //           (warehouseDoc.get("FILLED_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
  //       int currentEmptyBottles =
  //           (warehouseDoc.get("EMPTY_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
  //
  //       // Calculate net changes
  //       int netFilledBottles =
  //           currentFilledBottles - loadedFilledBottles + unloadedFilledBottles;
  //       int netEmptyBottles =
  //           currentEmptyBottles - loadedEmptyBottles + unloadedEmptyBottles;
  //
  //       batch.update(warehouseDocRef, {
  //         'FILLED_FIVE_GALLON_BOTTLE_STOCK': netFilledBottles,
  //         'EMPTY_FIVE_GALLON_BOTTLE_STOCK': netEmptyBottles,
  //         'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
  //       });
  //
  //       // Update warehouse products collection for bottles
  //       if (filledBottleProductId != null &&
  //           (loadedFilledBottles > 0 || unloadedFilledBottles > 0)) {
  //         DocumentReference filledBottleDocRef =
  //             warehouseDocRef.collection("PRODUCTS").doc(filledBottleProductId);
  //         DocumentSnapshot filledBottleDoc = await filledBottleDocRef.get();
  //
  //         if (filledBottleDoc.exists) {
  //           int currentStock = filledBottleDoc.get("STOCK") ?? 0;
  //           int newStock =
  //               currentStock - loadedFilledBottles + unloadedFilledBottles;
  //
  //           batch.update(filledBottleDocRef, {
  //             "STOCK": newStock,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //         }
  //       }
  //
  //       if (loadedEmptyBottles > 0 || unloadedEmptyBottles > 0) {
  //         DocumentReference emptyBottleDocRef =
  //             warehouseDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
  //         DocumentSnapshot emptyBottleDoc = await emptyBottleDocRef.get();
  //
  //         if (emptyBottleDoc.exists) {
  //           int currentStock = emptyBottleDoc.get("STOCK") ?? 0;
  //           int newStock =
  //               currentStock - loadedEmptyBottles + unloadedEmptyBottles;
  //
  //           batch.update(emptyBottleDocRef, {
  //             "STOCK": newStock,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //         }
  //       }
  //     }
  //
  //     // Handle recipient updates for bottles
  //     DocumentReference? recipientRef =
  //         (staffType == 'Route') ? routeDocRef : execDocRef;
  //     if (recipientRef != null &&
  //         (loadedFilledBottles > 0 || loadedEmptyBottles > 0)) {
  //       DocumentSnapshot recipientDoc = await recipientRef.get();
  //       int currentFilledBottles =
  //           (recipientDoc.get("FILLED_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
  //       int currentEmptyBottles =
  //           (recipientDoc.get("EMPTY_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
  //
  //       // Calculate new values
  //       int newFilledBottles =
  //           currentFilledBottles + loadedFilledBottles - unloadedFilledBottles;
  //       int newEmptyBottles =
  //           currentEmptyBottles + loadedEmptyBottles - unloadedEmptyBottles;
  //
  //       batch.update(recipientRef, {
  //         'FILLED_FIVE_GALLON_BOTTLE_STOCK': newFilledBottles,
  //         'EMPTY_FIVE_GALLON_BOTTLE_STOCK': newEmptyBottles,
  //         'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
  //       });
  //
  //       // Update recipient products collection for bottles
  //       if (filledBottleProductId != null && loadedFilledBottles > 0) {
  //         DocumentReference filledBottleDocRef =
  //             recipientRef.collection("PRODUCTS").doc(filledBottleProductId);
  //         DocumentSnapshot filledBottleDoc = await filledBottleDocRef.get();
  //
  //         if (filledBottleDoc.exists) {
  //           int currentStock = filledBottleDoc.get("STOCK") ?? 0;
  //           batch.update(filledBottleDocRef,
  //               {"STOCK": currentStock + loadedFilledBottles});
  //         } else {
  //           batch.set(filledBottleDocRef, {
  //             "STOCK": loadedFilledBottles,
  //             "PRODUCT_NAME": "Filled Fivegallon Bottle",
  //             "PRODUCT_CATEGORY": "Five Gallon Bottle"
  //           });
  //         }
  //       }
  //
  //       if (loadedEmptyBottles > 0) {
  //         DocumentReference emptyBottleDocRef =
  //             recipientRef.collection("PRODUCTS").doc(emptyBottleProductId);
  //         DocumentSnapshot emptyBottleDoc = await emptyBottleDocRef.get();
  //
  //         if (emptyBottleDoc.exists) {
  //           int currentStock = emptyBottleDoc.get("STOCK") ?? 0;
  //           batch.update(emptyBottleDocRef,
  //               {"STOCK": currentStock + loadedEmptyBottles});
  //         } else {
  //           batch.set(emptyBottleDocRef, {
  //             "STOCK": loadedEmptyBottles,
  //             "PRODUCT_NAME": "Empty Fivegallon Bottle",
  //             "PRODUCT_CATEGORY": "Five Gallon Bottle"
  //           });
  //         }
  //       }
  //     }
  //   }
  //
  //   // Create transfer documents
  //   if (loadedProductsWithQuantity.isNotEmpty ||
  //       (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //     DocumentReference loadedDocRef = db.collection("STOCK_TRANSFER").doc(LdocumentId);
  //
  //     batch.set(loadedDocRef, {
  //       "ROUTE_NUMBER": staffType == 'Route' ? currentRoute : currentStaffDetails?.staffRoute ?? '',
  //       "REGION_NAME": currentStaffDetails?.staffRegion,
  //       "REGION_ID": currentStaffDetails?.staffRegionId,
  //       "TRANSFER_TYPE": "LOADED",
  //       "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty ||
  //               (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) >
  //                   0 ||
  //               (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ??
  //                       0) >
  //                   0)
  //           ? commonId
  //           : loadedTransferId,
  //       "ID": LdocumentId,
  //       "FILLED_FIVE_GALLON_BOTTLE":
  //           int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
  //       "EMPTY_FIVE_GALLON_BOTTLE":
  //           int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
  //       "OTHER_PRODUCTS": loadedProducts,
  //       "ADDED_BY": currentStaffDetails?.staffId,
  //       "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
  //       "ADDED_DATE": DateTime.now(),
  //       "TRANSFER_TO": staffType,
  //       "TRANSFER_STATUS": "Pending",
  //       "APPROVED_DATE": '',
  //       "APPROVED_BY": '',
  //       "APPROVED_USER_TYPE": '',
  //       "DAILY_CLOSING_STATUS": "Pending",
  //       "DAILY_CLOSING_UPDATED_BY_DATE": "",
  //       "DAILY_CLOSING_UPDATED_BY_TYPE": "",
  //       if (staffType == 'Sales Executive')
  //         "SALES_EXECUTIVE_NAME": selectedExecutive,
  //     });
  //   }
  //
  //   if (unloadedProductsWithQuantity.isNotEmpty ||
  //       (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //     DocumentReference unloadedDocRef =
  //         db.collection("STOCK_TRANSFER").doc(UdocumentId);
  //
  //     batch.set(unloadedDocRef, {
  //       "ROUTE_NUMBER": staffType == 'Route' ? currentRoute : currentStaffDetails?.staffRoute ?? '',
  //       "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
  //       "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
  //       "TRANSFER_TYPE": "UNLOADED",
  //       "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
  //               (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) >
  //                   0 ||
  //               (int.tryParse(loadedEmptyFiveGallonBottleController.text) ??
  //                       0) >
  //                   0)
  //           ? commonId
  //           : unloadedTransferId,
  //       "ID": UdocumentId,
  //       "FILLED_FIVE_GALLON_BOTTLE":
  //           int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
  //       "EMPTY_FIVE_GALLON_BOTTLE":
  //           int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
  //       "OTHER_PRODUCTS": unloadedProducts,
  //       "ADDED_BY": currentStaffDetails?.staffId,
  //       "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
  //       "ADDED_DATE": DateTime.now(),
  //       "TRANSFER_TO": staffType,
  //       "TRANSFER_STATUS": "Pending",
  //       "APPROVED_DATE": '',
  //       "APPROVED_BY": '',
  //       "APPROVED_USER_TYPE": '',
  //       "DAILY_CLOSING_STATUS": "Pending",
  //       "DAILY_CLOSING_UPDATED_BY_DATE": "",
  //       "DAILY_CLOSING_UPDATED_BY_TYPE": "",
  //       if (staffType == 'Sales Executive')
  //         "SALES_EXECUTIVE_NAME": selectedExecutive,
  //     });
  //   }
  //
  //   // Execute the batch
  //   print("Executing batch write operations...");
  //   await batch.commit();
  //   print("Batch operations completed successfully!");
  //
  //   _clearControllers();
  //   await verifyStockConsistency();
  //   getPendingData();
  //   isLoadingStock = false;
  //   notifyListeners();
  // }

  // iam change the Afftter Approval .......

  Future<void> addStockTransfer() async {
    isLoadingStock = true;
    notifyListeners();
    String currentRoute = this.selectedRoute;

    // Generate all IDs
    String LdocumentId = DateTime
        .now()
        .add(Duration(milliseconds: 5))
        .millisecondsSinceEpoch
        .toString();
    String UdocumentId = DateTime
        .now()
        .add(Duration(milliseconds: 6))
        .millisecondsSinceEpoch
        .toString();
    String loadedTransferId = DateTime
        .now()
        .add(Duration(milliseconds: 1))
        .millisecondsSinceEpoch
        .toString();
    String unloadedTransferId = DateTime
        .now()
        .add(Duration(milliseconds: 2))
        .millisecondsSinceEpoch
        .toString();
    String commonId = DateTime
        .now()
        .add(Duration(milliseconds: 3))
        .millisecondsSinceEpoch
        .toString();

    // Prepare batch write
    WriteBatch batch = db.batch();

    // Process data
    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Filter products with valid quantities
    List<LoadedClass> loadedProductsWithQuantity = loadingList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    // Process loaded products to create transfer documents only
    if (loadedProductsWithQuantity.isNotEmpty) {
      for (var product in loadedProductsWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);

        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferType': 'LOADED',
          'transferId': (unloadedProductsWithQuantity.isNotEmpty)
              ? commonId
              : loadedTransferId,
        });

        // REMOVE ALL STOCK UPDATE CODE HERE
      }
    }

    // Process unloaded products to create transfer documents only
    if (unloadedProductsWithQuantity.isNotEmpty) {
      for (var product in unloadedProductsWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);

        unloadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferType': 'UNLOADED',
          'transferId': (loadedProductsWithQuantity.isNotEmpty)
              ? commonId
              : unloadedTransferId,
        });

        // REMOVE ALL STOCK UPDATE CODE HERE
      }
    }

    // Only create STOCK_TRANSFER documents with "Pending" status

    // Create loaded transfer document
    if (loadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
      DocumentReference loadedDocRef = db.collection("STOCK_TRANSFER").doc(
          LdocumentId);

      batch.set(loadedDocRef, {
        "ROUTE_NUMBER": staffType == 'Route'
            ? currentRoute
            : currentStaffDetails?.staffRoute ?? '',
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) >
                0)
            ? commonId
            : loadedTransferId,
        "ID": LdocumentId,
        "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(
            loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(
            loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        "DAILY_CLOSING_STATUS": "Pending",
        "DAILY_CLOSING_UPDATED_BY_DATE": "",
        "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        if (staffType ==
            'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
        if (staffType ==
            'Sales Executive') "SALES_EXECUTIVE_ID": selectedExecutiveDetails
            ?.staffId ?? '',
      });
    }

    // Create unloaded transfer document
    if (unloadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
      DocumentReference unloadedDocRef = db.collection("STOCK_TRANSFER").doc(
          UdocumentId);

      batch.set(unloadedDocRef, {
        "ROUTE_NUMBER": staffType == 'Route'
            ? currentRoute
            : currentStaffDetails?.staffRoute ?? '',
        "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
        "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0)
            ? commonId
            : unloadedTransferId,
        "ID": UdocumentId,
        "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(
            unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(
            unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        "DAILY_CLOSING_STATUS": "Pending",
        "DAILY_CLOSING_UPDATED_BY_DATE": "",
        "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        if (staffType ==
            'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
        if (staffType ==
            'Sales Executive') "SALES_EXECUTIVE_ID": selectedExecutiveDetails
            ?.staffId ?? '',
      });
    }

    // Execute the batch
    print("Executing batch write operations...");
    await batch.commit();
    print("Batch operations completed successfully!");

    _clearControllers();
    await verifyStockConsistency();
    // await getPendingData();
    isLoadingStock = false;
    notifyListeners();
  }

// Stock consistency check using batches too
  Future<void> verifyStockConsistency() async {
    try {
      WriteBatch consistencyBatch = db.batch();

      // Get inventory data
      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isEmpty) {
        print("No inventory document found!");
        return;
      }

      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> inventoryProducts =
          inventoryDoc.get("OTHER_PRODUCTS") ?? [];

      // Get warehouse data
      QuerySnapshot warehouseQuery = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print("No warehouse document found!");
        return;
      }

      String warehouseDocId = warehouseQuery.docs.first.id;

      // Process all mismatches in one batch
      for (var invProduct in inventoryProducts) {
        String productId = invProduct['productId'];
        int invQuantity = invProduct['quantity'] ?? 0;

        DocumentSnapshot warehouseProductDoc = await db
            .collection("STOCKS")
            .doc(warehouseDocId)
            .collection("PRODUCTS")
            .doc(productId)
            .get();

        if (warehouseProductDoc.exists) {
          int warehouseQuantity = warehouseProductDoc.get("STOCK") ?? 0;

          if (invQuantity != warehouseQuantity) {
            // Add to batch to fix the mismatch
            consistencyBatch.update(
                db
                    .collection("STOCKS")
                    .doc(warehouseDocId)
                    .collection("PRODUCTS")
                    .doc(productId),
                {
                  "STOCK": invQuantity,
                  "LAST_UPDATE":
                  DateTime
                      .now()
                      .millisecondsSinceEpoch
                      .toString()
                });

            print(
                "  Added to batch: Warehouse to be updated to match inventory ($invQuantity)");
          } else {
            print(
                "✓ Product ${invProduct['productName']} consistent: $invQuantity");
          }
        } else {
          print(
              "WARNING: Product ${invProduct['productName']} exists in inventory but not in warehouse!");
        }
      }

      // Execute the consistency batch
      await consistencyBatch.commit();
      print("VERIFICATION COMPLETE");
    } catch (e) {
      print("Error verifying stock consistency: $e");
    }
  }

  // void addStockTransfer() async {
  //   String currentRoute = this.selectedRoute;
  //
  //   // Generate unique IDs
  //   String LdocumentId = DateTime.now().add(Duration(milliseconds: 5)).millisecondsSinceEpoch.toString();
  //   String UdocumentId = DateTime.now().add(Duration(milliseconds: 6)).millisecondsSinceEpoch.toString();
  //   String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
  //   String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
  //   String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();
  //
  //
  //   WriteBatch batch = db.batch();
  //   DocumentReference? productionUnitDocRef;
  //   DocumentReference? warehouseDocRef;
  //   DocumentReference? routeDocRef;
  //   DocumentReference? execDocRef;
  //   DocumentReference? inventoryDocRef;
  //   String? filledBottleProductId;
  //
  //
  //   List<Map<String, dynamic>> loadedProducts = [];
  //   List<Map<String, dynamic>> unloadedProducts = [];
  //
  //   // Filter products with valid quantities
  //   List<LoadedClass> loadedProductsWithQuantity = loadingList
  //       .where((product) => product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
  //       .where((product) => product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   bool hasFiveGallonBottleOperations = false;
  //
  //   // Check if there are any Five Gallon Bottle operations
  //   if ((int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //     hasFiveGallonBottleOperations = true;
  //   }
  //
  //   // Process loaded products
  //   if (loadedProductsWithQuantity.isNotEmpty) {
  //     await _processLoadedProducts(loadedProductsWithQuantity, loadedProducts, commonId, loadedTransferId);
  //     notifyListeners();
  //   }
  //
  //   // Process unloaded products
  //   if (unloadedProductsWithQuantity.isNotEmpty) {
  //     await _processUnloadedProducts(unloadedProductsWithQuantity, unloadedProducts, commonId, unloadedTransferId);
  //   }
  //
  //   // Process Five Gallon Bottle operations regardless of other products
  //   if (hasFiveGallonBottleOperations) {
  //     print("Processing Five Gallon Bottle operations");
  //     // Handle loaded bottles first
  //     if ((int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //         (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //       await _updateLoadedFiveGallonBottleStock();
  //     }
  //
  //     // Then handle unloaded bottles
  //     if ((int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //         (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //       await _updateUnloadedFiveGallonBottleStock();
  //     }
  //   }
  //
  //   // Create transfer documents - should include Five Gallon Bottle counts whether or not other products exist
  //   if (loadedProductsWithQuantity.isNotEmpty ||
  //       (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //     try {
  //       await db.collection("STOCK_TRANSFER").doc(LdocumentId).set({
  //         "ROUTE_NUMBER": currentRoute,
  //         "REGION_NAME": currentStaffDetails?.staffRegion,
  //         "REGION_ID": currentStaffDetails?.staffRegionId,
  //         "TRANSFER_TYPE": "LOADED",
  //         "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty ||
  //             (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //             (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : loadedTransferId,
  //         "ID": LdocumentId,
  //         "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
  //         "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
  //         "OTHER_PRODUCTS": loadedProducts,
  //         "ADDED_BY": currentStaffDetails?.staffId,
  //         "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
  //         "ADDED_DATE": DateTime.now(),
  //         "TRANSFER_TO": staffType,
  //         "TRANSFER_STATUS": "Pending",
  //         "APPROVED_DATE": '',
  //         "APPROVED_BY": '',
  //         "APPROVED_USER_TYPE": '',
  //         if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
  //       });
  //       print("Loaded transfer document created with ID: $LdocumentId");
  //     } catch (e) {
  //       print("Error creating loaded transfer document: $e");
  //     }
  //   }
  //
  //   if (unloadedProductsWithQuantity.isNotEmpty ||
  //       (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
  //       (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
  //     try {
  //       await db.collection("STOCK_TRANSFER").doc(UdocumentId).set({
  //         "ROUTE_NUMBER": currentRoute,
  //         "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
  //         "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
  //         "TRANSFER_TYPE": "UNLOADED",
  //         "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
  //             (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
  //             (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : unloadedTransferId,
  //         "ID": UdocumentId,
  //         "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
  //         "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
  //         "OTHER_PRODUCTS": unloadedProducts,
  //         "ADDED_BY": currentStaffDetails?.staffId,
  //         "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
  //         "ADDED_DATE": DateTime.now(),
  //         "TRANSFER_TO": staffType,
  //         "TRANSFER_STATUS": "Pending",
  //         "APPROVED_DATE": '',
  //         "APPROVED_BY": '',
  //         "APPROVED_USER_TYPE": '',
  //         if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
  //       });
  //       print("Unloaded transfer document created with ID: $UdocumentId");
  //     } catch (e) {
  //       print("Error creating unloaded transfer document: $e");
  //     }
  //   }
  //
  //   _clearControllers();
  //   await verifyStockConsistency();
  //   getPendingData();
  //   notifyListeners();
  // }

// Helper function to process loaded products
  Future<void> _processLoadedProducts(
      List<LoadedClass> loadedProductsWithQuantity,
      List<Map<String, dynamic>> loadedProducts,
      String commonId,
      String loadedTransferId) async {
    for (var product in loadedProductsWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);

      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferType': 'LOADED',
        'transferId': (unloadedList.any((p) =>
        p.controller.text.isNotEmpty &&
            int.parse(p.controller.text) > 0))
            ? commonId
            : loadedTransferId,
      });

      // Fetch required documents
      QuerySnapshot productionUnitQuery = await db
          .collection("STOCKS")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      QuerySnapshot warehouseQuery = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (productionUnitQuery.docs.isNotEmpty) {
        String productionUnitDocId = productionUnitQuery.docs.first.id;

        // IMPORTANT: First update inventory documents
        // This establishes the source of truth
        await _updateInventoryDocuments(
            product.productId, -quantityToTransfer, product.productName);

        // Update Production Unit stock
        await _updateProductionUnitStock(
            productionUnitDocId, product.productId, -quantityToTransfer);

        // Update Warehouse stock if exists - Now will sync with inventory
        if (warehouseQuery.docs.isNotEmpty) {
          await _updateWarehouseStock(warehouseQuery.docs.first.id,
              product.productId, -quantityToTransfer);
        }

        // Update recipient stock (Route or Sales Executive)
        await _updateRecipientStock(product.productId, quantityToTransfer,
            product.productName, product.productCategory);
      }
    }
  }

// Helper function to process unloaded products
  Future<void> _processUnloadedProducts(
      List<UnloadedClass> unloadedProductsWithQuantity,
      List<Map<String, dynamic>> unloadedProducts,
      String commonId,
      String unloadedTransferId) async {
    for (var product in unloadedProductsWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);

      unloadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferType': 'UNLOADED',
        'transferId': (loadingList.any((p) =>
        p.controller.text.isNotEmpty &&
            int.parse(p.controller.text) > 0))
            ? commonId
            : unloadedTransferId,
      });

      // Decrease stock from source (Route or Sales Executive)
      await _updateRecipientStock(product.productId, -quantityToTransfer,
          product.productName, product.productCategory);

      // Update Production Unit stock
      QuerySnapshot productionUnitQuery = await db
          .collection("STOCKS")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (productionUnitQuery.docs.isNotEmpty) {
        // Update Production Unit
        await _updateProductionUnitStock(productionUnitQuery.docs.first.id,
            product.productId, quantityToTransfer);

        // Update inventory
        await _updateInventoryDocuments(
            product.productId, quantityToTransfer, product.productName);
      }

      // Update warehouse stock
      QuerySnapshot warehouseQuery = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isNotEmpty) {
        await _updateWarehouseStock(warehouseQuery.docs.first.id,
            product.productId, quantityToTransfer);
      }
    }
  }

// Helper function to update production unit stock
  Future<void> _updateProductionUnitStock(String docId, String productId,
      int quantityChange) async {
    try {
      DocumentSnapshot prodDoc = await db
          .collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (prodDoc.exists) {
        int currentStock = prodDoc.get("STOCK") ?? 0;
        int newStock = currentStock + quantityChange;

        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .update({"STOCK": newStock});

        print("Production Unit stock updated from $currentStock to $newStock");
      } else if (quantityChange > 0) {
        // Only create new document if adding stock
        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({
          "STOCK": quantityChange,
          "PRODUCT_NAME": prodDoc["PRODUCT_NAME"] ?? "",
          "PRODUCT_CATEGORY": prodDoc["PRODUCT_CATEGORY"] ?? ""
        });
        print(
            "New Production Unit product created with stock: $quantityChange");
      }
    } catch (e) {
      print("Error updating production unit stock: $e");
    }
  }

// Helper function to update warehouse stock
  Future<void> _updateWarehouseStock(String docId, String productId,
      int quantityChange) async {
    try {
      // First, update the warehouse stock
      DocumentSnapshot doc = await db
          .collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        int currentStock = data["STOCK"] ?? 0;
        int newStock = currentStock + quantityChange;

        QuerySnapshot inventoryQuery = await db
            .collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
            .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
            .get();

        if (inventoryQuery.docs.isNotEmpty) {
          var inventoryDoc = inventoryQuery.docs.first;
          List<dynamic> otherProducts =
              inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts
              .indexWhere((item) => item['productId'] == productId);

          if (productIndex >= 0) {

            int inventoryQuantity =
                otherProducts[productIndex]['quantity'] ?? 0;
            await db
                .collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": inventoryQuantity,
              "LAST_UPDATE": DateTime
                  .now()
                  .millisecondsSinceEpoch
                  .toString()
            });

            print(
                "Warehouse stock synchronized with inventory: product $productId, new stock: $inventoryQuantity");
          } else {

            await db
                .collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": newStock,
              "LAST_UPDATE": DateTime
                  .now()
                  .millisecondsSinceEpoch
                  .toString()
            });

            print(
                "Warehouse stock updated from $currentStock to $newStock for product $productId (not in inventory)");
          }
        } else {
          await db
              .collection("STOCKS")
              .doc(docId)
              .collection("PRODUCTS")
              .doc(productId)
              .update({
            "STOCK": newStock,
            "LAST_UPDATE": DateTime
                .now()
                .millisecondsSinceEpoch
                .toString()
          });

          print(
              "Warehouse stock updated from $currentStock to $newStock for product $productId (no inventory doc)");
        }
      } else if (quantityChange > 0) {

        QuerySnapshot productQuery = await db
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();
        String productName = "";
        String productCategory = "";

        if (productQuery.docs.isNotEmpty) {
          productName = productQuery.docs.first.get("PRODUCT_NAME") ?? "";
          productCategory =
              productQuery.docs.first.get("PRODUCT_CATEGORY") ?? "";
        }

        int stockQuantity = quantityChange;
        QuerySnapshot inventoryQuery = await db
            .collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
            .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
            .get();

        if (inventoryQuery.docs.isNotEmpty) {
          var inventoryDoc = inventoryQuery.docs.first;
          List<dynamic> otherProducts =
              inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts
              .indexWhere((item) => item['productId'] == productId);

          if (productIndex >= 0) {
            stockQuantity =
                otherProducts[productIndex]['quantity'] ?? quantityChange;
          }
        }

        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({
          "STOCK": stockQuantity,
          "PRODUCT_NAME": productName,
          "PRODUCT_CATEGORY": productCategory,
          "LAST_UPDATE": DateTime
              .now()
              .millisecondsSinceEpoch
              .toString()
        });

        print("New warehouse product created with stock: $stockQuantity");
      } else {
        print("Cannot decrement stock for non-existent product: $productId");
      }
    } catch (e) {
      print("Error updating warehouse: $e");
    }
  }

  Future<void> _updateInventoryDocuments(String productId, int quantityChange,
      String productName) async {
    try {
      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isNotEmpty) {
        var doc = inventoryQuery.docs.first;
        List<dynamic> otherProducts = doc.get("OTHER_PRODUCTS") ?? [];
        int productIndex =
        otherProducts.indexWhere((item) => item['productId'] == productId);

        if (productIndex >= 0) {
          List<dynamic> updatedProducts = List.from(otherProducts);

          int currentQuantity = updatedProducts[productIndex]['quantity'] ?? 0;
          int newQuantity = currentQuantity + quantityChange;

          print(
              "Inventory before update - product: $productName, current quantity: $currentQuantity, change: $quantityChange, new quantity: $newQuantity");

          // Update the quantity
          updatedProducts[productIndex] = {
            ...updatedProducts[productIndex],
            'quantity': newQuantity
          };

          // Update the document
          await db
              .collection("STOCK_TRANSFER")
              .doc(doc.id)
              .update({"OTHER_PRODUCTS": updatedProducts});

          print(
              "Inventory updated - product: $productName, new quantity: $newQuantity");
        } else if (quantityChange > 0) {
          List<dynamic> updatedProducts = List.from(otherProducts);
          updatedProducts.add({
            'productName': productName,
            'productId': productId,
            'quantity': quantityChange
          });

          await db
              .collection("STOCK_TRANSFER")
              .doc(doc.id)
              .update({"OTHER_PRODUCTS": updatedProducts});
          print(
              "New product added to inventory with quantity: $quantityChange");
        }
      }
    } catch (e) {
      print("Error updating inventory: $e");
    }
  }
  Future<void> _updateRecipientStock(String productId, int quantityChange,
      String productName, String productCategory) async {
    try {
      if (staffType == 'Route') {
        QuerySnapshot routeQuery = await db
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "Route")
            .where("TYPE_NAME", isEqualTo: selectedRoute)
            .get();

        if (routeQuery.docs.isNotEmpty) {
          String docId = routeQuery.docs.first.id;
          await _updateStockDocument(
              docId, productId, quantityChange, productName, productCategory);
        }
      } else if (staffType == "Sales Executive") {
        QuerySnapshot execQuery = await db
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "Sales Executive")
            .where("TYPE_NAME", isEqualTo: selectedExecutive)
            .get();

        if (execQuery.docs.isNotEmpty) {
          String docId = execQuery.docs.first.id;
          await _updateStockDocument(
              docId, productId, quantityChange, productName, productCategory);
        }
      }
    } catch (e) {
      print("Error updating recipient stock: $e");
    }
  }

  Future<void> _updateStockDocument(String docId, String productId,
      int quantityChange, String productName, String productCategory) async {
    try {
      DocumentSnapshot doc = await db
          .collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (doc.exists) {
        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .update({"STOCK": FieldValue.increment(quantityChange)});
      } else if (quantityChange > 0) {

        await db
            .collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({
          "STOCK": quantityChange,
          "PRODUCT_NAME": productName,
          "PRODUCT_CATEGORY": productCategory
        });
      }
    } catch (e) {
      print("Error updating stock document: $e");
    }
  }

  Future<String> _getFilledBottleProductId() async {
    try {
      QuerySnapshot filledBottleQuery = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();

      String emptyBottleProductId = "1743759795190";

      for (var doc in filledBottleQuery.docs) {
        String id = doc.get("PRODUCT_ID");
        if (id != emptyBottleProductId) {
          print("Found Filled Bottle Product ID: $id");
          return id;
        }
      }

      print("Could not find filled bottle product");
      return "null";
    } catch (e) {
      print("Error finding filled bottle product ID: $e");
      return "null";
    }
  }

  Future<void> _updateRecipientFiveGallonBottleStock() async {
    try {
      String filledBottleProductId = await _getFilledBottleProductId();
      String emptyBottleProductId = "1743759795190";

      int loadedFilledBottles =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      print(
          "DEBUGGING: Updating recipient with filled bottles: $loadedFilledBottles, empty bottles: $loadedEmptyBottles");
      print(
          "DEBUGGING: Staff type: $staffType, Route: $selectedRoute, Executive: $selectedExecutive");

      if (staffType == 'Route') {
        QuerySnapshot routeQuery = await db
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "Route")
            .where("TYPE_NAME", isEqualTo: selectedRoute)
            .get();

        print(
            "DEBUGGING: Found ${routeQuery.docs
                .length} matching route documents");

        if (routeQuery.docs.isNotEmpty) {
          String docId = routeQuery.docs.first.id;
          print("DEBUGGING: Route stock document ID: $docId");


          if (loadedFilledBottles > 0 && filledBottleProductId != null) {
            print("DEBUGGING: Updating filled bottles for route");
            await _updateStockDocument(
                docId,
                filledBottleProductId,
                loadedFilledBottles,
                "Filled Fivegallon Bottle",
                "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(loadedFilledBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Route filled bottles updated");
          }


          if (loadedEmptyBottles > 0) {
            print("DEBUGGING: Updating empty bottles for route");
            await _updateStockDocument(
                docId,
                emptyBottleProductId,
                loadedEmptyBottles,
                "Empty Fivegallon Bottle",
                "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(loadedEmptyBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Route empty bottles updated");
          }
        } else {
          print("DEBUGGING: No matching route found for $selectedRoute");
        }
      } else if (staffType == "Sales Executive") {
        QuerySnapshot execQuery = await db
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "Sales Executive")
            .where("TYPE_NAME", isEqualTo: selectedExecutive)
            .get();

        print(
            "DEBUGGING: Found ${execQuery.docs
                .length} matching executive documents");

        if (execQuery.docs.isNotEmpty) {
          String docId = execQuery.docs.first.id;
          print("DEBUGGING: Executive stock document ID: $docId");

          if (loadedFilledBottles > 0 && filledBottleProductId != null) {
            print("DEBUGGING: Updating filled bottles for executive");
            await _updateStockDocument(
                docId,
                filledBottleProductId,
                loadedFilledBottles,
                "Filled Fivegallon Bottle",
                "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(loadedFilledBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Executive filled bottles updated");
          }

          if (loadedEmptyBottles > 0) {
            print("DEBUGGING: Updating empty bottles for executive");
            await _updateStockDocument(
                docId,
                emptyBottleProductId,
                loadedEmptyBottles,
                "Empty Fivegallon Bottle",
                "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(loadedEmptyBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Executive empty bottles updated");
          }
        } else {
          print(
              "DEBUGGING: No matching executive found for $selectedExecutive");
        }
      }

      print("DEBUGGING: Recipient's five gallon bottle stock update complete");
    } catch (e) {
      print("Error updating recipient's five gallon bottle stock: $e");
    }
  }

  Future<void> _updateLoadedFiveGallonBottleStock() async {
    try {
      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      int loadedFilledBottles =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      // 2. Production Unit inventory
      if (inventoryQuery.docs.isNotEmpty) {
        String inventoryDocId = inventoryQuery.docs.first.id;

        await db.collection("STOCK_TRANSFER").doc(inventoryDocId).update({
          'FILLED_FIVE_GALLON_BOTTLE':
          FieldValue.increment(-loadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE': FieldValue.increment(-loadedEmptyBottles),
          'LAST_UPDATED': DateTime
              .now()
              .millisecondsSinceEpoch
              .toString()
        });

        print("Inventory updated after loading");
      }

      // 3. Production Unit warehouse
      QuerySnapshot warehouseQuery = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isNotEmpty) {
        String warehouseId = warehouseQuery.docs.first.id;

        // Update warehouse main document
        await db.collection("STOCKS").doc(warehouseId).update({
          'FILLED_FIVE_GALLON_BOTTLE_STOCK':
          FieldValue.increment(-loadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK':
          FieldValue.increment(-loadedEmptyBottles),
          'LAST_UPDATED': DateTime
              .now()
              .millisecondsSinceEpoch
              .toString()
        });

        // Update warehouse products collection
        String filledBottleProductId = await _getFilledBottleProductId();
        String emptyBottleProductId = "1743759795190";

        if (filledBottleProductId != null && loadedFilledBottles > 0) {
          DocumentSnapshot filledBottleDoc = await db
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .doc(filledBottleProductId)
              .get();

          if (filledBottleDoc.exists) {
            await db
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(filledBottleProductId)
                .update({
              "STOCK": FieldValue.increment(-loadedFilledBottles),
              "LAST_UPDATE": DateTime
                  .now()
                  .millisecondsSinceEpoch
                  .toString()
            });
          }
        }

        if (loadedEmptyBottles > 0) {
          DocumentSnapshot emptyBottleDoc = await db
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .doc(emptyBottleProductId)
              .get();

          if (emptyBottleDoc.exists) {
            await db
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(emptyBottleProductId)
                .update({
              "STOCK": FieldValue.increment(-loadedEmptyBottles),
              "LAST_UPDATE": DateTime
                  .now()
                  .millisecondsSinceEpoch
                  .toString()
            });
          }
        }
      }

      await _updateRecipientFiveGallonBottleStock();
    } catch (e) {
      print("Error updating loaded five gallon bottle stock: $e");
    }
  }

  Future<void> _updateUnloadedFiveGallonBottleStock() async {
    try {
      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isNotEmpty) {
        String inventoryDocId = inventoryQuery.docs.first.id;

        int unloadedFilledBottles =
            int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
        int unloadedEmptyBottles =
            int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

        // Use FieldValue.increment for adding back to inventory
        await db.collection("STOCK_TRANSFER").doc(inventoryDocId).update({
          'FILLED_FIVE_GALLON_BOTTLE':
          FieldValue.increment(unloadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE':
          FieldValue.increment(unloadedEmptyBottles),
          'LAST_UPDATED': DateTime
              .now()
              .millisecondsSinceEpoch
              .toString()
        });
      }
    } catch (e) {
      print("Error updating unloaded five gallon bottle stock: $e");
    }
  }

  // Future<void> verifyStockConsistency() async {
  //   try {
  //     print("==== VERIFYING STOCK CONSISTENCY ====");
  //
  //     // Get inventory data
  //     QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
  //         .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //         .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
  //         .get();
  //
  //     if (inventoryQuery.docs.isEmpty) {
  //       print("No inventory document found!");
  //       return;
  //     }
  //
  //     var inventoryDoc = inventoryQuery.docs.first;
  //     List<dynamic> inventoryProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];
  //
  //     // Get warehouse data
  //     QuerySnapshot warehouseQuery = await db.collection("STOCKS")
  //         .where("TYPE", isEqualTo: "WAREHOUSE")
  //         .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //         .get();
  //
  //     if (warehouseQuery.docs.isEmpty) {
  //       print("No warehouse document found!");
  //       return;
  //     }
  //
  //     String warehouseDocId = warehouseQuery.docs.first.id;
  //
  //     // Check each inventory product against warehouse
  //     for (var invProduct in inventoryProducts) {
  //       String productId = invProduct['productId'];
  //       int invQuantity = invProduct['quantity'] ?? 0;
  //
  //       DocumentSnapshot warehouseProductDoc = await db.collection("STOCKS")
  //           .doc(warehouseDocId)
  //           .collection("PRODUCTS")
  //           .doc(productId)
  //           .get();
  //
  //       if (warehouseProductDoc.exists) {
  //         int warehouseQuantity = warehouseProductDoc.get("STOCK") ?? 0;
  //
  //         if (invQuantity != warehouseQuantity) {
  //           print("MISMATCH FOUND: Product ${invProduct['productName']} (ID: $productId)");
  //           print("  Inventory: $invQuantity, Warehouse: $warehouseQuantity");
  //
  //           // Fix the mismatch by updating warehouse to match inventory
  //           await db.collection("STOCKS")
  //               .doc(warehouseDocId)
  //               .collection("PRODUCTS")
  //               .doc(productId)
  //               .update({
  //             "STOCK": invQuantity,
  //             "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
  //           });
  //
  //           print("  FIXED: Warehouse updated to match inventory ($invQuantity)");
  //         } else {
  //           print("✓ Product ${invProduct['productName']} consistent: $invQuantity");
  //         }
  //       } else {
  //         print("WARNING: Product ${invProduct['productName']} exists in inventory but not in warehouse!");
  //       }
  //     }
  //
  //     print("==== VERIFICATION COMPLETE ====");
  //   } catch (e) {
  //     print("Error verifying stock consistency: $e");
  //   }
  // }

// Create transfer document
  Future<void> _createTransferDocument(String transferType,
      String transferId,
      String docId,
      int bottlesCount,
      int emptyBottlesCount,
      List<Map<String, dynamic>> products) async {
    Map<String, dynamic> data = {
      "REGION_NAME": currentStaffDetails!.staffRegion,
      "REGION_ID": currentStaffDetails!.staffRegionId,
      "TRANSFER_TYPE": transferType,
      "TRANSFER_ID": transferId,
      "ID": docId,
      "FILLED_FIVE_GALLON_BOTTLE": bottlesCount,
      "EMPTY_FIVE_GALLON_BOTTLE": emptyBottlesCount,
      "OTHER_PRODUCTS": products,
      "ADDED_BY": currentStaffDetails?.staffId,
      "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
      "ADDED_DATE": DateTime.now(),
      "TRANSFER_TO": staffType,
      "TRANSFER_STATUS": "Pending",
      "APPROVED_DATE": '',
      "APPROVED_BY": '',
      "APPROVED_USER_TYPE": '',
      "SALES_EXECUTIVE_NAME": selectedExecutiveDetails?.staffName ?? "",
    };

    if (staffType != "Sales Executive") {
      data["ROUTE_NUMBER"] = selectedRoute;
    }

    await db.collection("STOCK_TRANSFER").doc(docId).set(data);
    print("$transferType transfer document created with ID: $docId");
  }

// Clear controllers
  void _clearControllers() {
    loadingList.forEach((product) => product.controller.clear());
    unloadedList.forEach((product) => product.controller.clear());

    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
  }

  //  function end .....

//.........................................................................................

  // out of stock function .................
  Future<bool> validateStockQuantity(String productId, String enteredQuantity,
      String productName, BuildContext context) async {
    if (enteredQuantity.isEmpty) {
      return true;
    }

    int quantityEntered = int.tryParse(enteredQuantity) ?? 0;

    int availableStock = await getAvailableStockForProduct(productId);

    if (quantityEntered > availableStock) {
      return false;
    }

    return true;
  }

  Future<int> getAvailableStockForProduct(String productId) async {
    try {
      // Query the inventory document
      QuerySnapshot inventoryQuery = await db
          .collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isNotEmpty) {
        var inventoryDoc = inventoryQuery.docs.first;
        List<dynamic> otherProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];

        int productIndex =
        otherProducts.indexWhere((item) => item['productId'] == productId);

        if (productIndex >= 0) {
          return otherProducts[productIndex]['quantity'] ?? 0;
        }
      }

      return 0;
    } catch (e) {
      print("Error getting available stock: $e");
      return 0;
    }
  }

  void showOutOfStockSnackBar(BuildContext context, String productName,
      int availableStock) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '$productName is out of stock. Available quantity is $availableStock'),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
  }

  String formatDateClose(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    }
    return 'No Date';
  }

  String formatTimeClose(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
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

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, seconds: 59, minutes: 59));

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
                      transferId: transferId));

                  // Add to pet bottles loading list
                  petBottlesLoadingList.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId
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
                      transferId: transferId));

                  // Add to accessories loading list
                  accessoriesLoadingList.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId
                  });
                }
              }
            }
          }
        } else if (transferType == "UNLOADED") {
          int unloadedFiveGallon = int.tryParse(
              docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
          int unloadedEmptyFiveGallon = int.tryParse(
              docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;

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
          for (var item in petBottlesLoadingList) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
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
          for (var item in accessoriesLoadingList) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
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

  // update status ...........
  Future<void> updateExecutiveStatus(List<String> transferIds) async {
    try {
      print("Starting update for ${transferIds.length} documents");
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int documentsFound = 0;

      for (String transferId in transferIds) {
        print("Checking documents with TRANSFER_ID: $transferId");

        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_ID", isEqualTo: transferId)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          for (DocumentSnapshot doc in querySnapshot.docs) {
            batch.update(
                doc.reference, {"DAILY_CLOSING_STATUS": "Approval Pending"});
            documentsFound++;
          }
        } else {
          print("No documents found with TRANSFER_ID: $transferId");
        }
      }
      notifyListeners();
      print("Found $documentsFound documents to update");
      if (documentsFound > 0) {
        await batch.commit();
        print("Batch update completed successfully");
      } else {
        print("No documents to update, skipping batch commit");
      }
      return;
    } catch (e) {
      print("Error updating executive status: $e");
      throw e;
    }
  }

  // update Route status ...
  Future<void> updateRouteStatus(String routeNumber) async {
    try {
      print("Updating status for route: $routeNumber");

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print("No documents found for route: $routeNumber");
        return;
      }

      print(
          "Found ${querySnapshot.docs
              .length} documents for route: $routeNumber");

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (DocumentSnapshot doc in querySnapshot.docs) {
        print("Updating document ID: ${doc.id} for route: $routeNumber");
        batch.update(
            doc.reference, {"DAILY_CLOSING_STATUS": "Approval Pending"});
      }

      await batch.commit();
      print("Batch update completed successfully for route: $routeNumber");

      notifyListeners();
      return;
    } catch (e) {
      print("Error updating route status: $e");
      throw e;
    }
  }

  // for passing the salesExecutive loaded and unloaded to dailyClosing page....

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


  // Future<void> getStockTransferForRouteStock(String routeNumber) async {
  //   try {
  //     _stockTransferDataForRoute = StockTransferClass(
  //       fiveGallonBottle: 0,
  //       emptyFiveGallonBottle: 0,
  //       unloadedFiveGallonBottle: 0,
  //       unloadedEmptyFiveGallonBottle: 0,
  //     );
  //     isLoading = true;
  //     print("Starting to fetch data for route: $routeNumber");
  //
  //     routeLoadingList.clear();
  //     routeUnloadedList.clear();
  //     fiveGallonLoadingListForRoute.clear();
  //     fiveGallonUnloadingListForRoute.clear();
  //     petBottlesLoadingListForRoute.clear();
  //     petBottlesUnloadingListForRoute.clear();
  //     accessoriesLoadingListForRoute.clear();
  //     accessoriesUnloadingListForRoute.clear();
  //     petBottlesBalanceListForRoute.clear();
  //     accessoriesBalanceListForRoute.clear();
  //     petBottlesBalanceListUIForRoute.clear();
  //     accessoriesBalanceListUIForRoute.clear();
  //     notifyListeners();
  //
  //
  // DateTime day = DateTime.now();
  // DateTime firstDate = DateTime(day.year, day.month, day.day);
  // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //
  //     var querySnapshot = await db
  //         .collection("STOCK_TRANSFER")
  //         .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
  //         .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"]).get();
  //
  //     print("Query returned ${querySnapshot.docs.length} documents");
  //
  //     if (querySnapshot.docs.isEmpty) {
  //       print("No stock transfer data found for route: $routeNumber");
  //       isLoading = false;
  //       notifyListeners();
  //       return;
  //     }
  //
  //     int totalFiveGallon = 0;
  //     int totalEmptyFiveGallon = 0;
  //     int totalUnloadedFiveGallon = 0;
  //     int totalUnloadedEmptyFiveGallon = 0;
  //
  //     Map<String, int> petBottleLoaded = {};
  //     Map<String, int> accessoriesLoaded = {};
  //     Map<String, int> petBottleUnloaded = {};
  //     Map<String, int> accessoriesUnloaded = {};
  //
  //     // Process each document
  //     for (var doc in querySnapshot.docs) {
  //       Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;
  //       String transferId = docData["TRANSFER_ID"] ?? "";
  //       String transferType = docData["TRANSFER_TYPE"] ?? "";
  //
  //       // Process five gallon bottles
  //       if (transferType == "LOADED") {
  //         int loadedFiveGallon =
  //             int.tryParse(docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ??
  //                 0;
  //         int loadedEmptyFiveGallon =
  //             int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
  //
  //         totalFiveGallon += loadedFiveGallon;
  //         totalEmptyFiveGallon += loadedEmptyFiveGallon;
  //
  //         // Add to UI lists
  //         if (loadedFiveGallon > 0) {
  //           fiveGallonLoadingListForRoute.add({
  //             'productName': "Five Gallon Bottle",
  //             'quantity': loadedFiveGallon,
  //             'transferType': 'LOADED',
  //             'transferId': transferId
  //           });
  //         }
  //
  //         if (loadedEmptyFiveGallon > 0) {
  //           fiveGallonLoadingListForRoute.add({
  //             'productName': "Empty Five Gallon",
  //             'quantity': loadedEmptyFiveGallon,
  //             'transferType': 'LOADED',
  //             'isEmpty': true,
  //             'transferId': transferId
  //           });
  //         }
  //
  //         // Process PET bottles and accessories for LOADED
  //         var otherProducts = docData["OTHER_PRODUCTS"];
  //         if (otherProducts is List) {
  //           for (var product in otherProducts) {
  //             if (product is Map) {
  //               String category = product["productCategory"] ?? "";
  //               String productName = product["productName"] ?? "";
  //               int quantity = product["quantity"] ?? 0;
  //
  //               if (category.toLowerCase() == "pet bottles") {
  //                 // Add to loaded pet bottles map
  //                 petBottleLoaded[productName] =
  //                     (petBottleLoaded[productName] ?? 0) + quantity;
  //
  //                 // Add to UI loading list
  //                 routeLoadingList.add(LoadedClass(
  //                     productId: product["productId"] ?? "",
  //                     productName: productName,
  //                     productCategory: "Pet Bottles",
  //                     quantity: quantity,
  //                     transferType: "LOADED",
  //                     transferId: transferId));
  //
  //                 // Add to pet bottles loading list
  //                 petBottlesLoadingListForRoute.add({
  //                   'productId': product["productId"] ?? "",
  //                   'productName': productName,
  //                   'quantity': quantity,
  //                   'transferType': 'LOADED',
  //                   'transferId': transferId
  //                 });
  //               } else if (category.toLowerCase() == "accessories") {
  //                 // Add to loaded accessories map
  //                 accessoriesLoaded[productName] =
  //                     (accessoriesLoaded[productName] ?? 0) + quantity;
  //
  //                 // Add to UI loading list
  //                 routeLoadingList.add(LoadedClass(
  //                     productId: product["productId"] ?? "",
  //                     productName: productName,
  //                     productCategory: "Accessories",
  //                     quantity: quantity,
  //                     transferType: "LOADED",
  //                     transferId: transferId));
  //
  //                 // Add to accessories loading list
  //                 accessoriesLoadingListForRoute.add({
  //                   'productId': product["productId"] ?? "",
  //                   'productName': productName,
  //                   'quantity': quantity,
  //                   'transferType': 'LOADED',
  //                   'transferId': transferId
  //                 });
  //               }
  //             }
  //           }
  //         }
  //       } else if (transferType == "UNLOADED") {
  //         int unloadedFiveGallon =
  //             int.tryParse(docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ??
  //                 0;
  //         int unloadedEmptyFiveGallon =
  //             int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
  //
  //         totalFiveGallon -= unloadedFiveGallon;
  //         totalEmptyFiveGallon -= unloadedEmptyFiveGallon;
  //
  //         totalUnloadedFiveGallon += unloadedFiveGallon;
  //         totalUnloadedEmptyFiveGallon += unloadedEmptyFiveGallon;
  //
  //         // Add to UI lists
  //         if (unloadedFiveGallon > 0) {
  //           fiveGallonUnloadingListForRoute.add({
  //             'productName': "Five Gallon Bottle",
  //             'quantity': unloadedFiveGallon,
  //             'transferType': 'UNLOADED',
  //             'transferId': transferId
  //           });
  //         }
  //
  //         if (unloadedEmptyFiveGallon > 0) {
  //           fiveGallonUnloadingListForRoute.add({
  //             'productName': "Empty Five Gallon",
  //             'quantity': unloadedEmptyFiveGallon,
  //             'transferType': 'UNLOADED',
  //             'isEmpty': true,
  //             'transferId': transferId
  //           });
  //         }
  //
  //         // Process accessories and PET bottles for UNLOADED
  //         var otherProducts = docData["OTHER_PRODUCTS"];
  //         if (otherProducts is List) {
  //           for (var product in otherProducts) {
  //             if (product is Map) {
  //               String category = product["productCategory"] ?? "";
  //               String productName = product["productName"] ?? "";
  //               int quantity = product["quantity"] ?? 0;
  //
  //               if (category.toLowerCase() == "pet bottles") {
  //                 // FIXED: Add unloaded quantities for PET bottles (using positive values)
  //                 petBottleUnloaded[productName] =
  //                     (petBottleUnloaded[productName] ?? 0) + quantity;
  //
  //                 // Check if product already exists in unloading list
  //                 var existingProductIndex = petBottlesUnloadingListForRoute
  //                     .indexWhere((item) => item['productName'] == productName);
  //
  //                 if (existingProductIndex == -1) {
  //                   // If product doesn't exist, add to unloading list
  //                   petBottlesUnloadingListForRoute.add({
  //                     'productId': product["productId"] ?? "",
  //                     'productName': productName,
  //                     'quantity': quantity,
  //                     'transferType': 'UNLOADED',
  //                     'transferId': transferId
  //                   });
  //
  //                   routeUnloadedList.add(UnloadedClass(
  //                       productId: product["productId"] ?? "",
  //                       productName: productName,
  //                       productCategory: "Pet Bottles",
  //                       quantity: quantity,
  //                       transferType: "UNLOADED",
  //                       transferId: transferId));
  //                 } else {
  //                   // FIXED: If product exists, add its quantity instead of subtracting
  //                   petBottlesUnloadingListForRoute[existingProductIndex]
  //                       ['quantity'] += quantity;
  //
  //                   // Update UI unloaded list
  //                   for (var i = 0; i < routeUnloadedList.length; i++) {
  //                     if (routeUnloadedList[i].productName == productName) {
  //                       routeUnloadedList[i].quantity += quantity;
  //                       break;
  //                     }
  //                   }
  //                 }
  //               } else if (category.toLowerCase() == "accessories") {
  //                 // FIXED: Add unloaded quantities for accessories (using positive values)
  //                 accessoriesUnloaded[productName] =
  //                     (accessoriesUnloaded[productName] ?? 0) + quantity;
  //
  //                 // Check if product already exists in unloading list
  //                 var existingProductIndex = accessoriesUnloadingListForRoute
  //                     .indexWhere((item) => item['productName'] == productName);
  //
  //                 if (existingProductIndex == -1) {
  //                   // If product doesn't exist, add to unloading list
  //                   accessoriesUnloadingListForRoute.add({
  //                     'productId': product["productId"] ?? "",
  //                     'productName': productName,
  //                     'quantity': quantity,
  //                     'transferType': 'UNLOADED',
  //                     'transferId': transferId
  //                   });
  //
  //                   routeUnloadedList.add(UnloadedClass(
  //                       productId: product["productId"] ?? "",
  //                       productName: productName,
  //                       productCategory: "Accessories",
  //                       quantity: quantity,
  //                       transferType: "UNLOADED",
  //                       transferId: transferId));
  //                 } else {
  //                   // FIXED: If product exists, add its quantity instead of subtracting
  //                   accessoriesUnloadingListForRoute[existingProductIndex]
  //                       ['quantity'] += quantity;
  //
  //                   // Update UI unloaded list
  //                   for (var i = 0; i < routeUnloadedList.length; i++) {
  //                     if (routeUnloadedList[i].productName == productName) {
  //                       routeUnloadedList[i].quantity += quantity;
  //                       break;
  //                     }
  //                   }
  //                 }
  //               }
  //             }
  //           }
  //         }
  //       }
  //     }
  //
  //     // Calculate balances for PET bottles
  //     petBottleLoaded.forEach((productName, loadedQuantity) {
  //       int unloadedQuantity = petBottleUnloaded[productName] ?? 0;
  //       int balance = loadedQuantity - unloadedQuantity;
  //
  //       if (balance > 0) {
  //         // Find product ID from one of the loaded items
  //         String productId = "";
  //         for (var item in petBottlesLoadingListForRoute) {
  //           if (item['productName'] == productName) {
  //             productId = item['productId'] ?? "";
  //             break;
  //           }
  //         }
  //
  //         petBottlesBalanceListForRoute.add({
  //           'productId': productId,
  //           'productName': productName,
  //           'quantity': balance,
  //         });
  //
  //         petBottlesBalanceListUIForRoute.add(LoadedClass(
  //             productId: productId,
  //             productName: productName,
  //             productCategory: "Pet Bottles",
  //             quantity: balance,
  //             transferType: "BALANCE"));
  //       }
  //     });
  //
  //     // Calculate balances for accessories
  //     accessoriesLoaded.forEach((productName, loadedQuantity) {
  //       int unloadedQuantity = accessoriesUnloaded[productName] ?? 0;
  //       int balance = loadedQuantity - unloadedQuantity;
  //
  //       if (balance > 0) {
  //         // Find product ID from one of the loaded items
  //         String productId = "";
  //         for (var item in accessoriesLoadingListForRoute) {
  //           if (item['productName'] == productName) {
  //             productId = item['productId'] ?? "";
  //             break;
  //           }
  //         }
  //
  //         accessoriesBalanceListForRoute.add({
  //           'productId': productId,
  //           'productName': productName,
  //           'quantity': balance,
  //         });
  //
  //         accessoriesBalanceListUIForRoute.add(LoadedClass(
  //             productId: productId,
  //             productName: productName,
  //             productCategory: "Accessories",
  //             quantity: balance,
  //             transferType: "BALANCE"));
  //       }
  //     });
  //
  //     // Set stock transfer data with totals
  //     _stockTransferDataForRoute = StockTransferClass(
  //       fiveGallonBottle: totalFiveGallon,
  //       emptyFiveGallonBottle: totalEmptyFiveGallon,
  //       unloadedFiveGallonBottle: totalUnloadedFiveGallon,
  //       unloadedEmptyFiveGallonBottle: totalUnloadedEmptyFiveGallon,
  //     );
  //
  //     // Store original data for reference
  //     _originalLoadedDataForRoute = {
  //       'fiveGallon': totalFiveGallon,
  //       'emptyFiveGallon': totalEmptyFiveGallon,
  //       'petBottles': petBottlesLoadingList,
  //       'accessories': accessoriesLoadingList
  //     };
  //
  //     _originalUnloadedDataForRoute = {
  //       'fiveGallon': totalUnloadedFiveGallon,
  //       'emptyFiveGallon': totalUnloadedEmptyFiveGallon,
  //       'petBottles': petBottlesUnloadingList,
  //       'accessories': accessoriesUnloadingList
  //     };
  //
  //     // Set view mode based on available data
  //     if (petBottlesBalanceListUIForRoute.isNotEmpty ||
  //         accessoriesBalanceListUIForRoute.isNotEmpty) {
  //       setViewModeForRoute(loaded: false, unloaded: false, balance: true);
  //     } else if (petBottlesLoadingListForRoute.isNotEmpty ||
  //         accessoriesLoadingListForRoute.isNotEmpty) {
  //       setViewModeForRoute(loaded: true, unloaded: false, balance: false);
  //     } else if (petBottlesUnloadingListForRoute.isNotEmpty ||
  //         accessoriesUnloadingListForRoute.isNotEmpty) {
  //       setViewModeForRoute(loaded: false, unloaded: true, balance: false);
  //     } else {
  //       setViewModeForRoute(loaded: true, unloaded: false, balance: false);
  //     }
  //
  //     // print(
  //     //     "Pet Bottles Route loading list length: ${petBottlesLoadingListForRoute.length}");
  //     // print(
  //     //     "Accessories Route loading list length: ${accessoriesLoadingListForRoute.length}");
  //     // print(
  //     //     "Pet Bottles Route unloading list length: ${petBottlesUnloadingListForRoute.length}");
  //     // print(
  //     //     "Accessories Route unloading list length: ${accessoriesUnloadingListForRoute.length}");
  //     // print(
  //     //     "Pet Bottles Route balance list length: ${petBottlesBalanceListUIForRoute.length}");
  //     // print(
  //     //     "Accessories Route balance list length: ${accessoriesBalanceListUIForRoute.length}");
  //
  //     isLoading = false;
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     isLoading = false;
  //     notifyListeners();
  //     print("Error getting stock transfers for route $routeNumber: $e");
  //     print("Stack trace: $stackTrace");
  //   }
  // }


  Future<void> getStockTransferForRouteStock(String routeNumber) async {
    try {
      _stockTransferDataForRoute = StockTransferClass(
        fiveGallonBottle: 0,
        emptyFiveGallonBottle: 0,
        unloadedFiveGallonBottle: 0,
        unloadedEmptyFiveGallonBottle: 0,
      );
      isLoading = true;
      print("Starting to fetch data for route: $routeNumber");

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

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, seconds: 59, minutes: 59));

      var querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"])
          .get();

      print("Query returned ${querySnapshot.docs.length} documents");

      if (querySnapshot.docs.isEmpty) {
        print("No stock transfer data found for route: $routeNumber");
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
            fiveGallonLoadingListForRoute.add({
              'productName': "Five Gallon Bottle",
              'quantity': loadedFiveGallon,
              'transferType': 'LOADED',
              'transferId': transferId
            });
          }

          if (loadedEmptyFiveGallon > 0) {
            fiveGallonLoadingListForRoute.add({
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
                  routeLoadingList.add(LoadedClass(
                      productId: product["productId"] ?? "",
                      productName: productName,
                      productCategory: "Pet Bottles",
                      quantity: quantity,
                      transferType: "LOADED",
                      transferId: transferId));

                  // Add to pet bottles loading list
                  petBottlesLoadingListForRoute.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId
                  });
                } else if (category.toLowerCase() == "accessories") {
                  // Add to loaded accessories map
                  accessoriesLoaded[productName] =
                      (accessoriesLoaded[productName] ?? 0) + quantity;

                  // Add to UI loading list
                  routeLoadingList.add(LoadedClass(
                      productId: product["productId"] ?? "",
                      productName: productName,
                      productCategory: "Accessories",
                      quantity: quantity,
                      transferType: "LOADED",
                      transferId: transferId));

                  // Add to accessories loading list
                  accessoriesLoadingListForRoute.add({
                    'productId': product["productId"] ?? "",
                    'productName': productName,
                    'quantity': quantity,
                    'transferType': 'LOADED',
                    'transferId': transferId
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

          // Fix: Add these values to the total unloaded counts instead of subtracting
          totalUnloadedFiveGallon += unloadedFiveGallon;
          totalUnloadedEmptyFiveGallon += unloadedEmptyFiveGallon;

          // Add to UI lists
          if (unloadedFiveGallon > 0) {
            fiveGallonUnloadingListForRoute.add({
              'productName': "Five Gallon Bottle",
              'quantity': unloadedFiveGallon,
              'transferType': 'UNLOADED',
              'transferId': transferId
            });
          }

          if (unloadedEmptyFiveGallon > 0) {
            fiveGallonUnloadingListForRoute.add({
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
                  // Add unloaded quantities for PET bottles (using positive values)
                  petBottleUnloaded[productName] =
                      (petBottleUnloaded[productName] ?? 0) + quantity;

                  // Check if product already exists in unloading list
                  var existingProductIndex = petBottlesUnloadingListForRoute
                      .indexWhere((item) => item['productName'] == productName);

                  if (existingProductIndex == -1) {
                    // If product doesn't exist, add to unloading list
                    petBottlesUnloadingListForRoute.add({
                      'productId': product["productId"] ?? "",
                      'productName': productName,
                      'quantity': quantity,
                      'transferType': 'UNLOADED',
                      'transferId': transferId
                    });

                    routeUnloadedList.add(UnloadedClass(
                        productId: product["productId"] ?? "",
                        productName: productName,
                        productCategory: "Pet Bottles",
                        quantity: quantity,
                        transferType: "UNLOADED",
                        transferId: transferId));
                  } else {
                    // If product exists, add its quantity
                    petBottlesUnloadingListForRoute[existingProductIndex]
                    ['quantity'] += quantity;

                    // Update UI unloaded list
                    for (var i = 0; i < routeUnloadedList.length; i++) {
                      if (routeUnloadedList[i].productName == productName) {
                        routeUnloadedList[i].quantity += quantity;
                        break;
                      }
                    }
                  }
                } else if (category.toLowerCase() == "accessories") {
                  // Add unloaded quantities for accessories (using positive values)
                  accessoriesUnloaded[productName] =
                      (accessoriesUnloaded[productName] ?? 0) + quantity;

                  // Check if product already exists in unloading list
                  var existingProductIndex = accessoriesUnloadingListForRoute
                      .indexWhere((item) => item['productName'] == productName);

                  if (existingProductIndex == -1) {
                    // If product doesn't exist, add to unloading list
                    accessoriesUnloadingListForRoute.add({
                      'productId': product["productId"] ?? "",
                      'productName': productName,
                      'quantity': quantity,
                      'transferType': 'UNLOADED',
                      'transferId': transferId
                    });

                    routeUnloadedList.add(UnloadedClass(
                        productId: product["productId"] ?? "",
                        productName: productName,
                        productCategory: "Accessories",
                        quantity: quantity,
                        transferType: "UNLOADED",
                        transferId: transferId));
                  } else {
                    // If product exists, add its quantity
                    accessoriesUnloadingListForRoute[existingProductIndex]
                    ['quantity'] += quantity;

                    // Update UI unloaded list
                    for (var i = 0; i < routeUnloadedList.length; i++) {
                      if (routeUnloadedList[i].productName == productName) {
                        routeUnloadedList[i].quantity += quantity;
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
          for (var item in petBottlesLoadingListForRoute) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
              break;
            }
          }

          petBottlesBalanceListForRoute.add({
            'productId': productId,
            'productName': productName,
            'quantity': balance,
          });

          petBottlesBalanceListUIForRoute.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Pet Bottles",
              quantity: balance,
              transferType: "BALANCE"));
        }
      });


      accessoriesLoaded.forEach((productName, loadedQuantity) {
        int unloadedQuantity = accessoriesUnloaded[productName] ?? 0;
        int balance = loadedQuantity - unloadedQuantity;

        if (balance > 0) {
          String productId = "";
          for (var item in accessoriesLoadingListForRoute) {
            if (item['productName'] == productName) {
              productId = item['productId'] ?? "";
              break;
            }
          }

          accessoriesBalanceListForRoute.add({
            'productId': productId,
            'productName': productName,
            'quantity': balance,
          });

          accessoriesBalanceListUIForRoute.add(LoadedClass(
              productId: productId,
              productName: productName,
              productCategory: "Accessories",
              quantity: balance,
              transferType: "BALANCE"));
        }
      });


      _stockTransferDataForRoute = StockTransferClass(
        fiveGallonBottle: totalFiveGallon,
        emptyFiveGallonBottle: totalEmptyFiveGallon,
        unloadedFiveGallonBottle: totalUnloadedFiveGallon,
        unloadedEmptyFiveGallonBottle: totalUnloadedEmptyFiveGallon,
      );


      _originalLoadedDataForRoute = {
        'fiveGallon': totalFiveGallon,
        'emptyFiveGallon': totalEmptyFiveGallon,
        'petBottles': petBottlesLoadingList,
        'accessories': accessoriesLoadingList
      };

      _originalUnloadedDataForRoute = {
        'fiveGallon': totalUnloadedFiveGallon,
        'emptyFiveGallon': totalUnloadedEmptyFiveGallon,
        'petBottles': petBottlesUnloadingList,
        'accessories': accessoriesUnloadingList
      };

      if (petBottlesBalanceListUIForRoute.isNotEmpty ||
          accessoriesBalanceListUIForRoute.isNotEmpty) {
        setViewModeForRoute(loaded: false, unloaded: false, balance: true);
      } else if (petBottlesLoadingListForRoute.isNotEmpty ||
          accessoriesLoadingListForRoute.isNotEmpty) {
        setViewModeForRoute(loaded: true, unloaded: false, balance: false);
      } else if (petBottlesUnloadingListForRoute.isNotEmpty ||
          accessoriesUnloadingListForRoute.isNotEmpty) {
        setViewModeForRoute(loaded: false, unloaded: true, balance: false);
      } else {
        setViewModeForRoute(loaded: true, unloaded: false, balance: false);
      }

      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      isLoading = false;
      notifyListeners();
      print("Error getting stock transfers for route $routeNumber: $e");
      print("Stack trace: $stackTrace");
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
            (a, b) =>
            (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }

  Map<String, dynamic> calculateRemainingInventory(dynamic stockDetails,
      List<Map<String, dynamic>> loadedPetBottles,
      List<Map<String, dynamic>> unloadedPetBottles,
      List<Map<String, dynamic>> loadedAccessories,
      List<Map<String, dynamic>> unloadedAccessories) {
    int filledBottlesRemaining = (stockDetails.fiveGallonBottle ?? 0) -
        (stockDetails.unloadedFiveGallonBottle ?? 0);

    int emptyBottlesRemaining = (stockDetails.emptyFiveGallonBottle ?? 0) -
        (stockDetails.unloadedEmptyFiveGallonBottle ?? 0);


    List<Map<String, dynamic>> remainingPetBottles =
    calculateProductRemaining(loadedPetBottles, unloadedPetBottles);


    List<Map<String, dynamic>> remainingAccessories =
    calculateProductRemaining(loadedAccessories, unloadedAccessories);


    return {
      'filledBottlesRemaining': filledBottlesRemaining,
      'emptyBottlesRemaining': emptyBottlesRemaining,
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories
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
      QuerySnapshot querySnapshot;

      if (isExecutiveView) {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO", isEqualTo: "Sales Executive")
            .get();
      } else {
        querySnapshot = await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO", isEqualTo: "Route")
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


        print("Document ID: ${doc.id}, DAILY_CLOSING_STATUS: $status");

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

  Future<void> getAllStaffDetails() async {
    try {
      // First get all Store Operators
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
          .get();

      loginStoreOperatorList = [];
      Set<String> regions = {};

      for (var doc in operatorsSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format(
                (data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format(
              (data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format(
              (data['VACATION_TO'] as Timestamp).toDate());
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
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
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

      for (String region in regions) {
        final salesExecSnapshot = await FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
            .where('STAFF_REGION', isEqualTo: region)
            .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
            .get();

        print(
            "Found ${salesExecSnapshot.docs
                .length} executives for region $region");

        List<StaffDetailsClass> salesExecs = [];

        for (var doc in salesExecSnapshot.docs) {
          Map<String, dynamic> data = doc.data();
          String addedDate = '';
          if (data['ADDED_TIME'] != null) {
            if (data['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy').format(
                  (data['ADDED_TIME'] as Timestamp).toDate());
            } else if (data['ADDED_TIME'] is String) {
              addedDate = data['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (data['VACATION_FROM'] != null &&
              data['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy').format(
                (data['VACATION_FROM'] as Timestamp).toDate());
          }

          if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy').format(
                (data['VACATION_TO'] as Timestamp).toDate());
          }


          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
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
            data['STAFF_NAME'] ?? '',
            data['STAFF_IMAGE'] ?? '',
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

        regionSalesExecutives[region] = salesExecs;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    }
  }

  // check id user exist.......
  Future<void> loadSavedStaffDetails() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedPhone = prefs.getString('staffPhoneNumber');
      String? savedRegionId = prefs.getString('staffRegionId');
      String? staffRegion = prefs.getString('staffRegionName');
      String? staffName = prefs.getString('staffName');
      String? staffImage = prefs.getString('staffImage');
      String? staffId = prefs.getString('staffId');

      print("Saved Phone: $savedPhone");
      print("Saved Region ID: $savedRegionId");
      print("Saved Region Name: $staffRegion");
      print("Saved Staff Name: $staffName");

      if (savedPhone != null && savedPhone.isNotEmpty) {
        if (savedRegionId != null && savedRegionId.isNotEmpty) {
          currentStaffDetails = StaffDetailsClass(
              "",
              "",
              "",
              'Store Operator',
              staffId ?? '',
              staffRegion ?? '',
              savedRegionId,
              '',
              // staffEmployeeId
              '',
              // staffEmiratesId
              staffName ?? '',
              staffImage ?? '',
              savedPhone,
              '',
              '',
              '',
              // staffWhatsappNumber
              [],
              // staffRoute
              [],
              '',
              // staffRouteId
              'YES',
              '',
              '',
              '',
              0 // activeCustomer
          );

          await fetchSalesExecutives();
        }
      }
    } catch (e) {
      print('Error loading saved staff details: $e');
    }
  }

  Future<bool> checkStoreOperatorExists(BuildContext context,
      String phoneNumber) async {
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
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .get();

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
    }
  }

  void updateTransferStatus(String documentId, String newStatus) async {
    try {
      await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .doc(documentId)
          .update({"TRANSFER_STATUS": newStatus});

      print("Status updated successfully to $newStatus");

      await getDailyClosingData("YourRouteName");
    } catch (error) {
      print("Error updating status: $error");
    }
  }

  String selectedExecutiveForStock = '';

  // Notification Fetch ...........
  List<NotificationModel> notificationList = [];

  Future<void> getNotification() async {
    try {
      notificationList.clear();
      //  get login user routes.........
      List<String> currentUserRoutes = [];
      if (currentStaffDetails != null &&
          currentStaffDetails!.staffRoute != null) {
        currentUserRoutes = List<String>.from(currentStaffDetails!.staffRoute!);
      }

      var notificationsQuery = db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_JOB_ROLE", whereIn: ["Store Operator", "All"]);

      var querySnapshot = await notificationsQuery.get();

      for (var doc in querySnapshot.docs) {
        var data = doc.data();

        // Get notification routes
        List<String> notificationRoutes = [];
        if (data["NOTIFICATION_ROUTES"] != null) {
          notificationRoutes = List<String>.from(data["NOTIFICATION_ROUTES"]);
        }

        // Check if any of the notification routes match the current user's routes
        bool routeMatches = false;
        for (String route in notificationRoutes) {
          if (currentUserRoutes.contains(route)) {
            routeMatches = true;
            break;
          }
        }

        if (routeMatches) {
          DateTime notificationTime;
          if (data["NOTIFICATION_TIME"] != null) {
            notificationTime =
                (data["NOTIFICATION_TIME"] as Timestamp).toDate();
          } else {
            notificationTime = DateTime.now();
          }

          NotificationModel notification = NotificationModel(
            doc.id,
            data["NOTIFICATION_TITLE"] ?? "",
            data["NOTIFICATION_DESCRIPTION"] ?? "",
            notificationTime,
            notificationRoutes,
          );

          notificationList.add(notification);
        }
      }

      notificationList.sort((a, b) => b.time!.compareTo(a.time!));
      notificationList = notificationList;

      print("Found ${notificationList.length} notifications for the operator");
      notifyListeners();
    } catch (e) {
      print("Error fetching notifications: $e");
    }
  }

  /// Transfer Log Pending AND Aproved ...........

  // get the Pending list .........
  List<TransferModel> loadedOnlyPendingList = [];
  List<TransferModel> unloadedOnlyPendingList = [];
  List<TransferModel> loadedAndUnloadedPendingList = [];
  bool _isLoadingTransferData = false;

  bool get isLoadingTransferData => _isLoadingTransferData;


  Future<void> getPendingData() async {
    if (_isLoadingTransferData) return;

    _isLoadingTransferData = true;
    loadedOnlyPendingList.clear();
    unloadedOnlyPendingList.clear();
    loadedAndUnloadedPendingList.clear();


    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};


    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate = firstDate.add(
        const Duration(hours: 23, seconds: 59, minutes: 59));

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Pending")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
        .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"])
        .get();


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
    _isLoadingTransferData = false;
    notifyListeners();
  }

  // get Approved list .......
  List<TransferModel> loadedOnlyApprovedList = [];
  List<TransferModel> unloadedOnlyApprovedList = [];
  List<TransferModel> loadedAndUnloadedApprovedList = [];

  Future<void> getApprovedData() async {
    loadedOnlyApprovedList.clear();
    unloadedOnlyApprovedList.clear();
    loadedAndUnloadedApprovedList.clear();


    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate = firstDate.add(
        const Duration(hours: 23, seconds: 59, minutes: 59));

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
        .where("APPROVED_USER_TYPE", isEqualTo: "Driver").get();

    for (var doc in snapshot.docs) {
      TransferModel transfer =
      TransferModel.fromJson(doc.data() as Map<String, dynamic>);

      if (transfer.transferType == "LOADED") {
        if (unloadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedApprovedList.add(transfer);
          loadedAndUnloadedApprovedList.add(
              unloadedItems[transfer.transferId]!);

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

    notifyListeners();
  }


  String formatDate(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    }
    return 'No Date';
  }

  String formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    }
    return 'No Time';
  }

// controllers ........
  TextEditingController loadingFiveGallonBottleController =
  TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController =
  TextEditingController();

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
    // Clear five-gallon bottle controllers
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();

    // Clear controllers in loadingList
    for (var item in loadingList) {
      item.controller.clear();
    }

    // Clear controllers in unloadedList
    for (var item in unloadedList) {
      item.controller.clear();
    }

    notifyListeners(); // Notify UI to rebuild
  }
  Future<void> getAllProductsNameForReport() async {
    try {
      final productData =
      await FirebaseFirestore.instance.collection("PRODUCTS").get();
      Set<String> uniqueProductNames = {};

      for (var doc in productData.docs) {
        if (doc.data().containsKey('PRODUCT_NAME')) {
          uniqueProductNames.add(doc['PRODUCT_NAME']);
        }
      }

      productNamesListForReport = uniqueProductNames.toList();

      // Set default product if available
      if (!isDefaultSet &&
          productNamesListForReport.contains("Filled Five Gallon Bottle")) {
        productController.text = "Filled Five Gallon Bottle";
        isDefaultSet = true;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching products: $e");
    }
  }

  void setSelectedProduct(String productName) {
    productController.text = productName;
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

  Future<void> fetchSalesExecutives() async {
    try {
      notifyListeners();

      salesExecutiveNames.clear();

      var snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .orderBy("STAFF_NAME")
          .where("STAFF_REGION_ID",
          isEqualTo: currentStaffDetails?.staffRegionId)
          .get();
      print(
          "Fetching sales executives for region: ${currentStaffDetails
              ?.staffRegionId}");

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          if (data["STAFF_JOB_ROLE"]?.toString() == "Sales Executive") {
            String staffName = data["STAFF_NAME"]?.toString() ?? '';
            if (staffName.isNotEmpty) {
              salesExecutiveNames.add(staffName);
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching sales executives: $e");
    } finally {
      notifyListeners();
    }
  }


  // Get assigned routes from Firebase
  Future<void> getAssignedRoutesForReport() async {
    try {
      final routeData =
      await FirebaseFirestore.instance.collection("ROUTES").get();
      Set<String> uniqueRoutes = {};

      String currentOperatorId = currentStaffDetails?.staffId ?? '';

      for (var doc in routeData.docs) {
        if (doc.data().containsKey('ROUTE_NUMBER') &&
            doc.data().containsKey('ASSIGNED_OPERATORS') &&
            doc.data()['ASSIGNED_OPERATORS'].contains(currentOperatorId)) {
          uniqueRoutes.add(doc['ROUTE_NUMBER']);
        }
      }

      assignedRoutes = uniqueRoutes.toList();

      if (assignedRoutes.isNotEmpty && selected.isEmpty) {
        selected = assignedRoutes.first;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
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

  Future<void> saveUserDataToPrefs(String staffId, String staffName,
      String staffPhone) async {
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
    try {
      isLoadingSpecialOrders = true;
      notifyListeners();

      specialOrderItems = [];
      specialOrderList = [];


      final db = FirebaseFirestore.instance;

      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);
      DateTime tomorrow = today.add(Duration(days: 1));

      QuerySnapshot querySnapshot = await db
          .collection("SPECIAL_ORDER_REQUEST")
          .where('VIEW_DATE', isGreaterThanOrEqualTo: today)
          .where('VIEW_DATE', isLessThan: tomorrow)
          .where("ROUTE_NUMBER", arrayContains: routeNo)
          .get();


      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        SpecialOrderModelClass orderModel = SpecialOrderModelClass
            .fromFirestore(doc.id, data);
        specialOrderList.add(orderModel);

        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          specialOrderItems.add({
            'label': '5 Gallon Bottle',
            'count': filledBottles,
            'icons': 'assets/manual pump.png'
          });
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          specialOrderItems.add({
            'label': product['productName'],
            'count': product['quantity'],
            'icons': 'assets/manual pump.png'
          });
        }
      }

      isLoadingSpecialOrders = false;
      notifyListeners();
    } catch (e) {
      isLoadingSpecialOrders = false;
      notifyListeners();
      print("Error fetching special orders: $e");
    }
  }

  int _totalFilledDamage = 0;
  int _totalEmptyDamage = 0;
  int _totalDamagedCount = 0;


  int get totalFilledDamage => _totalFilledDamage;

  int get totalEmptyDamage => _totalEmptyDamage;

  int get totalDamagedCount => _totalDamagedCount;

  Future<void> fetchDamageDataForOperator(String routeNumber) async {
    try {
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, seconds: 59, minutes: 59));


      QuerySnapshot querySnapshot = await db.collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .get();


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

      notifyListeners();
    } catch (e) {
      print("Error fetching damage data for operator: $e");
    }
  }


  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  bool isLoadingExcessShortage = false;

  Future<void> getExcessShortageData(String route) async {
    try {
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];
      excessItems = [];

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, minutes: 59, seconds: 59));

      final db = FirebaseFirestore.instance;
      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: route)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String type = data['TYPE'] ?? "Excess";

        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          Map<String, dynamic> item = {
            'name': '5 Gallon Bottle',
            'count': filledBottles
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

      isLoadingExcessShortage = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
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

  Future<List<StockTransferClass>> getTransferReport() async {
    List<StockTransferClass> stockTransfers = [];
    try {
      DateTime startDate = DateTime(
          _fromDateForReport.year,
          _fromDateForReport.month,
          _fromDateForReport.day,
          0, 0, 0
      );

      DateTime endDate = DateTime(
          _toDateForReport.year,
          _toDateForReport.month,
          _toDateForReport.day,
          23, 59, 59
      );


      Timestamp startTimestamp = Timestamp.fromDate(startDate);
      Timestamp endTimestamp = Timestamp.fromDate(endDate);


      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager", "Store Operator"]);
      query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
          .where('TRANSFER_STATUS', isLessThanOrEqualTo: 'Approved');

      final QuerySnapshot querySnapshot = await query.get();
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        StockTransferClass transfer = StockTransferClass(
          transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
          executiveName: data['SALES_EXECUTIVE_NAME'],
          routeNumber: data['ROUTE_NUMBER'] != null ?
          (data['ROUTE_NUMBER'] is List ?
          (data['ROUTE_NUMBER'] as List).join(', ') :
          data['ROUTE_NUMBER'].toString()) : '',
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

    for (var transfer in transfers) {
      if (transfer.transferTo == "Route" &&
          (selectedRouteForReport.isEmpty ||
              transfer.routeNumber == selectedRouteForReport)) {
        final date = transfer.addedDate != null
            ?
        DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
            : '';
        final time = transfer.addedDate != null ?
        DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!)) : '';

        final routeName = transfer.routeNumber != null &&
            transfer.routeNumber!.isNotEmpty
            ? " ${transfer.routeNumber}"
            : " ${transfer.routeNumber}";

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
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
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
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
            List<dynamic> products = transfer
                .otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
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
        }
        else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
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
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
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
            List<dynamic> products = transfer
                .otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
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

    for (var transfer in transfers) {
      if (transfer.transferTo == "Sales Executive" &&
          (selectedExecutiveForStock.isEmpty ||
              transfer.executiveName == selectedExecutiveForStock)) {
        final date = transfer.addedDate != null
            ?
        DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!))
            : '';
        final time = transfer.addedDate != null ?
        DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!)) : '';

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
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
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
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
            List<dynamic> products = transfer
                .otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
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
        }
        else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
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
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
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
            List<dynamic> products = transfer
                .otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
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

  String selectedRouteForReport = '';
  List<String> assignedRoutesForReport = [];

  void setSelectedRouteForReport(String route) {
    selectedRouteForReport = route;
    notifyListeners();
  }

  String selectedFilter = '';
  String selectedProduct = '';
  String fiveGallonProductName = "";
  String emptyFiveGallonProductName = "";

  void setSelectedFilterAndResetProduct(String filter) {
    selectedFilter = filter;
    selectedProduct = fiveGallonProductName;
    productController.text = fiveGallonProductName;
    notifyListeners();
  }

  void setSelectedProductFilter(String productName) {
    productController.text = productName;
    selectedProduct = productName;
    notifyListeners();
  }

  Future<void> selectDateForReport(BuildContext context,
      DateTime initialDate,
      Function(DateTime) onDateSelected,) async {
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

  Future<void> loadRoutesForRegionForReport(String regionName) async {
    assignedRoutesForReport = await getRouteNumbersByRegion(regionName);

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


  Future<void> loadProductNames() async {
    try {
      QuerySnapshot fiveGallonSnapshot = await FirebaseFirestore.instance
          .collection("PRODUCTS")
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Bottle')
          .get();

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
        selectedProduct = fiveGallonProductName;
        productController.text = fiveGallonProductName;
      }

      notifyListeners();
    } catch (e) {
      print('Error loading product names: $e');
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

}
