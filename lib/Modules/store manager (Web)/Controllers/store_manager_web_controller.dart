import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/routessModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Store Operator/modals/class.dart';
import '../modal/modalClass.dart';
import 'authProviderForStoreManager.dart';

class StoreManagerWebProvider with ChangeNotifier {
  StoreManagerWebProvider() {
    getRoutes();
    getAllProducts();
    getProductsForInventory();
    getRegion();
    // getStoreManagerApprovalPendingRoute();
    getStoreManagerApprovalPendingExecutive();
    fetchSalesExecutives();
    fetchTransferData();
    getWarehousePending();
    getWarehouseApproved();
    getRouteTransferReports();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;



  // get Staf details........

  Future<bool> loadCurrentStaffDetails() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedPhone = prefs.getString('staffPhoneNumber');

      if (savedPhone == null || savedPhone.isEmpty) {
        print("ERROR: No saved phone number found in SharedPreferences");
        return false;
      }

      print("Attempting to load staff details for phone: $savedPhone");

      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: savedPhone)
          .where('STAFF_JOB_ROLE', isEqualTo: "Store Manager")
          .get();

      if (staffSnapshot.docs.isEmpty) {
        print("ERROR: No staff details found for phone: $savedPhone");
        return false;
      }

      // Get the staff data
      Map<String, dynamic> staffData =
      staffSnapshot.docs.first.data() as Map<String, dynamic>;

      // Update the currentStaffDetails object
      currentStaffDetails = StaffDetailsClass(
          staffData['STAFF_JOB_ROLE'] ?? 'Store Manager',
          staffSnapshot.docs.first.id,
          staffData['STAFF_REGION'] ?? '',
          staffData['STAFF_REGION_ID'] ?? '',
          staffData['STAFF_EMPLOYEE_ID'] ?? '',
          staffData['STAFF_EMIRATES_ID'] ?? '',
          staffData['STAFF_NAME'] ?? '',
          staffData['STAFF_IMAGE'] ?? '',
          savedPhone,
          staffData['STAFF_WHATSAPP_NUMBER'] ?? '',
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',
          isDeactivated: staffData['isDeactivated'] ?? false
      );



