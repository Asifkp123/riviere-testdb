import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modals/class.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'authProviderForStoreOperator.dart';

class DbProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  DbProviderForStoreOperator() {
   getRoutes();
  getAllProducts();
   getAllStaffDetails();
   getAllTransfers();
   // getNotification();
   // getStockTranfer();
  }



  //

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

  String _staffType = "";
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
      print("Total Products: ${productData.docs.length}");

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


  // Add StockTransfer.......

  void addStockTranfer() {
    String loadedDocId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedDocId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();

    int loadedBottles = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    int loadedEmptyBottles = int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
    int unloadedBottles = int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
    int unloadedEmptyBottles = int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

    List<LoadedClass> loadedProductsWithQuantity = loadingList.where((product) =>
    product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0).toList();

    List<UnloadedClass> unloadedProductsWithQuantity = unloadedList.where((product) =>
    product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0).toList();

    if (loadedProductsWithQuantity.isNotEmpty || loadedBottles > 0 || loadedEmptyBottles > 0) {
      // Create a single flat array for all products
      List<Map<String, dynamic>> loadedProducts = [];

      for (var product in loadedProductsWithQuantity) {
        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId': (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedDocId,
        });
      }

      Map<String, dynamic> loadedData = {
        "REGION_NAME": currentStaffDetails!.staffRegion,
        "REGION_ID": currentStaffDetails!.staffRegionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedDocId,
        "ID": loadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE": loadedBottles,
        "EMPTY_FIVE_GALLON_BOTTLE": loadedEmptyBottles,
        "OTHER_PRODUCTS": loadedProducts,  // Now a flat array instead of nested map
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

      db.collection("STOCK_TRANSFER").doc(loadedDocId).set(loadedData);
    }

    if (unloadedProductsWithQuantity.isNotEmpty || unloadedBottles > 0 || unloadedEmptyBottles > 0) {
      // Create a single flat array for all products
      List<Map<String, dynamic>> unloadedProducts = [];

      for (var product in unloadedProductsWithQuantity) {
        unloadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'UNLOADED',
          'transferId': (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedDocId,
        });
      }

      Map<String, dynamic> unloadedData = {
        "REGION_NAME": currentStaffDetails!.staffRegion,
        "REGION_ID": currentStaffDetails!.staffRegionId,
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedDocId,
        "ID": unloadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE": unloadedBottles,
        "EMPTY_FIVE_GALLON_BOTTLE": unloadedEmptyBottles,
        "OTHER_PRODUCTS": unloadedProducts,  // Now a flat array instead of nested map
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

      db.collection("STOCK_TRANSFER").doc(unloadedDocId).set(unloadedData);
    }

    // Clear controllers
    loadingList.forEach((product) => product.controller.clear());
    unloadedList.forEach((product) => product.controller.clear());

    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
  }



  // For Route............................
