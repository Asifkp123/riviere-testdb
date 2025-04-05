import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Sales Executive/views/navBar/bottomNavigation_Widget.dart';
import '../modals/class.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'authProviderForStoreOperator.dart';

class DbProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  DbProviderForStoreOperator() {
    fetchSalesExecutives();
    getAssignedRoutesForReport();
    getRoutes();
    getAllProducts();
    getAllStaffDetails();
    getPendingData();
    getAllProductsNameForReport();
    reloadStockTransferDataLists();
    getTransferReport();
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
            .map(
                (doc) => (doc.data() as Map<String, dynamic>)["ROUTE_NO"] ?? '')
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

      var productData = await db.collection("PRODUCTS").get();

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();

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

        loadingList.add(loadedProduct);
        unloadedList.add(unloadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer ഡാറ്റ പുനഃലോഡ് ചെയ്യുന്നതിൽ പിഴവ്: $error");
    }
  }

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];

  Future<void> getAllProducts() async {
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      fiveGallonList.clear();
      loadingList.clear();
      unloadedList.clear();
      var productData = await db.collection("PRODUCTS").get();
      print("Total Products: ${productData.docs.length}");

      // Check if there are any documents
      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          // Convert document to map....
          Map<String, dynamic> productMap = doc.data();

          // add loadedList inside all product......

          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);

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
              fiveGallonList.add(fiveGallonProduct);

              break;
          }
        }
      }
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

  // Add StockTransfer................

  void addStockTransfer() async {
    // Generate unique IDs for documents
    String loadedDocId = DateTime.now()
        .add(Duration(milliseconds: 1))
        .millisecondsSinceEpoch
        .toString();
    String unloadedDocId = DateTime.now()
        .add(Duration(milliseconds: 2))
        .millisecondsSinceEpoch
        .toString();
    String commonId = DateTime.now()
        .add(Duration(milliseconds: 3))
        .millisecondsSinceEpoch
        .toString();

    // Parse input values
    int loadedBottles =
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    int loadedEmptyBottles =
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
    int unloadedBottles =
        int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
    int unloadedEmptyBottles =
        int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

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

    // Handle loaded products
    if (loadedProductsWithQuantity.isNotEmpty ||
        loadedBottles > 0 ||
        loadedEmptyBottles > 0) {
      await _processLoadedItems(
          loadedProductsWithQuantity,
          loadedBottles,
          loadedEmptyBottles,
          commonId,
          loadedDocId,
          unloadedProductsWithQuantity.isNotEmpty);
    }

    // Handle unloaded products
    if (unloadedProductsWithQuantity.isNotEmpty ||
        unloadedBottles > 0 ||
        unloadedEmptyBottles > 0) {
      await _processUnloadedItems(
          unloadedProductsWithQuantity,
          unloadedBottles,
          unloadedEmptyBottles,
          commonId,
          unloadedDocId,
          loadedProductsWithQuantity.isNotEmpty);
    }

    // Refresh data and clear controllers
    getPendingData();
    _clearControllers();
    notifyListeners();
  }

// Helper method to update product stock
  Future<void> _updateStock(String stockCollectionPath, String productId,
      int quantityChange, Map<String, dynamic> productData) async {
    DocumentSnapshot productDoc =
        await db.collection(stockCollectionPath).doc(productId).get();

    if (productDoc.exists) {
      int currentStock = productDoc.get("STOCK") ?? 0;
      int newStock = currentStock + quantityChange;

      await db
          .collection(stockCollectionPath)
          .doc(productId)
          .update({"STOCK": newStock});

      print("Stock updated from $currentStock to $newStock");
    } else if (quantityChange > 0) {
      // Only create new entries when adding stock
      await db.collection(stockCollectionPath).doc(productId).set({
        "STOCK": quantityChange,
        "PRODUCT_NAME": productData["productName"],
        "PRODUCT_CATEGORY": productData["productCategory"]
      });
    }
  }

// Helper method to update bottle stock
  Future<void> _updateBottleStock(String stockDocId, int quantityChange) async {
    DocumentSnapshot docSnapshot =
        await db.collection("STOCKS").doc(stockDocId).get();
    int currentFilled = docSnapshot.get("FILLED_FIVE_GALLON_BOTTLE_STOCK") ?? 0;
    int newFilled = currentFilled + quantityChange;

    await db.collection("STOCKS").doc(stockDocId).update({
      "FILLED_FIVE_GALLON_BOTTLE_STOCK": newFilled,
      "LAST_UPDATED": DateTime.now(),
    });
  }

