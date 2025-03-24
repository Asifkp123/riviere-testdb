import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Sales%20Executive/models/routessModel.dart';

import '../../../Constants/myColors.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Store Operator/modals/class.dart';
import '../modal/modalClass.dart';

class StoreManagerWebProvider with ChangeNotifier {
  StoreManagerWebProvider() {
    getRoutes();
    getAllProducts();
    getProductsForInventory();
    getRegion();
    getStoreManagerApprovalPendingRoute();
    getStoreManagerApprovalPendingExecutive();
    fetchSalesExecutives();
    fetchTransferData();

  }

  final FirebaseFirestore db = FirebaseFirestore.instance;
  String _selectedCategoryyy = "Inventory In";

  String get selectedCategoryy => _selectedCategoryyy;

  void setSelectedCategory(String category) {
    _selectedCategoryyy = category;
    notifyListeners();
  }

  ///tabbar
  String _selectedCategory = "Inventory In";
  String get selectedCategory => _selectedCategory;

  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;

  // Update the selected category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  ///store manager web

  String _selectedtab = "Pending";
  String get selectedTab => _selectedtab;

  int _selectedtabIndex = 0;
  int get selectedTabIndex => _selectedtabIndex;

  void setTab(String category) {
    _selectedtab = category;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _selectedtabIndex = index;
    notifyListeners();
  }

  /// Inventory Management
  String? _selectedUnit;
  final Map<String, TextEditingController> _controllers = {};

  String? get selectedUnit => _selectedUnit;

  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  Map<String, List<Map<String, dynamic>>> get inventoryItems {
    return {
      'Production Unit DXB': [
        {
          'bgColor': greenFFBA,
          'bottleImgPath': 'assets/bottleFilled_Img.png',
          'insideContainerColor': greenFFD9,
          'bottleText':  getFiveGallonProductName(),
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'dxb_five_gallon',
        },
        {
          'bgColor': greenFFBA,
          'bottleImgPath': 'assets/bottleEmpty_Img.png',
          'insideContainerColor': greenFFD9,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'dxb_two_gallon',
        },
      ],
      'Production Unit AUH': [
        {
          'bgColor': greenFFBA,
          'bottleImgPath': 'assets/bottleFilled_Img.png',
          'insideContainerColor': greenFFD9,
          'bottleText':  getFiveGallonProductName(),
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_five_gallon',
        },
        {
          'bgColor': greenFFBA,
          'bottleImgPath': 'assets/bottleEmpty_Img.png',
          'insideContainerColor': greenFFD9,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_two_gallon',
        },
      ],
      'Bottle Manufacturing Unit': [
        {
          'bgColor': greenFFBA,
          'bottleImgPath': 'assets/bottleEmpty_Img.png',
          'insideContainerColor': greenFFD9,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_two_gallon',
        },
      ],
      'Purchase': [],
    };
  }

  /// Inventory Out Management
  String? _selectedOutUnit;
  final Map<String, TextEditingController> _outControllers = {};

  String? get selectedOutUnit => _selectedOutUnit;