      return true;
    } catch (e) {
      print("Error loading staff details: $e");
      return false;
    }
  }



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
          'bottleText': getFiveGallonProductName(),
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
          'bottleText': getFiveGallonProductName(),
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

    loadedFiveGallonBottleWareHouseController.clear();
    loadedEmptyFiveGallonBottleWareHouseController.clear();
    unloadedFiveGallonBottleWareHouseController.clear();
    unloadedEmptyFiveGallonBottleWareHouseController.clear();

    for (var product in warehouseLoadedList) {
      product.controller.clear();
    }


    for (var product in warehouseUnloadedList) {
      product.controller.clear();
    }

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
          Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(
              productMap);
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
  // void addStockTranferStoreManager() async {
  //   await loadCurrentStaffDetails();
  //   String currentRoute = this.selectedRoute;
  //   String LdocumentId = DateTime.now().millisecondsSinceEpoch.toString();
  //   String UdocumentId = DateTime.now().millisecondsSinceEpoch.toString();
  //   String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
  //   String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
  //   String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();
  //
  //   //  OTHER PRODUCTS array
  //   List<Map<String, dynamic>> loadedProducts = [];
  //   List<Map<String, dynamic>> unloadedProducts = [];
  //
  //   // Check loaded products
  //   List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList
  //       .where((product) =>
  //   product.controller.text.isNotEmpty &&
  //       int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   // Check unloaded products
  //   List<UnloadedClassStoreManager> unloadedProductsWithQuantity = unloadedList
  //       .where((product) =>
  //   product.controller.text.isNotEmpty &&
  //       int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   // Add loaded products
  //   if (loadedProductsWithQuantity.isNotEmpty) {
  //     for (var product in loadedProductsWithQuantity) {
  //       loadedProducts.add({
  //         'productName': product.productName,
  //         'productCategory': product.productCategory,
  //         'productId': product.productId,
  //         'quantity': int.parse(product.controller.text),
  //         'transferType': 'LOADED',
  //         'transferId':
  //         (unloadedProductsWithQuantity.isNotEmpty)
  //             ? commonId
  //             : loadedTransferId,
  //       });
  //       int quantityToTransfer = int.parse(product.controller.text);
  //       QuerySnapshot stockQuery = await db.collection("STOCK_TRANSFER")
  //           .where("UNIT_NAME", isEqualTo: "Production Unit DXB").get();
  //
  //       if (stockQuery.docs.isNotEmpty) {
  //         String stockDocId = stockQuery.docs.first.id;
  //
  //
  //         await db.collection("STOCKS")
  //             .doc(stockDocId)
  //             .collection("PRODUCTS")
  //             .doc(product.productId)
  //             .update({
  //           "STOCK": FieldValue.increment(-quantityToTransfer)
  //         });
  //
  //
  //         if (staffType == 'Route') {
  //           // Query to find stock document for the route
  //           QuerySnapshot routeStockQuery = await db.collection("STOCKS")
  //               .where("TYPE", isEqualTo: "Route")
  //               .where("TYPE_ID", isEqualTo: "Route$currentRoute")
  //               .get();
  //
  //           if (routeStockQuery.docs.isNotEmpty) {
  //             String routeStockDocId = routeStockQuery.docs.first.id;
  //
  //             await db.collection("STOCKS")
  //                 .doc(routeStockDocId)
  //                 .collection("PRODUCTS")
  //                 .doc(product.productId)
  //                 .update({
  //               "STOCK": FieldValue.increment(quantityToTransfer)
  //             });
  //           }
  //         } else if (staffType == "Sales Executive") {
  //
  //           QuerySnapshot executiveStockQuery = await db.collection("STOCKS")
  //               .where("TYPE", isEqualTo: "Sales Executive")
  //               .where("TYPE_ID", isEqualTo: currentStaffDetails?.staffId)
  //               .get();
  //
  //           if (executiveStockQuery.docs.isNotEmpty) {
  //             String executiveStockDocId = executiveStockQuery.docs.first.id;
  //
  //
  //             await db.collection("STOCKS")
  //                 .doc(executiveStockDocId)
  //                 .collection("PRODUCTS")
  //                 .doc(product.productId)
  //                 .update({
  //               "STOCK": FieldValue.increment(quantityToTransfer)
  //             });
  //           }
  //         }
  //       }
  //     }
  //     clearSelection();
  //     notifyListeners();
  //   }
  //
  //   // Add unloaded products
  //   if (unloadedProductsWithQuantity.isNotEmpty) {
  //     for (var product in unloadedProductsWithQuantity) {
  //       unloadedProducts.add({
  //         'productName': product.productName,
  //         'productCategory': product.productCategory,
  //         'productId': product.productId,
  //         'quantity': int.parse(product.controller.text),
  //         'transferType': 'UNLOADED',
  //         'transferId':
  //         (loadedProductsWithQuantity.isNotEmpty)
  //             ? commonId
  //             : unloadedTransferId,
  //       });
  //
  //       int quantityToTransfer = int.parse(product.controller.text);
  //       if (staffType == 'Route') {
  //         // Query to find stock document for the route
  //         QuerySnapshot routeStockQuery = await db.collection("STOCKS")
  //             .where("TYPE", isEqualTo: "Route")
  //             .where("TYPE_ID", isEqualTo: "Route$currentRoute")
  //             .get();
  //
  //         if (routeStockQuery.docs.isNotEmpty) {
  //           String routeStockDocId = routeStockQuery.docs.first.id;
  //
  //           await db.collection("STOCKS")
  //               .doc(routeStockDocId)
  //               .collection("PRODUCTS")
  //               .doc(product.productId)
  //               .update({
  //             "STOCK": FieldValue.increment(-quantityToTransfer)
  //           });
  //         }
  //       } else if (staffType == "Sales Executive") {
  //         QuerySnapshot executiveStockQuery = await db.collection("STOCKS")
  //             .where("TYPE", isEqualTo: "Sales Executive")
  //             .where("TYPE_ID", isEqualTo: currentStaffDetails?.staffId)
  //             .get();
  //
  //         if (executiveStockQuery.docs.isNotEmpty) {
  //           String executiveStockDocId = executiveStockQuery.docs.first.id;
  //
  //           await db.collection("STOCKS")
  //               .doc(executiveStockDocId)
  //               .collection("PRODUCTS")
  //               .doc(product.productId)
  //               .update({
  //             "STOCK": FieldValue.increment(-quantityToTransfer)
  //           });
  //         }
  //       }
  //
  //       // for five gallon ...
  //
  //       if (int.tryParse(loadingFiveGallonBottleController.text) != null && int.parse(loadingFiveGallonBottleController.text) > 0) {
  //         int filledBottles = int.parse(loadingFiveGallonBottleController.text);
  //
  //
  //         QuerySnapshot prodUnitQuery = await db.collection("STOCK_TRANSFER")
  //             .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //             .get();
  //
  //         if (prodUnitQuery.docs.isNotEmpty) {
  //           String prodUnitDocId = prodUnitQuery.docs.first.id;
  //
  //           await db.collection("STOCKS")
  //               .doc(prodUnitDocId)
  //               .update({
  //             "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-filledBottles)
  //           });
  //         }
  //
  //
  //         if (staffType == 'Route') {
  //           QuerySnapshot routeQuery = await db.collection("STOCKS")
  //               .where("TYPE", isEqualTo: "Route")
  //               .where("TYPE_ID", isEqualTo: "Route$currentRoute")
  //               .get();
  //
  //           if (routeQuery.docs.isNotEmpty) {
  //             String routeDocId = routeQuery.docs.first.id;
  //
  //             await db.collection("STOCKS")
  //                 .doc(routeDocId)
  //                 .update({
  //               "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(filledBottles)
  //             });
  //           }
  //         } else if (staffType == "Sales Executive") {
  //           QuerySnapshot execQuery = await db.collection("STOCKS")
  //               .where("TYPE", isEqualTo: "Sales Executive")
  //               .where("TYPE_ID", isEqualTo: currentStaffDetails?.staffId)
  //               .get();
  //
  //           if (execQuery.docs.isNotEmpty) {
  //             String execDocId = execQuery.docs.first.id;
  //
  //             await db.collection("STOCKS")
  //                 .doc(execDocId)
  //                 .update({
  //               "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(filledBottles)
  //             });
  //           }
  //         }
  //       }
  //
  //       QuerySnapshot productionUnitQuery = await db.collection("STOCK_TRANSFER")
  //           .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
  //           .get();
  //
  //       if (productionUnitQuery.docs.isNotEmpty) {
  //         String productionUnitDocId = productionUnitQuery.docs.first.id;
  //
  //         await db.collection("STOCKS")
  //             .doc(productionUnitDocId)
  //             .collection("PRODUCTS")
  //             .doc(product.productId)
  //             .update({
  //           "STOCK": FieldValue.increment(quantityToTransfer)
  //         });
  //       }
  //     }
  //   }
  //
  //   // Create document(s) in Firebase
  //   if (loadedProductsWithQuantity.isNotEmpty) {
  //     db.collection("STOCK_TRANSFER").doc(LdocumentId).set({
  //       "ROUTE_NUMBER": currentRoute,
  //       "REGION_NAME": currentStaffDetails?.staffRegion,
  //       "REGION_ID": currentStaffDetails?.staffRegionId,
  //       "TRANSFER_TYPE": "LOADED",
  //       "TRANSFER_ID":
  //       (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
  //       "ID": LdocumentId,
  //       "FILLED_FIVE_GALLON_BOTTLE":
  //       int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
  //       "EMPTY_FIVE_GALLON_BOTTLE":
  //       int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
  //       "OTHER_PRODUCTS": loadedProducts,
  //       "ADDED_BY": currentStaffDetails?.staffId,
  //       "ADDED_BY_TYPE":  currentStaffDetails?.staffJobRole,
  //       "ADDED_DATE": DateTime.now(),
  //       "TRANSFER_TO": staffType,
  //       "TRANSFER_STATUS": "Pending",
  //       "APPROVED_DATE": '',
  //       "APPROVED_BY": '',
  //       "APPROVED_USER_TYPE": '',
  //       if (staffType ==
  //           'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
  //     });
  //   }
  //
  //   if (unloadedProductsWithQuantity.isNotEmpty) {
  //     db.collection("STOCK_TRANSFER").doc(UdocumentId).set({
  //       "ROUTE_NUMBER": currentRoute,
  //       "REGION_NAME": '',
  //       "REGION_ID": '',
  //       "TRANSFER_TYPE": "UNLOADED",
  //       "TRANSFER_ID":
  //       (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
  //       "ID": UdocumentId,
  //       "FILLED_FIVE_GALLON_BOTTLE":
  //       int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
  //       "EMPTY_FIVE_GALLON_BOTTLE":
  //       int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
  //       "OTHER_PRODUCTS": unloadedProducts,
  //       "ADDED_BY": 'sreerag',
  //       "ADDED_BY_TYPE": '',
  //       "ADDED_DATE": DateTime.now(),
  //       "TRANSFER_TO": staffType,
  //       "TRANSFER_STATUS": "Pending",
  //       "APPROVED_DATE": '',
  //       "APPROVED_BY": '',
  //       "APPROVED_USER_TYPE": '',
  //       if (staffType ==
  //           'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
  //     });
  //   }
  //   notifyListeners();
  // }


  void addStockTranferStoreManager() async {
    await loadCurrentStaffDetails();
    String currentRoute = this.selectedRoute;
    String LdocumentId = DateTime.now().millisecondsSinceEpoch.toString();
    String UdocumentId = DateTime.now().millisecondsSinceEpoch.toString();
    String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();

    // DEBUG: Print staff type and route
    print("DEBUG: staffType...................................................... = $staffType");
    print("DEBUG: currentRoute = $currentRoute");
    print("DEBUG: selectedExecutive = $selectedExecutive");
    print("DEBUG: currentStaffDetails?.staffId = ${currentStaffDetails?.staffId}");

    //  OTHER PRODUCTS array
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

    // DEBUG: Print products
    print("DEBUG: Loaded products count: ${loadedProductsWithQuantity.length}");
    print("DEBUG: Unloaded products count: ${unloadedProductsWithQuantity.length}");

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
          (unloadedProductsWithQuantity.isNotEmpty)
              ? commonId
              : loadedTransferId,
        });
        int quantityToTransfer = int.parse(product.controller.text);

        // DEBUG: Print product details
        print("DEBUG: Loading product: ${product.productName}, ID: ${product.productId}, Quantity: $quantityToTransfer");

        // IMPORTANT CHANGE: Use STOCKS collection for production unit
        QuerySnapshot stockQuery = await db.collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB").get();

        // DEBUG: Print query result
        print("DEBUG: Production unit query result count: ${stockQuery.docs.length}");

        if (stockQuery.docs.isNotEmpty) {
          String stockDocId = stockQuery.docs.first.id;
          print("DEBUG: Production unit stock doc ID: $stockDocId");

          await db.collection("STOCKS")
              .doc(stockDocId)
              .collection("PRODUCTS")
              .doc(product.productId)
              .update({
            "STOCK": FieldValue.increment(-quantityToTransfer)
          });
          print("DEBUG: Decremented production unit stock for ${product.productId}");

          // FIXED: Consistent staffType check
          if (staffType == 'Route') {
            // Query to find stock document for the route
            QuerySnapshot routeStockQuery = await db.collection("STOCKS")
                .where("TYPE", isEqualTo: "Route")
                .where("TYPE_ID", isEqualTo: "Route$currentRoute")
                .get();

            print("DEBUG: Route stock query result count: ${routeStockQuery.docs.length}");

            if (routeStockQuery.docs.isNotEmpty) {
              String routeStockDocId = routeStockQuery.docs.first.id;
              print("DEBUG: Route stock doc ID: $routeStockDocId");

              await db.collection("STOCKS")
                  .doc(routeStockDocId)
                  .collection("PRODUCTS")
                  .doc(product.productId)
                  .update({
                "STOCK": FieldValue.increment(quantityToTransfer)
              });
              print("DEBUG: Incremented route stock for ${product.productId}");
            } else {
              print("ERROR: Route stock document not found for Route$currentRoute");
            }
          }
          // FIXED: Changed from "Sales Executive" to match staffType value
          else if (staffType == "Sales Executive") {
            print("DEBUG: Updating Sales Executive stock");
            print("DEBUG: Looking for executive with ID: ${currentStaffDetails?.staffId}");

            QuerySnapshot executiveStockQuery = await db.collection("STOCKS")
                .where("TYPE", isEqualTo: "Sales Executive")
                .where("TYPE_ID", isEqualTo: currentStaffDetails?.staffId)
                .get();

            print("DEBUG: Executive stock query result count: ${executiveStockQuery.docs.length}");

            if (executiveStockQuery.docs.isNotEmpty) {
              String executiveStockDocId = executiveStockQuery.docs.first.id;
              print("DEBUG: Executive stock doc ID: $executiveStockDocId");

              try {
                await db.collection("STOCKS")
                    .doc(executiveStockDocId)
                    .collection("PRODUCTS")
                    .doc(product.productId)
                    .update({
                  "STOCK": FieldValue.increment(quantityToTransfer)
                });
                print("DEBUG: Successfully incremented executive stock for ${product.productId}");
              } catch (e) {
                print("ERROR: Failed to update executive stock: $e");

                // Try to create the document if it doesn't exist
                try {
                  await db.collection("STOCKS")
                      .doc(executiveStockDocId)
                      .collection("PRODUCTS")
                      .doc(product.productId)
                      .set({
                    "STOCK": quantityToTransfer,
                    "PRODUCT_NAME": product.productName,
                    "PRODUCT_CATEGORY": product.productCategory
                  });
                  print("DEBUG: Created new product document for executive");
                } catch (e2) {
                  print("ERROR: Failed to create product document: $e2");
                }
              }
            } else {
              print("ERROR: Executive stock document not found for ID: ${currentStaffDetails?.staffId}");
            }
          }
        } else {
          print("ERROR: Production unit stock document not found");
        }
      }
      clearSelection();
      notifyListeners();
    }

    // Rest of the code with debugging prints...
    // (Continuing the unloaded products section and document creation)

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
          (loadedProductsWithQuantity.isNotEmpty)
              ? commonId
              : unloadedTransferId,
        });

        int quantityToTransfer = int.parse(product.controller.text);
        print("DEBUG: Unloading product: ${product.productName}, ID: ${product.productId}, Quantity: $quantityToTransfer");

        if (staffType == 'Route') {
          // Query to find stock document for the route
          QuerySnapshot routeStockQuery = await db.collection("STOCKS")
              .where("TYPE", isEqualTo: "Route")
              .where("TYPE_ID", isEqualTo: "Route$currentRoute")
              .get();

          print("DEBUG: Route stock query result count for unload: ${routeStockQuery.docs.length}");

          if (routeStockQuery.docs.isNotEmpty) {
            String routeStockDocId = routeStockQuery.docs.first.id;
            print("DEBUG: Route stock doc ID for unload: $routeStockDocId");

            await db.collection("STOCKS")
                .doc(routeStockDocId)
                .collection("PRODUCTS")
                .doc(product.productId)
                .update({
              "STOCK": FieldValue.increment(-quantityToTransfer)
            });
            print("DEBUG: Decremented route stock for unload ${product.productId}");
          } else {
            print("ERROR: Route stock document not found for unload: Route$currentRoute");
          }
        }
        // FIXED: Consistent staffType naming
        else if (staffType == "Sales Executive") {
          print("DEBUG: Unloading from Sales Executive stock");

          QuerySnapshot executiveStockQuery = await db.collection("STOCKS")
              .where("TYPE", isEqualTo: "Sales Executive")
              .where("TYPE_ID", isEqualTo: currentStaffDetails?.staffId)
              .get();

          print("DEBUG: Executive stock query result count for unload: ${executiveStockQuery.docs.length}");

          if (executiveStockQuery.docs.isNotEmpty) {
            String executiveStockDocId = executiveStockQuery.docs.first.id;
            print("DEBUG: Executive stock doc ID for unload: $executiveStockDocId");

            try {
              await db.collection("STOCKS")
                  .doc(executiveStockDocId)
                  .collection("PRODUCTS")
                  .doc(product.productId)
                  .update({
                "STOCK": FieldValue.increment(-quantityToTransfer)
              });
              print("DEBUG: Decremented executive stock for unload ${product.productId}");
            } catch (e) {
              print("ERROR: Failed to update executive stock for unload: $e");
            }
          } else {
            print("ERROR: Executive stock document not found for unload: ${currentStaffDetails?.staffId}");
          }
        }

        // IMPORTANT CHANGE: Use STOCKS collection for production unit
        QuerySnapshot productionUnitQuery = await db.collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
            .get();

        print("DEBUG: Production unit query result count for unload: ${productionUnitQuery.docs.length}");

        if (productionUnitQuery.docs.isNotEmpty) {
          String productionUnitDocId = productionUnitQuery.docs.first.id;
          print("DEBUG: Production unit doc ID for unload: $productionUnitDocId");

          await db.collection("STOCKS")
              .doc(productionUnitDocId)
              .collection("PRODUCTS")
              .doc(product.productId)
              .update({
            "STOCK": FieldValue.increment(quantityToTransfer)
          });
          print("DEBUG: Incremented production unit stock for unload ${product.productId}");
        } else {
          print("ERROR: Production unit document not found for unload");
        }
      }
    }

    // Create document(s) in Firebase - Adding debug prints
    if (loadedProductsWithQuantity.isNotEmpty) {
      print("DEBUG: Creating LOADED stock transfer document: $LdocumentId");
      try {
        await db.collection("STOCK_TRANSFER").doc(LdocumentId).set({
          "ROUTE_NUMBER": currentRoute,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID":
          (unloadedProductsWithQuantity.isNotEmpty) ? commonId : loadedTransferId,
          "ID": LdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE":  currentStaffDetails?.staffJobRole,
          "ADDED_DATE": DateTime.now(),
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          // FIXED: Changed condition to match staffType value
          if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
        });
        print("DEBUG: Successfully created LOADED document");
      } catch (e) {
        print("ERROR: Failed to create LOADED document: $e");
      }
    }

    if (unloadedProductsWithQuantity.isNotEmpty) {
      print("DEBUG: Creating UNLOADED stock transfer document: $UdocumentId");
      try {
        await db.collection("STOCK_TRANSFER").doc(UdocumentId).set({
          "ROUTE_NUMBER": currentRoute,
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
          "TRANSFER_ID":
          (loadedProductsWithQuantity.isNotEmpty) ? commonId : unloadedTransferId,
          "ID": UdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
          int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
          int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
          "OTHER_PRODUCTS": unloadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": DateTime.now(),
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          // FIXED: Changed condition to match staffType value
          if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
        });
        print("DEBUG: Successfully created UNLOADED document");
      } catch (e) {
        print("ERROR: Failed to create UNLOADED document: $e");
      }
    }
    notifyListeners();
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
    collection('STOCK_TRANSFER')
        .where("TRANSFER_STATUS", isEqualTo: "Pending")
        .where("ADDED_BY_TYPE", isEqualTo: "Store Manager").
    get();

    for (var doc in snapshot.docs) {
      TransferModel transfer = TransferModel.fromJson(
          doc.data() as Map<String, dynamic>);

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
            (a, b) =>
            (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }

  // calculateRemainingInventory moved outside of build method
  Map<String, dynamic> calculateRemainingInventory(dynamic stockDetails,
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

      var productData = await db.collection("PRODUCTS")
          .get();

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
          Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);

          ProductClass product = ProductClass(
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

          inventoryProducts.add(product);

          if (!quantityControllers.containsKey(product.productId)) {
            quantityControllers[product.productId] = TextEditingController();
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

  // Add inventory...........

  Future<void> addInventory(BuildContext context) async {
    try {
      loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();

      List<Map<String, dynamic>> productList = [];


      for (var product in inventoryProducts) {
        String productId = product.productId;
        String quantity = quantityControllers[productId]?.text ?? "";


        if (quantity.isNotEmpty) {
          int quantityToAdd = int.parse(quantity);


          // await db
          //     .collection("REGIONS")
          //     .doc(currentStaffDetails?.staffRegionId)
          //     .collection("PRODUCTS")
          //     .doc(productId)
          //     .update({
          //   'STOCK': FieldValue.increment(quantityToAdd)
          // });


          productList.add({
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": product.productName,
            "PRODUCT_QUANTITY": quantityToAdd,
            "PRODUCT_CATEGORY": product.productCategoryName
          });
        }
      }


      if (productList.isNotEmpty) {
        await db.collection("STOCK_TRANSFER").doc(documentId).set({
          "ID": documentId,
          "ADDED_DATE": DateTime.now().millisecondsSinceEpoch.toString(),
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "OTHER_PRODUCTS": productList,
          "UNIT_NAME": selectedUnit,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "INVENTORY_STATUS": selectedCategory,
          "REMARKS": remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(filledFiveGallonBottle.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(emptyFiveGallonBottle.text) ?? 0,
        });


        Future.microtask(() {
          for (var product in inventoryProducts) {
            quantityControllers[product.productId]?.clear();
          }
          clearRemark();
          clearGallonBottle();
          notifyListeners();
        });
      }
    } catch (e) {
      print("Error adding to inventory: $e");
    }
  }


  void clearRemark() {
    remarckController.clear();
    notifyListeners();
  }

  void clearGallonBottle() {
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
    regionIds =
        regionData.map((region) => region["REGION_ID"].toString()).toList();
    regionNames =
        regionData.map((region) => region["REGION_NAME"].toString()).toList();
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

  Future<void> addStockTranferStoreManagerWareHouse() async {
    try {
      // Load staff details
      bool staffLoaded = await loadCurrentStaffDetails();

      if (!staffLoaded) {
        print("Could not load staff details. Aborting stock transfer.");
        return;
      }

      // Generate document and transfer IDs
      String loadedDocumentId = DateTime.now().add(Duration(milliseconds: 5)).millisecondsSinceEpoch.toString();
      String unloadedDocumentId = DateTime.now().add(Duration(milliseconds: 6)).millisecondsSinceEpoch.toString();

      String loadedTransferIdWareHouse = DateTime
          .now()
          .add(Duration(milliseconds: 1))
          .millisecondsSinceEpoch
          .toString();
      String unloadedTransferIdWareHouse = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
      String commonIdWareHouse = DateTime
          .now()
          .add(Duration(milliseconds: 3))
          .millisecondsSinceEpoch
          .toString();

      // Initialize product arrays
      List<Map<String, dynamic>> loadedProductsWareHouse = [];
      List<Map<String, dynamic>> unloadedProductsWareHouse = [];

      // Get selected region ID
      String selectedRegionId = regionData
          .firstWhere((region) => region["REGION_NAME"] == selectedRegion,
          orElse: () => {"REGION_ID": ""})["REGION_ID"];

      // Prepare participants array
      List<dynamic> participantsArray = [
        currentStaffDetails?.staffRegionId ?? '',
        selectedRegionId
      ];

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

      // Determine transfer ID based on product types
      String transferId = (loadedProductsWithQuantity.isNotEmpty && unloadedProductsWithQuantity.isNotEmpty)
          ? commonIdWareHouse
          : (loadedProductsWithQuantity.isNotEmpty
          ? loadedTransferIdWareHouse
          : unloadedTransferIdWareHouse);

      // Add loaded products
      if (loadedProductsWithQuantity.isNotEmpty) {
        for (var product in loadedProductsWithQuantity) {
          loadedProductsWareHouse.add({
            'productName': product.productName,
            'productCategory': product.productCategory,
            'productId': product.productId,
            'quantity': int.parse(product.controller.text),
            'transferType': 'LOADED',
            'transferId': transferId,
          });
        }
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
            'transferId': transferId,
          });
        }
      }


      WriteBatch batch = db.batch();

      // Add loaded products document
      if (loadedProductsWithQuantity.isNotEmpty) {
        DocumentReference loadedDocRef = db.collection("STOCK_TRANSFER").doc(loadedDocumentId);
        batch.set(loadedDocRef, {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute ?? [],
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": loadedDocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
          int.tryParse(loadedFiveGallonBottleWareHouseController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
          int.tryParse(loadedEmptyFiveGallonBottleWareHouseController.text) ?? 0,
          "OTHER_PRODUCTS": loadedProductsWareHouse,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": DateTime.now(),
          "TRANSFER_TO": selectedRegion,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "PARTICIPANTS": participantsArray,
        });
      }

      // Add unloaded products document
      if (unloadedProductsWithQuantity.isNotEmpty) {
        DocumentReference unloadedDocRef = db.collection("STOCK_TRANSFER").doc(unloadedDocumentId);
        batch.set(unloadedDocRef, {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute ?? [],
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": unloadedDocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
          int.tryParse(unloadedFiveGallonBottleWareHouseController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
          int.tryParse(unloadedEmptyFiveGallonBottleWareHouseController.text) ?? 0,
          "OTHER_PRODUCTS": unloadedProductsWareHouse,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": DateTime.now(),
          "TRANSFER_TO": selectedRegion,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "PARTICIPANTS": participantsArray,
        });
      }


      try {
        await batch.commit();


        clearSelection();
        getWarehousePending();
        notifyListeners();


        print("Stock transfer initiated successfully");
      } catch (e) {
        print("Error in batch write: $e");
        // Handle error (e.g., show an error message to the user)
      }
    } catch (e) {
      print("Unexpected error in stock transfer: $e");
      // Handle unexpected errors
    }
  }


  // get warehouse pending ..........

  List<TransferModel2> loadedOnlyPendingListForInventory = [];
  List<TransferModel2> unloadedOnlyPendingListForInventory = [];
  List<TransferModel2> loadedAndUnloadedListForInventory = [];

  Future<void> getWarehousePending() async {
    try {
      // Clear previous data
      loadedOnlyPendingListForInventory.clear();
      unloadedOnlyPendingListForInventory.clear();
      loadedAndUnloadedListForInventory.clear();

      // Temporary maps to help identify pairs
      Map<String, TransferModel2> loadedItemsForInventory = {};
      Map<String, TransferModel2> unloadedItemsForInventory = {};

      // Get all transfer documents
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("PARTICIPANTS", arrayContains: currentStaffDetails?.staffRegionId)
          .get();

      // Process each document
      for (var doc in snapshot.docs) {
        try {
          Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;
          TransferModel2 transferForInventory = TransferModel2.fromJson(docData);

          // Process based on transfer type
          if (transferForInventory.transferType == "LOADED") {
            if (unloadedItemsForInventory.containsKey(transferForInventory.transferId)) {
              loadedAndUnloadedListForInventory.add(transferForInventory);
              loadedAndUnloadedListForInventory.add(unloadedItemsForInventory[transferForInventory.transferId]!);
              unloadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              loadedItemsForInventory[transferForInventory.transferId!] = transferForInventory;
            }
          } else if (transferForInventory.transferType == "UNLOADED") {
            if (loadedItemsForInventory.containsKey(transferForInventory.transferId)) {
              loadedAndUnloadedListForInventory.add(loadedItemsForInventory[transferForInventory.transferId]!);
              loadedAndUnloadedListForInventory.add(transferForInventory);
              loadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              unloadedItemsForInventory[transferForInventory.transferId!] = transferForInventory;
            }
          }
        } catch (e, stackTrace) {
          print("Error processing document ${doc.id}: $e");
          print("Stack trace: $stackTrace");
        }
      }

      // Add remaining single items to their respective lists
      loadedOnlyPendingListForInventory.addAll(loadedItemsForInventory.values);
      unloadedOnlyPendingListForInventory.addAll(unloadedItemsForInventory.values);
    } catch (e, stackTrace) {
      print("Error in getInventoryPending: $e");
      print("Stack trace: $stackTrace");
    } finally {
      // Notify listeners even if there was an error
      notifyListeners();
    }
  }

  // get wareHoUSE Aproved ,.....
  List<TransferModel2> loadedOnlyApprovedListForInventory = [];
  List<TransferModel2> unloadedOnlyApprovedListForInventory = [];
  List<TransferModel2> loadedAndUnloadedApprovedListForInventory = [];

  Future<void> getWarehouseApproved() async {
    try {
      await loadCurrentStaffDetails();
      // Validate staff details
      if (currentStaffDetails?.staffRegionId == null) {
        print(' ERROR: Staff Region ID is NULL');
        return;
      }

      // Prepare region ID variations for querying
      final regionIds = [
        currentStaffDetails?.staffRegionId,
        "R${currentStaffDetails?.staffRegionId}"
      ];

      // Clear previous data
      loadedOnlyApprovedListForInventory.clear();
      unloadedOnlyApprovedListForInventory.clear();
      loadedAndUnloadedApprovedListForInventory.clear();

      // Temporary maps to help identify pairs
      Map<String, TransferModel2> loadedItemsForInventory = {};
      Map<String, TransferModel2> unloadedItemsForInventory = {};

      // Perform Firebase query with multiple filters
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("PARTICIPANTS", arrayContainsAny: regionIds)
          .get();


      // Process each document
      for (var doc in snapshot.docs) {
        try {

          Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;

          // Validate document data
          if (docData.isEmpty) {
            print(' Empty document data');
            continue;
          }

          // Convert Timestamp fields to String or DateTime
          docData = _convertTimestampFields(docData);

          // Create transfer model from document
          TransferModel2 transferForInventory = TransferModel2.fromJson(docData);


          // Process based on transfer type
          if (transferForInventory.transferType == "LOADED") {
            if (unloadedItemsForInventory.containsKey(transferForInventory.transferId)) {
              // Found matching unloaded transfer
              loadedAndUnloadedApprovedListForInventory.add(transferForInventory);
              loadedAndUnloadedApprovedListForInventory.add(
                  unloadedItemsForInventory[transferForInventory.transferId]!
              );
              unloadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              // Store loaded transfer for later matching
              loadedItemsForInventory[transferForInventory.transferId!] = transferForInventory;
            }
          } else if (transferForInventory.transferType == "UNLOADED") {
            if (loadedItemsForInventory.containsKey(transferForInventory.transferId)) {
              // Found matching loaded transfer
              loadedAndUnloadedApprovedListForInventory.add(
                  loadedItemsForInventory[transferForInventory.transferId]!
              );
              loadedAndUnloadedApprovedListForInventory.add(transferForInventory);
              loadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              // Store unloaded transfer for later matching
              unloadedItemsForInventory[transferForInventory.transferId!] = transferForInventory;
            }
          } else {
            print(' Unknown Transfer Type: ${transferForInventory.transferType}');
          }
        } catch (e, stackTrace) {
          print('Error processing individual document: $e');
          print(' Detailed Error: ${stackTrace.toString()}');
        }
      }

      // Add remaining single items to their respective lists
      loadedOnlyApprovedListForInventory.addAll(loadedItemsForInventory.values);
      unloadedOnlyApprovedListForInventory.addAll(unloadedItemsForInventory.values);


    } catch (e, stackTrace) {
      print(' Critical Error in getWarehouseApproved:');
      print('Error: $e');
      print('Detailed Trace: ${stackTrace.toString()}');
    } finally {

      notifyListeners();
    }
  }

// Helper method to convert Timestamp fields
  Map<String, dynamic> _convertTimestampFields(Map<String, dynamic> docData) {
    final convertedData = Map<String, dynamic>.from(docData);

    // Iterate through all fields and convert Timestamps
    docData.forEach((key, value) {
      if (value is Timestamp) {
        // Convert Timestamp to DateTime or String as needed
        convertedData[key] = value.toDate().toString();
      }
    });

    return convertedData;
  }


  List<TransferModel2> transfers = [];
  // update status Aptove .....
  Future<void> updateWareHouseApproval(String transferId) async {
    try {
      // Firestore document update logic
      final snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: transferId)
          .where('ADDED_BY_TYPE', isEqualTo: "Store Manager")
          .get();

      if (snapshot.docs.isEmpty) {
        throw Exception('Transfer document not found for ID: $transferId');
      }

      final doc = snapshot.docs.first;
      final currentStatus = doc['TRANSFER_STATUS'];

      // Check if already approved
      if (currentStatus == 'Approved') {
        return;
      }

      // Update Firestore document
      await doc.reference.update({
        'TRANSFER_STATUS': 'Approved',
        'APPROVED_BY': currentStaffDetails?.staffId ?? '',
        'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? '',
        'APPROVED_DATE': DateTime.now()
      });


      transfers.removeWhere((t) => t.transferId == transferId);
      getWarehousePending();
      getWarehouseApproved();
      notifyListeners();
      await Future.delayed(Duration(milliseconds: 100));

      print('Transfers after removal: ${transfers.length}');

    } catch (e) {
      print('Approval Error: $e');
      rethrow;
    }
  }




  /// get function for the operator Aproval for pending Stocks......

  List<StockTransferClass> storeManagerAprovePendingListRoute = [];
  Future getStoreManagerApprovalPendingRoute() async {
    try {
      print("Fetching region transfers...");
      storeManagerAprovePendingListRoute.clear();
      Set processedIds = {};
      String regionId = currentStaffDetails?.staffRegionId ?? '';

      // Debug print to verify region ID
      print("Current region ID: $regionId");

      // STOCK_TRANSFER collection query
      QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending", "Approval Pending","Closed"])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Operator", "Store Manager"])
          .where('TRANSFER_TO', isEqualTo: "Route")
          .get();

      print("STOCK_TRANSFER docs: ${stockTransferSnapshot.docs.length}");
      processDocuments(stockTransferSnapshot.docs, processedIds);

      // STOCK_TRANSFER_DRIVER collection query - without TRANSFER_TO check
      QuerySnapshot driverSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending", "Approval Pending"])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .get();

      print("STOCK_TRANSFER docs: ${driverSnapshot.docs.length}");
      processDocuments(driverSnapshot.docs, processedIds);

      print("Total unique transfers found: ${storeManagerAprovePendingListRoute.length}");
      notifyListeners();
    } catch (e) {
      print("Error fetching transfers: ${e.toString()}");
    }
  }

  void processDocuments(List<QueryDocumentSnapshot> docs, Set processedIds) {
    for (var doc in docs) {
      Map data = doc.data() as Map;
      String transferId = data["TRANSFER_ID"] ?? '';

      if (!processedIds.contains(transferId)) {
        processedIds.add(transferId);

        List<Map<String, dynamic>> productsList = [];
        if (data["OTHER_PRODUCTS"] is List) {
          for (var item in data["OTHER_PRODUCTS"]) {
            if (item is Map) {
              productsList.add(Map<String, dynamic>.from(item));
            }
          }
        }

        storeManagerAprovePendingListRoute.add(StockTransferClass(
          routeNumber: data["ROUTE_NUMBER"] ?? '',
          regionName: data["REGION_NAME"] ?? '',
          regionId: data["REGION_ID"] ?? '',
          transferType: data["TRANSFER_TYPE"] ?? '',
          transferId: transferId,
          id: data["ID"] ?? '',
          fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
          emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
          otherProducts: {"items": productsList},
          addedBy: data["ADDED_BY"] ?? '',
          addedByType: data["ADDED_BY_TYPE"] ?? '',
          addedDate: data["ADDED_DATE"]?.toString() ?? '',
          transferTo: data["TRANSFER_TO"] ?? '',
          transferStatus: data["TRANSFER_STATUS"] ?? '',
          approvedDate: data["APPROVED_DATE"] ?? '',
          approvedBy: data["APPROVED_BY"] ?? '',
          approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
        ));
      }
    }
    notifyListeners();
  }
  /// get function for the operator Aproval for pending Stocks  Executive ......

  List<StockTransferClass> storeManagerAprovePendingListExecutive = [];
  Future<void> getStoreManagerApprovalPendingExecutive() async {
    try {

      print("Fetching approval pending transfers for SalesExecutive...................");

      // Clear the list first
      storeManagerAprovePendingListExecutive.clear();

      String managerRegionId = currentStaffDetails?.staffRegionId ?? '';

      print("Current Manager Region ID: $managerRegionId");


      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending", "Approval Pending"])
          .where('REGION_ID', isEqualTo: managerRegionId)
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
              fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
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
          fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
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


  // save logined user details ...............

  StaffDetailsClass? currentStaffDetails;

  Future<bool> loginStoreManager(BuildContext context) async {
    try {
      final authProvider = Provider.of<AuthProviderForStoreManager>(context, listen: false);
      String mobileNumber = authProvider.mobileController.text.trim();

      if (mobileNumber.isEmpty) {
        return false;
      }
      print("Attempting login with mobile: $mobileNumber");
      print("Querying collection: STAFF_DETAILS with phone: $mobileNumber");

      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: mobileNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: "Store Manager")
          .get();

      if (staffSnapshot.docs.isEmpty) {
        print("ERROR: No staff found with this mobile number");
        return false;
      }

      Map<String, dynamic> staffData =
      staffSnapshot.docs.first.data() as Map<String, dynamic>;

      // Check if the store manager is active
      if (staffData['isDeactivated'] == true) {
        print("ERROR: Store manager account is deactivated");
        return false;
      }

      StaffDetailsClass staffDetails = StaffDetailsClass(
          staffData['STAFF_JOB_ROLE'] ?? '',
          staffSnapshot.docs.first.id,
          staffData['STAFF_REGION'] ?? '',
          staffData['STAFF_REGION_ID'] ?? '',
          staffData['STAFF_EMPLOYEE_ID'] ?? '',
          staffData['STAFF_EMIRATES_ID'] ?? '',
          staffData['STAFF_NAME'] ?? '',
          staffData['STAFF_IMAGE'] ?? '',
          staffData['STAFF_PHONE_NUMBER'] ?? '',
          staffData['STAFF_WHATSAPP_NUMBER'] ?? '',
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',
          isDeactivated: staffData['isDeactivated'] ?? false
      );

      // Set the current staff details to global variable
      currentStaffDetails = staffDetails;
      authProvider.notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('staffPhoneNumber', mobileNumber);
      await prefs.setString('staffRegionId', staffDetails.staffRegionId);

      print("Logged-in Store Manager Details");
      print("Phone Number: ${staffDetails.staffPhoneNumber}");
      print("Name: ${staffDetails.staffName}");
      print("Job Role: ${staffDetails.staffJobRole}");
      print("Region ID: ${staffDetails.staffRegionId}");

      notifyListeners();
      return true;
    } catch (e) {
      print('Error logging in store manager: $e');
      return false;
    }
  }

  // lode previus current user.......
  Future<void> loadSavedStaffDetails() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedPhone = prefs.getString('staffPhoneNumber');
      String? savedRegionId = prefs.getString('staffRegionId');
      String? staffRegion = prefs.getString('staffRegionName');

      print("Saved Phone: $savedPhone");
      print("Saved Region ID: $savedRegionId");

      if (savedPhone != null && savedPhone.isNotEmpty) {

        if (savedRegionId != null && savedRegionId.isNotEmpty) {
          currentStaffDetails = StaffDetailsClass(
              'Store Manager',
              '', // id
              staffRegion?? '',
              savedRegionId,
              '', // staffEmployeeId
              '', // staffEmiratesId
              '', // staffName
              '', // staffImage
              savedPhone, // staffPhoneNumber
              '', // staffWhatsappNumber
              [], // staffRoute
              [], // staffRouteId
              '', // activeCustomer
              isDeactivated: false
          );

          await getStoreManagerApprovalPendingRoute();
        }
      }
    } catch (e) {
      print('Error loading saved staff details: $e');
    }
  }