// Process loaded items
  Future<void> _processLoadedItems(
      List<LoadedClass> loadedProducts,
      int loadedBottles,
      int loadedEmptyBottles,
      String commonId,
      String loadedDocId,
      bool hasUnloadedProducts) async {
    List<Map<String, dynamic>> loadedProductsData = [];

    // Process each loaded product
    for (var product in loadedProducts) {
      int quantityToTransfer = int.parse(product.controller.text);

      loadedProductsData.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferType': 'LOADED',
        'transferId': hasUnloadedProducts ? commonId : loadedDocId,
      });

      // Get stock document IDs
      String productionUnitDocId =
          await _getStockDocId("STOCKS", "UNIT_NAME", "Production Unit DXB");
      String warehouseDocId = await _getStockDocId(
          "STOCKS", "TYPE", "WAREHOUSE",
          additionalField: "UNIT_NAME", additionalValue: "Production Unit DXB");
      String recipientDocId;

      if (staffType != "Sales Executive") {
        recipientDocId = await _getStockDocId("STOCKS", "TYPE", "Route",
            additionalField: "TYPE_NAME", additionalValue: selectedRoute);
      } else {
        recipientDocId = await _getStockDocId(
            "STOCKS", "TYPE", "Sales Executive",
            additionalField: "TYPE_NAME",
            additionalValue: selectedExecutiveDetails?.staffName ?? "");
      }

      // Update stock in all locations
      if (productionUnitDocId.isNotEmpty) {
        await _updateStock("STOCKS/$productionUnitDocId/PRODUCTS",
            product.productId, -quantityToTransfer, {
          "productName": product.productName,
          "productCategory": product.productCategory
        });
      }

      if (warehouseDocId.isNotEmpty) {
        await _updateStock("STOCKS/$warehouseDocId/PRODUCTS", product.productId,
            -quantityToTransfer, {
          "productName": product.productName,
          "productCategory": product.productCategory
        });
      }

      if (recipientDocId.isNotEmpty) {
        await _updateStock("STOCKS/$recipientDocId/PRODUCTS", product.productId,
            quantityToTransfer, {
          "productName": product.productName,
          "productCategory": product.productCategory
        });
      }

      // Update inventory documents for loaded products - THIS IS THE FIX
      await _updateInventoryDocumentsForLoaded(product, quantityToTransfer);
    }

    // Handle loaded bottles
    if (loadedBottles > 0) {
      String productionUnitDocId =
          await _getStockDocId("STOCKS", "UNIT_NAME", "Production Unit DXB");
      String warehouseDocId = await _getStockDocId(
          "STOCKS", "TYPE", "WAREHOUSE",
          additionalField: "UNIT_NAME", additionalValue: "Production Unit DXB");
      String recipientDocId;

      if (staffType != "Sales Executive") {
        recipientDocId = await _getStockDocId("STOCKS", "TYPE", "Route",
            additionalField: "TYPE_NAME", additionalValue: selectedRoute);
      } else {
        recipientDocId = await _getStockDocId(
            "STOCKS", "TYPE", "Sales Executive",
            additionalField: "TYPE_NAME",
            additionalValue: selectedExecutiveDetails?.staffName ?? "");
      }

      // Update bottle stocks
      if (productionUnitDocId.isNotEmpty)
        await _updateBottleStock(productionUnitDocId, -loadedBottles);
      if (warehouseDocId.isNotEmpty)
        await _updateBottleStock(warehouseDocId, -loadedBottles);
      if (recipientDocId.isNotEmpty)
        await _updateBottleStock(recipientDocId, loadedBottles);
    }

    // Create transfer document
    await _createTransferDocument(
        "LOADED",
        hasUnloadedProducts ? commonId : loadedDocId,
        loadedDocId,
        loadedBottles,
        loadedEmptyBottles,
        loadedProductsData);
  }