  final List<String> outProductionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Scrap",
  ];
  Map<String, List<Map<String, dynamic>>> get outInventoryItems {
    return {
      'Production Unit DXB': [
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/filledGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': 'Filled Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'dxb_five_gallon_out',
        },
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'dxb_two_gallon_out',
        },
      ],
      'Production Unit AUH': [
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/filledGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': getFiveGallonProductName(),
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_five_gallon_out',
        },
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_two_gallon_out',
        },
      ],
      'Bottle Manufacturing Unit': [
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_two_gallon_out',
        },
      ],
      'Scrap': [
        {
          'bgColor': redD0CA,
          'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
          'insideContainerColor': redDFDB,
          'bottleText': 'Empty Five Gallon Bottle',
          'packageImg': 'assets/icons/package-received.png',
          'controllerId': 'auh_two_gallon_out',
        },
      ],
    };
  }

  void _initControllers() {
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _controllers[item['controllerId']] = TextEditingController();
        }
      }
    });

    outInventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _outControllers[item['controllerId']] = TextEditingController();
        }
      }
    });
  }

  TextEditingController? getController(String controllerId) {
    return _controllers[controllerId];
  }

  TextEditingController? getOutController(String controllerId) {
    return _outControllers[controllerId];
  }

  void setSelectedUnit(String? unit) {
    _selectedUnit = unit;
    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  void setSelectedOutUnit(String? unit) {
    _selectedOutUnit = unit;
    _outControllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  @override
  void dispose() {
    _controllers.forEach((_, controller) => controller.dispose());
    _outControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }



  /// filter chip for store manager
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  ///from date to date inventory report

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  void setFromDate(DateTime date) {
    _fromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime date) {
    _toDate = date;
    notifyListeners();
  }

  ///toggle on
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

  final Map<String, TextEditingController> controllers = {};
  // String? _selectedUnit;
  //
  // String? get selectedUnit => _selectedUnit;

  void selectUnit(String? unit) {
    _selectedUnit = unit;
    notifyListeners();
  }

  void clearControllers() {
    controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isclicked = false;
  int visibleContainerCount = 0;

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      paidBottlesFOC--;
      notifyListeners();
    }
  }

  // Temporarily Store Stock Details.. then continue click time pass the data......

  StockTransferClassForStoreManager _stockTransferData =
      StockTransferClassForStoreManager();

  StockTransferClassForStoreManager get stockTransferData => _stockTransferData;

  void updateStockTransferData(StockTransferClassForStoreManager data) {
    _stockTransferData = data;

    notifyListeners();
  }

  /// for StockTransfer.........................................
  ///
  ///   // get Routes.............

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

  // selection staff type..........

  String _staffType = '';

  String get staffType => _staffType;

  void selectStaffType(String value) {
    _staffType = value;
    notifyListeners();
  }

  String _selected = '';
  String get selected => _selected;

  void selectType(String value) {
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;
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
  void clearSelection() {
    _selected = '';
    // _selectedRoute = '';
    // _isRouteSelected = false;
    notifyListeners();
  }

  // get All pRoducts.......

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];

  List<LoadedClassStoreManager> loadingList = [];
  List<UnloadedClassStoreManager> unloadedList = [];

  List<ProductClass> warehouseAccessoriesList = [];
  List<ProductClass> warehousePetBottlesList = [];
  List<ProductClass> warehouseFiveGallonList = [];

  List<LoadedClassStoreManager> warehouseLoadedList = [];
  List<UnloadedClassStoreManager> warehouseUnloadedList = [];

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

          LoadedClassStoreManager loadedProduct = LoadedClassStoreManager(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            quantity: 0,
          );

          UnloadedClassStoreManager unloadedProduct = UnloadedClassStoreManager(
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
                regionalPrices
              );
              accessoriesList.add(accessoryProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);

              warehouseAccessoriesList.add(accessoryProduct);
              warehouseUnloadedList.add(unloadedProduct);
              warehouseLoadedList.add(loadedProduct);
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
                regionalPrices
              );
              petBottlesList.add(petBottleProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);

              warehousePetBottlesList.add(petBottleProduct);
              warehouseUnloadedList.add(unloadedProduct);
              warehouseLoadedList.add(loadedProduct);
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
                regionalPrices
              );
              fiveGallonList.add(fiveGallonProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);

              warehouseFiveGallonList.add(fiveGallonProduct);
              warehouseUnloadedList.add(unloadedProduct);
              warehouseLoadedList.add(loadedProduct);
              break;
          }
        }
      }
      getFiveGallonProductName();
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    }
  }

  // add StockTranfer..............
  void addStockTranferStoreManager() {
    String currentRoute = this.selectedRoute;
    String documentId = DateTime.now().millisecondsSinceEpoch.toString();
    String loadedTransferId =
    DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferId =
    DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId =
    DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();

    // Initialize OTHER PRODUCTS array
    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Check loaded products
    List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    // Check unloaded products
    List<UnloadedClassStoreManager> unloadedProductsWithQuantity = unloadedList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    // Add loaded products
    if (loadedProductsWithQuantity.isNotEmpty) {
      for (var product in loadedProductsWithQuantity) {
        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId':
          (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
        });
      }
      clearSelection();
      notifyListeners();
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
          'transferId':
          (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
        });
      }
    }

    // Create document(s) in Firebase
    if (loadedProductsWithQuantity.isNotEmpty) {
      db.collection("STOCK_TRANSFER_STORE_MANAGER").doc(documentId).set({
        "ROUTE_NUMBER": currentRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID":
        (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
        "ID": documentId,
        "LOADED_FIVE_GALLON_BOTTLE":
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": 'sreerag',
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        if (staffType == 'SalesExecutive') "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty) {
      db.collection("STOCK_TRANSFER_STORE_MANAGER")
          .doc(DateTime.now().millisecondsSinceEpoch.toString())
          .set({
        "ROUTE_NUMBER": currentRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID":
        (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
        "ID": DateTime.now().millisecondsSinceEpoch.toString(),
        "LOADED_FIVE_GALLON_BOTTLE":
        int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
        int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": 'sreerag',
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        if (staffType == 'SalesExecutive') "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }
  }


  // get StockTransfer data pending Aprove .............
  List<TransferModel> loadedOnlyPendingList = [];
  List<TransferModel> unloadedOnlyPendingList = [];
  List<TransferModel> loadedAndUnloadedList = [];

  Future<void> fetchTransferData() async {
    // Clear previous data
    loadedOnlyPendingList.clear();
    unloadedOnlyPendingList.clear();
    loadedAndUnloadedList.clear();

    // Temporary maps to help identify pairs
    Map<String, TransferModel> loadedItems = {};
    Map<String, TransferModel> unloadedItems = {};

    // Get all transfer documents
    QuerySnapshot snapshot = await FirebaseFirestore.instance.
    collection('STOCK_TRANSFER_STORE_MANAGER').where("TRANSFER_STATUS",isEqualTo: "Pending"
    ).get();

    for (var doc in snapshot.docs) {
      TransferModel transfer = TransferModel.fromJson(doc.data() as Map<String, dynamic>);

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


  // List<StockTransferClassForStoreManager> stockTranferList = [];
  //
  // Future<void> getStockTranfer() async {
  //   try {
  //     var data = await db.collection("STOCK_TRANSFER_STORE_MANAGER").get();
  //
  //     stockTranferList.clear();
  //     for (var doc in data.docs) {
  //       stockTranferList.add(StockTransferClassForStoreManager(
  //         routeNumber: doc["ROUTE_NUMBER"] ?? '',
  //         regionName: doc["REGION_NAME"] ?? '',
  //         regionId: doc["REGION_ID"] ?? '',
  //         transferType: doc["TRANSFER_TYPE"] ?? '',
  //         transferId: doc["TRANSFER_ID"] ?? '',
  //         id: doc["ID"] ?? '',
  //         fiveGallonBottle: doc["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
  //         emptyFiveGallonBottle: doc["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
  //         otherProducts: doc["OTHER_PRODUCTS"] ?? [],
  //         addedBy: doc["ADDED_BY"] ?? '',
  //         addedByType: doc["ADDED_BY_TYPE"] ?? '',
  //         addedDate: doc["ADDED_DATE"] ?? '',
  //         transferTo: doc["TRANSFER_TO"] ?? '',
  //         transferStatus: doc["TRANSFER_STATUS"] ?? '',
  //         approvedDate: doc["APPROVED_DATE"] ?? '',
  //         approvedBy: doc["APPROVED_BY"] ?? '',
  //         approvedUserType: doc["APPROVED_USER_TYPE"] ?? '',
  //       ));
  //     }
  //
  //     print("Stock Transfer Data Loaded ${stockTranferList.length}");
  //   } catch (e) {
  //     print("Error get  stock transfers $e");
  //   }
  // }

  // for All product SLoaded ND unloaded calculation ................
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

  // calculateRemainingInventory moved outside of build method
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

  // get Five gallon name .....

  String getFiveGallonProductName() {
    if (fiveGallonList.isNotEmpty) {
      return fiveGallonList.first.productName;
    } else {
      return "No product available";
    }
  }

  TextEditingController loadingFiveGallonBottleController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController = TextEditingController();

// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();


  TextEditingController remarckController = TextEditingController();
  TextEditingController filledFiveGallonBottle = TextEditingController();
  TextEditingController emptyFiveGallonBottle = TextEditingController();
  TextEditingController noonElectronics = TextEditingController();


/// inventory tranfer functions....................

  List<ProductClass> inventoryProducts = [];
  Map<String, TextEditingController> quantityControllers = {};

  Future<void> getProductsForInventory() async {
    try {
      inventoryProducts.clear();
      quantityControllers.clear();

      var productData = await db.collection("PRODUCTS").get();


      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
          Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);
          // Check if the product belongs to 'Pet Bottles' category
          if (productMap['PRODUCT_CATEGORY_NAME'] == 'Pet Bottles') {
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
              regionalPrices
            );

            inventoryProducts.add(petBottleProduct);
            if (!quantityControllers.containsKey(petBottleProduct.productId)) {
              quantityControllers[petBottleProduct.productId] =
                  TextEditingController();
            }
          }
        }
      }
    } catch (error) {
      print("Error fetching pet bottle products: $error");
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

  // Add inventory...........

  Future<void> addInventory() async {
    try {
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();
      List<Map<String, dynamic>> productList = [];

      for (var product in inventoryProducts) {
        String productId = product.productId;
        String quantity = quantityControllers[productId]?.text ?? "";

        if (quantity.isNotEmpty) {
          productList.add({
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": product.productName,
            "PRODUCT_QUANTITY": int.parse(quantity),
            "PRODUCT_CATEGORY":product.productCategoryName
          });
        }
      }

      if (productList.isNotEmpty) {
        await db.collection("INVENTORY_TRANSFER").doc(documentId).set({
          "ID": documentId,
          "ADDED_DATE": DateTime.now().millisecondsSinceEpoch.toString(),
          "ADDED_BY":"",
          "OTHER_PRODUCTS": productList,
          "UNIT_NAME": selectedUnit,
          "REGION_NAME": "",
          "INVENTORY_STATUS":selectedCategory,
          "REMARKS":remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(filledFiveGallonBottle.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(emptyFiveGallonBottle.text) ?? 0,

        });

        Future.microtask(() {
          for (var product in inventoryProducts) {
            quantityControllers[product.productId]?.clear();
            clearRemark();
            clearGallonBottle();
          }
          notifyListeners();
        });
      }
    } catch (e) {
      print("Error adding to inventory: $e");
    }
  }
  void clearRemark(){
    remarckController.clear();
    notifyListeners();
  }

  void clearGallonBottle(){
    filledFiveGallonBottle.clear();
    emptyFiveGallonBottle.clear();
    notifyListeners();
  }


  // get region Names

  List<String> regionIds = [];
  List<String> regionNames = [];
  List<Map<String, dynamic>> regionData = [];
  String selectedRegion = '';
  String selectedRegionId = '';

  Future<List<Map<String, dynamic>>> getRegions() async {
    List<Map<String, dynamic>> regionsList = [];
    try {
      QuerySnapshot querySnapshot = await db.collection("REGIONS").get();
      if (querySnapshot.docs.isNotEmpty) {
        regionsList = querySnapshot.docs.map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return {
            "REGION_ID": data["REGION_ID"]?.toString() ?? '',
            "REGION_NAME": data["REGION_NAME"] ?? ''
          };
        }).where((region) => region["REGION_NAME"]!.isNotEmpty).toList();
      }
    } catch (e) {
      print("Error fetching regions: $e");
    }
    return regionsList;
  }

  Future<void> getRegion() async {
    regionData = await getRegions();
    regionIds = regionData.map((region) => region["REGION_ID"].toString()).toList();
    regionNames = regionData.map((region) => region["REGION_NAME"].toString()).toList();
    notifyListeners();
  }


  void selectTypee(String regionName) {
    selectedRegion = regionName;

    if (regionName.isEmpty) {
      selectedRegionId = '';
    } else {
      // Find the index of the selected region name
      int index = regionNames.indexOf(regionName);
      if (index != -1) {
        // Get the corresponding ID
        selectedRegionId = regionIds[index];
      } else {
        selectedRegionId = '';
      }
    }

    notifyListeners();
  }

// add StcockTranfer WareHouse.....

  void addStockTranferStoreManagerWareHouse() {
    String documentId = DateTime.now().millisecondsSinceEpoch.toString();
    String loadedTransferIdWareHouse = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferIdWareHouse = DateTime.now()
        .add(Duration(milliseconds: 2))
        .millisecondsSinceEpoch
        .toString();
    String commonIdWareHouse = DateTime.now()
        .add(Duration(milliseconds: 3))
        .millisecondsSinceEpoch
        .toString();

    // Initialize OTHER PRODUCTS array
    List<Map<String, dynamic>> loadedProductsWareHouse = [];
    List<Map<String, dynamic>> unloadedProductsWareHouse = [];

    // Check loaded products
    List<LoadedClassStoreManager> loadedProductsWithQuantity = warehouseLoadedList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    // Check unloaded products
    List<UnloadedClassStoreManager> unloadedProductsWithQuantity = warehouseUnloadedList
        .where((product) =>
    product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    // Add loaded products
    if (loadedProductsWithQuantity.isNotEmpty) {
      for (var product in loadedProductsWithQuantity) {
        loadedProductsWareHouse.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'LOADED',
          'transferId': (unloadedProductsWithQuantity.isNotEmpty)
              ? commonIdWareHouse
              : loadedTransferIdWareHouse,
        });
      }
      clearSelection();
      notifyListeners();
    }

    // Add unloaded products
    if (unloadedProductsWithQuantity.isNotEmpty) {
      for (var product in unloadedProductsWithQuantity) {
        unloadedProductsWareHouse.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': int.parse(product.controller.text),
          'transferType': 'UNLOADED',
          'transferId': (loadedProductsWithQuantity.isNotEmpty)
              ? commonIdWareHouse
              : unloadedTransferIdWareHouse,
        });
      }
    }


    if (loadedProductsWithQuantity.isNotEmpty) {
      db.collection("STOCK_TRANSFER_WARE_HOUSE").doc(documentId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty)
            ? commonIdWareHouse
            : loadedTransferIdWareHouse,
        "ID": documentId,
        "LOADED_FIVE_GALLON_BOTTLE":
        int.tryParse(loadedFiveGallonBottleWareHouseController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
        int.tryParse(loadedEmptyFiveGallonBottleWareHouseController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProductsWareHouse,
        "ADDED_BY": 'sreerag',
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO":"",
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        "REGION_ID":selectedRegionId,
        "REGION_NAME":selectedRegion,
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty) {
      db
          .collection("STOCK_TRANSFER_WARE_HOUSE")
          .doc(DateTime.now().millisecondsSinceEpoch.toString())
          .set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty)
            ? commonIdWareHouse
            : unloadedTransferIdWareHouse,
        "ID": DateTime.now().millisecondsSinceEpoch.toString(),
        "LOADED_FIVE_GALLON_BOTTLE":
        int.tryParse(unloadedFiveGallonBottleWareHouseController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
        int.tryParse(unloadedEmptyFiveGallonBottleWareHouseController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProductsWareHouse,
        "ADDED BY": 'sreerag',
        "ADDED_BY TYPE": '',
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO":"",
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER TYPE": '',
      });
    }
    clearSelection();
    notifyListeners();
  }


  /// get function for the operator Aproval for pending Stocks......

  List<StockTransferClass> storeManagerAprovePendingListRoute = [];

  void getStoreManagerApprovalPendingRoute() async {
    try {
      List<String> collections = [
        'STOCK_TRANSFER',
        'STOCK_TRANSFER_DRIVER',
        'STOCK_TRANSFER_WARE_HOUSE'
      ];
      print("Fetching approval pending transfers...");

      storeManagerAprovePendingListRoute.clear();
      Set<String> transferIdSet = {}; // track transfer id

      for (String collection in collections) {
        try {
          QuerySnapshot querySnapshot = await FirebaseFirestore.instance
              .collection(collection)
              .where('TRANSFER_STATUS', whereIn: ["Approved", "Pending","Approval Pending",'Closed'
          ])
              .get();

          print("Documents found in $collection: ${querySnapshot.docs.length}");

          if (querySnapshot.docs.isNotEmpty) {
            for (var doc in querySnapshot.docs) {
              var data = doc.data() as Map<String, dynamic>;
              print("TRANSFER_STATUS: ${data['TRANSFER_STATUS']}");
              print("ROUTE_NUMBER: ${data['ROUTE_NUMBER']}");

              String transferId = data["TRANSFER_ID"] ?? '';

              if (!transferIdSet.contains(transferId)) {
                transferIdSet.add(transferId);
                try {
                  storeManagerAprovePendingListRoute.add(StockTransferClass(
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
        } catch (e) {
          print("Error fetching from $collection: $e");
        }
      }

      notifyListeners();
      print("Notified listeners. Total items: ${storeManagerAprovePendingListRoute.length}");
    } catch (e) {
      print("Error fetching approval pending transfers: $e");
    }
  }

  /// get function for the operator Aproval for pending Stocks  Executive ......

  List<StockTransferClass> storeManagerAprovePendingListExecutive = [];
  Future<void> getStoreManagerApprovalPendingExecutive() async {
    try {
      print("Fetching approval pending transfers for SalesExecutive...................");

      // Clear the list first
      storeManagerAprovePendingListExecutive.clear();

      // Query Firebase - reduced filter conditions to check if that's the issue
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: 'SalesExecutive')
          .get();

      print("Documents found Executive: ${querySnapshot.docs.length}");


      for (var doc in querySnapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;
        print("Processing document ID: ${doc.id}");
        print("TRANSFER_STATUS: ${data['TRANSFER_STATUS']}");
        print("TRANSFER_TO: ${data['TRANSFER_TO']}");


        if (data['TRANSFER_STATUS'] == 'Pending' || data['TRANSFER_STATUS'] == 'Approval Pending') {
          print("Document qualifies for list inclusion");

          try {

            List<Map<String, dynamic>> otherProductsList = [];
            if (data["OTHER_PRODUCTS"] != null) {
              print("OTHER_PRODUCTS type: ${data["OTHER_PRODUCTS"].runtimeType}");
              if (data["OTHER_PRODUCTS"] is List) {
                print("OTHER_PRODUCTS length: ${(data["OTHER_PRODUCTS"] as List).length}");
                for (var product in data["OTHER_PRODUCTS"]) {
                  print("Processing product: $product");
                  otherProductsList.add(Map<String, dynamic>.from(product));
                }
              } else {
                print("OTHER_PRODUCTS is not a List: ${data["OTHER_PRODUCTS"]}");
              }
            } else {
              print("OTHER_PRODUCTS is null");
            }

            // Create the object with detailed info
            StockTransferClass transferObj = StockTransferClass(
              executiveName: data["SALES_EXECUTIVE_NAME"] ?? '',
              routeNumber: data["ROUTE_NUMBER"] ?? '',
              regionName: data["REGION_NAME"] ?? '',
              regionId: data["REGION_ID"] ?? '',
              transferType: data["TRANSFER_TYPE"] ?? '',
              transferId: data["TRANSFER_ID"] ?? '',
              id: data["ID"] ?? '',
              fiveGallonBottle: data["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
              emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
              otherProducts: {"items": otherProductsList},
              addedBy: data["ADDED_BY"] ?? '',
              addedByType: data["ADDED_BY_TYPE"] ?? '',
              addedDate: data["ADDED_DATE"]?.toString() ?? '',
              transferTo: data["TRANSFER_TO"] ?? '',
              transferStatus: data["TRANSFER_STATUS"] ?? '',
              approvedDate: data["APPROVED_DATE"] ?? '',
              approvedBy: data["APPROVED_BY"] ?? '',
              approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
            );

            // print("Successfully created StockTransferClass object");

            // Add to list
            storeManagerAprovePendingListExecutive.add(transferObj);
            print("Added to list, current list size: ${storeManagerAprovePendingListExecutive.length}");
          } catch (e) {
            // print("Error creating StockTransferClass object: $e");
            // print("Full document data: $data");
          }
        } else {
          // print("Document does not qualify (wrong status): ${data['TRANSFER_STATUS']}");
        }
      }

      // print("About to notify listeners. Total items executive: ${storeManagerAprovePendingListExecutive.length}");
      notifyListeners();
      // print("Notified listeners. Total items executive: ${storeManagerAprovePendingListExecutive.length}");

      // Check list contents after notification
      if (storeManagerAprovePendingListExecutive.isEmpty) {
        // print("WARNING: List is still empty after processing");
      } else {
        // print("List now contains items. First item: ${storeManagerAprovePendingListExecutive.first.executiveName}");
      }
    } catch (e) {
      print("Error fetching approval pending transfers: $e");
      print("Error details: ${e.toString()}");
    }
  }


// FOR ITEM PASSING another page .....
  StockTransferClass? selectedRoutee;
  void setSelectedRouteee(StockTransferClass route) async {
    selectedRoutee = route;
    originalLoadedData = null;
    originalUnloadedData = null;
    notifyListeners();

    if (route.transferId != null) {
      await fetchLoadedAndUnloadedData(route.transferId!);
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
        selectedRoutee = loadedData;
      } else if (unloadedData != null) {
        selectedRoutee = unloadedData;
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
    selectedRoutee = remainingTransfer;
    // print("REMAINING INVENTORY: $remainingInventory");
  }
  // for Loaded and unloaded coming at a same time..........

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


  // update Closed Status ..........
  Future<void> closedStockTranfer(String? transferId) async {
    if (transferId == null || transferId.isEmpty) {
      print("Error: transferId is null or empty");
      return;
    }

    try {
      // Query to find the document with the specified TRANSFER_ID
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: transferId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot document = querySnapshot.docs.first;


        await document.reference.update({
          "TRANSFER_STATUS": 'Closed',
        });

        for (var item in storeManagerAprovePendingListRoute) {
          if (item.transferId == transferId) {
            item.transferStatus = "Closed";
            break;
          }
        }

        notifyListeners();
      } else {
        print("No document found with TRANSFER_ID: $transferId");
      }
    } catch (e) {
      print("Firestore Error: $e");
    }
  }


// salesExecutive names for stocktransfer,,,,,,,,

  List<String> salesExecutiveNames = [];
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchSalesExecutives() async {
    try {
      _isLoading = true;
      notifyListeners();

      salesExecutiveNames.clear();


      var snapshot = await FirebaseFirestore.instance.collection("STAFF_DETAILS")
          .orderBy("STAFF_NAME")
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
      _isLoading = false;
      notifyListeners();
    }
  }

  String selectedExecutive = '';

  void selectExecutive(String executive) {
    selectedExecutive = executive;
    notifyListeners();
  }

  // for home screen route and executive listing ..

  ///count for Pending & Approved

  int _selectedTabIndex = 0;

  int get selectedTabIndexForTab => _selectedTabIndex;

  void updateTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }



  TextEditingController loadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleWareHouseController = TextEditingController();

}