// all inventory reports ...........

  List<List<String>> inventoryInRows = [];
  List<List<String>> inventoryOutRows = [];
  List<List<String>> routeRows = [];
  List<List<String>> executiveRow = [];
  List<List<String>> wareHouseRow = [];

  // Inventory ...........
  Future<List<List<String>>> getInventoryInOutReports(String status) async {
    QuerySnapshot querySnapshot = await db
        .collection('STOCK_TRANSFER')
        .where('INVENTORY_STATUS', isEqualTo: status)
        .where("INVENTORY_STATUS",isEqualTo: "Inventory In")
        .where("INVENTORY_STATUS",isEqualTo: "Inventory Out")
        .get();

    List<List<String>> rows = [];

    for (var doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      InventoryReportClass transaction = InventoryReportClass.fromFirestore(data);

      // Empty Five Gallon Bottles
      rows.add([
        transaction.addedDate.toString().split(' ')[0],
        transaction.addedDate.toString().split(' ')[1].split('.')[0],
        transaction.unitName,
        transaction.emptyFiveGallonBottle.toString(),
        '0'
      ]);


      rows.add([
        transaction.addedDate.toString().split(' ')[0],
        transaction.addedDate.toString().split(' ')[1].split('.')[0],
        transaction.unitName,
        transaction.filledFiveGallonBottle.toString(),
        '0'
      ]);

      // Other Products
      for (var product in transaction.otherProducts) {
        rows.add([
          transaction.addedDate.toString().split(' ')[0],
          transaction.addedDate.toString().split(' ')[1].split('.')[0],
          transaction.unitName,
          product.productQuantity.toString(),
          '0'
        ]);
      }
    }


    if (status == 'Inventory In') {
      inventoryInRows = rows;
    } else if (status == 'Inventory Out') {
      inventoryOutRows = rows;
    }

    return rows;
  }

 // Routes...

  Future<List<List<String>>> getRouteTransferReports() async {
    QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO', isEqualTo: 'Route')
        .where('ADDED_BY_TYPE', isEqualTo: "Store Manager")
        .where('ADDED_BY_TYPE', isEqualTo: "Store Operator")
        .get();

    List<QueryDocumentSnapshot> combinedDocs = stockTransferSnapshot.docs;

    List<List<String>> routeRows = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();

      String routeNumber = data['ROUTE_NUMBER']?.toString() ?? '';
      String formattedDate = addedDate.toString().split(' ')[0];
      String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      routeRows.add([
        formattedDate,
        formattedTime,
        routeNumber,
        loadedFiveGallonBottle.toString(),
        emptyFiveGallonBottle.toString(),
        (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
      ]);

      List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
      for (var product in otherProducts) {
        int quantity = product['quantity'] ?? 0;
        String transferType = product['transferType'] ?? '';
        String productName = product['productName'] ?? '';

        routeRows.add([
          formattedDate,
          formattedTime,
          routeNumber,
          transferType == 'LOADED' ? quantity.toString() : '0',
          transferType == 'UNLOADED' ? quantity.toString() : '0',
          "0"
        ]);
      }
    }

    this.routeRows = routeRows;

    notifyListeners();

    return routeRows;
  }

  // Executive.....

  Future<List<List<String>>> getExecutiveTransferReports() async {
    QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO', isEqualTo: "SalesExecutive")
        .get();

    QuerySnapshot storeManagerTransferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO', isEqualTo: "SalesExecutive")
        .get();

    List<QueryDocumentSnapshot> combinedDocs = [
      ...stockTransferSnapshot.docs,
      ...storeManagerTransferSnapshot.docs
    ];

    List<List<String>> executiveRow = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();


      String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
      String formattedDate = addedDate.toString().split(' ')[0];
      String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;


      executiveRow.add([
        formattedDate,
        formattedTime,
        executiveName,
        loadedFiveGallonBottle.toString(),
        emptyFiveGallonBottle.toString(),
        (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
      ]);


      List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
      for (var product in otherProducts) {
        int quantity = product['quantity'] ?? 0;
        String transferType = product['transferType'] ?? '';
        String productName = product['productName'] ?? '';

        executiveRow.add([
          formattedDate,
          formattedTime,
          executiveName,
          transferType == 'LOADED' ? quantity.toString() : '0',
          transferType == 'UNLOADED' ? quantity.toString() : '0',
          "0"
        ]);
      }
    }


    this.executiveRow = executiveRow;


    notifyListeners();

    return executiveRow;
  }

