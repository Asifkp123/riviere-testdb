import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../Constants/myColors.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modals/class.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../views/routeHomeScreen/routeHomeScreen_storeOperator.dart';
import 'authProviderForStoreOperator.dart';

class DbProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  DbProviderForStoreOperator() {
   getRoutes();
  getAllProducts();
   getAllStaffDetails();
   getSalesExecutiveStockDetails();
   // getStockTranfer();
  }



  // pppppppppppppppppppppppp-

  Future<List<String>> getRoutesNames() async {
    List<String> routeNames = [];
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();
      if (querySnapshot.docs.isNotEmpty) {
        routeNames = querySnapshot.docs
            .map((doc) => (doc.data() as Map<String, dynamic>)["ROUTE_NO"] ?? '')
            .where((name) => name.isNotEmpty)
            .cast<String>()
            .toList();
      }
    } catch (e) {
      print("Error fetching route names: $e");
    }
    return routeNames;
  }

  List<String> routeNames = [];

  Future<void> getRoutes() async {
    routeNames = await getRoutesNames();
    print("Routes Fetched: $routeNames");
    notifyListeners();
  }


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
  String get selected => _selected;

  void selectType(String value) {
    _selected = value;
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    notifyListeners();
  }
  // salesExecutive dropdown......

  void selectExecutive(String name) {
    _selectedExecutive = name;

    // Find the executive details based on the selected name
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

  String _staffType = "SalesExecutive";
  String _selectedExecutive = '';
  StaffDetailsClass? _selectedExecutiveDetails;
  String get staffType => _staffType;
  String get selectedExecutive => _selectedExecutive;
  StaffDetailsClass? get selectedExecutiveDetails => _selectedExecutiveDetails;

  void selectStaffType(String value) {
    _staffType = value;
    _selected = '';
    _selectedExecutive = '';
    _selectedExecutiveDetails = null;
    notifyListeners();
  }


  // get Products............

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];

  List<LoadedClass> loadingList = [];
  List<UnloadedClass> unloadedList = [];


  Future<void> getAllProducts() async {
    try {

      accessoriesList.clear();
      petBottlesList.clear();
      fiveGallonList.clear();


      var productData = await db.collection("PRODUCTS").get();

      // Check if there are any documents
      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          // Convert document to map....
          Map<String, dynamic> productMap = doc.data();

          // add loadedList inside all product......

          LoadedClass loadedProduct = LoadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            quantity: 0,
          );

          UnloadedClass unloadedProduct = UnloadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            quantity: 0,
          );

          Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);


          // Check product category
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
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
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
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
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
              fiveGallonList.add(fiveGallonProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
              break;
          }
        }

      }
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

  StockTransferClass get stockTransferData => _stockTransferData;

  void updateStockTransferData(StockTransferClass data) {
    _stockTransferData = data;

    notifyListeners();
  }


  void addStockTranfer() {

    String documentId = DateTime.now().millisecondsSinceEpoch.toString();
    String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();


    String regionName = currentStaffDetails!.staffRegion;
    String regionId = currentStaffDetails!.staffRegionId;

    // Initialize OTHER PRODUCTS array

    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Check loaded products
    List<LoadedClass> loadedProductsWithQuantity = loadingList.where((product) =>
    product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0).toList();

    // Check unloaded products
    List<UnloadedClass> unloadedProductsWithQuantity = unloadedList.where((product) =>
    product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0).toList();

    // Add loaded products
    if (loadedProductsWithQuantity.isNotEmpty) {
      for (var product in loadedProductsWithQuantity) {
        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId': (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
        });
      }
    }

    // Add unloaded products
    if (unloadedProductsWithQuantity.isNotEmpty) {
      for (var product in unloadedProductsWithQuantity) {
        unloadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'UNLOADED',
          'transferId': (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
        });
      }
    }

    // Create document(s) in Firebase
    if (loadedProductsWithQuantity.isNotEmpty) {
      Map<String, dynamic> loadedData = {
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
        "ID": documentId,
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
      };

      if (staffType != "salesExecutive") {
        loadedData["ROUTE_NUMBER"] = selectedRoute;
      }

      loadedData["SALES_EXECUTIVE_NAME"] = selectedExecutiveDetails?.staffName ?? "";

      db.collection("STOCK_TRANSFER").doc(documentId).set(loadedData);
    }



    if (unloadedProductsWithQuantity.isNotEmpty) {
      Map<String, dynamic> unloadedData = {
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
        "ID": documentId,
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
      };

      if (staffType != "salesExecutive") {
        unloadedData["ROUTE_NUMBER"] = selectedRoute;
      }
      unloadedData["SALES_EXECUTIVE_NAME"] = selectedExecutiveDetails?.staffName ?? "";
      db.collection("STOCK_TRANSFER").doc(DateTime.now().millisecondsSinceEpoch.toString()).set(unloadedData);
    }

    for (var product in loadedProductsWithQuantity) {
      product.controller.clear();
    }
    // Clear controllers after submission
    for (var product in loadedProductsWithQuantity) {
      product.controller.clear();
    }

    for (var product in unloadedProductsWithQuantity) {
      product.controller.clear();
    }

    // Clear gallon and bottle controllers
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
  }


  StockTransferClass? stockTransferDataRoute;

  Future<void> getTransferDataForRoute(String routeName) async {
    try {

      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {

        final doc = querySnapshot.docs.first;
        final data = doc.data() as Map<String, dynamic>;


        stockTransferDataRoute = StockTransferClass(
          transferId: doc.id,
          routeNumber: data['ROUTE_NUMBER'] ?? '',
          regionId: data['ROUTE_ID'] ?? '',
          addedDate: data['DATE'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? 'Pending',

          fiveGallonBottle: data['FIVE_GALLON_BOTTLE'] ?? 0,
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,


          unloadedFiveGallonBottle: data['LOADED_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedEmptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
        );

        print("Loaded transfer data for route: $routeName");
        print("unloadedFiveGallonBottle: ${stockTransferData?.unloadedFiveGallonBottle}");
        print("unloadedEmptyFiveGallonBottle: ${stockTransferData?.unloadedEmptyFiveGallonBottle}");


        await getProductsForTransfer(doc.id);
      } else {
        print("No transfer data found for route: $routeName");
      }

      notifyListeners();
    } catch (e) {
      print("Error loading transfer data for route $routeName: $e");
    }
  }
  
  // get Stock treanfer For SalesExecutive....

  List<StockTransferClass> salesExecutiveStockList = [];
  Future<void> getSaleseExecutiveSrockTransfer() async {
    var data = await db.collection("STOCK_TRANSFER")
        .where("TRANSFER_TO", isEqualTo: "SalesExecutive")
        .get();

    if (data.docs.isNotEmpty) {
      salesExecutiveStockList.clear();
      for (var element in data.docs) {
        Map<String, dynamic> map = element.data();
        salesExecutiveStockList.add(StockTransferClass(
          routeNumber: map["ROUTE_NUMBER"] ?? '',
          regionName: map["REGION_NAME"] ?? '',
          regionId: map["REGION_ID"] ?? '',
          transferType: map["TRANSFER_TYPE"] ?? '',
          transferId: map["TRANSFER_ID"] ?? '',
          id: map["ID"] ?? '',
          fiveGallonBottle: map["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
          emptyFiveGallonBottle: map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          unloadedFiveGallonBottle: map["UNLOADED_FIVE_GALLON_BOTTLE"] ?? 0,
          unloadedEmptyFiveGallonBottle: map["UNLOADED_EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          otherProducts: map["OTHER_PRODUCTS"] ?? {},
          addedBy: map["ADDED_BY"] ?? '',
          addedByType: map["ADDED_BY_TYPE"] ?? '',
          addedDate: map["ADDED_DATE"]?.toString() ?? '',
          transferTo: map["TRANSFER_TO"] ?? '',
          transferStatus: map["TRANSFER_STATUS"] ?? '',
          approvedDate: map["APPROVED_DATE"] ?? '',
          approvedBy: map["APPROVED_BY"] ?? '',
          approvedUserType: map["APPROVED_USER_TYPE"] ?? '',
        ));
      }
    }
    notifyListeners();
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
    result.sort((a, b) => (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }


  Map<String, dynamic> calculateRemainingInventory(
      dynamic stockDetails,
      List<Map<String, dynamic>> loadedPetBottles,
      List<Map<String, dynamic>> unloadedPetBottles,
      List<Map<String, dynamic>> loadedAccessories,
      List<Map<String, dynamic>> unloadedAccessories) {

    // 1. Calculate 5-gallon bottle remaining quantities
    int filledBottlesRemaining = (stockDetails.fiveGallonBottle ?? 0) -
        (stockDetails.unloadedFiveGallonBottle ?? 0);

    int emptyBottlesRemaining = (stockDetails.emptyFiveGallonBottle ?? 0) -
        (stockDetails.unloadedEmptyFiveGallonBottle ?? 0);

    // 2. Calculate pet bottle remaining quantities
    List<Map<String, dynamic>> remainingPetBottles = calculateProductRemaining(
        loadedPetBottles,
        unloadedPetBottles
    );

    // 3. Calculate accessories remaining quantities
    List<Map<String, dynamic>> remainingAccessories = calculateProductRemaining(
        loadedAccessories,
        unloadedAccessories
    );

    // Return all calculated values in a structured format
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

  List<String> get assignedRoutes {
    return currentStaffDetails?.staffRoute ?? [];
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

        StaffDetailsClass operator = StaffDetailsClass(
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
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
        );

        loginStoreOperatorList.add(operator);

        if (operator.staffRegion.isNotEmpty) {
          regions.add(operator.staffRegion);
        }
      }

      // Debug print to check regions
      print("Found regions: $regions");

      // Now fetch all Sales Executives for these regions
      for (String region in regions) {
        final salesExecSnapshot = await FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
            .where('STAFF_REGION', isEqualTo: region)
            .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
            .get();


        print("Found ${salesExecSnapshot.docs.length} executives for region $region");

        List<StaffDetailsClass> salesExecs = [];

        for (var doc in salesExecSnapshot.docs) {
          Map<String, dynamic> data = doc.data();

          salesExecs.add(
              StaffDetailsClass(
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
                getStringList(data['STAFF_ROUTE']),  // Fixed
                getStringList(data['STAFF_ROUTE_ID']),  // Fixed
                data['ACTIVE_CUSTOMER'] ?? 'NO',
              )
          );
        }

        // Store the sales executives for this region
        regionSalesExecutives[region] = salesExecs;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    }
  }


  // check id user exist.......
  Future<void> checkStoreOperatorLogin(BuildContext context) async {
    final authValue = Provider.of<AuthProviderForStoreOperator>(context, listen: false);
    String enteredPhoneNumber = authValue.mobileController.text.trim();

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


       callNextReplacement(NavBar_storeOparator(), context);
      } else {

        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text("Store Operator not found!"),
        //     backgroundColor: redFF0000,
        //   ),
        // );
      }
    } catch (e) {
      print("Error checking store operator: $e");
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

      var querySnapshot = await db.collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeName)
          .where("TRANSFER_TYPE", whereIn: ["LOADED", "UNLOADED"])
          .get();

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

        int fiveGallonBottle = docData["LOADED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyFiveGallonBottle = docData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        print("Extracted values - Five Gallon: $fiveGallonBottle, Empty: $emptyFiveGallonBottle");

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

    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];

    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];

    if (stockTransferData?.otherProducts != null) {
      Map<String, dynamic> otherProducts =
      stockTransferData!.otherProducts as Map<String, dynamic>;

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

      if (otherProducts.containsKey('UNLOADED')) {
        List<dynamic> unloadedProducts = otherProducts['UNLOADED'] as List<dynamic>;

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

    Map<String, dynamic> remainingInventory = calculateRemainingInventory(
        stockTransferData!,
        loadedPetBottles,
        unloadedPetBottles,
        loadedAccessories,
        unloadedAccessories
    );


    List<Map<String, dynamic>> remainingPetBottles =
    remainingInventory['remainingPetBottles'] as List<Map<String, dynamic>>;


    loadingList.removeWhere((item) => item.productCategory == "Pet Bottles");

    for (var bottle in remainingPetBottles) {
      LoadedClass newItem = LoadedClass(
        productName: bottle['productName'] ?? '',
        productCategory: 'Pet Bottles',
        productId: bottle['productId'] ?? '',
        quantity: bottle['quantity'] ?? 0,
      );

      newItem.controller.text = newItem.quantity.toString();


      loadingList.add(newItem);
    }

    List<Map<String, dynamic>> remainingAccessories =
    remainingInventory['remainingAccessories'] as List<Map<String, dynamic>>;

    loadingList.removeWhere((item) => item.productCategory == "Accessories");


    for (var accessory in remainingAccessories) {
      LoadedClass newItem = LoadedClass(
        productName: accessory['productName'] ?? '',
        productCategory: 'Accessories',
        productId: accessory['productId'] ?? '',
        quantity: accessory['quantity'] ?? 0,
      );

      newItem.controller.text = newItem.quantity.toString();

      loadingList.add(newItem);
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
                "transferId": doc.id ,
                "transferStatus": transferStatus,
              });
            } else if (transferType == "UNLOADED") {
              petBottlesUnloadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id ,
                "transferStatus": transferStatus,
              });
            }
          } else if (productCategory == "Accessories") {
            if (transferType == "LOADED") {
              accessoriesLoadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id  ,
                "transferStatus": transferStatus,
              });
            } else if (transferType == "UNLOADED") {
              accessoriesUnloadingList.add({
                "productName": productName,
                "quantity": quantity,
                "transferId": doc.id ,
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
      await FirebaseFirestore.instance.collection("STOCK_TRANSFER").doc(documentId).update({
        "TRANSFER_STATUS": newStatus
      });

      print("Status updated successfully to $newStatus");

      await getDailyClosingData("YourRouteName");
    } catch (error) {
      print("Error updating status: $error");
    }
  }

  // Add a method to get a list of all unique transfer IDs
  List<String> getAllTransferIds() {
    Set<String> transferIds = {};

    // Collect all transfer IDs from all lists
    for (var item in petBottlesLoadingList) {
      if (item.containsKey("transferId")) {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in petBottlesUnloadingList) {
      if (item.containsKey("transferId")) {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesLoadingList) {
      if (item.containsKey("transferId")) {
        transferIds.add(item["transferId"]);
      }
    }

    for (var item in accessoriesUnloadingList) {
      if (item.containsKey("transferId")) {
        transferIds.add(item["transferId"]);
      }
    }

    return transferIds.toList();
  }


// controllers ........
  TextEditingController loadingFiveGallonBottleController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController = TextEditingController();



// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();

  List<Map<String, dynamic>> fiveGallonLoadingList = [];
  List<Map<String, dynamic>> fiveGallonUnloadingList = [];

  void getDailyClosingDataaa(String routeName) {
    // Fetch data from Firestore or API and populate these lists properly
    fiveGallonLoadingList = [
      {"productName": "Filled 5 Gallon", "quantity": 10},
      {"productName": "Empty Five Gallon", "quantity": 5}
    ];

    fiveGallonUnloadingList = [
      {"productName": "Filled 5 Gallon", "quantity": 3},
      {"productName": "Empty Five Gallon", "quantity": 2}
    ];
    notifyListeners();
  }

  List<StockTransferClass> saleseExecutiveStockDataList = [];

  void getSalesExecutiveStockDetails() async {
    try {
      // print("Fetching approval pending transfers...");

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending",])
          .where("TRANSFER_TO", isEqualTo: "SalesExecutive")
          .get();

      saleseExecutiveStockDataList.clear();

      print("Documents found: ${querySnapshot.docs.length}");

      saleseExecutiveStockDataList.clear();
      Set<String> transferIdSet = {};// track tranfer id...........

      if (querySnapshot.docs.isEmpty) {
        print("No data found for Approval Pending");
      } else {
        for (var doc in querySnapshot.docs) {
          var data = doc.data() as Map<String, dynamic>;
          print("TRANSFER_STATUS: ${data['TRANSFER_STATUS']}");
          print("ROUTE_NUMBER: ${data['ROUTE_NUMBER']}");

          String transferId = data["TRANSFER_ID"] ?? '';

          if (!transferIdSet.contains(transferId)) {
            transferIdSet.add(transferId);
            try {
              saleseExecutiveStockDataList.add(StockTransferClass(
                routeNumber: data["ROUTE_NUMBER"] ?? '',
                regionName: data["REGION_NAME"] ?? '',
                regionId: data["REGION_ID"] ?? '',
                transferType: data["TRANSFER_TYPE"] ?? '',
                transferId: transferId,
                id: data["ID"] ?? '',
                fiveGallonBottle: data["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
                emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
                otherProducts: (data["OTHER_PRODUCTS"] is List)
                    ? {"items": List<Map<String, dynamic>>.from(data["OTHER_PRODUCTS"])}
                    : {"items": []},

                addedBy: data["ADDED_BY"] ?? '',
                addedByType: data["ADDED_BY_TYPE"] ?? '',
                addedDate: data["ADDED_DATE"] ?? '',
                transferTo: data["TRANSFER_TO"] ?? '',
                transferStatus: data["TRANSFER_STATUS"] ?? '',
                approvedDate: data["APPROVED_DATE"] ?? '',
                approvedBy: data["APPROVED_BY"] ?? '',
                approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
              ));
            } catch (e) {
              print("Error adding document ${doc.id}: $e");
            }
          }
        }
      }

      notifyListeners();
      print("Notified listeners");
    } catch (e) {
      print("Error fetching approval pending transfers: $e");
    }
  }

  StockTransferClass? selectExecutiveName;
  void setSelectedRouteee(StockTransferClass name) async {
    selectExecutiveName = name;
    selectExecutiveName = null;
    originalLoadedData = null;
    originalUnloadedData = null;
    notifyListeners();

    if (name.transferId != null) {
      await fetchLoadedAndUnloadedData(name.transferId!);
    } else {
      print("Error: transferId is null");
    }

    notifyListeners();
  }
  StockTransferClass? originalLoadedData;
  StockTransferClass? originalUnloadedData;

  Future<void> fetchLoadedAndUnloadedData(String transferId) async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      StockTransferClass? loadedData;
      StockTransferClass? unloadedData;

      for (var doc in snapshot.docs) {

        var data = doc.data() as Map<String, dynamic>;
        String transferType = data["TRANSFER_TYPE"] ?? '';

        StockTransferClass transfer = StockTransferClass(
          routeNumber: data["ROUTE_NUMBER"] ?? '',
          regionName: data["REGION_NAME"] ?? '',
          regionId: data["REGION_ID"] ?? '',
          transferType: transferType,
          transferId: data["TRANSFER_ID"] ?? '',
          id: data["ID"] ?? '',
          fiveGallonBottle: data["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
          emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          otherProducts: (data["OTHER_PRODUCTS"] is List)
              ? {"items": List<Map<String, dynamic>>.from(data["OTHER_PRODUCTS"])}
              : {"items": []},
          addedBy: data["ADDED_BY"] ?? '',
          addedByType: data["ADDED_BY_TYPE"] ?? '',
          addedDate: data["ADDED_DATE"] ?? '',
          transferTo: data["TRANSFER_TO"] ?? '',
          transferStatus: data["TRANSFER_STATUS"] ?? '',
          approvedDate: data["APPROVED_DATE"] ?? '',
          approvedBy: data["APPROVED_BY"] ?? '',
          approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
        );

        if (transferType.toLowerCase() == "loaded") {
          loadedData = transfer;
          originalLoadedData = transfer;
        } else if (transferType.toLowerCase() == "unloaded") {
          unloadedData = transfer;
          originalUnloadedData = transfer;
        }
      }

      if (loadedData != null && unloadedData != null) {
        calculateAndUpdateInventory(loadedData, unloadedData);
      } else if (loadedData != null) {
        selectExecutiveName = loadedData;
      } else if (unloadedData != null) {
        selectExecutiveName = unloadedData;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching loaded and unloaded data: $e");
    }
  }


  void calculateAndUpdateInventory(StockTransferClass loaded, StockTransferClass unloaded) {
    // Extract loaded products
    // print("LOADED DATA: ${loaded.otherProducts}");
    // print("UNLOADED DATA: ${unloaded.otherProducts}");
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];

    if (loaded.otherProducts != null &&
        loaded.otherProducts!.containsKey('items') &&
        loaded.otherProducts!['items'] is List) {

      List<dynamic> loadedProducts = loaded.otherProducts!['items'];

      for (var product in loadedProducts) {
        if (product is Map<String, dynamic>) {
          String category = product['productCategory']?.toString() ?? '';
          if (category == 'Pet Bottles') {
            loadedPetBottles.add(Map<String, dynamic>.from(product));
          } else if (category == 'Accessories') {
            loadedAccessories.add(Map<String, dynamic>.from(product));
          }
        }
      }
    }

    // Extract unloaded products
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];

    if (unloaded.otherProducts != null &&
        unloaded.otherProducts!.containsKey('items') &&
        unloaded.otherProducts!['items'] is List) {

      List<dynamic> unloadedProducts = unloaded.otherProducts!['items'];

      for (var product in unloadedProducts) {
        if (product is Map<String, dynamic>) {
          String category = product['productCategory']?.toString() ?? '';
          if (category == 'Pet Bottles') {
            unloadedPetBottles.add(Map<String, dynamic>.from(product));
          } else if (category == 'Accessories') {
            unloadedAccessories.add(Map<String, dynamic>.from(product));
          }
        }
      }
    }

    // Calculate remaining inventory
    Map<String, List<Map<String, dynamic>>> remainingInventory =
    calculateRemainingInventoryy(
        loadedPetBottles,
        unloadedPetBottles,
        loadedAccessories,
        unloadedAccessories
    );

    // Handle the null values and type conversion
    int loadedFiveGallon = loaded.fiveGallonBottle ?? 0;
    int unloadedEmptyFiveGallon = unloaded.emptyFiveGallonBottle ?? 0;
    int remainingFiveGallon = loadedFiveGallon - unloadedEmptyFiveGallon;

    // Create a new StockTransferClass with the calculated remaining inventory
    StockTransferClass remainingTransfer = StockTransferClass(
      routeNumber: loaded.routeNumber ?? '',
      regionName: loaded.regionName ?? '',
      regionId: loaded.regionId ?? '',
      transferType: loaded.transferType ?? '',
      transferId: loaded.transferId ?? '',
      id: loaded.id ?? '',
      fiveGallonBottle: remainingFiveGallon,
      emptyFiveGallonBottle: unloadedEmptyFiveGallon,
      otherProducts: {
        "items": [
          ...remainingInventory['remainingPetBottles'] ?? [],
          ...remainingInventory['remainingAccessories'] ?? []
        ]
      },
      addedBy: loaded.addedBy ?? '',
      addedByType: loaded.addedByType ?? '',
      addedDate: loaded.addedDate ?? '',
      transferTo: loaded.transferTo ?? '',
      transferStatus: loaded.transferStatus ?? '',
      approvedDate: loaded.approvedDate ?? '',
      approvedBy: loaded.approvedBy ?? '',
      approvedUserType: loaded.approvedUserType ?? '',
    );

    // Update selectedRoutee with the calculated remaining inventory
    selectExecutiveName = remainingTransfer;
    // print("REMAINING INVENTORY: $remainingInventory");
  }


  int getQuantityForProduct(dynamic data, String productName) {
    if (data == null || data.otherProducts == null) return 0;

    for (var product in data.otherProducts['items']) {
      if (product['productName'] == productName) {
        return product['quantity'] ?? 0;
      }
    }
    return 0;
  }

  Map<String, List<Map<String, dynamic>>> calculateRemainingInventoryy(
      List<Map<String, dynamic>> loadedPetBottles,
      List<Map<String, dynamic>> unloadedPetBottles,
      List<Map<String, dynamic>> loadedAccessories,
      List<Map<String, dynamic>> unloadedAccessories
      ) {
    // Create maps to track quantities by product ID
    Map<String, Map<String, dynamic>> petBottlesMap = {};
    Map<String, Map<String, dynamic>> accessoriesMap = {};

    // Process loaded Pet Bottles
    for (var product in loadedPetBottles) {
      String productName = product['productName'] ?? '';
      int quantity = int.tryParse(product['quantity']?.toString() ?? '0') ?? 0;

      petBottlesMap[productName] = {
        'productId': productName,
        'productName': product['productName'] ?? '',
        'productCategory': 'Pet Bottles',
        'quantity': quantity
      };
    }

    // Subtract unloaded Pet Bottles
    for (var product in unloadedPetBottles) {
      String productName = product['productName'] ?? '';
      int quantity = int.tryParse(product['quantity']?.toString() ?? '0') ?? 0;

      if (petBottlesMap.containsKey(productName)) {
        petBottlesMap[productName]!['quantity'] =
            (petBottlesMap[productName]!['quantity'] as int) - quantity;
      }
    }


    // Same for accessories
    for (var product in loadedAccessories) {
      String productName = product['productName'] ?? '';
      int quantity = int.tryParse(product['quantity']?.toString() ?? '0') ?? 0;

      accessoriesMap[productName] = {
        'productId': productName,
        'productName': product['productName'] ?? '',
        'productCategory': 'Accessories',
        'quantity': quantity
      };
    }

    for (var product in unloadedAccessories) {
      String productName = product['productName'] ?? '';
      int quantity = int.tryParse(product['quantity']?.toString() ?? '0') ?? 0;

      if (accessoriesMap.containsKey(productName)) {
        accessoriesMap[productName]!['quantity'] =
            (accessoriesMap[productName]!['quantity'] as int) - quantity;
      }
    }

    // Convert maps back to lists
    List<Map<String, dynamic>> remainingPetBottles =
    petBottlesMap.values.where((item) => (item['quantity'] as int) > 0).toList();

    List<Map<String, dynamic>> remainingAccessories =
    accessoriesMap.values.where((item) => (item['quantity'] as int) > 0).toList();

    return {
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories
    };
  }


}