// Process unloaded items
  Future<void> _processUnloadedItems(
      List<UnloadedClass> unloadedProducts,
      int unloadedBottles,
      int unloadedEmptyBottles,
      String commonId,
      String unloadedDocId,
      bool hasLoadedProducts) async {
    List<Map<String, dynamic>> unloadedProductsData = [];

    // Process each unloaded product
    for (var product in unloadedProducts) {
      int quantityToTransfer = int.parse(product.controller.text);

      unloadedProductsData.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferType': 'UNLOADED',
        'transferId': hasLoadedProducts ? commonId : unloadedDocId,
      });

      // Get stock document IDs
      String productionUnitDocId =
          await _getStockDocId("STOCKS", "UNIT_NAME", "Production Unit DXB");
      String warehouseDocId = await _getStockDocId(
          "STOCKS", "TYPE", "WAREHOUSE",
          additionalField: "UNIT_NAME", additionalValue: "Production Unit DXB");
      String sourceDocId;

      if (staffType != "Sales Executive") {
        sourceDocId = await _getStockDocId("STOCKS", "TYPE", "Route",
            additionalField: "TYPE_NAME", additionalValue: selectedRoute);
      } else {
        sourceDocId = await _getStockDocId("STOCKS", "TYPE", "Sales Executive",
            additionalField: "TYPE_NAME",
            additionalValue: selectedExecutiveDetails?.staffName ?? "");
      }

      // Update stock in all locations
      if (sourceDocId.isNotEmpty) {
        await _updateStock("STOCKS/$sourceDocId/PRODUCTS", product.productId,
            -quantityToTransfer, {});
      }

      if (productionUnitDocId.isNotEmpty) {
        await _updateStock("STOCKS/$productionUnitDocId/PRODUCTS",
            product.productId, quantityToTransfer, {
          "productName": product.productName,
          "productCategory": product.productCategory
        });
      }

      if (warehouseDocId.isNotEmpty) {
        await _updateStock("STOCKS/$warehouseDocId/PRODUCTS", product.productId,
            quantityToTransfer, {
          "productName": product.productName,
          "productCategory": product.productCategory
        });
      }

      // Update inventory documents
      await _updateInventoryDocuments(product, quantityToTransfer);
    }

    // Handle unloaded bottles
    if (unloadedBottles > 0) {
      String productionUnitDocId =
          await _getStockDocId("STOCKS", "UNIT_NAME", "Production Unit DXB");
      String warehouseDocId = await _getStockDocId(
          "STOCKS", "TYPE", "WAREHOUSE",
          additionalField: "UNIT_NAME", additionalValue: "Production Unit DXB");
      String sourceDocId;

      if (staffType != "Sales Executive") {
        sourceDocId = await _getStockDocId("STOCKS", "TYPE", "Route",
            additionalField: "TYPE_NAME", additionalValue: selectedRoute);
      } else {
        sourceDocId = await _getStockDocId("STOCKS", "TYPE", "Sales Executive",
            additionalField: "TYPE_NAME",
            additionalValue: selectedExecutiveDetails?.staffName ?? "");
      }

      // Update bottle stocks
      if (sourceDocId.isNotEmpty)
        await _updateBottleStock(sourceDocId, -unloadedBottles);
      if (productionUnitDocId.isNotEmpty)
        await _updateBottleStock(productionUnitDocId, unloadedBottles);
      if (warehouseDocId.isNotEmpty)
        await _updateBottleStock(warehouseDocId, unloadedBottles);
    }

    // Create transfer document
    await _createTransferDocument(
        "UNLOADED",
        hasLoadedProducts ? commonId : unloadedDocId,
        unloadedDocId,
        unloadedBottles,
        unloadedEmptyBottles,
        unloadedProductsData);
  }

// Helper to get stock document ID
  Future<String> _getStockDocId(String collection, String field, String value,
      {String? additionalField, String? additionalValue}) async {
    QuerySnapshot querySnapshot =
        await db.collection(collection).where(field, isEqualTo: value).get();

    if (additionalField != null && additionalValue != null) {
      querySnapshot = await db
          .collection(collection)
          .where(field, isEqualTo: value)
          .where(additionalField, isEqualTo: additionalValue)
          .get();
    }

    return querySnapshot.docs.isNotEmpty ? querySnapshot.docs.first.id : "";
  }

// Update inventory documents for unloaded products
  Future<void> _updateInventoryDocuments(
      UnloadedClass product, int quantityToTransfer) async {
    QuerySnapshot inventoryQuery = await db
        .collection("STOCK_TRANSFER")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
        .get();

    if (inventoryQuery.docs.isNotEmpty) {
      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> otherProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];
      int productIndex = otherProducts
          .indexWhere((item) => item['productId'] == product.productId);

      if (productIndex >= 0) {
        // Update existing product
        Map<String, dynamic> productData = otherProducts[productIndex];
        int currentQuantity = productData['quantity'] ?? 0;
        int newQuantity = currentQuantity + quantityToTransfer;

        List<dynamic> updatedProducts = List.from(otherProducts);
        updatedProducts[productIndex] = {
          ...productData,
          'quantity': newQuantity
        };

        await db
            .collection("STOCK_TRANSFER")
            .doc(inventoryDoc.id)
            .update({"OTHER_PRODUCTS": updatedProducts});
      } else {
        // Add new product to inventory
        List<dynamic> updatedProducts = List.from(otherProducts);
        updatedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer
        });

        await db
            .collection("STOCK_TRANSFER")
            .doc(inventoryDoc.id)
            .update({"OTHER_PRODUCTS": updatedProducts});
      }
    }
  }