// ware house.........

  Future<List<List<String>>> getWareHouseTransferReports() async {
    QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER').where("ADDED_BY_TYPE",isEqualTo: "Store Manager"
    )
        .get();

    List<QueryDocumentSnapshot> combinedDocs = stockTransferSnapshot.docs;

    List<List<String>> wareHouseRow = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();

      String transferTo = data['TRANSFER_TO'] ?? '';
      String formattedDate = addedDate.toString().split(' ')[0];
      String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      wareHouseRow.add([
        formattedDate,
        formattedTime,
        transferTo,
        loadedFiveGallonBottle.toString(),
        emptyFiveGallonBottle.toString(),
        (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
      ]);

      // Process other products
      List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
      for (var product in otherProducts) {

        int quantity = product['quantity'] ?? 0;
        String transferType = product['transferType'] ?? '';
        String productName = product['productName'] ?? '';

        wareHouseRow.add([
          formattedDate,
          formattedTime,
          transferTo,
          transferType == 'LOADED' ? quantity.toString() : '0',
          transferType == 'UNLOADED' ? quantity.toString() : '0',
          "0"
        ]);
      }
    }


    this.wareHouseRow = wareHouseRow;


    notifyListeners();

    return wareHouseRow;
  }






  TextEditingController loadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleWareHouseController = TextEditingController();

}