//
//   Map<String, dynamic> _originalLoadedDataForRoute = {};
//   Map<String, dynamic> _originalUnloadedDataForRoute = {};
//   Map<String, dynamic> get originalLoadedDataForRoute => _originalLoadedDataForRoute;
//   Map<String, dynamic> get originalUnloadedDataForRoute => _originalUnloadedDataForRoute;
//
//   Future<void> getStockTransferForRouteStock(String routeNumber) async {
//     try {
//       isLoading = true;
//       print("Starting to fetch data for executive: $routeNumber");
//
//       // Clear existing data
//       loadingList.clear();
//       unloadedList.clear();
//       fiveGallonLoadingListt.clear();
//       fiveGallonUnloadingListt.clear();
//       petBottlesLoadingList.clear();
//       petBottlesUnloadingList.clear();
//       accessoriesLoadingList.clear();
//       accessoriesUnloadingList.clear();
//       notifyListeners();
//
//       // Get all documents for this executive
//       var querySnapshot = await db.collection("STOCK_TRANSFER")
//           .where("ROUTE_NUMBER", isEqualTo: routeNumber)
//           .get();
//
//       print("Query returned ${querySnapshot.docs.length} documents");
//
//       if (querySnapshot.docs.isEmpty) {
//         print("No stock transfer data found for executive: $routeNumber");
//         isLoading = false;
//         notifyListeners();
//         return;
//       }
//
//
//
//
//       // Separate loaded and unloaded documents
//       List<Map<String, dynamic>> loadedDocs = [];
//       List<Map<String, dynamic>> unloadedDocs = [];
//
//       for (var doc in querySnapshot.docs) {
//         Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;
//         String transferType = docData["TRANSFER_TYPE"] ?? "";
//
//         if (transferType == "LOADED") {
//           loadedDocs.add(docData);
//         } else if (transferType == "UNLOADED") {
//           unloadedDocs.add(docData);
//         }
//       }
//
//       // Process loaded documents
//       List<Map<String, dynamic>> loadedPetBottles = [];
//       List<Map<String, dynamic>> loadedAccessories = [];
//       int loadedFiveGallon = 0;
//       int loadedEmptyFiveGallon = 0;
//
//       for (var docData in loadedDocs) {
//         loadedFiveGallon += int.tryParse(docData["LOADED_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
//         loadedEmptyFiveGallon += int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
//
//
//         Map<String, dynamic> otherProducts = docData["OTHER_PRODUCTS"] as Map<String, dynamic>? ?? {};
//
//         List<dynamic> petBottlesList = otherProducts["PET_BOTTLES"] as List<dynamic>? ?? [];
//         for (var product in petBottlesList) {
//           if (product is Map) {
//             loadedPetBottles.add(Map<String, dynamic>.from(product));
//           }
//         }
//
//         List<dynamic> accessoriesList = otherProducts["ACCESSORIES"] as List<dynamic>? ?? [];
//         for (var product in accessoriesList) {
//           if (product is Map) {
//             loadedAccessories.add(Map<String, dynamic>.from(product));
//           }
//         }
//       }
//
//
//       // Process unloaded documents
//       List<Map<String, dynamic>> unloadedPetBottles = [];
//       List<Map<String, dynamic>> unloadedAccessories = [];
//       int unloadedFiveGallon = 0;
//       int unloadedEmptyFiveGallon = 0;
//
//       for (var docData in unloadedDocs) {
//         unloadedFiveGallon += int.tryParse(docData["LOADED_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
//         unloadedEmptyFiveGallon += int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
//
//
//         Map<String, dynamic> otherProducts = docData["OTHER_PRODUCTS"] as Map<String, dynamic>? ?? {};
//
//         List<dynamic> petBottlesList = otherProducts["PET_BOTTLES"] as List<dynamic>? ?? [];
//         for (var product in petBottlesList) {
//           if (product is Map) {
//             unloadedPetBottles.add(Map<String, dynamic>.from(product));
//           }
//         }
//
//         List<dynamic> accessoriesList = otherProducts["ACCESSORIES"] as List<dynamic>? ?? [];
//         for (var product in accessoriesList) {
//           if (product is Map) {
//             unloadedAccessories.add(Map<String, dynamic>.from(product));
//           }
//         }
//       }
//       _originalLoadedDataForRoute= {
//         'fiveGallon': loadedFiveGallon,
//         'emptyFiveGallon': loadedEmptyFiveGallon,
//         'petBottles': loadedPetBottles,
//         'accessories': loadedAccessories
//       };
//
//       _originalUnloadedDataForRoute = {
//         'fiveGallon': unloadedFiveGallon,
//         'emptyFiveGallon': unloadedEmptyFiveGallon,
//         'petBottles': unloadedPetBottles,
//         'accessories': unloadedAccessories
//       };
//       print("Loaded docs: ${loadedDocs.length}");
//       print("Unloaded docs: ${unloadedDocs.length}");
//       print("Loaded pet bottles: ${loadedPetBottles.length}");
//       print("Loaded accessories: ${loadedAccessories.length}");
//       print("Unloaded pet bottles: ${unloadedPetBottles.length}");
//       print("Unloaded accessories: ${unloadedAccessories.length}");
//
//       // Calculate remaining inventories
//       Map<String, dynamic> remainingInventory = calculateRemainingInventory(
//           StockTransferClass(
//             fiveGallonBottle: loadedFiveGallon,
//             emptyFiveGallonBottle: loadedEmptyFiveGallon,
//             unloadedFiveGallonBottle: unloadedFiveGallon,
//             unloadedEmptyFiveGallonBottle: unloadedEmptyFiveGallon,
//           ),
//           loadedPetBottles,
//           unloadedPetBottles,
//           loadedAccessories,
//           unloadedAccessories
//       );
//
//       // Set the stock transfer data
//       _stockTransferData = StockTransferClass(
//           fiveGallonBottle: remainingInventory['filledBottlesRemaining'],
//           emptyFiveGallonBottle: remainingInventory['emptyBottlesRemaining'],
//           otherProducts: {
//             "PET_BOTTLES": remainingInventory['remainingPetBottles'],
//             "ACCESSORIES": remainingInventory['remainingAccessories']
//           }
//       );
//
//       fiveGallonLoadingListt = [
//         {"productName": "Five Gallon Bottle", "quantity": loadedFiveGallon},
//         {"productName": "Empty Five Gallon", "quantity": loadedEmptyFiveGallon}
//       ];
//
//       fiveGallonUnloadingListt = [
//         {"productName": "Five Gallon Bottle", "quantity": unloadedFiveGallon},
//         {"productName": "Empty Five Gallon", "quantity": unloadedEmptyFiveGallon}
//       ];
//
//       // Create LoadedClass instances for pet bottles
//       List<Map<String, dynamic>> remainingPetBottles = remainingInventory['remainingPetBottles'];
//       for (var product in remainingPetBottles) {
//         LoadedClass item = LoadedClass(
//           productId: product['productId'] ?? '',
//           productName: product['productName'] ?? '',
//           productCategory: 'Pet Bottles',
//           quantity: product['quantity'] ?? 0,
//         );
//         item.controller.text = item.quantity.toString();
//         loadingList.add(item);
//       }
//
//       // Create LoadedClass instances for accessories
//       List<Map<String, dynamic>> remainingAccessories = remainingInventory['remainingAccessories'];
//       for (var product in remainingAccessories) {
//         LoadedClass item = LoadedClass(
//           productId: product['productId'] ?? '',
//           productName: product['productName'] ?? '',
//           productCategory: 'Accessories',
//           quantity: product['quantity'] ?? 0,
//         );
//         item.controller.text = item.quantity.toString();
//         loadingList.add(item);
//       }
//       Map<String, int> loadedPetBottleMap = {};
//       for (var bottle in loadedPetBottles) {
//         String name = bottle["productName"] ?? "Unknown";
//         int qty = int.tryParse(bottle["quantity"].toString()) ?? 0;
//         loadedPetBottleMap[name] = (loadedPetBottleMap[name] ?? 0) + qty;
//       }
//
//       petBottlesLoadingList = loadedPetBottleMap.entries
//           .map((e) => {"productName": e.key, "quantity": e.value})
//           .toList();
//
// // For unloaded pet bottles
//       Map<String, int> unloadedPetBottleMap = {};
//       for (var bottle in unloadedPetBottles) {
//         String name = bottle["productName"] ?? "Unknown";
//         int qty = int.tryParse(bottle["quantity"].toString()) ?? 0;
//         unloadedPetBottleMap[name] = (unloadedPetBottleMap[name] ?? 0) + qty;
//       }
//
//       petBottlesUnloadingList = unloadedPetBottleMap.entries
//           .map((e) => {"productName": e.key, "quantity": e.value})
//           .toList();
//
// // For loaded accessories
//       Map<String, int> loadedAccessoriesMap = {};
//       for (var accessory in loadedAccessories) {
//         String name = accessory["productName"] ?? "Unknown";
//         int qty = int.tryParse(accessory["quantity"].toString()) ?? 0;
//         loadedAccessoriesMap[name] = (loadedAccessoriesMap[name] ?? 0) + qty;
//       }
//
//       accessoriesLoadingList = loadedAccessoriesMap.entries
//           .map((e) => {"productName": e.key, "quantity": e.value})
//           .toList();
//
// // For unloaded accessories
//       Map<String, int> unloadedAccessoriesMap = {};
//       for (var accessory in unloadedAccessories) {
//         String name = accessory["productName"] ?? "Unknown";
//         int qty = int.tryParse(accessory["quantity"].toString()) ?? 0;
//         unloadedAccessoriesMap[name] = (unloadedAccessoriesMap[name] ?? 0) + qty;
//       }
//
//       accessoriesUnloadingList = unloadedAccessoriesMap.entries
//           .map((e) => {"productName": e.key, "quantity": e.value})
//           .toList();
//
//       print("AFTER PROCESSING - Loaded pet bottles: ${petBottlesLoadingList.length}");
//       print("AFTER PROCESSING - Unloaded pet bottles: ${petBottlesUnloadingList.length}");
//       print("AFTER PROCESSING - Loaded accessories: ${accessoriesLoadingList.length}");
//       print("AFTER PROCESSING - Unloaded accessories: ${accessoriesUnloadingList.length}");
//
//       isLoading = false;
//       notifyListeners();
//     } catch (e, stackTrace) {
//       isLoading = false;
//       notifyListeners();
//       print("Error getting stock transfers for executive $routeNumber: $e");
//       print("Stack trace: $stackTrace");
//     }
//   }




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
  


  // get salesExecutive......................
  Map<String, dynamic> _originalLoadedData = {};
  Map<String, dynamic> _originalUnloadedData = {};
  Map<String, dynamic> get originalLoadedData => _originalLoadedData;
  Map<String, dynamic> get originalUnloadedData => _originalUnloadedData;

  Future<void> getStockTransferForExecutive(String executiveName) async {
    try {
      isLoading = true;
      print("Starting to fetch data for executive: $executiveName");

      // Clear existing data
      loadingList.clear();
      unloadedList.clear();
      fiveGallonLoadingListt.clear();
      fiveGallonUnloadingListt.clear();
      petBottlesLoadingList.clear();
      petBottlesUnloadingList.clear();
      accessoriesLoadingList.clear();
      accessoriesUnloadingList.clear();
      notifyListeners();

      // Get all documents for this executive
      var querySnapshot = await db.collection("STOCK_TRANSFER")
          .where("SALES_EXECUTIVE_NAME", isEqualTo: executiveName)
          .get();

      print("Query returned ${querySnapshot.docs.length} documents");

      if (querySnapshot.docs.isEmpty) {
        print("No stock transfer data found for executive: $executiveName");
        isLoading = false;
        notifyListeners();
        return;
      }



      // Separate loaded and unloaded documents
      List<Map<String, dynamic>> loadedDocs = [];
      List<Map<String, dynamic>> unloadedDocs = [];

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;
        String transferType = docData["TRANSFER_TYPE"] ?? "";

        if (transferType == "LOADED") {
          loadedDocs.add(docData);
        } else if (transferType == "UNLOADED") {
          unloadedDocs.add(docData);
        }
      }

      // Process loaded documents
      List<Map<String, dynamic>> loadedPetBottles = [];
      List<Map<String, dynamic>> loadedAccessories = [];
      int loadedFiveGallon = 0;
      int loadedEmptyFiveGallon = 0;

      for (var docData in loadedDocs) {
        loadedFiveGallon += int.tryParse(docData["LOADED_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
        loadedEmptyFiveGallon += int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;


        Map<String, dynamic> otherProducts = docData["OTHER_PRODUCTS"] as Map<String, dynamic>? ?? {};

        List<dynamic> petBottlesList = otherProducts["PET_BOTTLES"] as List<dynamic>? ?? [];
        for (var product in petBottlesList) {
          if (product is Map) {
            loadedPetBottles.add(Map<String, dynamic>.from(product));
          }
        }

        List<dynamic> accessoriesList = otherProducts["ACCESSORIES"] as List<dynamic>? ?? [];
        for (var product in accessoriesList) {
          if (product is Map) {
            loadedAccessories.add(Map<String, dynamic>.from(product));
          }
        }
      }


      // Process unloaded documents
      List<Map<String, dynamic>> unloadedPetBottles = [];
      List<Map<String, dynamic>> unloadedAccessories = [];
      int unloadedFiveGallon = 0;
      int unloadedEmptyFiveGallon = 0;

      for (var docData in unloadedDocs) {
        unloadedFiveGallon += int.tryParse(docData["LOADED_FIVE_GALLON_BOTTLE"].toString()) ?? 0;
        unloadedEmptyFiveGallon += int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;


        Map<String, dynamic> otherProducts = docData["OTHER_PRODUCTS"] as Map<String, dynamic>? ?? {};

        List<dynamic> petBottlesList = otherProducts["PET_BOTTLES"] as List<dynamic>? ?? [];
        for (var product in petBottlesList) {
          if (product is Map) {
            unloadedPetBottles.add(Map<String, dynamic>.from(product));
          }
        }

        List<dynamic> accessoriesList = otherProducts["ACCESSORIES"] as List<dynamic>? ?? [];
        for (var product in accessoriesList) {
          if (product is Map) {
            unloadedAccessories.add(Map<String, dynamic>.from(product));
          }
        }
      }
      _originalLoadedData = {
        'fiveGallon': loadedFiveGallon,
        'emptyFiveGallon': loadedEmptyFiveGallon,
        'petBottles': loadedPetBottles,
        'accessories': loadedAccessories
      };

      _originalUnloadedData = {
        'fiveGallon': unloadedFiveGallon,
        'emptyFiveGallon': unloadedEmptyFiveGallon,
        'petBottles': unloadedPetBottles,
        'accessories': unloadedAccessories
      };
      print("Loaded docs: ${loadedDocs.length}");
      print("Unloaded docs: ${unloadedDocs.length}");
      print("Loaded pet bottles: ${loadedPetBottles.length}");
      print("Loaded accessories: ${loadedAccessories.length}");
      print("Unloaded pet bottles: ${unloadedPetBottles.length}");
      print("Unloaded accessories: ${unloadedAccessories.length}");

      // Calculate remaining inventories
      Map<String, dynamic> remainingInventory = calculateRemainingInventory(
          StockTransferClass(
            fiveGallonBottle: loadedFiveGallon,
            emptyFiveGallonBottle: loadedEmptyFiveGallon,
            unloadedFiveGallonBottle: unloadedFiveGallon,
            unloadedEmptyFiveGallonBottle: unloadedEmptyFiveGallon,
          ),
          loadedPetBottles,
          unloadedPetBottles,
          loadedAccessories,
          unloadedAccessories
      );

      // Set the stock transfer data
      _stockTransferData = StockTransferClass(
          fiveGallonBottle: remainingInventory['filledBottlesRemaining'],
          emptyFiveGallonBottle: remainingInventory['emptyBottlesRemaining'],
          otherProducts: {
            "PET_BOTTLES": remainingInventory['remainingPetBottles'],
            "ACCESSORIES": remainingInventory['remainingAccessories']
          }
      );

      fiveGallonLoadingListt = [
        {"productName": "Five Gallon Bottle", "quantity": loadedFiveGallon},
        {"productName": "Empty Five Gallon", "quantity": loadedEmptyFiveGallon}
      ];

      fiveGallonUnloadingListt = [
        {"productName": "Five Gallon Bottle", "quantity": unloadedFiveGallon},
        {"productName": "Empty Five Gallon", "quantity": unloadedEmptyFiveGallon}
      ];

      // Create LoadedClass instances for pet bottles
      List<Map<String, dynamic>> remainingPetBottles = remainingInventory['remainingPetBottles'];
      for (var product in remainingPetBottles) {
        LoadedClass item = LoadedClass(
          productId: product['productId'] ?? '',
          productName: product['productName'] ?? '',
          productCategory: 'Pet Bottles',
          quantity: product['quantity'] ?? 0,
        );
        item.controller.text = item.quantity.toString();
        loadingList.add(item);
      }

      // Create LoadedClass instances for accessories
      List<Map<String, dynamic>> remainingAccessories = remainingInventory['remainingAccessories'];
      for (var product in remainingAccessories) {
        LoadedClass item = LoadedClass(
          productId: product['productId'] ?? '',
          productName: product['productName'] ?? '',
          productCategory: 'Accessories',
          quantity: product['quantity'] ?? 0,
        );
        item.controller.text = item.quantity.toString();
        loadingList.add(item);
      }
      Map<String, int> loadedPetBottleMap = {};
      for (var bottle in loadedPetBottles) {
        String name = bottle["productName"] ?? "Unknown";
        int qty = int.tryParse(bottle["quantity"].toString()) ?? 0;
        loadedPetBottleMap[name] = (loadedPetBottleMap[name] ?? 0) + qty;
      }

      petBottlesLoadingList = loadedPetBottleMap.entries
          .map((e) => {"productName": e.key, "quantity": e.value})
          .toList();

// For unloaded pet bottles
      Map<String, int> unloadedPetBottleMap = {};
      for (var bottle in unloadedPetBottles) {
        String name = bottle["productName"] ?? "Unknown";
        int qty = int.tryParse(bottle["quantity"].toString()) ?? 0;
        unloadedPetBottleMap[name] = (unloadedPetBottleMap[name] ?? 0) + qty;
      }

      petBottlesUnloadingList = unloadedPetBottleMap.entries
          .map((e) => {"productName": e.key, "quantity": e.value})
          .toList();

// For loaded accessories
      Map<String, int> loadedAccessoriesMap = {};
      for (var accessory in loadedAccessories) {
        String name = accessory["productName"] ?? "Unknown";
        int qty = int.tryParse(accessory["quantity"].toString()) ?? 0;
        loadedAccessoriesMap[name] = (loadedAccessoriesMap[name] ?? 0) + qty;
      }

      accessoriesLoadingList = loadedAccessoriesMap.entries
          .map((e) => {"productName": e.key, "quantity": e.value})
          .toList();

// For unloaded accessories
      Map<String, int> unloadedAccessoriesMap = {};
      for (var accessory in unloadedAccessories) {
        String name = accessory["productName"] ?? "Unknown";
        int qty = int.tryParse(accessory["quantity"].toString()) ?? 0;
        unloadedAccessoriesMap[name] = (unloadedAccessoriesMap[name] ?? 0) + qty;
      }

      accessoriesUnloadingList = unloadedAccessoriesMap.entries
          .map((e) => {"productName": e.key, "quantity": e.value})
          .toList();

      print("AFTER PROCESSING - Loaded pet bottles: ${petBottlesLoadingList.length}");
      print("AFTER PROCESSING - Unloaded pet bottles: ${petBottlesUnloadingList.length}");
      print("AFTER PROCESSING - Loaded accessories: ${accessoriesLoadingList.length}");
      print("AFTER PROCESSING - Unloaded accessories: ${accessoriesUnloadingList.length}");

      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      isLoading = false;
      notifyListeners();
      print("Error getting stock transfers for executive $executiveName: $e");
      print("Stack trace: $stackTrace");
    }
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
          print("Found ${querySnapshot.docs.length} documents with TRANSFER_ID: $transferId");


          for (DocumentSnapshot doc in querySnapshot.docs) {
            print("Updating document ID: ${doc.id} with TRANSFER_ID: $transferId");
            batch.update(doc.reference, {"TRANSFER_STATUS": "Approval Pending"});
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

  // for passing the salesExecutive loaded and unloaded to dailyClosing page....

  List<Map<String, dynamic>> fiveGallonLoadingListt = [];
  List<Map<String, dynamic>> fiveGallonUnloadingListt = [];
  List<Map<String, dynamic>> petBottlesLoadingListt = [];
  List<Map<String, dynamic>> petBottlesUnloadingListt = [];
  List<Map<String, dynamic>> accessoriesLoadingListt = [];
  List<Map<String, dynamic>> accessoriesUnloadingListt = [];
  List<String> _transferIds = [];

// Add this method to your DbProviderForStoreOperator class
  void updateLists({
    required List<Map<String, dynamic>> fiveGallonLoadingList,
    required List<Map<String, dynamic>> fiveGallonUnloadingList,
    required List<Map<String, dynamic>> petBottlesLoadingList,
    required List<Map<String, dynamic>> petBottlesUnloadingList,
    required List<Map<String, dynamic>> accessoriesLoadingList,
    required List<Map<String, dynamic>> accessoriesUnloadingList,
  }) {
    // Update all the lists
    this.fiveGallonLoadingListt = fiveGallonLoadingList;
    this.fiveGallonUnloadingListt = fiveGallonUnloadingList;
    this.petBottlesLoadingList = petBottlesLoadingList;
    this.petBottlesUnloadingList = petBottlesUnloadingList;
    this.accessoriesLoadingList = accessoriesLoadingList;
    this.accessoriesUnloadingList = accessoriesUnloadingList;

    // Store the transfer IDs for reference
    _transferIds = [];
    if (fiveGallonLoadingList.isNotEmpty || petBottlesLoadingList.isNotEmpty || accessoriesLoadingList.isNotEmpty) {
      _transferIds.add("loaded-${DateTime.now().millisecondsSinceEpoch}");
    }
    if (fiveGallonUnloadingList.isNotEmpty || petBottlesUnloadingList.isNotEmpty || accessoriesUnloadingList.isNotEmpty) {
      _transferIds.add("unloaded-${DateTime.now().millisecondsSinceEpoch}");
    }

    notifyListeners();
  }


  List<String> getAllTransferIdsss() {
    return _transferIds;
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


    List<Map<String, dynamic>> originalLoadedPetBottles = [];
    for (var bottle in loadedPetBottles) {
      originalLoadedPetBottles.add(Map<String, dynamic>.from(bottle));
    }

    List<Map<String, dynamic>> originalLoadedAccessories = [];
    for (var accessory in loadedAccessories) {
      originalLoadedAccessories.add(Map<String, dynamic>.from(accessory));
    }

    Map<String, dynamic> remainingInventory = calculateRemainingInventory(
        stockTransferData!,
        loadedPetBottles,
        unloadedPetBottles,
        loadedAccessories,
        unloadedAccessories
    );


    loadingList.removeWhere((item) => item.productCategory == "Pet Bottles");

    for (var bottle in originalLoadedPetBottles) {
      LoadedClass newItem = LoadedClass(
        productName: bottle['productName'] ?? '',
        productCategory: 'Pet Bottles',
        productId: bottle['productId'] ?? '',
        quantity: bottle['quantity'] ?? 0,
      );

      newItem.controller.text = newItem.quantity.toString();
      loadingList.add(newItem);
    }

    loadingList.removeWhere((item) => item.productCategory == "Accessories");

    for (var accessory in originalLoadedAccessories) {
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


  // Notification Fetch ...........
  List<NotificationModel> notificationList = [];
  Future<void> getNotification() async {
    try {

      notificationList.clear();
     //  get login user routes.........
      List<String> currentUserRoutes = [];
      if (currentStaffDetails != null && currentStaffDetails!.staffRoute != null) {
        currentUserRoutes = List<String>.from(currentStaffDetails!.staffRoute!);
      }

      var notificationsQuery = db.collection("NOTIFICATIONS")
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
            notificationTime = (data["NOTIFICATION_TIME"] as Timestamp).toDate();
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

  List<StockTransferClass> pendingLoadedOnlyList = [];
  List<StockTransferClass> pendingUnloadedOnlyList = [];
  List<StockTransferClass> pendingLoadedAndUnloadedList = [];

  // Lists for Approved transfers.....

  List<StockTransferClass> approvedLoadedOnlyList = [];
  List<StockTransferClass> approvedUnloadedOnlyList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];

  // Function to get both pending and approved transfers
  Future<void> getAllTransfers() async {
    try {
      isLoading = true;
      notifyListeners();

      // Clear all previous data
      pendingLoadedOnlyList.clear();
      pendingUnloadedOnlyList.clear();
      pendingLoadedAndUnloadedList.clear();
      approvedLoadedOnlyList.clear();
      approvedUnloadedOnlyList.clear();
      approvedLoadedAndUnloadedList.clear();

      // Get all transfers (both pending and approved)
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .get();


      if (querySnapshot.docs.isEmpty) {
        print("No transfers found");
        isLoading = false;
        notifyListeners();
        return;
      }

      // Group documents by transferId
      Map<String, List<DocumentSnapshot>> groupedTransfers = {};

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final transferId = data['TRANSFER_ID'] ?? '';

        if (!groupedTransfers.containsKey(transferId)) {
          groupedTransfers[transferId] = [];
        }

        groupedTransfers[transferId]!.add(doc);
      }

      // Process each group of transfers
      groupedTransfers.forEach((transferId, documents) {
        if (documents.length == 1) {
          // Single document - either loaded only or unloaded only
          final doc = documents[0];
          final data = doc.data() as Map<String, dynamic>;
          final transferType = data['TRANSFER_TYPE'] ?? '';
          final transferStatus = data['TRANSFER_STATUS'] ?? '';

          final transferModel = _createTransferModel(doc);

          if (transferStatus.trim() == "Pending") {
            // Add to pending lists
            if (transferType == "LOADED") {
              pendingLoadedOnlyList.add(transferModel);
            } else if (transferType == "UNLOADED") {
              pendingUnloadedOnlyList.add(transferModel);
            }
          } else if (transferStatus.trim() == "Approved") {
            // Add to approved lists
            if (transferType == "LOADED") {
              approvedLoadedOnlyList.add(transferModel);
            } else if (transferType == "UNLOADED") {
              approvedUnloadedOnlyList.add(transferModel);
            }
          }
        } else if (documents.length >= 2) {
          // Multiple documents for the same transfer - find loaded and unloaded
          DocumentSnapshot? loadedDoc;
          DocumentSnapshot? unloadedDoc;
          String? transferStatus;

          for (var doc in documents) {
            final data = doc.data() as Map<String, dynamic>;
            final transferType = data['TRANSFER_TYPE'] ?? '';

            // Get the transfer status from any document since they should be the same
            transferStatus = data['TRANSFER_STATUS'];

            if (transferType == "LOADED") {
              loadedDoc = doc;
            } else if (transferType == "UNLOADED") {
              unloadedDoc = doc;
            }
          }

          if (loadedDoc != null && unloadedDoc != null) {
            // Create a combined model
            final combinedModel = _createCombinedTransferModel(loadedDoc, unloadedDoc);

            // Add to appropriate list based on status
            if (transferStatus?.trim() == "Pending") {
              pendingLoadedAndUnloadedList.add(combinedModel);
            } else if (transferStatus?.trim() == "Approved") {
              approvedLoadedAndUnloadedList.add(combinedModel);
            }
          }
        }
      });

      isLoading = false;
      notifyListeners();
    } catch (e, stackTrace) {
      print("Error fetching transfers: $e");
      print("Stack trace: $stackTrace");
      isLoading = false;
      notifyListeners();
    }
  }

  StockTransferClass _createTransferModel(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return StockTransferClass(
      executiveName: data['EXECUTIVE_NAME'],
      routeNumber: data['ROUTE_NUMBER'],
      regionName: data['REGION_NAME'],
      regionId: data['REGION_ID'],
      transferType: data['TRANSFER_TYPE'],
      transferId: data['TRANSFER_ID'],
      id: data['ID'],
      fiveGallonBottle: data['TRANSFER_TYPE'] == 'LOADED' ? data['LOADED_FIVE_GALLON_BOTTLE'] : null,
      emptyFiveGallonBottle: data['TRANSFER_TYPE'] == 'LOADED' ? data['EMPTY_FIVE_GALLON_BOTTLE'] : null,
      unloadedFiveGallonBottle: data['TRANSFER_TYPE'] == 'UNLOADED' ? data['LOADED_FIVE_GALLON_BOTTLE'] : null,
      unloadedEmptyFiveGallonBottle: data['TRANSFER_TYPE'] == 'UNLOADED' ? data['EMPTY_FIVE_GALLON_BOTTLE'] : null,
      otherProducts: data['OTHER_PRODUCTS'], // Pass as is, handle in UI
      addedBy: data['ADDED_BY'],
      addedByType: data['ADDED_BY_TYPE'],
      addedDate: data['ADDED_DATE'],
      transferTo: data['TRANSFER_TO'],
      transferStatus: data['TRANSFER_STATUS']?.trim(), // Trim whitespace
      approvedDate: data['APPROVED_DATE'],
      approvedBy: data['APPROVED_BY'],
      approvedUserType: data['APPROVED_USER_TYPE'],
    );
  }

  StockTransferClass _createCombinedTransferModel(DocumentSnapshot loadedDoc, DocumentSnapshot unloadedDoc) {
    final loadedData = loadedDoc.data() as Map<String, dynamic>;
    final unloadedData = unloadedDoc.data() as Map<String, dynamic>;

    // Use data from loaded doc for most fields
    return StockTransferClass(
      executiveName: loadedData['EXECUTIVE_NAME'],
      routeNumber: loadedData['ROUTE_NUMBER'],
      regionName: loadedData['REGION_NAME'],
      regionId: loadedData['REGION_ID'],
      transferId: loadedData['TRANSFER_ID'],
      id: loadedData['ID'],
      // Include both loaded and unloaded data
      fiveGallonBottle: loadedData['LOADED_FIVE_GALLON_BOTTLE'],
      emptyFiveGallonBottle: loadedData['EMPTY_FIVE_GALLON_BOTTLE'],
      unloadedFiveGallonBottle: unloadedData['LOADED_FIVE_GALLON_BOTTLE'],
      unloadedEmptyFiveGallonBottle: unloadedData['EMPTY_FIVE_GALLON_BOTTLE'],
      // For otherProducts, store both loaded and unloaded data
      otherProducts: {
        'loaded': loadedData['OTHER_PRODUCTS'],
        'unloaded': unloadedData['OTHER_PRODUCTS']
      },
      addedBy: loadedData['ADDED_BY'],
      addedByType: loadedData['ADDED_BY_TYPE'],
      addedDate: loadedData['ADDED_DATE'],
      transferTo: loadedData['TRANSFER_TO'],
      transferStatus: loadedData['TRANSFER_STATUS']?.trim(), // Trim whitespace
      approvedDate: loadedData['APPROVED_DATE'],
      approvedBy: loadedData['APPROVED_BY'],
      approvedUserType: loadedData['APPROVED_USER_TYPE'],
    );
  }


// controllers ........
  TextEditingController loadingFiveGallonBottleController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController = TextEditingController();



// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();


}