// NEW FUNCTION: Update inventory documents for loaded products
  Future<void> _updateInventoryDocumentsForLoaded(
      LoadedClass product, int quantityToTransfer) async {
    QuerySnapshot inventoryQuery = await db
        .collection("STOCK_TRANSFER")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
        .get();

    if (inventoryQuery.docs.isNotEmpty) {
      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> otherProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];
      int productIndex = otherProducts
          .indexWhere((item) => item['productId'] == product.productId);

      if (productIndex >= 0) {
        // Update existing product
        Map<String, dynamic> productData = otherProducts[productIndex];
        int currentQuantity = productData['quantity'] ?? 0;
        int newQuantity = currentQuantity -
            quantityToTransfer; // Subtract for loaded products

        List<dynamic> updatedProducts = List.from(otherProducts);
        updatedProducts[productIndex] = {
          ...productData,
          'quantity': newQuantity
        };

        await db
            .collection("STOCK_TRANSFER")
            .doc(inventoryDoc.id)
            .update({"OTHER_PRODUCTS": updatedProducts});
      }
    }
  }

// Create transfer document
  Future<void> _createTransferDocument(
      String transferType,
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

  void showOutOfStockSnackBar(
      BuildContext context, String productName, int availableStock) {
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

      // loadingList.clear();
      // unloadedList.clear();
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

      var querySnapshot = await db
          .collection("STOCK_TRANSFER")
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
          int unloadedFiveGallon =
              int.tryParse(docData["FILLED_FIVE_GALLON_BOTTLE"].toString()) ??
                  0;
          int unloadedEmptyFiveGallon =
              int.tryParse(docData["EMPTY_FIVE_GALLON_BOTTLE"].toString()) ?? 0;

          totalFiveGallon -= unloadedFiveGallon;
          totalEmptyFiveGallon -= unloadedEmptyFiveGallon;

          // Track total unloaded quantities (for reference)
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
          print(
              "Found ${querySnapshot.docs.length} documents with TRANSFER_ID: $transferId");

          for (DocumentSnapshot doc in querySnapshot.docs) {
            print(
                "Updating document ID: ${doc.id} with TRANSFER_ID: $transferId");
            batch
                .update(doc.reference, {"TRANSFER_STATUS": "Approval Pending"});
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
          "Found ${querySnapshot.docs.length} documents for route: $routeNumber");

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (DocumentSnapshot doc in querySnapshot.docs) {
        print("Updating document ID: ${doc.id} for route: $routeNumber");
        batch.update(doc.reference, {"TRANSFER_STATUS": "Approval Pending"});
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

      var querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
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

          totalFiveGallon -= unloadedFiveGallon;
          totalEmptyFiveGallon -= unloadedEmptyFiveGallon;

          // Track total unloaded quantities (for reference)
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
                  // FIXED: Add unloaded quantities for PET bottles (using positive values)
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
                    // FIXED: If product exists, add its quantity instead of subtracting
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
                  // FIXED: Add unloaded quantities for accessories (using positive values)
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
                    // FIXED: If product exists, add its quantity instead of subtracting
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

      // Calculate balances for accessories
      accessoriesLoaded.forEach((productName, loadedQuantity) {
        int unloadedQuantity = accessoriesUnloaded[productName] ?? 0;
        int balance = loadedQuantity - unloadedQuantity;

        if (balance > 0) {
          // Find product ID from one of the loaded items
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

      // Set stock transfer data with totals
      _stockTransferDataForRoute = StockTransferClass(
        fiveGallonBottle: totalFiveGallon,
        emptyFiveGallonBottle: totalEmptyFiveGallon,
        unloadedFiveGallonBottle: totalUnloadedFiveGallon,
        unloadedEmptyFiveGallonBottle: totalUnloadedEmptyFiveGallon,
      );

      // Store original data for reference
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

      // Set view mode based on available data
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

      print(
          "Pet Bottles Route loading list length: ${petBottlesLoadingListForRoute.length}");
      print(
          "Accessories Route loading list length: ${accessoriesLoadingListForRoute.length}");
      print(
          "Pet Bottles Route unloading list length: ${petBottlesUnloadingListForRoute.length}");
      print(
          "Accessories Route unloading list length: ${accessoriesUnloadingListForRoute.length}");
      print(
          "Pet Bottles Route balance list length: ${petBottlesBalanceListUIForRoute.length}");
      print(
          "Accessories Route balance list length: ${accessoriesBalanceListUIForRoute.length}");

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
        (a, b) => (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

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
    List<Map<String, dynamic>> remainingPetBottles =
        calculateProductRemaining(loadedPetBottles, unloadedPetBottles);

    // 3. Calculate accessories remaining quantities
    List<Map<String, dynamic>> remainingAccessories =
        calculateProductRemaining(loadedAccessories, unloadedAccessories);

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

  set assignedRoutes(List<String> newRoutes) {
    if (currentStaffDetails != null) {
      currentStaffDetails!.staffRoute = newRoutes;
    }
  }

  // home screen route salseExecutive status count fetch.....

  Future<Map<String, int>> getStatusCounts(String region) async {
    List<StaffDetailsClass> executives = regionSalesExecutives[region] ?? [];

    Map<String, int> statusCounts = {
      'Total Routes': executives.length,
      'Closed': 0,
      'Pending': 0,
      'Approval Pending': 0
    };

    // Fetch status for each executive from Firestore
    for (var executive in executives) {
      String status = await _fetchExecutiveStatus(executive.staffName);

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
      print("Error fetching status for $routeName: $e");
      return "Pending";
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

        print(
            "Found ${salesExecSnapshot.docs.length} executives for region $region");

        List<StaffDetailsClass> salesExecs = [];

        for (var doc in salesExecSnapshot.docs) {
          Map<String, dynamic> data = doc.data();

          salesExecs.add(StaffDetailsClass(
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
            // Fixed
            getStringList(data['STAFF_ROUTE_ID']),
            // Fixed
            data['ACTIVE_CUSTOMER'] ?? 'NO',
          ));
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
    final authValue =
        Provider.of<AuthProviderForStoreOperator>(context, listen: false);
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

        callNextReplacement(
            NavBar_storeOparator(
              addedByName: "",
              addedById: "",
              addedByPhone: "",
            ),
            context);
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
  List<TransferModel> loadedAndUnloadedList = [];

  Future<void> getPendingData() async {
    // Clear previous data
    loadedOnlyPendingList.clear();
    unloadedOnlyPendingList.clear();
    loadedAndUnloadedList.clear();

    // Temporary maps to help identify pairs
    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    // Get all transfer documents
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Pending")
        .where("ADDED_BY_TYPE",
            whereIn: ["Store Operator", "Store Manager"]).get();

    for (var doc in snapshot.docs) {
      TransferModel transfer =
          TransferModel.fromJson(doc.data() as Map<String, dynamic>);

      if (transfer.transferType == "LOADED") {
        if (unloadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedList.add(transfer);
          loadedAndUnloadedList.add(unloadedItems[transfer.transferId]!);

          unloadedItems.remove(transfer.transferId);
        } else {
          loadedItems[transfer.transferId!] = transfer;
        }
      } else if (transfer.transferType == "UNLOADED") {
        if (loadedItems.containsKey(transfer.transferId)) {
          loadedAndUnloadedList.add(loadedItems[transfer.transferId]!);
          loadedAndUnloadedList.add(transfer);

          loadedItems.remove(transfer.transferId);
        } else {
          unloadedItems[transfer.transferId!] = transfer;
        }
      }
    }

    loadedOnlyPendingList.addAll(loadedItems.values);

    unloadedOnlyPendingList.addAll(unloadedItems.values);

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

  List<String> assignedRoutesForReport = ['Sales Executive', 'Routes'];
  String selectedOptionForReport = 'Routes';

  void selectTypeReport(String route) {
    selectedOptionForReport = route;
    selected = '';
    notifyListeners();
  }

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

  Future<void> getTransferReport() async {
    try {
      print("Starting to fetch transfer report");
      isLoadinggg = true;
      errorMessage = '';
      notifyListeners();

      List<ReportClass> reportList = [];

      // Reference to Firestore
      final db = FirebaseFirestore.instance;

      // Get all documents from STOCK_TRANSFER collection
      QuerySnapshot transferSnapshot =
          await db.collection("STOCK_TRANSFER").get();
      print("Retrieved ${transferSnapshot.docs.length} total documents");

      // Print selected executive for debugging
      print("Selected sales executive: $selectedExecutive");
      print("Selected option for report: $selectedOptionForReport");

      // Filter documents manually based on date
      List<QueryDocumentSnapshot> filteredDocs = transferSnapshot.docs;

      // Apply date filters if available
      if (fromDate != null && toDate != null) {
        // Create proper beginning of day timestamp for fromDate
        DateTime fromDateTime =
            DateTime(fromDate!.year, fromDate!.month, fromDate!.day, 0, 0, 0);

        // Create proper end of day timestamp for toDate
        DateTime toDateTime =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);

        print(
            "Filtering date range - From: ${fromDateTime.toString()} To: ${toDateTime.toString()}");

        // Filter documents manually - FIXED DATE COMPARISON LOGIC
        filteredDocs = transferSnapshot.docs.where((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          // Debug print to see what data we're working with
          print(
              "Checking document: ${doc.id}, ADDED_DATE: ${data['ADDED_DATE']}");

          DateTime? docDate = _getDocumentDate(data);

          if (docDate == null) {
            print(
                "Skipping document with invalid date format: ${data['ADDED_DATE']}");
            return false;
          }

          // Debug print date comparison
          print("Document date: ${docDate.toString()}");
          print(
              "Is after fromDate: ${docDate.isAfter(fromDateTime) || docDate.isAtSameMomentAs(fromDateTime)}");
          print(
              "Is before toDate: ${docDate.isBefore(toDateTime) || docDate.isAtSameMomentAs(toDateTime)}");

          // IMPORTANT FIX: Check both date and time, not just the date part
          bool isInRange = (docDate.isAfter(fromDateTime) ||
                  docDate.isAtSameMomentAs(fromDateTime)) &&
              (docDate.isBefore(toDateTime) ||
                  docDate.isAtSameMomentAs(toDateTime));

          if (isInRange) {
            print("✅ Document IN range - Date: ${docDate.toString()}");
          } else {
            print("❌ Document OUT of range - Date: ${docDate.toString()}");
          }

          return isInRange;
        }).toList();

        print("After date filtering: ${filteredDocs.length} documents remain");
      }

      // Process all filtered transfer data
      for (var doc in filteredDocs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Debug log to see all data coming in
        print("Processing document: ${doc.id}");
        print("TRANSFER_TO: ${data['TRANSFER_TO']}");
        print("SALES_EXECUTIVE_NAME: ${data['SALES_EXECUTIVE_NAME']}");

        // Get document date - ENSURE THIS RETURNS PROPER DATE
        DateTime? docDate = _getDocumentDate(data);
        if (docDate == null) {
          print(
              "Skipping document with invalid date format: ${data['ADDED_DATE']}");
          continue;
        }

        // Get TRANSFER_TO value and standardize it to remove case sensitivity
        String transferTo = (data['TRANSFER_TO'] ?? '').trim().toLowerCase();

        // Apply Sales Executive filter if needed
        if (selectedOptionForReport == 'Sales Executive') {
          // Check if this is not a Sales Executive transfer
          if (!transferTo.contains('sales executive')) {
            print("Skipping - not a Sales Executive transfer: $transferTo");
            continue;
          }

          // If a specific executive is selected, filter by that executive - CASE INSENSITIVE
          if (selectedExecutive.isNotEmpty) {
            String docExecutiveName =
                (data['SALES_EXECUTIVE_NAME'] ?? '').trim();

            // Debug print to see the comparison
            print(
                "Comparing executive: '$docExecutiveName' with selected: '$selectedExecutive'");

            // Convert both to lowercase for case-insensitive comparison
            if (docExecutiveName.toLowerCase() !=
                selectedExecutive.toLowerCase()) {
              print(
                  "Skipping - executive doesn't match: $docExecutiveName != $selectedExecutive");
              continue;
            } else {
              print("MATCH FOUND for executive: $docExecutiveName");
            }
          }
        } else if (selectedOptionForReport == 'Routes') {
          // For Routes option
          if (!transferTo.contains('route')) {
            print("Skipping - not a Route transfer: $transferTo");
            continue;
          }

          // Apply route number filter if one is selected
          if (selectedForStock.isNotEmpty &&
              data['ROUTE_NUMBER'] != selectedForStock) {
            print(
                "Skipping - route doesn't match: ${data['ROUTE_NUMBER']} != $selectedForStock");
            continue;
          }
        }

        // Apply product filter if a product is selected
        String productFilter = productController.text.trim();
        bool shouldIncludeRecord = false;

        // Empty filter or "Filled Five Gallon Bottle" filter
        if (productFilter.isEmpty ||
            productFilter == "Filled Five Gallon Bottle") {
          shouldIncludeRecord = true;
        }
        // Other product filter
        else {
          if (data.containsKey('OTHER_PRODUCTS') &&
              data['OTHER_PRODUCTS'] is List) {
            List<dynamic> otherProducts = data['OTHER_PRODUCTS'];
            for (var product in otherProducts) {
              if (product is Map<String, dynamic>) {
                String productName = (product['productName'] ?? '').trim();
                print(
                    "Comparing product: '$productName' with filter: '$productFilter'");
                if (productName.toLowerCase() == productFilter.toLowerCase()) {
                  shouldIncludeRecord = true;
                  break;
                }
              }
            }
          }
        }

        if (!shouldIncludeRecord) {
          print("Skipping - product filter doesn't match");
          continue;
        }

        // Format date and time
        String formattedDate =
            "${docDate.day}/${docDate.month}/${docDate.year}";
        String formattedTime =
            "${docDate.hour.toString().padLeft(2, '0')}:${docDate.minute.toString().padLeft(2, '0')} ${docDate.hour >= 12 ? 'PM' : 'AM'}";

        // Get transfer type
        String transferType = data['TRANSFER_TYPE'] ?? '';

        // Determine route and sales executive based on TRANSFER_TO
        String route = '';
        String salesExecutiveName = '';

        if (transferTo.contains('route')) {
          route = data['ROUTE_NUMBER'] ?? '';
        } else if (transferTo.contains('sales executive')) {
          salesExecutiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
        }

        // For Filled Five Gallon Bottle or default product
        if (productFilter.isEmpty ||
            productFilter == "Filled Five Gallon Bottle") {
          int loadedBottles = 0;
          int unloadedBottles = 0;

          if (transferType == "LOADED") {
            loadedBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          } else if (transferType == "UNLOADED") {
            unloadedBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          }

          // Create ReportClass object and add to list
          reportList.add(ReportClass(
            date: formattedDate,
            time: formattedTime,
            route: route,
            salesExecutiveName: salesExecutiveName,
            loaded: loadedBottles,
            unloaded: unloadedBottles,
            transferType: transferType,
            id: data['ID'] ?? data['TRANSFER_ID'] ?? '',
            otherProducts: _processOtherProductss(data),
          ));
        }

        // Process other products if available
        if (data.containsKey('OTHER_PRODUCTS') &&
            data['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = (product['productName'] ?? '').trim();
              int quantity = product['quantity'] ?? 0;
              String category = product['productCategory'] ?? '';

              // Skip if filtering by product and this isn't the selected product
              if (productFilter.isNotEmpty &&
                  productFilter != "Filled Five Gallon Bottle" &&
                  productName.toLowerCase() != productFilter.toLowerCase()) {
                continue;
              }

              reportList.add(ReportClass(
                date: formattedDate,
                time: formattedTime,
                route: route, // Use the same route from parent transfer
                salesExecutiveName: salesExecutiveName,
                loaded: transferType == "LOADED" ? quantity : 0,
                unloaded: transferType == "UNLOADED" ? quantity : 0,
                transferType: transferType,
                id: data['ID'] ?? data['TRANSFER_ID'] ?? '',
                productName: productName,
                productCategory: category,
                isSubProduct: true,
              ));
            }
          }
        }
      }

      print("Processed ${reportList.length} reports after all filtering");

      // Convert reportList to table rows format
      List<List<String>> rows = [];
      int totalLoaded = 0;
      int totalUnloaded = 0;

      // Create table rows based on the selected option
      for (var report in reportList) {
        List<String> row = [];

        // Common fields
        row.add(report.date);
        row.add(report.time);

        // Add the appropriate field based on the selected option
        if (selectedOptionForReport == 'Sales Executive') {
          row.add(report.salesExecutiveName); // SalesExecutive column
        } else {
          row.add(report.route); // Route column
        }

        // Add the loaded and unloaded values
        row.add(report.loaded.toString());
        row.add(report.unloaded.toString());

        rows.add(row);

        totalLoaded += report.loaded;
        totalUnloaded += report.unloaded;
      }

      // Add total row with the correct number of cells to match the columns
      List<String> totalRow = ['Total', ''];
      totalRow.add(''); // Empty cell for Route or SalesExecutive column
      totalRow.add(totalLoaded.toString());
      totalRow.add(totalUnloaded.toString());
      rows.add(totalRow);

      tableData = rows;
      isLoadinggg = false;
      notifyListeners();

      // Debug info
      print("Final table data rows: ${tableData.length}");
    } catch (e) {
      print("Error fetching stock transfer data: $e");
      tableData = [];
      isLoadinggg = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }

// Helper function to extract date from document data regardless of format
  DateTime? _getDocumentDate(Map<String, dynamic> data) {
    // FIXED: Better date handling logic with more checks
    try {
      if (data['ADDED_DATE'] is Timestamp) {
        // Handle Firebase Timestamp
        return (data['ADDED_DATE'] as Timestamp).toDate();
      } else if (data['ADDED_DATE'] is String) {
        // Handle string date format
        DateTime? parsedDate = _parseDateString(data['ADDED_DATE'] as String);
        if (parsedDate != null) {
          print(
              "Successfully parsed string date: ${data['ADDED_DATE']} → ${parsedDate.toString()}");
        }
        return parsedDate;
      } else {
        print("Unknown ADDED_DATE format: ${data['ADDED_DATE']}");
        return null;
      }
    } catch (e) {
      print("Error processing document date: $e");
      return null;
    }
  }

// Helper function to parse date string in various formats
  DateTime? _parseDateString(String dateStr) {
    // Try standard ISO format first
    try {
      return DateTime.parse(dateStr);
    } catch (_) {
      print("Could not parse as ISO format: $dateStr");
    }

    // For format like "April 3, 2025 at 7:51:23 PM UTC+5:30"
    try {
      print("Attempting to parse date string: $dateStr");

      // Check if the string contains "at" delimiter
      if (!dateStr.contains(" at ")) {
        print("Date string doesn't contain 'at' delimiter: $dateStr");
        return null;
      }

      List<String> parts = dateStr.split(' at ');
      String datePart = parts[0]; // e.g. "April 3, 2025"
      String timePart = parts[1]; // e.g. "7:51:23 PM UTC+5:30"

      print("Date part: $datePart, Time part: $timePart");

      List<String> monthDayYear = datePart.split(' ');
      if (monthDayYear.length < 3) {
        print("Date part doesn't have month, day, and year: $datePart");
        return null;
      }

      String month = monthDayYear[0];
      String day = monthDayYear[1].replaceAll(',', '');
      String year = monthDayYear[2];

      // Parse time components
      List<String> timeWithAmPm = timePart.split(' ');
      List<String> timeComponents = timeWithAmPm[0].split(':');

      if (timeComponents.length < 3) {
        print(
            "Time part doesn't have hour, minute, and second: ${timeWithAmPm[0]}");
        return null;
      }

      int hour = int.parse(timeComponents[0]);
      int minute = int.parse(timeComponents[1]);
      int second = int.parse(timeComponents[2]);

      // Adjust for AM/PM
      bool isPM = timeWithAmPm.length > 1 &&
          timeWithAmPm[1].toUpperCase().contains('PM');
      bool isAM = timeWithAmPm.length > 1 &&
          timeWithAmPm[1].toUpperCase().contains('AM');

      // Adjust for PM
      if (isPM && hour < 12) {
        hour += 12;
      }
      // Adjust for AM 12
      if (isAM && hour == 12) {
        hour = 0;
      }

      int monthNum = _getMonthNumber(month);
      DateTime result = DateTime(
          int.parse(year), monthNum, int.parse(day), hour, minute, second);
      print("Successfully parsed date string: $dateStr → ${result.toString()}");
      return result;
    } catch (e) {
      print("Error parsing date string: $dateStr - $e");
      print("Stack trace: $e");
    }

    return null;
  }

// Helper function to convert month name to number
  int _getMonthNumber(String month) {
    final months = {
      'January': 1,
      'February': 2,
      'March': 3,
      'April': 4,
      'May': 5,
      'June': 6,
      'July': 7,
      'August': 8,
      'September': 9,
      'October': 10,
      'November': 11,
      'December': 12
    };
    return months[month] ?? 1; // Default to 1 if not found
  }

// Add this function to get the appropriate column headers based on the selected option
  List<String> getTableColumns() {
    List<String> columns = ['Date', 'Time'];

    if (selectedOptionForReport == 'Routes') {
      columns.add('Route');
    } else if (selectedOptionForReport == 'Sales Executive') {
      columns.add('Sales Executive');
    }

    columns.add('Loaded');
    columns.add('Unloaded');

    return columns;
  }

  DateTime? fromDate;
  DateTime? toDate;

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

      // Ensure we have at least one route selected by default
      if (assignedRoutes.isNotEmpty && selected.isEmpty) {
        selected = assignedRoutes.first;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
    }
  }

  List<OtherProduct> _processOtherProductss(Map<String, dynamic> data) {
    List<OtherProduct> products = [];

    if (data.containsKey('OTHER_PRODUCTS') && data['OTHER_PRODUCTS'] is List) {
      List<dynamic> otherProducts = data['OTHER_PRODUCTS'];

      for (var product in otherProducts) {
        if (product is Map<String, dynamic>) {
          products.add(OtherProduct(
            productName: product['productName'] ?? '',
            productCategory: product['productCategory'] ?? '',
            quantity: product['quantity'] ?? 0,
            transferType: data['TRANSFER_TYPE'] ?? '',
          ));
        }
      }
    }

    return products;
  }

  void setSelectedOptionForReport(String option) {
    selectedOptionForReport = option;
    getTransferReport(); // Reload data with new option
    notifyListeners();
  }

// priffrence ...
  Future<bool> loginWithMobile(String mobile) async {
    try {
      // ഫയർബേസിൽ നിന്ന് ഡാറ്റ ലഭിക്കുന്നു
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: mobile)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> userData =
            querySnapshot.docs.first.data() as Map<String, dynamic>;

        // ഉപയോക്താവിന്റെ വിവരങ്ങൾ SharedPreferences-ൽ സേവ് ചെയ്യുന്നു
        await saveUserDataToPrefs(
            userData['staffId'], userData['staffName'], userData['staffPhone']);

        return true;
      }
      return false;
    } catch (e) {
      print('ലോഗിൻ പിശക്: $e');
      return false;
    }
  }

  Future<void> saveUserDataToPrefs(
      String staffId, String staffName, String staffPhone) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // ലോഗിൻ സ്റ്റാറ്റസ് സേവ് ചെയ്യുന്നു
    await prefs.setBool('isLoggedIn', true);

    // ഉപയോക്താവിന്റെ വിവരങ്ങൾ സേവ് ചെയ്യുന്നു
    await prefs.setString('userId', staffId);
    await prefs.setString('userName', staffName);
    await prefs.setString('userPhone', staffPhone);
  }

  // SharedPreferences-ൽ നിന്ന് ഉപയോക്താവിന്റെ വിവരങ്ങൾ എടുക്കുന്ന ഫംഗ്ഷൻ
  Future<Map<String, dynamic>> getUserDataFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return {
      'isLoggedIn': prefs.getBool('isLoggedIn') ?? false,
      'userId': prefs.getString('userId'),
      'userName': prefs.getString('userName'),
      'userPhone': prefs.getString('userPhone'),
    };
  }
}
