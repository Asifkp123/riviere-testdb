import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

import '../../../Constants/myColors.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modal/modalClass.dart';

class StoreManagerWebProvider with ChangeNotifier {

  StoreManagerWebProvider() {
    getRoutes();
    getAllProducts();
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

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Purchase': [],
  };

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

  final Map<String, List<Map<String, dynamic>>> outInventoryItems = {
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
        'bottleText': 'Filled Five Gallon Bottle',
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

  StockTransferClassForStoreManager _stockTransferData = StockTransferClassForStoreManager();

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

  // get All pRoducts.......

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];

  List<LoadedClassStoreManager> loadingList = [];
  List<UnloadedClassStoreManager> unloadedList = [];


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
                productMap['ADDED_TIME']?.toString() ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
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
                productMap['ADDED_TIME']?.toString() ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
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
                productMap['ADDED_TIME']?.toString() ?? '',
                productMap['ADDED_BY_NAME'] ?? '',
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

  // add StockTranfer..............
  void addStockTranfer() {

    String documentId = DateTime.now().millisecondsSinceEpoch.toString();
    String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();

    // Initialize OTHER PRODUCTS array
    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Check loaded products
    List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList.where((product) =>
    product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0).toList();

    // Check unloaded products
    List<UnloadedClassStoreManager> unloadedProductsWithQuantity = unloadedList.where((product) =>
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
      db.collection("STOCK_TRANSFER_STORE_MANAGER").doc(documentId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
        "ID": documentId,
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": 'sreerag',
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now().toIso8601String(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "PENDING",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty) {
      db.collection("STOCK_TRANSFER_STORE_MANAGER").doc(DateTime.now().millisecondsSinceEpoch.toString()).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": '',
        "REGION_ID": '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
        "ID": DateTime.now().millisecondsSinceEpoch.toString(),
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED BY": 'sreerag',
        "ADDED_BY TYPE": '',
        "ADDED_DATE": DateTime.now().millisecondsSinceEpoch,
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "PENDING",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER TYPE": '',
      });
    }
  }



  List<StockTransferClassForStoreManager> stockTranferList = [];

  Future<void> getStockTranfer() async {
    try {
      var data = await db.collection("STOCK_TRANSFER_STORE_MANAGER").get();

      stockTranferList.clear();
      for (var doc in data.docs) {
        stockTranferList.add(StockTransferClassForStoreManager(
          routeNumber: doc["ROUTE_NUMBER"] ?? '',
          regionName: doc["REGION_NAME"] ?? '',
          regionId: doc["REGION_ID"] ?? '',
          transferType: doc["TRANSFER_TYPE"] ?? '',
          transferId: doc["TRANSFER_ID"] ?? '',
          id: doc["ID"] ?? '',
          fiveGallonBottle: doc["LOADED_FIVE_GALLON_BOTTLE"] ?? 0,
          emptyFiveGallonBottle: doc["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          otherProducts: doc["OTHER_PRODUCTS"] ?? [],
          addedBy: doc["ADDED_BY"] ?? '',
          addedByType: doc["ADDED_BY_TYPE"] ?? '',
          addedDate: doc["ADDED_DATE"] ?? '',
          transferTo: doc["TRANSFER_TO"] ?? '',
          transferStatus: doc["TRANSFER_STATUS"] ?? '',
          approvedDate: doc["APPROVED_DATE"] ?? '',
          approvedBy: doc["APPROVED_BY"] ?? '',
          approvedUserType: doc["APPROVED_USER_TYPE"] ?? '',
        ));
      }

      print("Stock Transfer Data Loaded ${stockTranferList.length}");
    } catch (e) {
      print("Error get  stock transfers $e");
    }
  }


  // for All product SLoaded ND unloaded calculation ................

  Map<String, dynamic> calculateRemainingInventory(StockTransferClassForStoreManager stockDetails,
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

// Helper function to calculate remaining products by product ID and name
  List<Map<String, dynamic>> calculateProductRemaining(
      List<Map<String, dynamic>> loadedProducts,
      List<Map<String, dynamic>> unloadedProducts) {

    // Create a map to track quantities by product ID
    Map<String, Map<String, dynamic>> productMap = {};

    // Process loaded products
    for (var product in loadedProducts) {
      String productId = product['productId'] ?? '';
      String productName = product['productName'] ?? 'Unknown';
      int quantity = product['quantity'] ?? 0;

      productMap[productId] = {
        'productId': productId,
        'productName': productName,
        'loadedQuantity': quantity,
        'unloadedQuantity': 0,
        'category': product['productCategory'] ?? '',
        // Copy any other fields you need
      };
    }

    // Process unloaded products
    for (var product in unloadedProducts) {
      String productId = product['productId'] ?? '';
      int quantity = product['quantity'] ?? 0;

      if (productMap.containsKey(productId)) {
        // Update existing product
        productMap[productId]!['unloadedQuantity'] = quantity;
      } else {
        // Add new product that was only unloaded (should be rare)
        productMap[productId] = {
          'productId': productId,
          'productName': product['productName'] ?? 'Unknown',
          'loadedQuantity': 0,
          'unloadedQuantity': quantity,
          'category': product['productCategory'] ?? '',
        };
      }
    }

    // Calculate remaining quantities and create result list
    List<Map<String, dynamic>> result = [];

    productMap.forEach((productId, data) {
      int loadedQty = data['loadedQuantity'] ?? 0;
      int unloadedQty = data['unloadedQuantity'] ?? 0;
      int remainingQty = loadedQty - unloadedQty;

      if (remainingQty > 0) {
        result.add({
          'productId': productId,
          'productName': data['productName'],
          'quantity': remainingQty,
          'productCategory': data['category'],
          // Add any other fields you need
        });
      }
    });

    return result;
  }

  // get Five gallon name .....

  String getFiveGallonProductName() {
    if (fiveGallonList.isNotEmpty) {
      return fiveGallonList.first.productName;
    }
    return "No product available";
  }


  TextEditingController loadingFiveGallonBottleController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController = TextEditingController();
  TextEditingController loadingMl200x1CartonController = TextEditingController();
  TextEditingController loadingMl330x24PcsController = TextEditingController();
  TextEditingController loadingMl500x24PcsController = TextEditingController();
  TextEditingController loadingHotCoolDispenserController = TextEditingController();
  TextEditingController loadingManualPumpController = TextEditingController();
  TextEditingController loadingMiniWaterDispenserController = TextEditingController();
  TextEditingController loadingRivieraTissueController = TextEditingController();


// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedMl200x1CartonController = TextEditingController();
  TextEditingController unloadedMl330x24PcsController = TextEditingController();
  TextEditingController unloadedMl500x24PcsController = TextEditingController();
  TextEditingController unloadedHotCoolDispenserController = TextEditingController();
  TextEditingController unloadedManualPumpController = TextEditingController();
  TextEditingController unloadedMiniWaterDispenserController = TextEditingController();
  TextEditingController unloadedRivieraTissueController = TextEditingController();




}
