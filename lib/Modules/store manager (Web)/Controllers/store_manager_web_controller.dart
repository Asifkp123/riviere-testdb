import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Constants/myColors.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../SalesManager/modalClass/deliveryOrdelModel.dart';
import '../../Store Operator/modals/class.dart';
import '../modal/modalClass.dart';
import 'authProviderForStoreManager.dart';

class StoreManagerWebProvider with ChangeNotifier {
  StoreManagerWebProvider() {
    // fetchCurrentStockStatus();
    getAllProductsForCurrentReport();
    getAllProducts();
    getProductsForInventory();
    getRegion();
    // getStoreManagerApprovalPendingRoute();
    // getStoreManagerApprovalPendingExecutive();
    // fetchSalesExecutives();
    getPendingTransfer();
    getRouteTransferReports();
    fetchProductionUnits();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;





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
      String addedDate = '';
      if (staffData['ADDED_TIME'] != null) {
        if (staffData['ADDED_TIME'] is Timestamp) {
          addedDate = DateFormat('dd-MM-yyyy').format((staffData['ADDED_TIME'] as Timestamp).toDate());
        } else if (staffData['ADDED_TIME'] is String) {
          addedDate = staffData['ADDED_TIME'];
        }
      }
      String vacationFrom = '';
      String vacationTo = '';

      if (staffData['VACATION_FROM'] != null && staffData['VACATION_FROM'] is Timestamp) {
        vacationFrom = DateFormat('dd-MM-yyyy').format((staffData['VACATION_FROM'] as Timestamp).toDate());
      }

      if (staffData['VACATION_TO'] != null && staffData['VACATION_TO'] is Timestamp) {
        vacationTo = DateFormat('dd-MM-yyyy').format((staffData['VACATION_TO'] as Timestamp).toDate());
      }
// In SalesManagerMainProvider
      final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
      // Update the currentStaffDetails object
      currentStaffDetails = StaffDetailsClass(
          staffData['TRANSFER_TO_ROUTE_NUMBER'] ??'',
          staffData['SECTION'] ??'',
          staffData['TRANSFER_TO_ROUTE_ID'] ??'',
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
          staffData['STAFF_LATITUDE']?.toString() ?? '',
          staffData['STAFF_LONGITUDE']?.toString() ?? '',
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',
          staffData['VACATION_STATUS'] ?? '',
          addedDate, vacationFrom,
          vacationTo,
          isDeactivated: staffData['isDeactivated'] ?? false,
        staffData['CREDIT_LIMIT'] ?? 0,
      );

      print("Loaded staff details: ${staffData['STAFF_REGION']} (Region ID: ${staffData['STAFF_REGION_ID']})");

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

  final Map<String, TextEditingController> _controllers = {};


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
  /// for StockTransfer.........................................
  ///
  ///   // get Routes.............

  // Future<List<String>> getRoutesNames() async {
  //   List<String> routeNames = [];
  //   try {
  //     QuerySnapshot querySnapshot = await db.collection("ROUTES").
  //         where("REGION_NAME",isEqualTo: currentStaffDetails?.staffRegion).
  //     get();
  //     if (querySnapshot.docs.isNotEmpty) {
  //       routeNames = querySnapshot.docs
  //           .map(
  //               (doc) => (doc.data() as Map<String, dynamic>)["ROUTE_NO"] ?? '')
  //           .where((name) => name.isNotEmpty)
  //           .cast<String>()
  //           .toList();
  //     }
  //   } catch (e) {
  //     print("Error fetching route names: $e");
  //   }
  //   return routeNames;
  // }

  String get selectedForStock => _selected;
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
  Future<List<String>> getRouteNumbersByRegionId(String regionId) async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionId");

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
  // for stcok transfer route dropdown .........
 TextEditingController routeController = TextEditingController();

  List<String> assignedRoutes = [];
  Future<void> loadRoutesForRegion(String regionName) async {
    assignedRoutes = await getRouteNumbersByRegion(regionName);

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  // List<String> routeNames = [];
  //
  // Future<void> getRoutes() async {
  //   routeNames = await getRoutesNames();
  //   print("Routes Fetched: $routeNames");
  //   notifyListeners();
  // }

  // selection staff type..........
  Future<void> loadRoutes(String regionId) async {
    try {
      print("Loading routes for region: $regionId");
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      QuerySnapshot snapshot2 = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      Set<String> uniqueRoutes = {};
      for (var doc in snapshot.docs) {
        String route = (doc.data() as Map<String, dynamic>)['ROUTE_NUMBER']?.toString() ?? '';
        if (route.isNotEmpty) uniqueRoutes.add(route);
      }
      for (var doc in snapshot2.docs) {
        String route = (doc.data() as Map<String, dynamic>)['ROUTE_NUMBER']?.toString() ?? '';
        if (route.isNotEmpty) uniqueRoutes.add(route);
      }

      assignedRoutes.clear();
      assignedRoutes.addAll(uniqueRoutes.toList());
      print("Loaded routes: $assignedRoutes");
      notifyListeners();
    } catch (e) {
      print("Error loading routes: $e");
    }
  }
  int currentPage = 1;
  int itemsPerPage = 2;

  // Getter for paginated data
  List<DeliveryOrder> get paginatedDeliveryOrderList {
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = startIndex + itemsPerPage;
    return deliveryOrderList.sublist(
      startIndex,
      endIndex > deliveryOrderList.length ? deliveryOrderList.length : endIndex,
    );
  }


  int get totalPages {
    return (deliveryOrderList.length / itemsPerPage).ceil();
  }

  void setPage(int page) {
    if (page >= 1 && page <= totalPages) {
      currentPage = page;
      notifyListeners();
    }
  }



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
    selectedRouteForCurrentReport = value;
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
    loadedEmptyFiveGallonBottleController.clear();
    loadingFiveGallonBottleController.clear();
    loadingFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();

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

  List<ProductClass> filledFiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];

  Future<void> fetchFiveGallonBottles() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('PRODUCTS')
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
            case 'Others':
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
      fetchFiveGallonBottles();
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    }
  }




  // add Stock function....................................

  // Future<void> addStockTranferStoreManager() async {
  //   isLoadingStock = true;
  //   notifyListeners();
  //   await loadCurrentStaffDetails();
  //   String currentRoute = this.selectedRoute;
  //
  //   // Generate unique IDs
  //   String LdocumentId = DateTime.now().add(Duration(milliseconds: 5)).millisecondsSinceEpoch.toString();
  //   String UdocumentId = DateTime.now().add(Duration(milliseconds: 6)).millisecondsSinceEpoch.toString();
  //   String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
  //   String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
  //   String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();
  //
  //   List<Map<String, dynamic>> loadedProducts = [];
  //   List<Map<String, dynamic>> unloadedProducts = [];
  //
  //   // Filter products with valid quantities
  //   List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList
  //       .where((product) => product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0)
  //       .toList();
  //
  //   List<UnloadedClassStoreManager> unloadedProductsWithQuantity = unloadedList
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
  //   clearSelection();
  //   await verifyStockConsistency();
  //   getStoreManagerApprovalPendingRoute();
  //   getStoreManagerApprovalPendingExecutive();
  //   isLoadingStock = true;
  //   notifyListeners();
  // }

  bool isLoadingStock = false;
  Future<void> addStockTranferStoreManager() async {
    isLoadingStock = true;
    notifyListeners();
    await loadCurrentStaffDetails();
    String currentRoute = this.selectedRoute;

    // Generate unique IDs
    String LdocumentId = DateTime.now().add(Duration(milliseconds: 5)).millisecondsSinceEpoch.toString();
    String UdocumentId = DateTime.now().add(Duration(milliseconds: 6)).millisecondsSinceEpoch.toString();
    String loadedTransferId = DateTime.now().add(Duration(milliseconds: 1)).millisecondsSinceEpoch.toString();
    String unloadedTransferId = DateTime.now().add(Duration(milliseconds: 2)).millisecondsSinceEpoch.toString();
    String commonId = DateTime.now().add(Duration(milliseconds: 3)).millisecondsSinceEpoch.toString();

    // Create a batch to handle multiple writes
    WriteBatch batch = db.batch();

    // Prepare cached references for database
    DocumentReference? productionUnitDocRef;
    DocumentReference? warehouseDocRef;
    DocumentReference? inventoryDocRef;
    DocumentReference? recipientDocRef;
    String? filledBottleProductId;
    String emptyBottleProductId = "1743759795190";

    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Filter products with valid quantities
    List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList
        .where((product) => product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0)
        .toList();

    List<UnloadedClassStoreManager> unloadedProductsWithQuantity = unloadedList
        .where((product) => product.controller.text.isNotEmpty && int.parse(product.controller.text) > 0)
        .toList();

    bool hasFiveGallonBottleOperations = false;

    // Check if there are any Five Gallon Bottle operations
    if ((int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
      hasFiveGallonBottleOperations = true;
    }

    // 1. Fetch all required document references at once
    print("Fetching document references...");

    // Get Production Unit doc
    QuerySnapshot productionUnitQuery = await db.collection("STOCKS")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB").get();

    if (productionUnitQuery.docs.isNotEmpty) {
      productionUnitDocRef = db.collection("STOCKS").doc(productionUnitQuery.docs.first.id);
    }

    // Get warehouse doc
    QuerySnapshot warehouseQuery = await db.collection("STOCKS")
        .where("TYPE", isEqualTo: "WAREHOUSE")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB").get();

    if (warehouseQuery.docs.isNotEmpty) {
      warehouseDocRef = db.collection("STOCKS").doc(warehouseQuery.docs.first.id);
    }

    // Get inventory document
    QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .where("INVENTORY_STATUS", isEqualTo: "Inventory In").get();

    if (inventoryQuery.docs.isNotEmpty) {
      inventoryDocRef = db.collection("STOCK_TRANSFER").doc(inventoryQuery.docs.first.id);
    }

    // Get recipient reference (Route or Sales Executive)
    if (staffType == 'Route') {
      QuerySnapshot routeQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("TYPE_NAME", isEqualTo: selectedRoute).get();

      if (routeQuery.docs.isNotEmpty) {
        recipientDocRef = db.collection("STOCKS").doc(routeQuery.docs.first.id);
      }
    } else if (staffType == 'Sales Executive') {
      QuerySnapshot execQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("TYPE_NAME", isEqualTo: selectedExecutive).get();

      if (execQuery.docs.isNotEmpty) {
        recipientDocRef = db.collection("STOCKS").doc(execQuery.docs.first.id);
      }
    }

    // Get filled bottle product ID if needed
    if (hasFiveGallonBottleOperations) {
      QuerySnapshot filledBottleQuery = await db.collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle").get();

      for (var doc in filledBottleQuery.docs) {
        String id = doc.get("PRODUCT_ID");
        if (id != emptyBottleProductId) {
          filledBottleProductId = id;
          print("Found Filled Bottle Product ID: $filledBottleProductId");
          break;
        }
      }
    }

    // 2. Process loaded products
    if (loadedProductsWithQuantity.isNotEmpty) {
      print("Processing loaded products...");

      // Prepare loaded products data
      for (var product in loadedProductsWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);

        loadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferType': 'LOADED',
          'transferId': (unloadedProductsWithQuantity.isNotEmpty ||
              (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
              (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : loadedTransferId,
        });

        // Fetch current inventory data
        if (inventoryDocRef != null) {
          DocumentSnapshot inventorySnapshot = await inventoryDocRef.get();
          List<dynamic> inventoryProducts = inventorySnapshot.get("OTHER_PRODUCTS") ?? [];
          int productIndex = inventoryProducts.indexWhere((item) => item['productId'] == product.productId);

          if (productIndex >= 0) {
            // Update existing inventory product
            List<dynamic> updatedProducts = List.from(inventoryProducts);
            int currentQuantity = updatedProducts[productIndex]['quantity'] ?? 0;
            updatedProducts[productIndex] = {
              ...updatedProducts[productIndex],
              'quantity': currentQuantity - quantityToTransfer
            };

            batch.update(inventoryDocRef, {
              "OTHER_PRODUCTS": updatedProducts
            });
          }
        }

        // Update Production Unit product
        if (productionUnitDocRef != null) {
          DocumentReference prodProductRef = productionUnitDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot prodProductSnapshot = await prodProductRef.get();

          if (prodProductSnapshot.exists) {
            int currentStock = prodProductSnapshot.get("STOCK") ?? 0;
            batch.update(prodProductRef, {
              "STOCK": currentStock - quantityToTransfer
            });
          }
        }

        // Update Warehouse product
        if (warehouseDocRef != null) {
          DocumentReference warehouseProductRef = warehouseDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot warehouseProductSnapshot = await warehouseProductRef.get();

          if (warehouseProductSnapshot.exists) {
            int currentStock = warehouseProductSnapshot.get("STOCK") ?? 0;
            batch.update(warehouseProductRef, {
              "STOCK": currentStock - quantityToTransfer,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }

        // Update recipient product
        if (recipientDocRef != null) {
          DocumentReference recipientProductRef = recipientDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot recipientProductSnapshot = await recipientProductRef.get();

          if (recipientProductSnapshot.exists) {
            int currentStock = recipientProductSnapshot.get("STOCK") ?? 0;
            batch.update(recipientProductRef, {
              "STOCK": currentStock + quantityToTransfer
            });
          } else {
            batch.set(recipientProductRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": product.productName,
              "PRODUCT_CATEGORY": product.productCategory
            });
          }
        }
      }
    }

    // 3. Process unloaded products
    if (unloadedProductsWithQuantity.isNotEmpty) {
      print("Processing unloaded products...");

      // Prepare unloaded products data
      for (var product in unloadedProductsWithQuantity) {
        int quantityToTransfer = int.parse(product.controller.text);

        unloadedProducts.add({
          'productName': product.productName,
          'productCategory': product.productCategory,
          'productId': product.productId,
          'quantity': quantityToTransfer,
          'transferType': 'UNLOADED',
          'transferId': (loadedProductsWithQuantity.isNotEmpty ||
              (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
              (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : unloadedTransferId,
        });

        // Update recipient product (decrease)
        if (recipientDocRef != null) {
          DocumentReference recipientProductRef = recipientDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot recipientProductSnapshot = await recipientProductRef.get();

          if (recipientProductSnapshot.exists) {
            int currentStock = recipientProductSnapshot.get("STOCK") ?? 0;
            batch.update(recipientProductRef, {
              "STOCK": currentStock - quantityToTransfer
            });
          }
        }

        // Update Production Unit product (increase)
        if (productionUnitDocRef != null) {
          DocumentReference prodProductRef = productionUnitDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot prodProductSnapshot = await prodProductRef.get();

          if (prodProductSnapshot.exists) {
            int currentStock = prodProductSnapshot.get("STOCK") ?? 0;
            batch.update(prodProductRef, {
              "STOCK": currentStock + quantityToTransfer
            });
          } else {
            // Only create if adding stock
            QuerySnapshot productQuery = await db.collection("PRODUCTS").where("PRODUCT_ID", isEqualTo: product.productId).get();
            String productName = product.productName;
            String productCategory = product.productCategory;

            batch.set(prodProductRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": productName,
              "PRODUCT_CATEGORY": productCategory
            });
          }
        }

        // Update inventory
        if (inventoryDocRef != null) {
          DocumentSnapshot inventorySnapshot = await inventoryDocRef.get();
          List<dynamic> inventoryProducts = inventorySnapshot.get("OTHER_PRODUCTS") ?? [];
          int productIndex = inventoryProducts.indexWhere((item) => item['productId'] == product.productId);

          if (productIndex >= 0) {
            List<dynamic> updatedProducts = List.from(inventoryProducts);
            int currentQuantity = updatedProducts[productIndex]['quantity'] ?? 0;
            updatedProducts[productIndex] = {
              ...updatedProducts[productIndex],
              'quantity': currentQuantity + quantityToTransfer
            };

            batch.update(inventoryDocRef, {
              "OTHER_PRODUCTS": updatedProducts
            });
          } else if (quantityToTransfer > 0) {
            List<dynamic> updatedProducts = List.from(inventoryProducts);
            updatedProducts.add({
              'productName': product.productName,
              'productId': product.productId,
              'quantity': quantityToTransfer
            });

            batch.update(inventoryDocRef, {
              "OTHER_PRODUCTS": updatedProducts
            });
          }
        }

        // Update Warehouse product
        if (warehouseDocRef != null) {
          DocumentReference warehouseProductRef = warehouseDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot warehouseProductSnapshot = await warehouseProductRef.get();

          if (warehouseProductSnapshot.exists) {
            int currentStock = warehouseProductSnapshot.get("STOCK") ?? 0;
            batch.update(warehouseProductRef, {
              "STOCK": currentStock + quantityToTransfer,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          } else if (quantityToTransfer > 0) {
            QuerySnapshot productQuery = await db.collection("PRODUCTS").where("PRODUCT_ID", isEqualTo: product.productId).get();
            String productName = product.productName;
            String productCategory = product.productCategory;

            batch.set(warehouseProductRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": productName,
              "PRODUCT_CATEGORY": productCategory,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }
      }
    }

    // 4. Process Five Gallon Bottle operations
    if (hasFiveGallonBottleOperations) {
      print("Processing Five Gallon Bottle operations...");

      int loadedFilledBottles = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles = int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
      int unloadedFilledBottles = int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
      int unloadedEmptyBottles = int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

      // Handle loaded bottles
      if (loadedFilledBottles > 0 || loadedEmptyBottles > 0) {
        // Update inventory
        if (inventoryDocRef != null) {
          batch.update(inventoryDocRef, {
            'FILLED_FIVE_GALLON_BOTTLE': FieldValue.increment(-loadedFilledBottles),
            'EMPTY_FIVE_GALLON_BOTTLE': FieldValue.increment(-loadedEmptyBottles),
            'LAST_UPDATED': DateTime.now(),
          });
        }

        // Update warehouse
        if (warehouseDocRef != null) {
          batch.update(warehouseDocRef, {
            'FILLED_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(-loadedFilledBottles),
            'EMPTY_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(-loadedEmptyBottles),
            'LAST_UPDATED': DateTime.now()
          });

          // Update warehouse products collection
          if (filledBottleProductId != null && loadedFilledBottles > 0) {
            DocumentReference filledBottleRef = warehouseDocRef.collection("PRODUCTS").doc(filledBottleProductId);
            DocumentSnapshot filledBottleDoc = await filledBottleRef.get();

            if (filledBottleDoc.exists) {
              batch.update(filledBottleRef, {
                "STOCK": FieldValue.increment(-loadedFilledBottles),
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            }
          }

          if (loadedEmptyBottles > 0) {
            DocumentReference emptyBottleRef = warehouseDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
            DocumentSnapshot emptyBottleDoc = await emptyBottleRef.get();

            if (emptyBottleDoc.exists) {
              batch.update(emptyBottleRef, {
                "STOCK": FieldValue.increment(-loadedEmptyBottles),
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            }
          }
        }

        // Update recipient
        if (recipientDocRef != null) {
          batch.update(recipientDocRef, {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedFilledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedEmptyBottles),
            "LAST_UPDATED": DateTime.now()
          });

          // Update recipient products collection
          if (filledBottleProductId != null && loadedFilledBottles > 0) {
            DocumentReference recipientFilledRef = recipientDocRef.collection("PRODUCTS").doc(filledBottleProductId);
            DocumentSnapshot recipientFilledDoc = await recipientFilledRef.get();

            if (recipientFilledDoc.exists) {
              batch.update(recipientFilledRef, {
                "STOCK": FieldValue.increment(loadedFilledBottles)
              });
            } else {
              batch.set(recipientFilledRef, {
                "STOCK": loadedFilledBottles,
                "PRODUCT_NAME": "Filled Fivegallon Bottle",
                "PRODUCT_CATEGORY": "Five Gallon Bottle"
              });
            }
          }

          if (loadedEmptyBottles > 0) {
            DocumentReference recipientEmptyRef = recipientDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
            DocumentSnapshot recipientEmptyDoc = await recipientEmptyRef.get();

            if (recipientEmptyDoc.exists) {
              batch.update(recipientEmptyRef, {
                "STOCK": FieldValue.increment(loadedEmptyBottles)
              });
            } else {
              batch.set(recipientEmptyRef, {
                "STOCK": loadedEmptyBottles,
                "PRODUCT_NAME": "Empty Fivegallon Bottle",
                "PRODUCT_CATEGORY": "Five Gallon Bottle"
              });
            }
          }
        }
      }

      // Handle unloaded bottles
      if (unloadedFilledBottles > 0 || unloadedEmptyBottles > 0) {
        // Update inventory
        if (inventoryDocRef != null) {
          batch.update(inventoryDocRef, {
            'FILLED_FIVE_GALLON_BOTTLE': FieldValue.increment(unloadedFilledBottles),
            'EMPTY_FIVE_GALLON_BOTTLE': FieldValue.increment(unloadedEmptyBottles),
            'LAST_UPDATED': DateTime.now(),
          });
        }

        // Update recipient
        if (recipientDocRef != null) {
          batch.update(recipientDocRef, {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-unloadedFilledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-unloadedEmptyBottles),
            "LAST_UPDATED": DateTime.now()
          });

          // Update recipient products
          if (filledBottleProductId != null && unloadedFilledBottles > 0) {
            DocumentReference recipientFilledRef = recipientDocRef.collection("PRODUCTS").doc(filledBottleProductId);
            DocumentSnapshot recipientFilledDoc = await recipientFilledRef.get();

            if (recipientFilledDoc.exists) {
              batch.update(recipientFilledRef, {
                "STOCK": FieldValue.increment(-unloadedFilledBottles)
              });
            }
          }

          if (unloadedEmptyBottles > 0) {
            DocumentReference recipientEmptyRef = recipientDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
            DocumentSnapshot recipientEmptyDoc = await recipientEmptyRef.get();

            if (recipientEmptyDoc.exists) {
              batch.update(recipientEmptyRef, {
                "STOCK": FieldValue.increment(-unloadedEmptyBottles)
              });
            }
          }
        }

        // Update warehouse
        if (warehouseDocRef != null) {
          batch.update(warehouseDocRef, {
            'FILLED_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(unloadedFilledBottles),
            'EMPTY_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(unloadedEmptyBottles),
            'LAST_UPDATED': DateTime.now()
          });

          // Update warehouse products
          if (filledBottleProductId != null && unloadedFilledBottles > 0) {
            DocumentReference filledBottleRef = warehouseDocRef.collection("PRODUCTS").doc(filledBottleProductId);
            DocumentSnapshot filledBottleDoc = await filledBottleRef.get();

            if (filledBottleDoc.exists) {
              batch.update(filledBottleRef, {
                "STOCK": FieldValue.increment(unloadedFilledBottles),
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            } else {
              batch.set(filledBottleRef, {
                "STOCK": unloadedFilledBottles,
                "PRODUCT_NAME": "Filled Fivegallon Bottle",
                "PRODUCT_CATEGORY": "Five Gallon Bottle",
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            }
          }

          if (unloadedEmptyBottles > 0) {
            DocumentReference emptyBottleRef = warehouseDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
            DocumentSnapshot emptyBottleDoc = await emptyBottleRef.get();

            if (emptyBottleDoc.exists) {
              batch.update(emptyBottleRef, {
                "STOCK": FieldValue.increment(unloadedEmptyBottles),
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            } else {
              batch.set(emptyBottleRef, {
                "STOCK": unloadedEmptyBottles,
                "PRODUCT_NAME": "Empty Fivegallon Bottle",
                "PRODUCT_CATEGORY": "Five Gallon Bottle",
                "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
              });
            }
          }
        }
      }
    }

    // 5. Create transfer documents
    if (loadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {

      DocumentReference loadedTransferRef = db.collection("STOCK_TRANSFER").doc(LdocumentId);

      batch.set(loadedTransferRef, {
        "ROUTE_NUMBER": currentRoute,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : loadedTransferId,
        "ID": LdocumentId,
        "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "DAILY_CLOSING_STATUS": "Pending",
        "DAILY_CLOSING_UPDATED_BY_DATE": "",
        "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {

      DocumentReference unloadedTransferRef = db.collection("STOCK_TRANSFER").doc(UdocumentId);

      batch.set(unloadedTransferRef, {
        "ROUTE_NUMBER": currentRoute,
        "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
        "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) ? commonId : unloadedTransferId,
        "ID": UdocumentId,
        "FILLED_FIVE_GALLON_BOTTLE": int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": DateTime.now(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "DAILY_CLOSING_STATUS": "Pending",
        "DAILY_CLOSING_UPDATED_BY_DATE": "",
        "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
        if (staffType == 'Sales Executive') "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }

    // 6. Commit the batch
    print("Committing batch operations...");
    await batch.commit();
    print("Batch operations committed successfully.");

    // 7. Final operations
    clearSelection();
    await verifyStockConsistency();
    getStoreManagerApprovalPendingRoute();
    getStoreManagerApprovalPendingExecutive();
    isLoadingStock = false;
    notifyListeners();
  }

  Future<void> verifyStockConsistency() async {
    try {
      print("==== VERIFYING STOCK ====");

      // Get inventory data
      QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isEmpty) {
        print("No inventory document found!");
        return;
      }

      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> inventoryProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];

      // Get warehouse data
      QuerySnapshot warehouseQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print("No warehouse document found!");
        return;
      }

      String warehouseDocId = warehouseQuery.docs.first.id;

      // Check each inventory product against warehouse
      for (var invProduct in inventoryProducts) {
        String productId = invProduct['productId'];
        int invQuantity = invProduct['quantity'] ?? 0;

        DocumentSnapshot warehouseProductDoc = await db.collection("STOCKS")
            .doc(warehouseDocId)
            .collection("PRODUCTS")
            .doc(productId)
            .get();

        if (warehouseProductDoc.exists) {
          int warehouseQuantity = warehouseProductDoc.get("STOCK") ?? 0;

          if (invQuantity != warehouseQuantity) {
            print("MISMATCH FOUND: Product ${invProduct['productName']} (ID: $productId)");
            print("  Inventory: $invQuantity, Warehouse: $warehouseQuantity");

            // Fix the mismatch by updating warehouse to match inventory
            await db.collection("STOCKS")
                .doc(warehouseDocId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": invQuantity,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });

            print("  FIXED: Warehouse updated to match inventory ($invQuantity)");
          } else {
            print("✓ Product ${invProduct['productName']} consistent: $invQuantity");
          }
        } else {
          print("WARNING: Product ${invProduct['productName']} exists in inventory but not in warehouse!");
        }
      }

      print("==== VERIFICATION COMPLETE ====");
    } catch (e) {
      print("Error verifying stock consistency: $e");
    }
  }

// Add this function to your code to force synchronization
  Future<void> forceSynchronizeInventoryWithWarehouse() async {
    try {
      print("==== STARTING FORCED SYNCHRONIZATION ====");

      // Get inventory data
      QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isEmpty) {
        print("No inventory document found!");
        return;
      }

      var inventoryDoc = inventoryQuery.docs.first;
      List<dynamic> inventoryProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];

      // Get warehouse data
      QuerySnapshot warehouseQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print("No warehouse document found!");
        return;
      }

      String warehouseDocId = warehouseQuery.docs.first.id;

      // Update all inventory products in warehouse
      for (var invProduct in inventoryProducts) {
        String productId = invProduct['productId'];
        String productName = invProduct['productName'];
        int invQuantity = invProduct['quantity'] ?? 0;

        // Get product category from products collection
        String productCategory = "";
        QuerySnapshot productQuery = await db.collection("PRODUCTS").where("PRODUCT_ID", isEqualTo: productId).get();
        if (productQuery.docs.isNotEmpty) {
          productCategory = productQuery.docs.first.get("PRODUCT_CATEGORY") ?? "";
        }

        // Check if product exists in warehouse
        DocumentSnapshot warehouseProductDoc = await db.collection("STOCKS")
            .doc(warehouseDocId)
            .collection("PRODUCTS")
            .doc(productId)
            .get();

        if (warehouseProductDoc.exists) {
          // Update existing product
          await db.collection("STOCKS")
              .doc(warehouseDocId)
              .collection("PRODUCTS")
              .doc(productId)
              .update({
            "STOCK": invQuantity,
            "PRODUCT_NAME": productName,
            "PRODUCT_CATEGORY": productCategory,
            "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
          });

          print("Updated warehouse product: $productName to quantity: $invQuantity");
        } else {
          // Create new product in warehouse
          await db.collection("STOCKS")
              .doc(warehouseDocId)
              .collection("PRODUCTS")
              .doc(productId)
              .set({
            "STOCK": invQuantity,
            "PRODUCT_NAME": productName,
            "PRODUCT_CATEGORY": productCategory,
            "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
          });

          print("Created new warehouse product: $productName with quantity: $invQuantity");
        }
      }

      print("==== FORCED SYNCHRONIZATION COMPLETE ====");
    } catch (e) {
      print("Error during forced synchronization: $e");
    }
  }

// Helper function to update production unit stock
  Future<void> _updateProductionUnitStock(String docId, String productId, int quantityChange) async {
    try {
      DocumentSnapshot prodDoc = await db.collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (prodDoc.exists) {
        int currentStock = prodDoc.get("STOCK") ?? 0;
        int newStock = currentStock + quantityChange;

        await db.collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .update({"STOCK": newStock});

        print("Production Unit stock updated from $currentStock to $newStock");
      } else if (quantityChange > 0) {
        // Only create new document if adding stock
        await db.collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({
          "STOCK": quantityChange,
          "PRODUCT_NAME": prodDoc["PRODUCT_NAME"] ?? "",
          "PRODUCT_CATEGORY": prodDoc["PRODUCT_CATEGORY"] ?? ""
        });
        print("New Production Unit product created with stock: $quantityChange");
      }
    } catch (e) {
      print("Error updating production unit stock: $e");
    }
  }

// Helper function to update warehouse stock
  Future<void> _updateWarehouseStock(String docId, String productId, int quantityChange) async {
    try {
      // First, update the warehouse stock
      DocumentSnapshot doc = await db.collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        int currentStock = data["STOCK"] ?? 0;
        int newStock = currentStock + quantityChange;

        // IMPORTANT: Make sure warehouse stock exactly matches the inventory
        // Get the current inventory quantity to ensure warehouse matches it
        QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
            .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
            .get();

        if (inventoryQuery.docs.isNotEmpty) {
          var inventoryDoc = inventoryQuery.docs.first;
          List<dynamic> otherProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts.indexWhere((item) => item['productId'] == productId);

          if (productIndex >= 0) {
            // Get the current inventory quantity
            int inventoryQuantity = otherProducts[productIndex]['quantity'] ?? 0;

            // Set warehouse stock to exactly match inventory after changes
            // This ensures synchronization between inventory and warehouse
            await db.collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": inventoryQuantity,  // Use exact inventory quantity
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });

            print("Warehouse stock synchronized with inventory: product $productId, new stock: $inventoryQuantity");
          } else {
            // If not found in inventory but we're adding stock, create with the change amount
            await db.collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": newStock,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });

            print("Warehouse stock updated from $currentStock to $newStock for product $productId (not in inventory)");
          }
        } else {
          // Fallback if inventory document not found
          await db.collection("STOCKS")
              .doc(docId)
              .collection("PRODUCTS")
              .doc(productId)
              .update({
            "STOCK": newStock,
            "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
          });

          print("Warehouse stock updated from $currentStock to $newStock for product $productId (no inventory doc)");
        }
      } else if (quantityChange > 0) {
        // Only create new document if adding stock
        QuerySnapshot productQuery = await db.collection("PRODUCTS").where("PRODUCT_ID", isEqualTo: productId).get();
        String productName = "";
        String productCategory = "";

        if (productQuery.docs.isNotEmpty) {
          productName = productQuery.docs.first.get("NAME") ?? "";
          productCategory = productQuery.docs.first.get("PRODUCT_CATEGORY") ?? "";
        }

        // Get inventory quantity if exists
        int stockQuantity = quantityChange;
        QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
            .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
            .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
            .get();

        if (inventoryQuery.docs.isNotEmpty) {
          var inventoryDoc = inventoryQuery.docs.first;
          List<dynamic> otherProducts = inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts.indexWhere((item) => item['productId'] == productId);

          if (productIndex >= 0) {
            // Use inventory quantity
            stockQuantity = otherProducts[productIndex]['quantity'] ?? quantityChange;
          }
        }

        await db.collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({
          "STOCK": stockQuantity,  // Use inventory quantity or the change amount
          "PRODUCT_NAME": productName,
          "PRODUCT_CATEGORY": productCategory,
          "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
        });

        print("New warehouse product created with stock: $stockQuantity");
      } else {
        print("Cannot decrement stock for non-existent product: $productId");
      }

    } catch (e) {
      print("Error updating warehouse: $e");
    }
  }

// Helper function to update inventory documents
  Future<void> _updateInventoryDocuments(String productId, int quantityChange, String productName) async {
    try {
      // Update the inventory document directly with the quantity change
      // This ensures inventory is updated correctly regardless of warehouse values
      QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isNotEmpty) {
        var doc = inventoryQuery.docs.first;
        List<dynamic> otherProducts = doc.get("OTHER_PRODUCTS") ?? [];
        int productIndex = otherProducts.indexWhere((item) => item['productId'] == productId);

        if (productIndex >= 0) {
          // Use a temporary list to avoid direct modification
          List<dynamic> updatedProducts = List.from(otherProducts);

          // Get current quantity and add the change
          int currentQuantity = updatedProducts[productIndex]['quantity'] ?? 0;
          int newQuantity = currentQuantity + quantityChange;

          print("Inventory before update - product: $productName, current quantity: $currentQuantity, change: $quantityChange, new quantity: $newQuantity");

          // Update the quantity
          updatedProducts[productIndex] = {
            ...updatedProducts[productIndex],
            'quantity': newQuantity
          };

          // Update the document
          await db.collection("STOCK_TRANSFER").doc(doc.id).update({
            "OTHER_PRODUCTS": updatedProducts
          });

          print("Inventory updated - product: $productName, new quantity: $newQuantity");
        } else if (quantityChange > 0) {
          // Only add new product if adding stock
          List<dynamic> updatedProducts = List.from(otherProducts);
          updatedProducts.add({
            'productName': productName,
            'productId': productId,
            'quantity': quantityChange
          });

          await db.collection("STOCK_TRANSFER").doc(doc.id).update({
            "OTHER_PRODUCTS": updatedProducts
          });
          print("New product added to inventory with quantity: $quantityChange");
        }
      }
    } catch (e) {
      print("Error updating inventory: $e");
    }
  }

// Helper function to update recipient stock (Route or Sales Executive)
  Future<void> _updateRecipientStock(String productId, int quantityChange, String productName, String productCategory) async {
    try {
      if (staffType == 'Route') {
        QuerySnapshot routeQuery = await db.collection("STOCKS")
            .where("TYPE", isEqualTo: "Route")
            .where("TYPE_NAME", isEqualTo: selectedRoute)
            .get();

        if (routeQuery.docs.isNotEmpty) {
          String docId = routeQuery.docs.first.id;
          await _updateStockDocument(docId, productId, quantityChange, productName, productCategory);
        }
      } else if (staffType == "Sales Executive") {
        QuerySnapshot execQuery = await db.collection("STOCKS")
            .where("TYPE", isEqualTo: "Sales Executive")
            .where("TYPE_NAME", isEqualTo: selectedExecutive)
            .get();

        if (execQuery.docs.isNotEmpty) {
          String docId = execQuery.docs.first.id;
          await _updateStockDocument(docId, productId, quantityChange, productName, productCategory);
        }
      }
    } catch (e) {
      print("Error updating recipient stock: $e");
    }
  }



  Future<String> _getFilledBottleProductId() async {
    try {
      QuerySnapshot filledBottleQuery = await db.collection("PRODUCTS")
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

      int loadedFilledBottles = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles = int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      print("DEBUGGING: Updating recipient with filled bottles: $loadedFilledBottles, empty bottles: $loadedEmptyBottles");
      print("DEBUGGING: Staff type: $staffType, Route: $selectedRoute, Executive: $selectedExecutive");

      if (staffType == 'Route') {
        QuerySnapshot routeQuery = await db.collection("STOCKS")
            .where("TYPE", isEqualTo: "Route")
            .where("TYPE_NAME", isEqualTo: selectedRoute)
            .get();

        print("DEBUGGING: Found ${routeQuery.docs.length} matching route documents");

        if (routeQuery.docs.isNotEmpty) {
          String docId = routeQuery.docs.first.id;
          print("DEBUGGING: Route stock document ID: $docId");

          // Update filled bottles
          if (loadedFilledBottles > 0 && filledBottleProductId != null) {
            print("DEBUGGING: Updating filled bottles for route");
            await _updateStockDocument(docId, filledBottleProductId, loadedFilledBottles, "Filled Fivegallon Bottle", "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedFilledBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Route filled bottles updated");
          }

          // Update empty bottles
          if (loadedEmptyBottles > 0) {
            print("DEBUGGING: Updating empty bottles for route");
            await _updateStockDocument(docId, emptyBottleProductId, loadedEmptyBottles, "Empty Fivegallon Bottle", "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedEmptyBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Route empty bottles updated");
          }
        } else {
          print("DEBUGGING: No matching route found for $selectedRoute");
        }
      } else if (staffType == "Sales Executive") {
        QuerySnapshot execQuery = await db.collection("STOCKS")
            .where("TYPE", isEqualTo: "Sales Executive")
            .where("TYPE_NAME", isEqualTo: selectedExecutive)
            .get();

        print("DEBUGGING: Found ${execQuery.docs.length} matching executive documents");

        if (execQuery.docs.isNotEmpty) {
          String docId = execQuery.docs.first.id;
          print("DEBUGGING: Executive stock document ID: $docId");

          // Update filled bottles
          if (loadedFilledBottles > 0 && filledBottleProductId != null) {
            print("DEBUGGING: Updating filled bottles for executive");
            await _updateStockDocument(docId, filledBottleProductId, loadedFilledBottles, "Filled Fivegallon Bottle", "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedFilledBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Executive filled bottles updated");
          }

          // Update empty bottles
          if (loadedEmptyBottles > 0) {
            print("DEBUGGING: Updating empty bottles for executive");
            await _updateStockDocument(docId, emptyBottleProductId, loadedEmptyBottles, "Empty Fivegallon Bottle", "Five Gallon Bottle");
            await db.collection("STOCKS").doc(docId).update({
              "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(loadedEmptyBottles),
              "LAST_UPDATED": DateTime.now()
            });
            print("DEBUGGING: Executive empty bottles updated");
          }
        } else {
          print("DEBUGGING: No matching executive found for $selectedExecutive");
        }
      }

      print("DEBUGGING: Recipient's five gallon bottle stock update complete");
    } catch (e) {
      print("Error updating recipient's five gallon bottle stock: $e");
    }
  }






// Generic function to update stock document
  Future<void> _updateStockDocument(String docId, String productId, int quantityChange,
      String productName, String productCategory) async {
    try {
      DocumentSnapshot doc = await db.collection("STOCKS")
          .doc(docId)
          .collection("PRODUCTS")
          .doc(productId)
          .get();

      if (doc.exists) {
        await db.collection("STOCKS")
            .doc(docId)
            .collection("PRODUCTS")
            .doc(productId)
            .update({"STOCK": FieldValue.increment(quantityChange)});
      } else if (quantityChange > 0) {
        // Only create new document if adding stock
        await db.collection("STOCKS")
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


  Future<void> _updateLoadedFiveGallonBottleStock() async {
    try {
      // 1. Production Unit inventory കളക്ഷനിൽ നിന്ന് അപ്ഡേറ്റ് ചെയ്യുക
      QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      int loadedFilledBottles = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles = int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

      // 2. Production Unit inventory
      if (inventoryQuery.docs.isNotEmpty) {
        String inventoryDocId = inventoryQuery.docs.first.id;

        await db.collection("STOCK_TRANSFER").doc(inventoryDocId).update({
          'FILLED_FIVE_GALLON_BOTTLE': FieldValue.increment(-loadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE': FieldValue.increment(-loadedEmptyBottles),
          'LAST_UPDATED': DateTime.now(),
        });

        print("Inventory updated after loading");
      }

      // 3. Production Unit warehouse
      QuerySnapshot warehouseQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .get();

      if (warehouseQuery.docs.isNotEmpty) {
        String warehouseId = warehouseQuery.docs.first.id;

        // Update warehouse main document
        await db.collection("STOCKS").doc(warehouseId).update({
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(-loadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': FieldValue.increment(-loadedEmptyBottles),
          'LAST_UPDATED': DateTime.now()
        });

        // Update warehouse products collection
        String filledBottleProductId = await _getFilledBottleProductId();
        String emptyBottleProductId = "1743759795190";

        if (filledBottleProductId != null && loadedFilledBottles > 0) {
          DocumentSnapshot filledBottleDoc = await db.collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .doc(filledBottleProductId)
              .get();

          if (filledBottleDoc.exists) {
            await db.collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(filledBottleProductId)
                .update({
              "STOCK": FieldValue.increment(-loadedFilledBottles),
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }

        if (loadedEmptyBottles > 0) {
          DocumentSnapshot emptyBottleDoc = await db.collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .doc(emptyBottleProductId)
              .get();

          if (emptyBottleDoc.exists) {
            await db.collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(emptyBottleProductId)
                .update({
              "STOCK": FieldValue.increment(-loadedEmptyBottles),
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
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
      QuerySnapshot inventoryQuery = await db.collection("STOCK_TRANSFER")
          .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get();

      if (inventoryQuery.docs.isNotEmpty) {
        String inventoryDocId = inventoryQuery.docs.first.id;

        int unloadedFilledBottles = int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
        int unloadedEmptyBottles = int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

        // Use FieldValue.increment for adding back to inventory
        await db.collection("STOCK_TRANSFER").doc(inventoryDocId).update({
          'FILLED_FIVE_GALLON_BOTTLE': FieldValue.increment(unloadedFilledBottles),
          'EMPTY_FIVE_GALLON_BOTTLE': FieldValue.increment(unloadedEmptyBottles),
          'LAST_UPDATED': DateTime.now(),
        });
      }
    } catch (e) {
      print("Error updating unloaded five gallon bottle stock: $e");
    }
  }





  // end add functions...................................

  List<StockTransferClass> storeManagerAprovePendingListRoute = [];

  Future getStoreManagerApprovalPendingRoute() async {
    try {
      print("Fetching region transfers...");
      storeManagerAprovePendingListRoute.clear();
      String regionId = currentStaffDetails?.staffRegionId ?? '';


      Map<String, Map<String, dynamic>> routeTransfersMap = {};

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending", "Approved", "Closed"])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Operator", "Store Manager"])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .where('TRANSFER_TO', isEqualTo: "Route")
          .where('APPROVED_USER_TYPE', isEqualTo: "Driver")
          .get();



      // Process each document
      for (var doc in stockTransferSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String routeNumber = data['ROUTE_NUMBER'] ?? '';

        bool isUnload = (data['TRANSFER_TYPE'] ?? '').toUpperCase() == 'UNLOADED';


        if (routeNumber.isNotEmpty) {
          if (!routeTransfersMap.containsKey(routeNumber)) {

            int fiveGallonQty = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
            int emptyFiveGallonQty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

            // If it's an unload, we subtract the quantities
            if (isUnload) {
              fiveGallonQty = -fiveGallonQty;
              emptyFiveGallonQty = -emptyFiveGallonQty;
            }

            // Process other products
            List<dynamic> processedProducts = [];
            if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
              processedProducts = processProducts(data['OTHER_PRODUCTS'], isUnload);
            }


            routeTransfersMap[routeNumber] = {
              'id': doc.id,
              'routeNumber': routeNumber,
              'dailyClosingStatus':data["DAILY_CLOSING_STATUS"],
              'regionName': data['REGION_NAME'] ?? '',
              'regionId': data['REGION_ID'] ?? '',
              'transferType': data['TRANSFER_TYPE'] ?? '',
              'transferId': data['TRANSFER_ID'] ?? '',
              'fiveGallonBottle': fiveGallonQty,
              'emptyFiveGallonBottle': emptyFiveGallonQty,
              'otherProducts': data['OTHER_PRODUCTS'] ?? [],
              'addedBy': data['ADDED_BY'] ?? '',
              'addedByType': data['ADDED_BY_TYPE'] ?? '',
              'addedDate': data['ADDED_DATE'],
              'transferTo': data['TRANSFER_TO'] ?? '',
              'transferStatus': data['TRANSFER_STATUS'] ?? '',
              'approvedDate': data['APPROVED_DATE'],
              'approvedBy': data['APPROVED_BY'] ?? '',
              'approvedUserType': data['APPROVED_USER_TYPE'] ?? '',
              'documentIds': [doc.id],
              'items': processedProducts,
            };
          } else {

            Map<String, dynamic> existingRouteData = routeTransfersMap[routeNumber]!;


            List<String> docIds = List<String>.from(existingRouteData['documentIds'] ?? []);
            docIds.add(doc.id);
            existingRouteData['documentIds'] = docIds;


            int fiveGallonChange = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
            int emptyFiveGallonChange = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

            // If it's an unload, we subtract the quantities
            if (isUnload) {
              fiveGallonChange = -fiveGallonChange;
              emptyFiveGallonChange = -emptyFiveGallonChange;
            }



            // Update quantities
            existingRouteData['fiveGallonBottle'] = (existingRouteData['fiveGallonBottle'] ?? 0) + fiveGallonChange;
            existingRouteData['emptyFiveGallonBottle'] = (existingRouteData['emptyFiveGallonBottle'] ?? 0) + emptyFiveGallonChange;



            // Merge products with proper quantity handling
            if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
              List<dynamic> newProducts = processProducts(data['OTHER_PRODUCTS'], isUnload);
              // Access 'items' instead of 'allProducts'
              List<dynamic> existingProducts = List<dynamic>.from(existingRouteData['items'] ?? []);

              // Create a map to easily merge quantities
              Map<String, dynamic> productMap = {};

              // First, process existing products
              for (var product in existingProducts) {
                String productId = product['productId'] ?? '';
                if (productId.isEmpty) {
                  // Fallback to PRODUCT_ID if productId is empty
                  productId = product['PRODUCT_ID'] ?? '';
                }

                if (productId.isNotEmpty) {
                  productMap[productId] = product;
                  print("Existing product in map: $productId with quantity: ${product['quantity']}");
                }
              }

              for (var product in newProducts) {
                String productId = product['productId'] ?? '';
                if (productId.isEmpty) {

                  productId = product['PRODUCT_ID'] ?? '';
                }

                if (productId.isNotEmpty) {
                  if (productMap.containsKey(productId)) {
                    // Product already exists, add quantities
                    int existingQty = productMap[productId]['quantity'] ?? 0;
                    int newQty = product['quantity'] ?? 0;


                    productMap[productId]['quantity'] = existingQty + newQty;

                  } else {
                    // New product, add to map
                    productMap[productId] = product;
                  }
                }
              }

              // Convert map back to list and save to 'items'
              existingRouteData['items'] = productMap.values.toList();
            }
          }
        }
      }


      routeTransfersMap.forEach((routeNumber, data) {

        String addedDateStr = '';
        if (data['addedDate'] != null) {
          if (data['addedDate'] is Timestamp) {

            addedDateStr = data['addedDate'].toDate().toString();
          } else if (data['addedDate'] is String) {

            addedDateStr = data['addedDate'];
          } else {

            addedDateStr = data['addedDate'].toString();
          }
        }


        String approvedDateStr = '';
        if (data['approvedDate'] != null) {
          if (data['approvedDate'] is Timestamp) {

            approvedDateStr = data['approvedDate'].toDate().toString();
          } else if (data['approvedDate'] is String) {

            approvedDateStr = data['approvedDate'];
          } else {

            approvedDateStr = data['approvedDate'].toString();
          }
        }

        if (data['items'] != null) {

          for (var product in data['items']) {
            // print("Product: ${product['productName'] ?? 'Unknown'}, ID: ${product['productId'] ?? product['PRODUCT_ID'] ?? 'Unknown'}, Quantity: ${product['quantity'] ?? 0}");
          }
        }

        StockTransferClass transfer = StockTransferClass(
          id: data['id'],
          routeNumber: data['routeNumber'],
          dailyClosingStatus: data["dailyClosingStatus"],
          regionName: data['regionName'],
          regionId: data['regionId'],
          transferType: data['transferType'],
          transferId: data['transferId'],
          fiveGallonBottle: data['fiveGallonBottle'],
          emptyFiveGallonBottle: data['emptyFiveGallonBottle'],
          otherProducts: {
            'documentIds': data['documentIds'],
            'items': data['items']
          },
          addedBy: data['addedBy'],
          addedByType: data['addedByType'],
          addedDate: addedDateStr,
          transferTo: data['transferTo'],
          transferStatus: data['transferStatus'],
          approvedDate: approvedDateStr,
          approvedBy: data['approvedBy'],
          approvedUserType: data['approvedUserType'],
        );

        storeManagerAprovePendingListRoute.add(transfer);


      });
      notifyListeners();
    } catch (e) {
      print("Error fetching transfers: ${e.toString()}");
    }
  }


  List<StockTransferClass> storeManagerAprovePendingListExecutive = [];
  Future getStoreManagerApprovalPendingExecutive() async {
    try {
      print("Fetching region transfers...");
      storeManagerAprovePendingListExecutive.clear();
      String regionId = currentStaffDetails?.staffRegionId ?? '';


      Map<String, Map<String, dynamic>> routeTransfersMap = {};
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      QuerySnapshot stockTransferSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', whereIn: ["Pending", "Approval Pending", "Closed"])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Operator", "Store Manager"])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .get();

      print("STOCK_TRANSFER docs: ${stockTransferSnapshot.docs.length}");

      // Process each document
      for (var doc in stockTransferSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
        String routeNumber = '';
        var routeData = data['ROUTE_NUMBER'];
        if (routeData is String) {
          routeNumber = routeData;
        } else if (routeData is List && routeData.isNotEmpty) {

          routeNumber = routeData[0].toString();
        } else {
          routeNumber = '';
        }

        String groupKey = executiveName.isNotEmpty ? executiveName : routeNumber;


        bool isUnload = (data['TRANSFER_TYPE'] ?? '').toUpperCase() == 'UNLOADED';

        print("Processing doc: ${doc.id}, Executive: $executiveName, Route: $routeNumber, Type: ${data['TRANSFER_TYPE']}, isUnload: $isUnload");

        if (groupKey.isNotEmpty) {
          // For the first transfer of a route/executive
          if (!routeTransfersMap.containsKey(groupKey)) {

            int fiveGallonQty = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
            int emptyFiveGallonQty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

            // If it's an unload, we subtract the quantities
            if (isUnload) {
              fiveGallonQty = -fiveGallonQty;
              emptyFiveGallonQty = -emptyFiveGallonQty;
            }

            // print("New route/executive $groupKey: Initial filled bottles: $fiveGallonQty, Empty bottles: $emptyFiveGallonQty");

            // Process other products
            List<dynamic> processedProducts = [];
            if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
              processedProducts = processProducts(data['OTHER_PRODUCTS'], isUnload);
            }

            routeTransfersMap[groupKey] = {
              'id': doc.id,
              'routeNumber': routeNumber,
              'dailyClosingStatus': data['DAILY_CLOSING_STATUS'] ?? '',
              'executiveName': executiveName,
              'regionName': data['REGION_NAME'] ?? '',
              'regionId': data['REGION_ID'] ?? '',
              'transferType': data['TRANSFER_TYPE'] ?? '',
              'transferId': data['TRANSFER_ID'] ?? '',
              'fiveGallonBottle': fiveGallonQty,
              'emptyFiveGallonBottle': emptyFiveGallonQty,
              'otherProducts': data['OTHER_PRODUCTS'] ?? [],
              'addedBy': data['ADDED_BY'] ?? '',
              'addedByType': data['ADDED_BY_TYPE'] ?? '',
              'addedDate': data['ADDED_DATE'],
              'transferTo': data['TRANSFER_TO'] ?? '',
              'transferStatus': data['TRANSFER_STATUS'] ?? '',
              'approvedDate': data['APPROVED_DATE'],
              'approvedBy': data['APPROVED_BY'] ?? '',
              'approvedUserType': data['APPROVED_USER_TYPE'] ?? '',
              'documentIds': [doc.id],
              'items': processedProducts,
            };
          } else {
            // For subsequent transfers of the same route/executive
            Map<String, dynamic> existingRouteData = routeTransfersMap[groupKey]!;

            // Add document ID to the list
            List<String> docIds = List<String>.from(existingRouteData['documentIds'] ?? []);
            docIds.add(doc.id);
            existingRouteData['documentIds'] = docIds;

            // Calculate quantities correctly based on transfer type
            int fiveGallonChange = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
            int emptyFiveGallonChange = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

            // If it's an unload, we subtract the quantities
            if (isUnload) {
              fiveGallonChange = -fiveGallonChange;
              emptyFiveGallonChange = -emptyFiveGallonChange;
            }

            // Debug log for quantity changes
            // print("Existing route/executive $groupKey: Before update - filled: ${existingRouteData['fiveGallonBottle']}, empty: ${existingRouteData['emptyFiveGallonBottle']}");
            // print("Adding: filled bottles: $fiveGallonChange, empty bottles: $emptyFiveGallonChange");

            // Update quantities
            existingRouteData['fiveGallonBottle'] = (existingRouteData['fiveGallonBottle'] ?? 0) + fiveGallonChange;
            existingRouteData['emptyFiveGallonBottle'] = (existingRouteData['emptyFiveGallonBottle'] ?? 0) + emptyFiveGallonChange;

            // print("After update: filled: ${existingRouteData['fiveGallonBottle']}, empty: ${existingRouteData['emptyFiveGallonBottle']}");

            // Merge products with proper quantity handling
            if (data['OTHER_PRODUCTS'] != null && data['OTHER_PRODUCTS'] is List) {
              List<dynamic> newProducts = processProducts(data['OTHER_PRODUCTS'], isUnload);
              // Access 'items' instead of 'allProducts'
              List<dynamic> existingProducts = List<dynamic>.from(existingRouteData['items'] ?? []);

              // Create a map to easily merge quantities
              Map<String, dynamic> productMap = {};

              // First, process existing products
              for (var product in existingProducts) {
                String productId = product['productId'] ?? '';
                if (productId.isEmpty) {
                  // Fallback to PRODUCT_ID if productId is empty
                  productId = product['PRODUCT_ID'] ?? '';
                }

                if (productId.isNotEmpty) {
                  productMap[productId] = product;
                  print("Existing product in map: $productId with quantity: ${product['quantity']}");
                }
              }

              // Now, process new products and merge quantities
              for (var product in newProducts) {
                String productId = product['productId'] ?? '';
                if (productId.isEmpty) {
                  // Fallback to PRODUCT_ID if productId is empty
                  productId = product['PRODUCT_ID'] ?? '';
                }

                if (productId.isNotEmpty) {
                  if (productMap.containsKey(productId)) {
                    // Product already exists, add quantities
                    int existingQty = productMap[productId]['quantity'] ?? 0;
                    int newQty = product['quantity'] ?? 0;

                    // print("Merging product $productId: Existing qty: $existingQty, New qty: $newQty");

                    // productMap[productId]['quantity'] = existingQty + newQty;

                    // print("After merge: ${productMap[productId]['quantity']}");
                  } else {
                    // New product, add to map
                    productMap[productId] = product;
                    // print("New product added: $productId with quantity: ${product['quantity']}");
                  }
                }
              }

              // Convert map back to list and save to 'items'
              existingRouteData['items'] = productMap.values.toList();
            }
          }
        }
      }

      routeTransfersMap.forEach((groupKey, data) {

        String addedDateStr = '';
        if (data['addedDate'] != null) {
          if (data['addedDate'] is Timestamp) {

            addedDateStr = data['addedDate'].toDate().toString();
          } else if (data['addedDate'] is String) {

            addedDateStr = data['addedDate'];
          } else {

            addedDateStr = data['addedDate'].toString();
          }
        }


        String approvedDateStr = '';
        if (data['approvedDate'] != null) {
          if (data['approvedDate'] is Timestamp) {

            approvedDateStr = data['approvedDate'].toDate().toString();
          } else if (data['approvedDate'] is String) {

            approvedDateStr = data['approvedDate'];
          } else {

            approvedDateStr = data['approvedDate'].toString();
          }
        }

        // Print the items for debugging
        if (data['items'] != null) {
          print("Final products for route/executive $groupKey:");
          for (var product in data['items']) {
            // print("Product: ${product['productName'] ?? 'Unknown'}, ID: ${product['productId'] ?? product['PRODUCT_ID'] ?? 'Unknown'}, Quantity: ${product['quantity'] ?? 0}");
          }
        }


        StockTransferClass transfer = StockTransferClass(
          id: data['id'],
          routeNumber: data['routeNumber'],
          dailyClosingStatus: data["dailyClosingStatus"],
          regionName: data['regionName'],
          regionId: data['regionId'],
          transferType: data['transferType'],
          transferId: data['transferId'],
          fiveGallonBottle: data['fiveGallonBottle'],
          emptyFiveGallonBottle: data['emptyFiveGallonBottle'],
          otherProducts: {
            'documentIds': data['documentIds'],
            'items': data['items']
          },
          addedBy: data['addedBy'],
          addedByType: data['addedByType'],
          addedDate: addedDateStr,
          transferTo: data['transferTo'],
          transferStatus: data['transferStatus'],
          approvedDate: approvedDateStr,
          approvedBy: data['approvedBy'],
          approvedUserType: data['approvedUserType'],
          executiveName: data['executiveName'],
        );

        storeManagerAprovePendingListExecutive.add(transfer);

        print("Added route/executive $groupKey with filled bottles: ${data['fiveGallonBottle']}, empty: ${data['emptyFiveGallonBottle']}");
      });

      print("Total unique routes/executives found: ${storeManagerAprovePendingListExecutive.length}");
      notifyListeners();
    } catch (e) {
      print("Error fetching transfers: ${e.toString()}");
    }
  }


  // List<dynamic> processProducts(List<dynamic> products, bool isUnload) {
  //   List<dynamic> processedProducts = [];
  //
  //   for (var product in products) {
  //     if (product is Map<String, dynamic>) {
  //
  //       Map<String, dynamic> processedProduct = Map<String, dynamic>.from(product);
  //
  //       // Get the quantity
  //       int quantity = product['quantity'] ?? 0;
  //
  //       // If it's an unload, negate the quantity
  //       if (isUnload) {
  //         quantity = -quantity;
  //       }
  //
  //       // Set the processed quantity
  //       processedProduct['quantity'] = quantity;
  //
  //
  //       if (product['productId'] != null) {
  //         processedProduct['productId'] = product['productId'];
  //       }
  //
  //
  //       processedProduct['PRODUCT_ID'] = product['productId'] ?? '';
  //
  //       processedProducts.add(processedProduct);
  //
  //     }
  //   }
  //
  //   return processedProducts;
  // }


  List<dynamic> processProducts(List<dynamic> products, bool isUnload) {
    List<dynamic> processedProducts = [];

    for (var product in products) {
      if (product is Map<String, dynamic>) {
        Map<String, dynamic> processedProduct = Map<String, dynamic>.from(product);


        int quantity = product['quantity'] ?? 0;


        if (isUnload) {
          quantity = -quantity;
        }

        processedProduct['quantity'] = quantity;


        if (product['productId'] != null) {

          if (product['productId'] is List) {

            var productIdList = product['productId'] as List;
            processedProduct['productId'] = productIdList.isNotEmpty ? productIdList[0].toString() : '';
          } else {

            processedProduct['productId'] = product['productId'].toString();
          }
        }


        if (product['productId'] != null) {
          if (product['productId'] is List) {
            var productIdList = product['productId'] as List;
            processedProduct['PRODUCT_ID'] = productIdList.isNotEmpty ? productIdList[0].toString() : '';
          } else {
            processedProduct['PRODUCT_ID'] = product['productId'].toString();
          }
        } else {
          processedProduct['PRODUCT_ID'] = '';
        }

        processedProducts.add(processedProduct);
      }
    }

    return processedProducts;
  }






  // get StockTransfer data pending Aprove .............

  List<TransferModel> loadedOnlyPendingList = [];
  List<TransferModel> unloadedOnlyPendingList = [];
  List<TransferModel> loadedAndUnloadedList = [];

  Future<void> getPendingTransfer() async {
    try {
      print("Fetching transfer data...");

      try {
        loadedOnlyPendingList.clear();
        unloadedOnlyPendingList.clear();
        loadedAndUnloadedList.clear();

      } catch (e) {
        print("Error clearing previous data: $e");
        loadedOnlyPendingList = [];
        unloadedOnlyPendingList = [];
        loadedAndUnloadedList = [];
      }

      // Temporary maps to help identify pairs
      Map<String, TransferModel> loadedItems = {};
      Map<String, TransferModel> unloadedItems = {};

      // Get all transfer documents
      try {

        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("DAILY_CLOSING_STATUS", isEqualTo: "Pending")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
            .where("ADDED_BY_TYPE", whereIn: ["Store Manager", "Store Operator"])
            .get();

        print("Fetched ${snapshot.docs.length} documents from Firebase");

        for (var doc in snapshot.docs) {
          try {
            print("Processing document ID: ${doc.id}");
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

            TransferModel transfer = TransferModel.fromJson(data);

            if (transfer.transferType == "LOADED") {
              if (unloadedItems.containsKey(transfer.transferId)) {
                print("Found matching UNLOADED item for ${transfer.transferId}");
                loadedAndUnloadedList.add(transfer);
                loadedAndUnloadedList.add(unloadedItems[transfer.transferId]!);
                unloadedItems.remove(transfer.transferId);
              } else {
                print("Adding to loadedItems: ${transfer.transferId}");
                loadedItems[transfer.transferId!] = transfer;
              }
            } else if (transfer.transferType == "UNLOADED") {
              if (loadedItems.containsKey(transfer.transferId)) {
                print("Found matching LOADED item for ${transfer.transferId}");
                loadedAndUnloadedList.add(loadedItems[transfer.transferId]!);
                loadedAndUnloadedList.add(transfer);
                loadedItems.remove(transfer.transferId);
              } else {
                print("Adding to unloadedItems: ${transfer.transferId}");
                unloadedItems[transfer.transferId!] = transfer;
              }
            }
          } catch (e, stackTrace) {
            print("Error processing document ${doc.id}: $e");
            print("Stack trace: $stackTrace");
            // Continue with next document instead of breaking the entire function
          }
        }
      } catch (e, stackTrace) {
        print("Error fetching documents from Firebase: $e");
        print("Stack trace: $stackTrace");
        throw e; // Re-throw to be caught by outer try-catch
      }

      try {
        loadedOnlyPendingList.addAll(loadedItems.values);
        print("loadedOnlyPendingList count: ${loadedOnlyPendingList.length}");

        unloadedOnlyPendingList.addAll(unloadedItems.values);
        print("unloadedOnlyPendingList count: ${unloadedOnlyPendingList.length}");

        print("loadedAndUnloadedList count: ${loadedAndUnloadedList.length}");
      } catch (e, stackTrace) {
        print("Error adding items to lists: $e");
        print("Stack trace: $stackTrace");
        throw e;
      }

      try {
        notifyListeners();
        print("Notified listeners");
      } catch (e, stackTrace) {
        print("Error notifying listeners: $e");
        print("Stack trace: $stackTrace");
        throw e;
      }

    } catch (e, stackTrace) {
      print("Overall error in fetchTransferData: $e");
      print("Stack trace: $stackTrace");
      // Consider showing an error message to the user
    } finally {
      print("fetchTransferData function completed");
    }
  }
  List<DeliveryOrder> deliveryOrderList = [];
  DeliveryOrder? totalRow;
  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
  void applyDateReportFilters() {
    print("Applying filters: selectedDate=$selectedDate, selectedForStock=$selectedForStock");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock (date is already filtered by getDeliveryOrder)
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute = selectedForStock.isEmpty || order.route == selectedForStock;
      bool matchesDate = selectedDate != null
          ? order.date.year == selectedDate!.year &&
          order.date.month == selectedDate!.month &&
          order.date.day == selectedDate!.day
          : true;

      return matchesRoute && matchesDate;
    }).toList();

    print("After filtering: ${deliveryOrderList.length} orders");

    // Recalculate totalRow
    if (deliveryOrderList.isNotEmpty) {
      int totalLoadSum = 0,
          balanceSum = 0,
          damageSum = 0,
          totalSalesSum = 0,
          emptySum = 0;
      int newAgreementsSum = 0,
          extraAgreementsSum = 0,
          depositSum = 0,
          returnAgreementsSum = 0;
      int cancelAgreementsSum = 0, lostAgreementsSum = 0, missingSum = 0, excessSum = 0;

      for (var order in deliveryOrderList) {
        totalLoadSum += order.totalLoad;
        balanceSum += order.balance;
        damageSum += order.damage;
        totalSalesSum += order.totalSales;
        emptySum += order.empty;
        newAgreementsSum += order.newAgreements;
        extraAgreementsSum += order.extraAgreements;
        depositSum += order.deposit;
        returnAgreementsSum += order.returnAgreements;
        cancelAgreementsSum += order.cancelAgreements;
        lostAgreementsSum += order.lostAgreements;
        missingSum += order.missing;
        excessSum += order.excess;
      }

      totalRow = DeliveryOrder(
        route: 'Total',
        totalLoad: totalLoadSum,
        balance: balanceSum,
        damage: damageSum,
        totalSales: totalSalesSum,
        empty: emptySum,
        newAgreements: newAgreementsSum,
        extraAgreements: extraAgreementsSum,
        deposit: depositSum,
        returnAgreements: returnAgreementsSum,
        cancelAgreements: cancelAgreementsSum,
        lostAgreements: lostAgreementsSum,
        missing: missingSum,
        excess: excessSum,
        issuedHCDispenser: 0,
        issuedMiniDispenser: 0,
        issuedPump: 0,
        issuedCupHolder: 0,
        issuedTissue: 0,
        returnHCDispenser: 0,
        returnMiniDispenser: 0,
        returnPump: 0,
        returnCupHolder: 0,
        returnTissue: 0,
        date: selectedDate ?? DateTime.now(),
      );
    } else {
      totalRow = null;
    }

    print("Total row: ${totalRow?.toString() ?? 'null'}");
    notifyListeners();
  }
  void applyRouteReportFiltersdeliveryOrder() {
    print("Applying route filters: selectedForStock=$selectedForStock, selectedDate=$selectedDate");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock and selectedDate
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute = selectedForStock.isEmpty || order.route == selectedForStock;
      bool matchesDate = selectedDate != null
          ? order.date.year == selectedDate!.year &&
          order.date.month == selectedDate!.month &&
          order.date.day == selectedDate!.day
          : true;

      return matchesRoute && matchesDate;
    }).toList();

    print("After filtering: ${deliveryOrderList.length} orders");

    // Recalculate totalRow
    if (deliveryOrderList.isNotEmpty) {
      int totalLoadSum = 0,
          balanceSum = 0,
          damageSum = 0,
          totalSalesSum = 0,
          emptySum = 0;
      int newAgreementsSum = 0,
          extraAgreementsSum = 0,
          depositSum = 0,
          returnAgreementsSum = 0;
      int cancelAgreementsSum = 0, lostAgreementsSum = 0, missingSum = 0, excessSum = 0;

      for (var order in deliveryOrderList) {
        totalLoadSum += order.totalLoad;
        balanceSum += order.balance;
        damageSum += order.damage;
        totalSalesSum += order.totalSales;
        emptySum += order.empty;
        newAgreementsSum += order.newAgreements;
        extraAgreementsSum += order.extraAgreements;
        depositSum += order.deposit;
        returnAgreementsSum += order.returnAgreements;
        cancelAgreementsSum += order.cancelAgreements;
        lostAgreementsSum += order.lostAgreements;
        missingSum += order.missing;
        excessSum += order.excess;
      }

      totalRow = DeliveryOrder(
        route: 'Total',
        totalLoad: totalLoadSum,
        balance: balanceSum,
        damage: damageSum,
        totalSales: totalSalesSum,
        empty: emptySum,
        newAgreements: newAgreementsSum,
        extraAgreements: extraAgreementsSum,
        deposit: depositSum,
        returnAgreements: returnAgreementsSum,
        cancelAgreements: cancelAgreementsSum,
        lostAgreements: lostAgreementsSum,
        missing: missingSum,
        excess: excessSum,
        issuedHCDispenser: 0,
        issuedMiniDispenser: 0,
        issuedPump: 0,
        issuedCupHolder: 0,
        issuedTissue: 0,
        returnHCDispenser: 0,
        returnMiniDispenser: 0,
        returnPump: 0,
        returnCupHolder: 0,
        returnTissue: 0,
        date: selectedDate ?? DateTime.now(),
      );
    } else {
      totalRow = null;
    }

    print("Total row: ${totalRow?.toString() ?? 'null'}");
    notifyListeners();
  }
  Future<void> getDeliveryOrder(DateTime selectedDate) async {
    try {
      print("Fetching data for region: ${currentStaffDetails!.staffRegionId}, date: $selectedDate");

      // Clear previous data
      deliveryOrderList.clear();
      assignedRoutes.clear();
      totalRow = null;

      if (currentStaffDetails?.staffRegionId == null) {
        print("No staff region found. Aborting fetch.");
        return;
      }

      // Normalize selected date to start of day
      DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      print("Querying date range: $firstDate to $endDate");

      // Fetch Firestore data
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .get();
      QuerySnapshot snapshot2 = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      QuerySnapshot snapshot3 = await FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where("REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      print("Fetched ${snapshot.docs.length} SERVICE_AGREEMENTS, ${snapshot2.docs.length} STOCK_TRANSFER, ${snapshot3.docs.length} MARK_DAMAGE");

      // Log sample document data for debugging
      if (snapshot.docs.isNotEmpty) {
        print("Sample SERVICE_AGREEMENTS doc: ${snapshot.docs.first.data()}");
      }
      if (snapshot2.docs.isNotEmpty) {
        print("Sample STOCK_TRANSFER doc: ${snapshot2.docs.first.data()}");
      }
      if (snapshot3.docs.isNotEmpty) {
        print("Sample MARK_DAMAGE doc: ${snapshot3.docs.first.data()}");
      }


      int damagedCount = snapshot3.docs.length;
      Map<String, Map<String, int>> routeCounts = {};
      Set<String> uniqueRoutes = {};

      // Process SERVICE_AGREEMENTS snapshot
      for (var doc in snapshot.docs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String route = data['ROUTE_NUMBER']?.toString() ?? '';
          if (route.isEmpty) {
            print("Skipping SERVICE_AGREEMENTS doc ${doc.id}: Empty ROUTE_NUMBER");
            continue;
          }

          uniqueRoutes.add(route);
          routeCounts.putIfAbsent(route, () => {
            'totalLoad': 0,
            'balance': 0,
            'damage': 0,
            'totalSales': 0,
            'empty': 0,
            'newAgreements': 0,
            'extraAgreements': 0,
            'deposit': 0,
            'returnAgreements': 0,
            'cancelAgreements': 0,
            'lostAgreements': 0,
            'missing': 0,
            'excess': 0,
            'loadedCount': 0,
          });

          String agreementType = data['AGREEMENT_TYPE']?.toString() ?? '';
          Map<String, dynamic> fiveGallonBottle = data['FIVE_GALLON_BOTTLE'] ?? {};
          int totalCount = (fiveGallonBottle['TOTAL_COUNT'] as num?)?.toInt() ?? 0;
          int deposit = (fiveGallonBottle['DEPOSIT'] as num?)?.toInt() ?? 0;

          routeCounts[route]!['totalSales'] = routeCounts[route]!['totalSales']! + totalCount;
          routeCounts[route]!['deposit'] = routeCounts[route]!['deposit']! + deposit;
          routeCounts[route]!['damage'] = routeCounts[route]!['damage']! + damagedCount;

          if (agreementType == 'DAMAGED') {
            routeCounts[route]!['damage'] = routeCounts[route]!['damage']! + 1;
          } else if (agreementType == 'EMPTY') {
            routeCounts[route]!['empty'] = routeCounts[route]!['empty']! + 1;
          } else if (agreementType == 'NEW') {
            routeCounts[route]!['newAgreements'] = routeCounts[route]!['newAgreements']! + 1;
          } else if (agreementType == 'EXTRA') {
            routeCounts[route]!['extraAgreements'] = routeCounts[route]!['extraAgreements']! + 1;
          } else if (agreementType == 'RETURN') {
            routeCounts[route]!['returnAgreements'] = routeCounts[route]!['returnAgreements']! + 1;
          } else if (agreementType == 'CANCEL') {
            routeCounts[route]!['cancelAgreements'] = routeCounts[route]!['cancelAgreements']! + 1;
          } else if (agreementType == 'LOST') {
            routeCounts[route]!['lostAgreements'] = routeCounts[route]!['lostAgreements']! + 1;
          } else if (agreementType == 'MISSING') {
            routeCounts[route]!['missing'] = routeCounts[route]!['missing']! + 1;
          } else if (agreementType == 'EXCESS') {
            routeCounts[route]!['excess'] = routeCounts[route]!['excess']! + 1;
          }
        } catch (e) {
          print("Error processing SERVICE_AGREEMENTS doc ${doc.id}: $e");
        }
      }

      // Process STOCK_TRANSFER snapshot
      for (var doc in snapshot2.docs) {
        try {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String route = data['ROUTE_NUMBER']?.toString() ?? '';
          String transferType = data['TRANSFER_TYPE']?.toString() ?? '';
          int filledFiveGallonBottle = (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
          int emptyFiveGallonBottle = (data['EMPTY_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;

          if (route.isEmpty || transferType != 'LOADED') {
            print("Skipping STOCK_TRANSFER doc ${doc.id}: Empty ROUTE_NUMBER or invalid TRANSFER_TYPE ($transferType)");
            continue;
          }

          uniqueRoutes.add(route);
          routeCounts.putIfAbsent(route, () => {
            'totalLoad': 0,
            'balance': 0,
            'damage': 0,
            'totalSales': 0,
            'empty': 0,
            'newAgreements': 0,
            'extraAgreements': 0,
            'deposit': 0,
            'returnAgreements': 0,
            'cancelAgreements': 0,
            'lostAgreements': 0,
            'missing': 0,
            'excess': 0,
            'loadedCount': 0,
          });

          routeCounts[route]!['loadedCount'] = routeCounts[route]!['loadedCount']! + filledFiveGallonBottle;
          routeCounts[route]!['empty'] = routeCounts[route]!['empty']! + emptyFiveGallonBottle;
        } catch (e) {
          print("Error processing STOCK_TRANSFER doc ${doc.id}: $e");
        }
      }

      // Convert route counts to DeliveryOrder objects
      deliveryOrderList = routeCounts.entries.map((entry) {
        String route = entry.key;
        Map<String, int> counts = entry.value;
        return DeliveryOrder(
          route: route,
          totalLoad: counts['loadedCount'] ?? 0,
          balance: counts['balance'] ?? 0,
          damage: counts['damage'] ?? 0,
          totalSales: counts['totalSales'] ?? 0,
          empty: counts['empty'] ?? 0,
          newAgreements: counts['newAgreements'] ?? 0,
          extraAgreements: counts['extraAgreements'] ?? 0,
          deposit: counts['deposit'] ?? 0,
          returnAgreements: counts['returnAgreements'] ?? 0,
          cancelAgreements: counts['cancelAgreements'] ?? 0,
          lostAgreements: counts['lostAgreements'] ?? 0,
          missing: counts['missing'] ?? 0,
          excess: counts['excess'] ?? 0,
          issuedHCDispenser: 0,
          issuedMiniDispenser: 0,
          issuedPump: 0,
          issuedCupHolder: 0,
          issuedTissue: 0,
          returnHCDispenser: 0,
          returnMiniDispenser: 0,
          returnPump: 0,
          returnCupHolder: 0,
          returnTissue: 0,
          date: firstDate,
        );
      }).toList();

      // Compute totalRow
      if (deliveryOrderList.isNotEmpty) {
        int totalLoadSum = 0,
            balanceSum = 0,
            damageSum = 0,
            totalSalesSum = 0,
            emptySum = 0;
        int newAgreementsSum = 0,
            extraAgreementsSum = 0,
            depositSum = 0,
            returnAgreementsSum = 0;
        int cancelAgreementsSum = 0, lostAgreementsSum = 0, missingSum = 0, excessSum = 0;

        for (var order in deliveryOrderList) {
          totalLoadSum += order.totalLoad;
          balanceSum += order.balance;
          damageSum += order.damage;
          totalSalesSum += order.totalSales;
          emptySum += order.empty;
          newAgreementsSum += order.newAgreements;
          extraAgreementsSum += order.extraAgreements;
          depositSum += order.deposit;
          returnAgreementsSum += order.returnAgreements;
          cancelAgreementsSum += order.cancelAgreements;
          lostAgreementsSum += order.lostAgreements;
          missingSum += order.missing;
          excessSum += order.excess;
        }

        totalRow = DeliveryOrder(
          route: 'Total',
          totalLoad: totalLoadSum,
          balance: balanceSum,
          damage: damageSum,
          totalSales: totalSalesSum,
          empty: emptySum,
          newAgreements: newAgreementsSum,
          extraAgreements: extraAgreementsSum,
          deposit: depositSum,
          returnAgreements: returnAgreementsSum,
          cancelAgreements: cancelAgreementsSum,
          lostAgreements: lostAgreementsSum,
          missing: missingSum,
          excess: excessSum,
          issuedHCDispenser: 0,
          issuedMiniDispenser: 0,
          issuedPump: 0,
          issuedCupHolder: 0,
          issuedTissue: 0,
          returnHCDispenser: 0,
          returnMiniDispenser: 0,
          returnPump: 0,
          returnCupHolder: 0,
          returnTissue: 0,
          date: firstDate,
        );
      }

      assignedRoutes.addAll(uniqueRoutes.toList());
      print("Delivery orders: ${deliveryOrderList.length}, Routes: ${assignedRoutes.length}");

      // Apply filters after fetching
      applyDateReportFilters();
      notifyListeners();
    } catch (e) {
      print("Error in getDeliveryOrder: $e");
    }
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


  // add Inventory out ...

  Future<void> addInventoryOut(BuildContext context) async {
    try {
      loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();

      List<Map<String, dynamic>> productList = [];

      for (var product in inventoryProducts) {
        String productId = product.productId;
        String quantity = quantityControllers[productId]?.text ?? "";

        if (quantity.isNotEmpty) {
          int quantityToAdd = int.parse(quantity);

          productList.add({
            "productId": productId,
            "productName": product.productName,
            "quantity": quantityToAdd,
            "productCategory": product.productCategoryName
          });
        }
      }

      int filledFiveGallonCount = int.tryParse(filledFiveGallonBottle.text) ?? 0;
      int emptyFiveGallonCount = int.tryParse(emptyFiveGallonBottle.text) ?? 0;

      if (productList.isNotEmpty || filledFiveGallonCount > 0 || emptyFiveGallonCount > 0) {
        await db.collection("STOCK_TRANSFER").doc(documentId).set({
          "ID": documentId,
          "ADDED_DATE": DateTime.now(),
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "OTHER_PRODUCTS": productList,
          "UNIT_NAME": selectedUnit,
          "UNIT_ID": selectedUnitId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "INVENTORY_STATUS": selectedCategory,
          "REMARKS": remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
        });

        clearAllControllers();
      }
    } catch (e) {
      print("Error in addInventory: $e");
    }
  }


  void clearAllControllers() {
    filledFiveGallonBottle.clear();
    emptyFiveGallonBottle.clear();
    remarckController.clear();


    quantityControllers.forEach((key, controller) {
      controller.clear();
    });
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




  // get warehouse pending ..........

  List<TransferModel2> loadedOnlyPendingListForInventory = [];
  List<TransferModel2> unloadedOnlyPendingListForInventory = [];
  List<TransferModel2> loadedAndUnloadedListForInventory = [];

  Future<void> getWarehousePending() async {
    try {
      loadedOnlyPendingListForInventory.clear();
      unloadedOnlyPendingListForInventory.clear();
      loadedAndUnloadedListForInventory.clear();

      Map<String, TransferModel2> loadedItemsForInventory = {};
      Map<String, TransferModel2> unloadedItemsForInventory = {};


      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .get();


      // Combine the results (removing duplicates)
      Set<String> processedIds = {};
      List<QueryDocumentSnapshot> allDocs = [...snapshot.docs];


      // Process all documents
      for (var doc in allDocs) {
        try {
          Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;

          // Fix for the routeNumber and participants fields before creating the model
          if (docData['ROUTE_NUMBER'] is String) {
            docData['ROUTE_NUMBER'] = [docData['ROUTE_NUMBER']];
          }

          if (docData['PARTICIPANTS'] is String) {
            docData['PARTICIPANTS'] = [docData['PARTICIPANTS']];
          }

          if (docData['OTHER_PRODUCTS'] is String) {
            docData['OTHER_PRODUCTS'] = [docData['OTHER_PRODUCTS']];
          }

          TransferModel2 transferForInventory = TransferModel2.fromJson(docData);

          // Add debug print to check values
          print("Processing transfer: ID=${transferForInventory.transferId}, From=${transferForInventory.regionName}, To=${transferForInventory.transferTo}");
          print("Current user region: ${currentStaffDetails?.staffRegion}, regionId: ${currentStaffDetails?.staffRegionId}");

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
          print("Error processing document: $e");
          print("Stack trace: $stackTrace");
        }
      }

      loadedOnlyPendingListForInventory.addAll(loadedItemsForInventory.values);
      unloadedOnlyPendingListForInventory.addAll(unloadedItemsForInventory.values);

      // Add debug print to show list sizes
      print("Loaded items count: ${loadedOnlyPendingListForInventory.length}");
      print("Unloaded items count: ${unloadedOnlyPendingListForInventory.length}");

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







  /// get function for the operator Aproval for pending Stocks......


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


// FOR ITEM PASSING another page .....

  StockTransferClass? selectedRoutee;
  StockTransferClass? selectedExecutiveName;
    bool isLoadingRoute = false;
    void setSelectedRouteee(StockTransferClass route) async {
      isLoadingRoute = true;
      selectedRoutee = route;
      originalLoadedData = null;
      originalUnloadedData = null;
      notifyListeners();

      if (route.transferId != null) {
        try {
          await fetchLoadedAndUnloadedData(route.transferId!);
          isLoadingRoute = false;
          notifyListeners();
        } catch (error) {
          print("Error fetching data: $error");
          isLoadingRoute = false;
          notifyListeners();
        }
      } else {
        print("Error: transferId is null");
        isLoadingRoute = false;
        notifyListeners();
      }
    }

  void setSelectedExecutiveName(StockTransferClass executive) async {
    isLoadingRoute = true;
    selectedExecutiveName = executive;
    originalLoadedData = null;
    originalUnloadedData = null;
    notifyListeners();

    if (executive.transferId != null) {
      try {
        await fetchLoadedAndUnloadedData(executive.transferId!);
        isLoadingRoute = false;
        notifyListeners();
      } catch (error) {
        print("Error fetching data: $error");
        isLoadingRoute = false;
        notifyListeners();
      }
    } else {
      print("Error: transferId is null");
      isLoadingRoute = false;
      notifyListeners();
    }
  }

  StockTransferClass? originalLoadedData;
  StockTransferClass? originalUnloadedData;

  Future<void> fetchLoadedAndUnloadedData(String transferId) async {
    try {
      StockTransferClass? existingRoute = storeManagerAprovePendingListRoute
          .firstWhere(
            (route) => route.transferId == transferId,
        orElse: () => StockTransferClass(otherProducts: {}),
      );

      if (existingRoute.transferId != null) {
        selectedRoutee = existingRoute;
        originalLoadedData = existingRoute;
        selectedExecutiveName = existingRoute;
        notifyListeners();
        return;
      }
      existingRoute = storeManagerAprovePendingListExecutive
          .firstWhere(
            (exec) => exec.transferId == transferId,
        orElse: () => StockTransferClass(otherProducts: {}),
      );
      if (existingRoute.transferId != null) {
        selectedRoutee = existingRoute;
        selectedExecutiveName = existingRoute;
        originalLoadedData = existingRoute;
        notifyListeners();
        return;
      }


      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();


      Map<String, int> productQuantityMap = {};
      StockTransferClass? loadedData;
      StockTransferClass? unloadedData;
      List<Map<String, dynamic>> mergedProducts = [];


      for (var doc in snapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String transferType = data["TRANSFER_TYPE"] ?? '';


        if (data["OTHER_PRODUCTS"] is List) {
          List<dynamic> products = data["OTHER_PRODUCTS"];
          for (var product in products) {
            if (product is Map<String, dynamic>) {
              String productId = product["productId"] ?? '';
              int quantity = product["quantity"] ?? 0;

              if (transferType.toLowerCase() == "unload") {
                quantity = -quantity;
              }

              if (productQuantityMap.containsKey(productId)) {
                productQuantityMap[productId] = productQuantityMap[productId]! + quantity;
              } else {
                productQuantityMap[productId] = quantity;

                mergedProducts.add({
                  "productId": productId,
                  "productName": product["productName"] ?? '',
                  "productCategory": product["productCategory"] ?? '',
                  "transferId": transferId,
                  "transferType": product["transferType"] ?? '',
                });
              }
            }
          }
        }

        String addedDateStr = '';
        if (data["ADDED_DATE"] != null) {
          if (data["ADDED_DATE"] is Timestamp) {
            addedDateStr = data["ADDED_DATE"].toDate().toString();
          } else if (data["ADDED_DATE"] is String) {
            addedDateStr = data["ADDED_DATE"];
          } else {
            addedDateStr = data["ADDED_DATE"].toString();
          }
        }

        String approvedDateStr = '';
        if (data["APPROVED_DATE"] != null) {
          if (data["APPROVED_DATE"] is Timestamp) {
            approvedDateStr = data["APPROVED_DATE"].toDate().toString();
          } else if (data["APPROVED_DATE"] is String) {
            approvedDateStr = data["APPROVED_DATE"];
          } else {
            approvedDateStr = data["APPROVED_DATE"].toString();
          }
        }

        if (transferType.toLowerCase() == "loaded") {
          Map<String, dynamic> formattedData =
          Map<String, dynamic>.from(data);

          loadedData = StockTransferClass(
            routeNumber: data["ROUTE_NUMBER"] ?? '',
            regionName: data["REGION_NAME"] ?? '',
            regionId: data["REGION_ID"] ?? '',
            transferType: transferType,
            transferId: data["TRANSFER_ID"] ?? '',
            id: doc.id,
            fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
            // Pass empty map that will be replaced later
            otherProducts: formattedData["OTHER_PRODUCTS"] ?? [],
            addedBy: data["ADDED_BY"] ?? '',
            addedByType: data["ADDED_BY_TYPE"] ?? '',
            addedDate: addedDateStr,
            transferTo: data["TRANSFER_TO"] ?? '',
            transferStatus: data["TRANSFER_STATUS"] ?? '',
            approvedDate: approvedDateStr,
            approvedBy: data["APPROVED_BY"] ?? '',
            approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
          );
          originalLoadedData = loadedData;
        } else if (transferType.toLowerCase() == "unloaded") {

          Map<String, dynamic> formattedData =
          Map<String, dynamic>.from(data);

          unloadedData = StockTransferClass(
            routeNumber: data["ROUTE_NUMBER"] ?? '',
            regionName: data["REGION_NAME"] ?? '',
            regionId: data["REGION_ID"] ?? '',
            transferType: transferType,
            transferId: data["TRANSFER_ID"] ?? '',
            id: doc.id,
            fiveGallonBottle: data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
            // Pass empty map that will be replaced later
            otherProducts: formattedData["OTHER_PRODUCTS"] ?? [],
            addedBy: data["ADDED_BY"] ?? '',
            addedByType: data["ADDED_BY_TYPE"] ?? '',
            addedDate: addedDateStr,
            transferTo: data["TRANSFER_TO"] ?? '',
            transferStatus: data["TRANSFER_STATUS"] ?? '',
            approvedDate: approvedDateStr,
            approvedBy: data["APPROVED_BY"] ?? '',
            approvedUserType: data["APPROVED_USER_TYPE"] ?? '',
          );
          originalUnloadedData = unloadedData;
        }
      }

      // Create final merged products list with correct quantities
      final List<Map<String, dynamic>> finalProducts = [];
      for (var product in mergedProducts) {
        String productId = product["productId"];
        if (productQuantityMap.containsKey(productId)) {
          // Only add products with non-zero quantities
          if (productQuantityMap[productId]! != 0) {
            finalProducts.add({
              ...product, // All original product data
              "quantity": productQuantityMap[productId], // Merged quantity
            });
          }
        }
      }

      // Fix 3: Since otherProducts is final, we need to create new instances
      // Update the loaded or unloaded data with the merged products
      if (loadedData != null) {
        // Create a new instance with the updated otherProducts
        StockTransferClass updatedLoadedData = StockTransferClass(
          routeNumber: loadedData.routeNumber,
          regionName: loadedData.regionName,
          regionId: loadedData.regionId,
          transferType: loadedData.transferType,
          transferId: loadedData.transferId,
          id: loadedData.id,
          fiveGallonBottle: loadedData.fiveGallonBottle,
          emptyFiveGallonBottle: loadedData.emptyFiveGallonBottle,
          otherProducts: {"items": finalProducts},
          addedBy: loadedData.addedBy,
          addedByType: loadedData.addedByType,
          addedDate: loadedData.addedDate,
          transferTo: loadedData.transferTo,
          transferStatus: loadedData.transferStatus,
          approvedDate: loadedData.approvedDate,
          approvedBy: loadedData.approvedBy,
          approvedUserType: loadedData.approvedUserType,
        );
        selectedRoutee = updatedLoadedData;
        selectedExecutiveName = updatedLoadedData;
        originalLoadedData = updatedLoadedData;
      } else if (unloadedData != null) {
        // Create a new instance with the updated otherProducts
        StockTransferClass updatedUnloadedData = StockTransferClass(
          routeNumber: unloadedData.routeNumber,
          regionName: unloadedData.regionName,
          regionId: unloadedData.regionId,
          transferType: unloadedData.transferType,
          transferId: unloadedData.transferId,
          id: unloadedData.id,
          fiveGallonBottle: unloadedData.fiveGallonBottle,
          emptyFiveGallonBottle: unloadedData.emptyFiveGallonBottle,
          otherProducts: {"items": finalProducts},
          addedBy: unloadedData.addedBy,
          addedByType: unloadedData.addedByType,
          addedDate: unloadedData.addedDate,
          transferTo: unloadedData.transferTo,
          transferStatus: unloadedData.transferStatus,
          approvedDate: unloadedData.approvedDate,
          approvedBy: unloadedData.approvedBy,
          approvedUserType: unloadedData.approvedUserType,
        );
        selectedRoutee = updatedUnloadedData;
        selectedExecutiveName = updatedUnloadedData;
        originalUnloadedData = updatedUnloadedData;
      }

      if (loadedData != null && unloadedData != null) {
        calculateAndUpdateInventory(loadedData, unloadedData);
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
      QuerySnapshot transferSnapshot = await db.collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: transferId)
          .get();

      if (transferSnapshot.docs.isEmpty) {
        print("No document found with TRANSFER_ID: $transferId");
        return;
      }

      DocumentSnapshot transferDoc = transferSnapshot.docs.first;
      String routeNumber = transferDoc['ROUTE_NUMBER'];

      // DateTime today = DateTime.now();
      // DateTime startOfDay = DateTime(today.year, today.month, today.day);

      QuerySnapshot routeTransfers = await db.collection('STOCK_TRANSFER')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved',)
          .get();

      WriteBatch batch = db.batch();
      getStoreManagerApprovalPendingRoute();
      List<String> updatedTransferIds = [];

      DateTime updateTimestamp = DateTime.now();


      for (var doc in routeTransfers.docs) {
        batch.set(
          doc.reference,
          {
            "DAILY_CLOSING_STATUS": 'Closed',
            "DAILY_CLOSING_UPDATED_BY_DATE": updateTimestamp,
            "DAILY_CLOSING_UPDATED_BY_TYPE": currentStaffDetails?.staffJobRole,
          },
          SetOptions(merge: true),
        );
        updatedTransferIds.add(doc['TRANSFER_ID']);
        print("Updating document with ID: ${doc['TRANSFER_ID']}");
      }


      await batch.commit();

      for (var item in storeManagerAprovePendingListRoute) {
        if (updatedTransferIds.contains(item.transferId)) {
          item.transferStatus = "Closed";
        }
      }

      notifyListeners();
      print("Updated ${routeTransfers.docs.length} documents for route $routeNumber");

    } catch (e) {
      print("Firestore Error: $e");
    }
  }

  // executive closing function ...

  Future<void> closedExecutiveStockTranfer(String? transferId) async {
    if (transferId == null || transferId.isEmpty) {
      print("Error: transferId is null or empty");
      return;
    }

    try {

      QuerySnapshot transferSnapshot = await db.collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: transferId)
          .get();

      if (transferSnapshot.docs.isEmpty) {
        print("No document found with TRANSFER_ID: $transferId");
        return;
      }


      DocumentSnapshot transferDoc = transferSnapshot.docs.first;
      String executiveName = transferDoc['SALES_EXECUTIVE_NAME'];


      DateTime today = DateTime.now();
      DateTime startOfDay = DateTime(today.year, today.month, today.day);


      QuerySnapshot executiveTransfers = await db.collection('STOCK_TRANSFER')
          .where('SALES_EXECUTIVE_NAME', isEqualTo: executiveName)
          .where('TRANSFER_STATUS', whereIn: ['Pending', 'Approval Pending'])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .get();

      WriteBatch batch = db.batch();
      getStoreManagerApprovalPendingExecutive();


      List<String> updatedTransferIds = [];

      DateTime updateTimestamp = DateTime.now();


      for (var doc in transferSnapshot.docs) {
        batch.set(
          doc.reference,
          {
            "DAILY_CLOSING_STATUS": 'Closed',
            "DAILY_CLOSING_UPDATED_BY_DATE": updateTimestamp,
            "DAILY_CLOSING_UPDATED_BY_TYPE": currentStaffDetails?.staffJobRole,
          },
          SetOptions(merge: true),
        );
        updatedTransferIds.add(doc['TRANSFER_ID']);
        print("Updating document with ID: ${doc['TRANSFER_ID']}");
      }

      // Commit the batch update
      await batch.commit();

      // Update local UI list
      for (var item in storeManagerAprovePendingListExecutive) {
        if (updatedTransferIds.contains(item.transferId)) {
          item.transferStatus = "Closed";
        }
      }

      notifyListeners();
      print("Updated ${executiveTransfers.docs.length} documents for executive $executiveName");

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


      print("Current staff region ID: ${currentStaffDetails?.staffRegionId}");

      // Make sure currentStaffDetails is not null before proceeding
      if (currentStaffDetails?.staffRegionId == null) {
        print("Error: staffRegionId is null");
        return;
      }

      var snapshot = await FirebaseFirestore.instance.collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .get();

      print("Query returned ${snapshot.docs.length} documents");

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();


          if (data["STAFF_JOB_ROLE"]?.toString() == "Sales Executive") {
            String staffName = data["STAFF_NAME"]?.toString() ?? '';
            if (staffName.isNotEmpty) {
              salesExecutiveNames.add(staffName);
              print("Added executive: $staffName");
            }
          }
        }
      }

      print("Final sales executives list: $salesExecutiveNames");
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

  Future<bool> checkStoreManger(BuildContext context) async {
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
      String addedDate = '';
      if (staffData['ADDED_TIME'] != null) {
        if (staffData['ADDED_TIME'] is Timestamp) {
          addedDate = DateFormat('dd-MM-yyyy').format((staffData['ADDED_TIME'] as Timestamp).toDate());
        } else if (staffData['ADDED_TIME'] is String) {
          addedDate = staffData['ADDED_TIME'];
        }
      }
      String vacationFrom = '';
      String vacationTo = '';

      if (staffData['VACATION_FROM'] != null && staffData['VACATION_FROM'] is Timestamp) {
        vacationFrom = DateFormat('dd-MM-yyyy').format((staffData['VACATION_FROM'] as Timestamp).toDate());
      }

      if (staffData['VACATION_TO'] != null && staffData['VACATION_TO'] is Timestamp) {
        vacationTo = DateFormat('dd-MM-yyyy').format((staffData['VACATION_TO'] as Timestamp).toDate());
      }

// In SalesManagerMainProvider
      final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
      StaffDetailsClass staffDetails = StaffDetailsClass(
          staffData['TRANSFER_TO_ROUTE_NUMBER'] ??'',
          staffData['SECTION'] ??'',
          staffData['TRANSFER_TO_ROUTE_ID'] ??'',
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
          staffData['STAFF_LATITUDE']?.toString() ?? '',
          staffData['STAFF_LONGITUDE']?.toString() ?? '',
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',
          staffData['VACATION_STATUS'] ?? '',
          addedDate, vacationFrom,
          vacationTo,
          isDeactivated: staffData['isDeactivated'] ?? false,
        staffData['CREDIT_LIMIT'] ?? 0,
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
      getWarehousePending();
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
              "",
              "",
              "",
              'Store Manager',
              '', // id
              staffRegion?? '',
              savedRegionId,
              '', // staffEmployeeId
              '', // staffEmiratesId
              '', // staffName
              '', // staffImage
              savedPhone, // staffPhoneNumber
              '',
              '','',// staffWhatsappNumber
              [], // staffRoute
              [], // staffRouteId
              '','','','','', // activeCustomer
              isDeactivated: false,0
          );
          notifyListeners();

          await getWarehousePending();
          await getStoreManagerApprovalPendingRoute();
          await getStoreManagerApprovalPendingExecutive();
          await fetchSalesExecutives();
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

  Future<List<List<String>>> getInventoryInOutReports(String status,
      {String? productId, DateTime? fromDate, DateTime? toDate}) async {
    try {
      print('Fetching $status reports from database...');
      if (productId != null) {
        print('Filtering by productId: $productId');
      }
      if (fromDate != null) {
        print('Filtering from date: ${fromDate.toString().split(' ')[0]}');
      }
      if (toDate != null) {
        print('Filtering to date: ${toDate.toString().split(' ')[0]}');
      }

      QuerySnapshot querySnapshot = await db
          .collection('STOCK_TRANSFER')
          .where('INVENTORY_STATUS', isEqualTo: status)
          .get();



      List<List<String>> rows = [];

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();


        bool passesDateFilter = true;
        if (fromDate != null) {

          DateTime fromDateStart = DateTime(fromDate.year, fromDate.month, fromDate.day);
          if (documentDate.isBefore(fromDateStart)) {
            passesDateFilter = false;
          }
        }

        if (toDate != null && passesDateFilter) {

          DateTime toDateEnd = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
          if (documentDate.isAfter(toDateEnd)) {
            passesDateFilter = false;
          }
        }


        if (!passesDateFilter) {
          continue;
        }
        final timeFormatter = DateFormat('HH:mm');
        // Date formatting for display
        String dateStr = DateFormat('yyyy/MM/dd').format(documentDate); // Consistent date format
        String timeStr = timeFormatter.format(documentDate); // Format as HH:mm

        String unitName = data['UNIT_NAME'] ?? '';
        int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;


        if (productId == null || productId == 'empty_bottles' || productId == data['EMPTY_BOTTLE_PRODUCT_ID']) {
          rows.add([
            dateStr,
            timeStr,
            unitName,
            emptyBottles.toString(),
            '0'
          ]);
        }

        if (productId == null || productId == 'filled_bottles' || productId == data['FILLED_BOTTLE_PRODUCT_ID']) {

          rows.add([
            dateStr,
            timeStr,
            unitName,
            filledBottles.toString(),
            '0'
          ]);
        }

        // Other Products
        if (data['OTHER_PRODUCTS'] != null) {
          List<dynamic> products = data['OTHER_PRODUCTS'];
          for (var product in products) {

            String currentProductId = product['productId'] ?? '';
            if (productId == null || productId == currentProductId) {
              rows.add([
                dateStr,
                timeStr,
                unitName,
                (product['quantity'] ?? 0).toString(),
                '0'
              ]);
            }
          }
        }
      }



      if (status == 'Inventory In') {
        inventoryInRows = rows;
      } else if (status == 'Inventory Out') {
        inventoryOutRows = rows;
      }


      notifyListeners();

      return rows;
    } catch (e) {
      print('Error fetching $status reports: $e');
      return [];
    }
  }

 // Routes.....

  List<List<String>> filteredRouteRows = [];
  Future<List<List<String>>> getRouteTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate
  }) async {
    QuerySnapshot transferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO', isEqualTo: "Route")
        .get();

    List<QueryDocumentSnapshot> combinedDocs = transferSnapshot.docs;
    List<List<String>> routeRow = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();

      if (fromDate != null && toDate != null) {
        DateTime docDate = DateTime(addedDate.year, addedDate.month, addedDate.day);
        DateTime fromDateOnly = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime toDateOnly = DateTime(toDate.year, toDate.month, toDate.day);

        DateTime toDatePlusOne = toDateOnly.add(Duration(days: 1));

        if (docDate.isBefore(fromDateOnly) || !docDate.isBefore(toDatePlusOne)) {
          continue;
        }
      }
      final timeFormatter = DateFormat('HH:mm'); // Format as
      String routeNumber = data['ROUTE_NUMBER'] ?? '';

      String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate); // Consistent date format
      String formattedTime = timeFormatter.format(addedDate);

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      bool isFiveGallonBottle = false;
      if (productId != null) {
        for (var product in allProducts) {
          if (product.productId == productId) {
            isFiveGallonBottle = product.productName.toLowerCase().contains("five gallon") ||
                product.productName.toLowerCase().contains("5 gallon") ||
                product.productName.toLowerCase().contains("5-gallon");
            break;
          }
        }

        if (isFiveGallonBottle) {

          if (loadedFiveGallonBottle > 0) {
            routeRow.add([
              formattedDate,
              formattedTime,
              routeNumber,
              loadedFiveGallonBottle.toString(),
              "0",
              loadedFiveGallonBottle.toString()
            ]);
          }

          if (emptyFiveGallonBottle > 0) {
            routeRow.add([
              formattedDate,
              formattedTime,
              routeNumber,
              emptyFiveGallonBottle.toString(),
              "0",
              "0",

            ]);
          }
        } else {

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String productIdInDoc = product['productId']?.toString() ?? '';

            if (productIdInDoc == productId) {
              int quantity = product['quantity'] ?? 0;
              String transferType = product['transferType'] ?? '';

              routeRow.add([
                formattedDate,
                formattedTime,
                routeNumber,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                 '0',
              ]);
            }
          }
        }
      } else {

        if (loadedFiveGallonBottle > 0) {
          routeRow.add([
            formattedDate,
            formattedTime,
            routeNumber,
            loadedFiveGallonBottle.toString(),
            "0",
            "0",
          ]);
        }


        if (emptyFiveGallonBottle > 0) {
          routeRow.add([
            formattedDate,
            formattedTime,
            routeNumber,
            emptyFiveGallonBottle.toString(),
            "0",
            "0",

          ]);
        }

        // Add other products
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          int quantity = product['quantity'] ?? 0;
          String transferType = product['transferType'] ?? '';

          routeRow.add([
            formattedDate,
            formattedTime,
            routeNumber,
            transferType == 'LOADED' ? quantity.toString() : '0',
            transferType == 'UNLOADED' ? quantity.toString() : '0',
           '0',
          ]);
        }
      }
    }

    this.routeRows = routeRow;
    this.filteredRouteRows = routeRow;
    notifyListeners();

    return routeRow;
  }

  void applyRouteReportFilters() async {
    print("Starting route report filtering process...");


    List<List<String>> filteredRows = List.from(routeRows);
    int originalCount = filteredRows.length;
    if (selectedRouteForCurrentReport != null && selectedRouteForCurrentReport!.isNotEmpty) {


      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          bool matches = row[2].toLowerCase().contains(selectedRouteForCurrentReport!.toLowerCase());
          return matches;
        }
        return false;
      }).toList();

      print("After route filtering: ${filteredRows.length} rows");
    }


    if (fromDateCurrentReportRoute != null && toDateCurrentReportRoute != null) {


      final fromDate = DateTime(
          fromDateCurrentReportRoute!.year,
          fromDateCurrentReportRoute!.month,
          fromDateCurrentReportRoute!.day
      );


      final toDate = DateTime(
          toDateCurrentReportRoute!.year,
          toDateCurrentReportRoute!.month,
          toDateCurrentReportRoute!.day
      ).add(Duration(days: 1));


      filteredRows = filteredRows.where((row) {
        if (row.isEmpty || row[0].isEmpty) return false;

        try {




          final dateParts = row[0].split('-');
          if (dateParts.length == 3) {
            final year = int.tryParse(dateParts[0]);
            final month = int.tryParse(dateParts[1]);
            final day = int.tryParse(dateParts[2]);

            if (year != null && month != null && day != null) {
              final rowDate = DateTime(year, month, day);



              bool isInRange = (rowDate.isAtSameMomentAs(fromDate) || rowDate.isAfter(fromDate)) &&
                  (rowDate.isAtSameMomentAs(toDate.subtract(Duration(days: 1))) || rowDate.isBefore(toDate));


              return isInRange;
            } else {

            }
          } else {

          }
        } catch (e) {

        }
        return false;
      }).toList();

      print("After date filtering: ${filteredRows.length} rows");
    }

    if (selectedRouteProduct != null && selectedRouteProduct!.isNotEmpty) {
      String productId = selectedRouteProduct!;


      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }



      bool isFiveGallonBottleProduct = false;
      if (productName != null) {
        isFiveGallonBottleProduct = productName.toLowerCase().contains("five gallon") ||
            productName.toLowerCase().contains("5 gallon") ||
            productName.toLowerCase().contains("5-gallon");
      }



      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Route")
          .get();

      List<List<String>> productFilteredRows = [];

      if (isFiveGallonBottleProduct) {



        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


          String routeNumber = data['ROUTE_NUMBER'] ?? '';
          if (selectedRouteForCurrentReport != null &&
              selectedRouteForCurrentReport!.isNotEmpty &&
              !routeNumber.toLowerCase().contains(selectedRouteForCurrentReport!.toLowerCase())) {
            continue;
          }

          // Get date info
          DateTime addedDate;
          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else {
            addedDate = DateTime.tryParse(data['ADDED_DATE']?.toString() ?? '') ?? DateTime.now();
          }


          if (fromDateCurrentReportRoute != null && toDateCurrentReportRoute != null) {
            final fromDate = DateTime(
                fromDateCurrentReportRoute!.year,
                fromDateCurrentReportRoute!.month,
                fromDateCurrentReportRoute!.day
            );

            final toDate = DateTime(
                toDateCurrentReportRoute!.year,
                toDateCurrentReportRoute!.month,
                toDateCurrentReportRoute!.day
            ).add(Duration(days: 1));


            if (addedDate.isBefore(fromDate) || addedDate.isAfter(toDate)) {
              continue;
            }
          }

          String formattedDate = addedDate.toString().split(' ')[0];
          String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];


          int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;


          if (loadedFiveGallonBottle > 0 || emptyFiveGallonBottle > 0) {
            productFilteredRows.add([
              formattedDate,
              formattedTime,
              routeNumber,
              loadedFiveGallonBottle.toString(),
              emptyFiveGallonBottle.toString(),
              (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
            ]);

          }
        }


      } else {

        Map<String, List<List<String>>> productSpecificRowsByDocKey = {};


        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          String routeNumber = data['ROUTE_NUMBER'] ?? '';
          if (selectedRouteForCurrentReport != null &&
              selectedRouteForCurrentReport!.isNotEmpty &&
              !routeNumber.toLowerCase().contains(selectedRouteForCurrentReport!.toLowerCase())) {
            continue;
          }


          DateTime addedDate;
          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else {
            addedDate = DateTime.tryParse(data['ADDED_DATE']?.toString() ?? '') ?? DateTime.now();
          }


          if (fromDateCurrentReportRoute != null && toDateCurrentReportRoute != null) {
            final fromDate = DateTime(
                fromDateCurrentReportRoute!.year,
                fromDateCurrentReportRoute!.month,
                fromDateCurrentReportRoute!.day
            );

            final toDate = DateTime(
                toDateCurrentReportRoute!.year,
                toDateCurrentReportRoute!.month,
                toDateCurrentReportRoute!.day
            ).add(Duration(days: 1));


            if (addedDate.isBefore(fromDate) || addedDate.isAfter(toDate)) {

              continue;
            }
          }

          String formattedDate = addedDate.toString().split(' ')[0];
          String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];
          String docKey = '${formattedDate}_${formattedTime}_${routeNumber}';


          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];

          for (var product in otherProducts) {

            String productIdInDoc = product['productId']?.toString() ?? '';
            String selectedProductId = productId.toString();



            if (productIdInDoc == selectedProductId) {



              int quantity = product['quantity'] ?? 0;
              String transferType = product['transferType'] ?? '';


              List<String> productRow = [
                formattedDate,
                formattedTime,
                routeNumber,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                "0", // Balance column
              ];


              if (!productSpecificRowsByDocKey.containsKey(docKey)) {
                productSpecificRowsByDocKey[docKey] = [];
              }
              productSpecificRowsByDocKey[docKey]!.add(productRow);
              break;
            }
          }
        }



        productSpecificRowsByDocKey.forEach((docKey, rows) {
          productFilteredRows.addAll(rows);
        });


      }


      filteredRows = productFilteredRows;
    }


    this.filteredRouteRows = filteredRows;
    notifyListeners();
  }

  // Executive.....
  Future<List<List<String>>> getExecutiveTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate
  }) async {
    QuerySnapshot transferSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO', isEqualTo: "Sales Executive")
        .get();

    List<QueryDocumentSnapshot> combinedDocs = transferSnapshot.docs;
    List<List<String>> executiveRow = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();

      if (fromDate != null && toDate != null) {
        DateTime docDate = DateTime(addedDate.year, addedDate.month, addedDate.day);
        DateTime fromDateOnly = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime toDateOnly = DateTime(toDate.year, toDate.month, toDate.day);

        DateTime toDatePlusOne = toDateOnly.add(Duration(days: 1));

        if (docDate.isBefore(fromDateOnly) || !docDate.isBefore(toDatePlusOne)) {
          continue;
        }
      }

      String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
      String formattedDate = addedDate.toString().split(' ')[0];
      String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      bool isFiveGallonBottle = false;
      if (productId != null) {
        for (var product in allProducts) {
          if (product.productId == productId) {
            isFiveGallonBottle = product.productName.toLowerCase().contains("five gallon") ||
                product.productName.toLowerCase().contains("5 gallon") ||
                product.productName.toLowerCase().contains("5-gallon");
            break;
          }
        }

        if (isFiveGallonBottle) {

          if (loadedFiveGallonBottle > 0) {
            executiveRow.add([
              formattedDate,
              formattedTime,
              executiveName,
              loadedFiveGallonBottle.toString(),
              "0",
              "0"
            ]);
          }

          if (emptyFiveGallonBottle > 0) {
            executiveRow.add([
              formattedDate,
              formattedTime,
              executiveName,
              emptyFiveGallonBottle.toString(),
              "0",
              "0"
            ]);
          }
        } else {
          // For other products, check in OTHER_PRODUCTS array
          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String productIdInDoc = product['productId']?.toString() ?? '';

            if (productIdInDoc == productId) {
              int quantity = product['quantity'] ?? 0;
              String transferType = product['transferType'] ?? '';

              executiveRow.add([
                formattedDate,
                formattedTime,
                executiveName,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
              ]);
            }
          }
        }
      } else {

        if (loadedFiveGallonBottle > 0) {
          executiveRow.add([
            formattedDate,
            formattedTime,
            executiveName,
            loadedFiveGallonBottle.toString(),
            "0",
            "0"
          ]);
        }

        if (emptyFiveGallonBottle > 0) {
          executiveRow.add([
            formattedDate,
            formattedTime,
            executiveName,
            emptyFiveGallonBottle.toString(),
            "0",
            "0"
          ]);
        }

        // Add other products
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          int quantity = product['quantity'] ?? 0;
          String transferType = product['transferType'] ?? '';

          executiveRow.add([
            formattedDate,
            formattedTime,
            executiveName,
            transferType == 'LOADED' ? quantity.toString() : '0',
            transferType == 'UNLOADED' ? quantity.toString() : '0',
            "0",
          ]);
        }
      }
    }

    this.executiveRow = executiveRow;
    this.filteredExecutiveRows = executiveRow;
    notifyListeners();

    return executiveRow;
  }


  void applyExecutiveReportFilters() async {
    print("Starting executive report filtering process...");


    List<List<String>> filteredRows = List.from(executiveRow);
    int originalCount = filteredRows.length;



    if (selectedExecutiveForCurrentReport != null && selectedExecutiveForCurrentReport!.isNotEmpty) {
      print("Filtering by executive: $selectedExecutiveForCurrentReport");

      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          bool matches = row[2].toLowerCase().contains(selectedExecutiveForCurrentReport!.toLowerCase());
          return matches;
        }
        return false;
      }).toList();

      print("After executive filtering: ${filteredRows.length} rows");
    }


    if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
      print("Applying date filter from ${fromDateExecutiveReport!.toString()} to ${toDateExecutiveReport!.toString()}");


      final fromDate = DateTime(
          fromDateExecutiveReport!.year,
          fromDateExecutiveReport!.month,
          fromDateExecutiveReport!.day
      );

      final toDate = DateTime(
          toDateExecutiveReport!.year,
          toDateExecutiveReport!.month,
          toDateExecutiveReport!.day
      ).add(Duration(days: 1));

      print("Using date range: $fromDate to $toDate");

      filteredRows = filteredRows.where((row) {
        if (row.isEmpty || row[0].isEmpty) return false;

        try {


          final dateParts = row[0].split('-');
          if (dateParts.length == 3) {
            final year = int.tryParse(dateParts[0]);
            final month = int.tryParse(dateParts[1]);
            final day = int.tryParse(dateParts[2]);

            if (year != null && month != null && day != null) {
              final rowDate = DateTime(year, month, day);


              bool isInRange = (rowDate.isAtSameMomentAs(fromDate) || rowDate.isAfter(fromDate)) &&
                  (rowDate.isAtSameMomentAs(toDate.subtract(Duration(days: 1))) || rowDate.isBefore(toDate));


              return isInRange;
            } else {

            }
          } else {

          }
        } catch (e) {
          print("Error parsing date: $e for row: $row");
        }
        return false;
      }).toList();

      print("After date filtering: ${filteredRows.length} rows");
    }


    if (selectedSalesExecutiveProduct != null && selectedSalesExecutiveProduct!.isNotEmpty) {
      String productId = selectedSalesExecutiveProduct!;
      print("Filtering by product ID: $productId");

      // Find product name for debugging
      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }



      bool isFiveGallonBottleProduct = false;
      if (productName != null) {
        isFiveGallonBottleProduct = productName.toLowerCase().contains("five gallon") ||
            productName.toLowerCase().contains("5 gallon") ||
            productName.toLowerCase().contains("5-gallon");
      }


      print("Getting fresh data from Firebase for product filtering");


      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .get();

      List<List<String>> productFilteredRows = [];

      if (isFiveGallonBottleProduct) {
        print("Processing Five Gallon Bottle product from Firebase data");


        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


          String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
          if (selectedExecutiveForCurrentReport != null &&
              selectedExecutiveForCurrentReport!.isNotEmpty &&
              !executiveName.toLowerCase().contains(selectedExecutiveForCurrentReport!.toLowerCase())) {
            continue; // Skip if executive doesn't match
          }


          DateTime addedDate;
          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else {
            addedDate = DateTime.tryParse(data['ADDED_DATE']?.toString() ?? '') ?? DateTime.now();
          }


          if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
            final fromDate = DateTime(
                fromDateExecutiveReport!.year,
                fromDateExecutiveReport!.month,
                fromDateExecutiveReport!.day
            );

            final toDate = DateTime(
                toDateExecutiveReport!.year,
                toDateExecutiveReport!.month,
                toDateExecutiveReport!.day
            ).add(Duration(days: 1));


            if (addedDate.isBefore(fromDate) || addedDate.isAfter(toDate)) {
              continue;
            }
          }

          String formattedDate = addedDate.toString().split(' ')[0];
          String formattedTime = addedDate.toString().split(' ')[1].split('.')[0];


          int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;


          if (loadedFiveGallonBottle > 0 || emptyFiveGallonBottle > 0) {
            productFilteredRows.add([
              formattedDate,
              formattedTime,
              executiveName,
              loadedFiveGallonBottle.toString(),
              emptyFiveGallonBottle.toString(),
              (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
            ]);

          }
        }


      } else {


        Map<String, List<List<String>>> productSpecificRowsByDocKey = {};


        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


          String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
          if (selectedExecutiveForCurrentReport != null &&
              selectedExecutiveForCurrentReport!.isNotEmpty &&
              !executiveName.toLowerCase().contains(selectedExecutiveForCurrentReport!.toLowerCase())) {
            continue;
          }


          DateTime addedDate;
          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else {
            addedDate = DateTime.tryParse(data['ADDED_DATE']?.toString() ?? '') ?? DateTime.now();
          }


          if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
            final fromDate = DateTime(
                fromDateExecutiveReport!.year,
                fromDateExecutiveReport!.month,
                fromDateExecutiveReport!.day
            );

            final toDate = DateTime(
                toDateExecutiveReport!.year,
                toDateExecutiveReport!.month,
                toDateExecutiveReport!.day
            ).add(Duration(days: 1));



            if (addedDate.isBefore(fromDate) || addedDate.isAfter(toDate)) {
              print("Skipping document with date $addedDate as outside range");
              continue;
            }
          }
          final timeFormatter = DateFormat('HH:mm'); // Format as HH:mm (24-hour) or use 'hh:mm a' for 12-hour with AM/PM
          String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate); // Consistent date format
          String formattedTime = timeFormatter.format(addedDate); // Format as HH:mm

          String docKey = '${formattedDate}_${formattedTime}_${executiveName}';


          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          print("Document has ${otherProducts.length} other products");

          for (var product in otherProducts) {

            String productIdInDoc = product['productId']?.toString() ?? '';
            String selectedProductId = productId.toString();



            if (productIdInDoc == selectedProductId) {


              // Get product data
              int quantity = product['quantity'] ?? 0;
              String transferType = product['transferType'] ?? '';


              List<String> productRow = [
                formattedDate,
                formattedTime,
                executiveName,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
              ];

              if (!productSpecificRowsByDocKey.containsKey(docKey)) {
                productSpecificRowsByDocKey[docKey] = [];
              }
              productSpecificRowsByDocKey[docKey]!.add(productRow);
              break;
            }
          }
        }




        productSpecificRowsByDocKey.forEach((docKey, rows) {
          productFilteredRows.addAll(rows);
        });


      }


      filteredRows = productFilteredRows;
    }


    this.filteredExecutiveRows = filteredRows;
    notifyListeners();
  }




// ware house.........

  Future<List<List<String>>> getWareHouseTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {

    Query query = FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
        .where("TYPE", isEqualTo: 'wareHouse');


    QuerySnapshot stockTransferSnapshot = await query.get();

    List<QueryDocumentSnapshot> combinedDocs = stockTransferSnapshot.docs;
    List<List<String>> wareHouseRow = [];

    for (var doc in combinedDocs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString())
          ?? DateTime.now();


      if (fromDate != null && addedDate.isBefore(fromDate)) {
        continue;
      }

      if (toDate != null) {
        DateTime endDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
        if (addedDate.isAfter(endDate)) {
          continue;
        }
      }

      String transferTo = data['TRANSFER_TO'] ?? '';
      final timeFormatter = DateFormat('HH:mm'); // Format as HH:mm (24-hour) or use 'hh:mm a' for 12-hour with AM/PM
      String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate); // Consistent date format
      String formattedTime = timeFormatter.format(addedDate);


      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;


      if (productId == null || productId == "5_GALLON_BOTTLE") {
        wareHouseRow.add([
          formattedDate,
          formattedTime,
          transferTo,
          loadedFiveGallonBottle.toString(),
          emptyFiveGallonBottle.toString(),
          (loadedFiveGallonBottle - emptyFiveGallonBottle).toString()
        ]);
      }

      // Process other products
      List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
      for (var product in otherProducts) {
        String productID = product['productId'] ?? '';

        // Apply product filter
        if (productId != null && productId != "5_GALLON_BOTTLE" && productId != productID) {
          continue;
        }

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




  void applyAllFilters() {
    // Get current filter selections
    String currentFilter = selectedFilter;
    DateTime? fromDateFilter = fromDate;
    DateTime? toDateFilter = toDate;

    if (currentFilter == 'Inventory In') {
      String? productIdFilter = selectedProductInventoryIn;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryIn;
      DateTime? toDateFilter = toDateCurrentReportInventoryIn;
      getInventoryInOutReports('Inventory In',
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Inventory Out') {
      String? productIdFilter = selectedProductInventoryOut;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryOut;
      DateTime? toDateFilter = toDateCurrentReportInventoryOut;

      getInventoryInOutReports('Inventory Out',
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Route') {
      String? productIdFilter = selectedRouteProduct;
      getRouteTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'SalesExecutive') {
      String? productIdFilter = selectedSalesExecutiveProduct;
      getExecutiveTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Warehouse') {
      String? productIdFilter = selectedWarehouseProduct;
      DateTime? fromDateFilter = fromDateCurrentReportWareHouse;
      DateTime? toDateFilter = toDateCurrentReportWareHouse;
      getWareHouseTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'All') {

      getInventoryInOutReports('Inventory In', fromDate: fromDateFilter, toDate: toDateFilter);
      getInventoryInOutReports('Inventory Out', fromDate: fromDateFilter, toDate: toDateFilter);

    }
  }


// filltter ...............

  // drop down Route ....
  String? selectedRouteForCurrentReport;


  void setSelectedRouteForCurrentReport(String route) {
    selectedRouteForCurrentReport = route;
    notifyListeners();
  }

  void clearRouteSelection() {
    selectedRouteForCurrentReport = null;
    notifyListeners();
  }

  // for report product dropdown .........
  List<List<String>> filteredExecutiveRows = [];

  String? selectedExecutiveForCurrentReport;

  void setSelectedForCurrentExecutiveReport(String executive) {
    selectedExecutiveForCurrentReport = executive;
    notifyListeners();
  }

  // Inventory In
  String? selectedProductInventoryIn;
  void setSelectedProductInventoryIn(String productId) {
    selectedProductInventoryIn = productId;
    notifyListeners();
  }

  // Inventory Out
  String? selectedProductInventoryOut;
  void setSelectedProductInventoryOut(String productId) {
    selectedProductInventoryOut = productId;
    notifyListeners();
  }


  String? selectedRouteProduct;
  void setSelectedRouteProduct(String productId) {
    selectedRouteProduct = productId;
    notifyListeners();
  }

  // Sales Executive
  String? selectedSalesExecutiveProduct;
  void setSelectedSalesExecutiveProduct(String productId) {
    selectedSalesExecutiveProduct = productId;
    notifyListeners();
  }

  // Warehouse
  String? selectedWarehouseProduct;
  void setSelectedWarehouseProduct(String productId) {
    selectedWarehouseProduct = productId;
    notifyListeners();
  }

  // date picker .................

  DateTime? fromDateCurrentReportInventoryIn;
  DateTime? fromDateCurrentReportInventoryOut;
  DateTime? toDateCurrentReportInventoryIn;
  DateTime? toDateCurrentReportInventoryOut;
  DateTime? fromDateExecutiveReport;
  DateTime? toDateExecutiveReport;
  DateTime? fromDateCurrentReportWareHouse;
  DateTime? fromDateCurrentReportRoute;
  DateTime? toDateCurrentReportWareHouse;
  DateTime? toDateCurrentReportRoute;

  // route....
  void setFromDateCurrentReportRoute(DateTime date) {
    fromDateCurrentReportRoute = date;
    notifyListeners();
  }
  void setToDateCurrentReportRoute(DateTime date) {
    toDateCurrentReportRoute = date;
    notifyListeners();
  }
// ware house ..
  void setFromDateCurrentReportWareHouse(DateTime date) {
    fromDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  void setToDateCurrentReportWareHouse(DateTime date) {
    toDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  // executive ....

  void setFromDateExecutiveReport(DateTime date) {
    fromDateExecutiveReport = date;
    notifyListeners();
  }

  void setToDateExecutiveReport(DateTime date) {
    toDateExecutiveReport = date;
    notifyListeners();
  }

  void setFromDateCurrentReport(DateTime date) {
    fromDateCurrentReportInventoryIn = date;
    notifyListeners();
  }
// in out...
  void setFromDateCurrentReportInventoryOut(DateTime date) {
    fromDateCurrentReportInventoryOut = date;
    notifyListeners();
  }

  void setToDateCurrentReportInventoryOut(DateTime date) {
    toDateCurrentReportInventoryOut = date;
    notifyListeners();
  }
  void setToDateCurrentReportInventoryIn(DateTime date) {
    toDateCurrentReportInventoryIn = date;
    notifyListeners();
  }


  void clearDateFiltersCurrentReportInventoryOut() {
    fromDateCurrentReportInventoryOut = null;
    toDateCurrentReportInventoryOut = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportRoute() {
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportWareHouse() {
    fromDateCurrentReportWareHouse = null;
    toDateCurrentReportWareHouse = null;
    notifyListeners();
  }

  void clearDateFiltersExecutiveReport() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    notifyListeners();
  }



  void clearDateFiltersCurrentReportInventoryIn() {
    fromDateCurrentReportInventoryIn = null;
    toDateCurrentReportInventoryIn = null;
    notifyListeners();
  }

  String? selectedFilterCurrentReport;

  void setSelectedFilterCurrentReport(String filter) {
    if (selectedFilterCurrentReport != filter) {
      selectedFilterCurrentReport = filter;

      clearDateFiltersCurrentReportInventoryIn();
    }
    notifyListeners();
  }

  void clearDropdownSelection() {
    selectedProductInventoryIn = null;
    selectedProductInventoryOut = null;
    selectedRouteProduct = null;
    selectedSalesExecutiveProduct = null;
    selectedWarehouseProduct = null;
    notifyListeners();
  }








  Future<void> getAllProductsForCurrentReport() async {
    try {
      allProducts.clear();
      var productData = await FirebaseFirestore.instance.collection("PRODUCTS").get();

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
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
            {},
          );

          allProducts.add(product);
        }
      }
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    }
  }




  TextEditingController loadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleWareHouseController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleWareHouseController = TextEditingController();

  void clearFormFields() {
    filledFiveGallonBottle.clear();
    emptyFiveGallonBottle.clear();
    noonElectronics.clear();
    remarckController.clear();
    quantityControllers.forEach((_, controller) => controller.clear());
  }

  /// Add inventory...........

  bool _isLoadingForStock = false;
  bool get isLoadingForStock => _isLoadingForStock;

  void setLoadingForStock(bool value) {
    _isLoadingForStock = value;
    notifyListeners();
  }

  Future<void> addInventory(BuildContext context) async {
    setLoadingForStock(true);
    // print("starting...........................");
    try {
       loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();

      List<Map<String, dynamic>> productList = [];

      for (var product in inventoryProducts) {
        String productId = product.productId;
        String quantity = quantityControllers[productId]?.text ?? "";

        // print("Product: ${product.productName} | ID: $productId | Quantity: '$quantity'");

        if (quantity.isNotEmpty && quantity.trim().isNotEmpty) {
          try {
            int quantityToAdd = int.parse(quantity.trim());
            if (quantityToAdd > 0) {
              productList.add({
                "productId": productId,
                "productName": product.productName,
                "quantity": quantityToAdd,
                "productCategory": product.productCategoryName
              });
              print(" Added to productList: ${product.productName} - $quantityToAdd");
            }
          } catch (e) {
            print(" Error parsing quantity for ${product.productName}: $e");
          }
        }
      }

      // print("Final productList count: ${productList.length}");


      int filledFiveGallonCount = int.tryParse(filledFiveGallonBottle.text) ?? 0;
      int emptyFiveGallonCount = int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

      // print("Filled bottles: $filledFiveGallonCount");
      // print("Empty bottles: $emptyFiveGallonCount");

      if (productList.isNotEmpty || filledFiveGallonCount > 0 || emptyFiveGallonCount > 0) {

        await FirebaseFirestore.instance.collection("STOCK_TRANSFER").doc(documentId).set({
          "ID": documentId,
          "ADDED_DATE": DateTime.now(),
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "OTHER_PRODUCTS": productList,
          "UNIT_NAME": selectedUnit,
          "UNIT_ID": selectedUnitId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "INVENTORY_STATUS": selectedCategory,
          "REMARKS": remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
        });
        //
        // print("Stock transfer record created successfully");
        // print("Staff region ID: ${currentStaffDetails?.staffRegionId}");

        // // Step 2: Warehouse fetch
        QuerySnapshot warehouseQuery = await FirebaseFirestore.instance.collection("STOCKS")
            .where("TYPE", isEqualTo: "WAREHOUSE")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .get();

        if (warehouseQuery.docs.isEmpty) {
          print("No matching WAREHOUSE found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
          throw Exception("Warehouse not found for your region. Please contact admin.");
        }

        String warehouseId = warehouseQuery.docs.first.id;
        // print("Processing warehouse: $warehouseId for region: ${currentStaffDetails?.staffRegionId}");

        // Step 3: all products warehouse update
        for (var product in productList) {
          String productId = product["productId"];
          int quantityToAdd = product["quantity"];
          String productName = product["productName"];

          // print("Updating product: $productId with quantity: $quantityToAdd");

          try {
            QuerySnapshot productQuery = await FirebaseFirestore.instance.collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: productId)
                .get();

            if (productQuery.docs.isNotEmpty) {
              String existingDocId = productQuery.docs.first.id;
              // print("Found existing product document: $existingDocId");

              await FirebaseFirestore.instance.collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .doc(existingDocId)
                  .update({
                "STOCK": FieldValue.increment(quantityToAdd),
                "LAST_UPDATE": Timestamp.now()
              });

              // print("Product $productId stock updated successfully. Added quantity: $quantityToAdd");
            } else {
              print("ERROR: Product $productId not found in STOCKS subcollection!");
              print("This product should have been added during region creation.");

              //Context check before showing SnackBar
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Warning: Product $productName not found in warehouse. Please contact admin."),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            }
          } catch (e) {
            print("Error updating product $productId in STOCKS: $e");
            throw e;
          }
        }

        // Step 4: Filled Five Gallon bottles update
        if (filledFiveGallonCount > 0) {
          // print("Updating filled five gallon bottles: $filledFiveGallonCount");

          // Main warehouse stock update
          await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(filledFiveGallonCount),
            "LAST_UPDATED": Timestamp.now()
          });
          String? filledBottleProductId = findProductIdByName(fiveGallonList, "filled");

          if (filledBottleProductId != null) {
            print("Found filled bottle product ID: $filledBottleProductId");

            QuerySnapshot filledBottleQuery = await db
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: filledBottleProductId)
                .get();

            if (filledBottleQuery.docs.isNotEmpty) {
              String existingDocId = filledBottleQuery.docs.first.id;
              await FirebaseFirestore.instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .doc(existingDocId)
                  .update({
                "STOCK": FieldValue.increment(filledFiveGallonCount),
                "LAST_UPDATE": Timestamp.now()
              });
              print("Filled Five Gallon bottle stocks updated successfully");
            } else {
              print("Filled bottle product not found in warehouse products");
            }
          } else {
            print("Could not find filled bottle product in list");
            print("Available products in fiveGallonList:");
            for (var product in fiveGallonList) {
              print("- ${product.productName} (ID: ${product.productId})");
            }
          }
        }

        if (emptyFiveGallonCount > 0) {
          // print("Updating empty five gallon bottles: $emptyFiveGallonCount");

          // Main warehouse stock update
          await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(emptyFiveGallonCount),
            "LAST_UPDATED": Timestamp.now()
          });

          String? emptyBottleProductId = findProductIdByName(emptyFiveGallonList, "empty");

          if (emptyBottleProductId != null) {
            print("Found empty bottle product ID: $emptyBottleProductId");

            QuerySnapshot emptyBottleQuery = await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: emptyBottleProductId)
                .get();

            if (emptyBottleQuery.docs.isNotEmpty) {
              String existingDocId = emptyBottleQuery.docs.first.id;
              await FirebaseFirestore.instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .doc(existingDocId)
                  .update({
                "STOCK": FieldValue.increment(emptyFiveGallonCount),
                "LAST_UPDATE": Timestamp.now()
              });
              print("Empty Five Gallon bottle stocks updated successfully");
            } else {
              print("Empty bottle product not found in warehouse products");
            }
          } else {
            print("Could not find empty bottle product in list");
            print("Available products in emptyFiveGallonList:");
            for (var product in emptyFiveGallonList) {
              print("- ${product.productName} (ID: ${product.productId})");
            }
          }
        }


        //  Context check before success message
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Inventory added successfully!"),
              backgroundColor: Colors.green,
            ),
          );
        }

      } else {
        print("No items to add to inventory");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Please add at least one item"),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }

    } catch (e) {
      print("Error in addInventory: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error adding inventory: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
      rethrow;
    } finally {
      setLoadingForStock(false);
      print("Loading state reset to false");
    }
  }

  /// for filled and empty gallon fetching is eny position and eny id .....

  String? findProductIdByName(List<ProductClass> productList, String searchPattern) {
    for (ProductClass product in productList) {
      // Product name search pattern check
      if (product.productName.toLowerCase().contains(searchPattern.toLowerCase())) {
        print("Found product: ${product.productName} with ID: ${product.productId}");
        return product.productId;
      }
    }
    print("Product not found for pattern: $searchPattern");
    return null;
  }

  /// Out Inventory ...............

  Future<void> inventoryOut(BuildContext context) async {
    setLoadingForStock(true);

    try {
      loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();

      List<Map<String, dynamic>> productList = [];

      // Step 1: Collect all products with quantities
      for (var product in inventoryProducts) {
        String productId = product.productId;
        String quantity = quantityControllers[productId]?.text ?? "";

        if (quantity.isNotEmpty && quantity.trim().isNotEmpty) {
          try {
            int quantityToReduce = int.parse(quantity.trim());
            if (quantityToReduce > 0) {
              productList.add({
                "productId": productId,
                "productName": product.productName,
                "quantity": quantityToReduce,
                "productCategory": product.productCategoryName
              });
              print("Added to productList for OUT: ${product.productName} - $quantityToReduce");
            }
          } catch (e) {
            print("Error parsing quantity for ${product.productName}: $e");
          }
        }
      }

      int filledFiveGallonCount = int.tryParse(filledFiveGallonBottle.text) ?? 0;
      int emptyFiveGallonCount = int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

      // Step 2: Validation - Check if any items to process
      if (productList.isEmpty && filledFiveGallonCount == 0 && emptyFiveGallonCount == 0) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Please add at least one item"),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // Step 3: Get warehouse for current staff region
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print("No matching WAREHOUSE found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
        throw Exception("Warehouse not found for your region. Please contact admin.");
      }

      String warehouseId = warehouseQuery.docs.first.id;
      print("Processing warehouse: $warehouseId for region: ${currentStaffDetails?.staffRegionId}");

      // Step 4: CRITICAL VALIDATION - Check if selected unit belongs to staff region
      bool isUnitValid = false;
      List<String> validUnits = ["Production Unit AUH", "Production Unit DXB"];

      if (validUnits.contains(selectedUnit)) {
        // You can add more specific validation here if needed
        // For now, assuming both units are valid for all regions
        isUnitValid = true;
      }

      if (!isUnitValid) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("The selected unit is not available in your region. Please select the correct unit."),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // Step 5: Check stock availability before processing
      for (var product in productList) {
        String productId = product["productId"];
        int quantityToReduce = product["quantity"];
        String productName = product["productName"];

        QuerySnapshot productQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();

        if (productQuery.docs.isEmpty) {
          throw Exception("Product $productName not found in warehouse.");
        }

        Map<String, dynamic> productData = productQuery.docs.first.data() as Map<String, dynamic>;
        int currentStock = productData["STOCK"] ?? 0;

        if (currentStock < quantityToReduce) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("$productName current stock ($currentStock) is insufficient for the requirement ($quantityToReduce)."),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }
      }

      // Step 6: Check filled bottle stock
      if (filledFiveGallonCount > 0) {
        DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .get();

        Map<String, dynamic>? warehouseData = warehouseDoc.data() as Map<String, dynamic>?;
        int currentFilledStock = warehouseData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (currentFilledStock < filledFiveGallonCount) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Current stock of filled 5-gallon bottles "
                    "($currentFilledStock) is insufficient for the requirement ($filledFiveGallonCount)."),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }
      }

      // Step 7: Check empty bottle stock
      if (emptyFiveGallonCount > 0) {
        DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .get();

        Map<String, dynamic>? warehouseData = warehouseDoc.data() as Map<String, dynamic>?;
        int currentEmptyStock = warehouseData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (currentEmptyStock < emptyFiveGallonCount) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Current stock of empty 5-gallon bottles"
                    " ($currentEmptyStock) is insufficient for the requirement ($emptyFiveGallonCount)."),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }
      }

      // Step 8: Create stock transfer record
      await FirebaseFirestore.instance.collection("STOCK_TRANSFER").doc(documentId).set({
        "ID": documentId,
        "ADDED_DATE": DateTime.now(),
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "OTHER_PRODUCTS": productList,
        "UNIT_NAME": selectedUnit,
        "UNIT_ID": selectedUnitId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "INVENTORY_STATUS": "OUT",
        "REMARKS": remarckController.text,
        "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
        "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
        "TRANSFER_TYPE": "INVENTORY_OUT",
      });

      print("Stock transfer OUT record created successfully");

      // Step 9: Update warehouse stocks (DECREMENT instead of INCREMENT)
      for (var product in productList) {
        String productId = product["productId"];
        int quantityToReduce = product["quantity"];

        try {
          QuerySnapshot productQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: productId)
              .get();

          if (productQuery.docs.isNotEmpty) {
            String existingDocId = productQuery.docs.first.id;

            await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(existingDocId)
                .update({
              "STOCK": FieldValue.increment(-quantityToReduce), // NEGATIVE for decrement
              "LAST_UPDATE": Timestamp.now()
            });

            print("Product $productId stock DECREMENTED successfully. Reduced quantity: $quantityToReduce");
          }
        } catch (e) {
          print("Error updating product $productId in STOCKS: $e");
          rethrow;
        }
      }

      // Step 10: Update filled five gallon bottles (DECREMENT)
      if (filledFiveGallonCount > 0) {
        await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
          "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-filledFiveGallonCount),
          "LAST_UPDATED": Timestamp.now()
        });

        String? filledBottleProductId = findProductIdByName(fiveGallonList, "filled");

        if (filledBottleProductId != null) {
          QuerySnapshot filledBottleQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: filledBottleProductId)
              .get();

          if (filledBottleQuery.docs.isNotEmpty) {
            String existingDocId = filledBottleQuery.docs.first.id;
            await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(existingDocId)
                .update({
              "STOCK": FieldValue.increment(-filledFiveGallonCount), // NEGATIVE
              "LAST_UPDATE": Timestamp.now()
            });
            print("Filled Five Gallon bottle stocks DECREMENTED successfully");
          }
        }
      }

      // Step 11: Update empty five gallon bottles (DECREMENT)
      if (emptyFiveGallonCount > 0) {
        await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-emptyFiveGallonCount), // NEGATIVE
          "LAST_UPDATED": Timestamp.now()
        });

        String? emptyBottleProductId = findProductIdByName(emptyFiveGallonList, "empty");

        if (emptyBottleProductId != null) {
          QuerySnapshot emptyBottleQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: emptyBottleProductId)
              .get();

          if (emptyBottleQuery.docs.isNotEmpty) {
            String existingDocId = emptyBottleQuery.docs.first.id;
            await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .doc(existingDocId)
                .update({
              "STOCK": FieldValue.increment(-emptyFiveGallonCount), // NEGATIVE
              "LAST_UPDATE": Timestamp.now()
            });
            print("Empty Five Gallon bottle stocks DECREMENTED successfully");
          }
        }
      }

      // Step 12: Success message
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Inventory distribution completed successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      }

    } catch (e) {
      print("Error in inventoryOut: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error in inventory distribution: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
      rethrow;
    } finally {
      setLoadingForStock(false);
      print("Loading state reset to false");
    }
  }

  /// chekc stock ............

  Map<String, bool> hasShownStockWarning = {};
  Timer? stockCheckTimer;

// Real-time stock checking function
  Future<void> checkProductStockRealTime(String productId, String productName,
      String enteredQuantity, BuildContext context) async {
    try {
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

      await loadCurrentStaffDetails();

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
          .get();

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
        Map<String, dynamic> productData = productQuery.docs.first.data() as Map<String, dynamic>;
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
    }
  }

// Bottle stock checking function
  Future<void> checkBottleStockRealTime(String bottleType, String enteredQuantity,
      BuildContext context) async {
    try {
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

      await loadCurrentStaffDetails();

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        return;
      }

      String warehouseId = warehouseQuery.docs.first.id;

      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .get();

      Map<String, dynamic>? warehouseData = warehouseDoc.data() as Map<String, dynamic>?;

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
    }
  }



/// add StcockTranfer WareHouse.....

  Future<void> addStockTranferStoreManagerWareHouse() async {
    try {
      // Load staff details
      print("cliked .............");
      bool staffLoaded = await loadCurrentStaffDetails();

      if (!staffLoaded) {
        print("Could not load staff details. Aborting stock transfer.");
        return;
      }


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
      bool hasFiveGallonLoaded = (loadedFiveGallonBottleWareHouseController.text.isNotEmpty &&
          int.tryParse(loadedFiveGallonBottleWareHouseController.text) != null &&
          int.parse(loadedFiveGallonBottleWareHouseController.text) > 0) ||
          (loadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty &&
              int.tryParse(loadedEmptyFiveGallonBottleWareHouseController.text) != null &&
              int.parse(loadedEmptyFiveGallonBottleWareHouseController.text) > 0);

      bool hasFiveGallonUnloaded = (unloadedFiveGallonBottleWareHouseController.text.isNotEmpty &&
          int.tryParse(unloadedFiveGallonBottleWareHouseController.text) != null &&
          int.parse(unloadedFiveGallonBottleWareHouseController.text) > 0) ||
          (unloadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty &&
              int.tryParse(unloadedEmptyFiveGallonBottleWareHouseController.text) != null &&
              int.parse(unloadedEmptyFiveGallonBottleWareHouseController.text) > 0);

      bool hasLoadedItems = loadedProductsWithQuantity.isNotEmpty || hasFiveGallonLoaded;
      bool hasUnloadedItems = unloadedProductsWithQuantity.isNotEmpty || hasFiveGallonUnloaded;

      if (!hasLoadedItems && !hasUnloadedItems) {
        print("No items to transfer. Please add quantities.");
        return;
      }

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
      if (hasLoadedItems) {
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
          "TRANSFER_TO_ID": selectedRegionId,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "TYPE": "wareHouse",
        });
      }

      // Add unloaded products document
      if (hasUnloadedItems) {
        DocumentReference unloadedDocRef = db.collection("STOCK_TRANSFER").doc(unloadedDocumentId);
        batch.set(unloadedDocRef, {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute ?? [],
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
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
          "TRANSFER_TO_REGION_ID": selectedRegionId,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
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
      }
    } catch (e) {
      print("Unexpected error in stock transfer: $e");

    }
  }


  /// fetch current status..........

  String errorMessage = '';
  bool isLoadingCurrent = true;
  Map<String, int> fiveGallonData = {
    'filled': 0,
    'empty': 0,
    'damaged': 0,
  };
  Map<String, Map<String, dynamic>> petBottlesData = {};
  Map<String, Map<String, dynamic>> accessoriesData = {};
  List<ProductClass> allProducts = [];
  Map<String, Map<String, dynamic>> othersData = {};
  Future<void> fetchCurrentStockStatus() async {
    try {
      isLoadingCurrent = true;
      notifyListeners();

      await loadCurrentStaffDetails();
      if (currentStaffDetails?.staffRegionId == null) {
        throw Exception("Staff region ID not found");
      }

      QuerySnapshot warehouseQuery = await db.collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        throw Exception("Warehouse not found for your region");
      }

      String warehouseId = warehouseQuery.docs.first.id;
      Map<String, dynamic> warehouseData = warehouseQuery.docs.first.data() as Map<String, dynamic>;

      fiveGallonData['filled'] = warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
      fiveGallonData['empty'] = warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
      fiveGallonData['damaged'] = warehouseData['DAMAGED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

      QuerySnapshot productsQuery = await db.collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .get();

      petBottlesData.clear();
      accessoriesData.clear();
      othersData.clear();

      for (var productDoc in productsQuery.docs) {
        Map<String, dynamic> productData = productDoc.data() as Map<String, dynamic>;

        String productId = productData['PRODUCT_ID'] ?? '';
        String productName = productData['NAME'] ?? '';
        String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
        int stock = productData['STOCK'] ?? 0;

        Map<String, dynamic> productInfo = {
          'productId': productId,
          'productName': productName,
          'quantity': stock,
          'category': productCategory,
        };

        if (productCategory == "Pet Bottles") {
          petBottlesData[productId] = productInfo;
        } else if (productCategory == "Accessories") {
          accessoriesData[productId] = productInfo;
        } else if (productCategory == "Others") {
          othersData[productId] = productInfo;
        }
      }

    } catch (e) {
      print("Error fetching stock data: $e");
      errorMessage = "Error loading stock data: $e";
    } finally {
      isLoadingCurrent = false;
      notifyListeners();
    }
  }

  /// new stock transfer funciotns.................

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

  /// production unit fetcing .........
  String? _selectedUnit;
  List<UnitModel> _productionUnits = [];

  String? get selectedUnit => _selectedUnit;
  List<UnitModel> get productionUnits => _productionUnits;

  String? _selectedUnitId;
  String? get selectedUnitId => _selectedUnitId;

  void setSelectedUnit(String? value) {
    _selectedUnit = value;

    if (value != null) {
      try {
        final selectedUnitModel = _productionUnits.firstWhere(
              (unit) => unit.name == value,
        );
        _selectedUnitId = selectedUnitModel.id;
      } catch (e) {
        _selectedUnitId = null;
        print("Unit ID not found for: $value");
      }
    } else {
      _selectedUnitId = null;
    }

    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }
  void setSelectedUnitId(String? value) {
    _selectedUnitId = value;
    notifyListeners();
  }
  UnitModel? get selectedUnitModel {
    if (_selectedUnit == null) return null;
    try {
      return _productionUnits.firstWhere((unit) => unit.name == _selectedUnit);
    } catch (e) {
      return null;
    }
  }
  Future<void> fetchProductionUnits() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("PRODUCTION_UNIT")
          .get();

      _productionUnits = snapshot.docs
          .map((doc) => UnitModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching production units: $e");
    }
  }

  /// add purchase............
  Future<void> addPurchase(BuildContext context) async {
    try {

      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      Map<String, dynamic> purchaseData = {
        "ID": docId,
        "ADDED_DATE": DateTime.now(),
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "REMARKS": remarckController.text,
        "PURCHASE_FROM": noonElectronics.text,
      };


      await FirebaseFirestore.instance
          .collection('PURCHASE')
          .doc(docId)
          .set(purchaseData);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Purchase added successfully')),
      );

    } catch (e) {
      print('Error adding purchase: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  /// ADD bottle manufacturing....
  Future<void> addBottleManufacturing(BuildContext context) async {
    try {

      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      Map<String, dynamic> purchaseData = {
        "ID": docId,
        "ADDED_DATE": DateTime.now(),
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "REMARKS": remarckController.text,
        "EMPTY_FIVE_GALLON_BOTTLE": unloadedEmptyFiveGallonBottleController.text,
      };


      await FirebaseFirestore.instance
          .collection('BOTTLE_MANUFACTURING')
          .doc(docId)
          .set(purchaseData);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' added successfully')),
      );

    } catch (e) {
      print('Error adding : $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

/// region to region transfer........
  bool isApproving = false;
  bool isCancelling = false;
  Future<void> updateWareHouseApproval(String transferId) async {
    try {
      isApproving = true;
      notifyListeners();
      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;

        await updateSenderStock(data);
        await updateReceiverStock(data);

        await doc.reference.update({
          "TRANSFER_STATUS": "Approved",
          "APPROVED_BY": currentStaffDetails?.staffId,
          "APPROVED_DATE": DateTime.now(),
          "APPROVED_USER_TYPE": currentStaffDetails?.staffJobRole,
        });
      }


      await getWarehousePending();
      await getWarehouseApproved();

      isApproving = false;
      notifyListeners();
    } catch (e) {
      print("Approval error: $e");
    }
  }

  Future<String?> getProductId(String warehouseId, String productName, String categoryName) async {
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: categoryName)
          .where("NAME", isEqualTo: productName)
          .get();

      if (productQuery.docs.isNotEmpty) {
        return productQuery.docs.first.get("PRODUCT_ID");
      }
      return null;
    } catch (e) {
      print("Error fetching product ID: $e");
      return null;
    }
  }

  Future<void> updateSenderStock(Map<String, dynamic> transferData) async {
    String senderRegionId = transferData["REGION_ID"];

    QuerySnapshot senderWarehouse = await FirebaseFirestore.instance
        .collection("STOCKS")
        .where("TYPE", isEqualTo: "WAREHOUSE")
        .where("REGION_ID", isEqualTo: senderRegionId)
        .get();

    if (senderWarehouse.docs.isNotEmpty) {
      String warehouseId = senderWarehouse.docs.first.id;

      // Five gallon bottles decrement
      int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
      int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

      if (filledBottles > 0 || emptyBottles > 0) {

        await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
          "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-filledBottles),
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-emptyBottles),
          "LAST_UPDATED": Timestamp.now()
        });

        if (filledBottles > 0) {
          String? filledProductId = await getProductId(
              warehouseId,
              ProductConstants.FILLED_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY
          );

          if (filledProductId != null) {
            QuerySnapshot filledProductQuery = await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: filledProductId)
                .get();

            if (filledProductQuery.docs.isNotEmpty) {
              await filledProductQuery.docs.first.reference.update({
                "STOCK": FieldValue.increment(-filledBottles),
                "LAST_UPDATE": Timestamp.now()
              });
              print("Filled bottle stock decremented by $filledBottles");
            }
          } else {
            print("Filled bottle product ID not found in sender warehouse");
          }
        }

        // PRODUCTS subcollection update for empty bottles - Dynamic ID fetch
        if (emptyBottles > 0) {
          String? emptyProductId = await getProductId(
              warehouseId,
              ProductConstants.EMPTY_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY
          );

          if (emptyProductId != null) {
            QuerySnapshot emptyProductQuery = await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: emptyProductId)
                .get();

            if (emptyProductQuery.docs.isNotEmpty) {
              await emptyProductQuery.docs.first.reference.update({
                "STOCK": FieldValue.increment(-emptyBottles),
                "LAST_UPDATE": Timestamp.now()
              });
              print("Empty bottle stock decremented by $emptyBottles");
            }
          } else {
            print("Empty bottle product ID not found in sender warehouse");
          }
        }
      }

      // Other products decrement ..........
      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
      for (var product in otherProducts) {
        String productId = product["productId"];
        int quantity = product["quantity"];

        QuerySnapshot productQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();

        if (productQuery.docs.isNotEmpty) {
          await productQuery.docs.first.reference.update({
            "STOCK": FieldValue.increment(-quantity),
            "LAST_UPDATE": Timestamp.now()
          });
        }
      }
    }
  }

  Future<void> updateReceiverStock(Map<String, dynamic> transferData) async {
    String receiverRegionId = transferData["TRANSFER_TO_ID"];

    DocumentSnapshot regionDoc = await FirebaseFirestore.instance
        .collection("REGIONS")
        .doc(receiverRegionId)
        .get();

    if (regionDoc.exists) {
      QuerySnapshot receiverWarehouse = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: receiverRegionId)
          .get();

      if (receiverWarehouse.docs.isNotEmpty) {
        String warehouseId = receiverWarehouse.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        if (filledBottles > 0 || emptyBottles > 0) {
          // Main collection update
          await FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId).update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          });

          if (filledBottles > 0) {
            String? filledProductId = await getProductId(
                warehouseId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY
            );

            if (filledProductId != null) {
              QuerySnapshot filledProductQuery = await FirebaseFirestore.instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .where("PRODUCT_ID", isEqualTo: filledProductId)
                  .get();

              if (filledProductQuery.docs.isNotEmpty) {
                await filledProductQuery.docs.first.reference.update({
                  "STOCK": FieldValue.increment(filledBottles),
                  "LAST_UPDATE": Timestamp.now()
                });
                print("Filled bottle stock incremented by $filledBottles");
              }
            } else {
              print("Filled bottle product not found in receiver warehouse - need to create");
            }
          }

          if (emptyBottles > 0) {
            String? emptyProductId = await getProductId(
                warehouseId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY
            );

            if (emptyProductId != null) {
              QuerySnapshot emptyProductQuery = await FirebaseFirestore.instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .where("PRODUCT_ID", isEqualTo: emptyProductId)
                  .get();

              if (emptyProductQuery.docs.isNotEmpty) {
                await emptyProductQuery.docs.first.reference.update({
                  "STOCK": FieldValue.increment(emptyBottles),
                  "LAST_UPDATE": Timestamp.now()
                });
                print("Empty bottle stock incremented by $emptyBottles");
              }
            } else {
              print("Empty bottle product not found in receiver warehouse - need to create");
            }
          }
        }

        // Other products increment ....
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];

          QuerySnapshot productQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: productId)
              .get();

          if (productQuery.docs.isNotEmpty) {
            await productQuery.docs.first.reference.update({
              "STOCK": FieldValue.increment(quantity),
              "LAST_UPDATE": Timestamp.now()
            });
          }
        }
      }
    }
  }

  Future<void> cancelTransfer(String transferId) async {
    try {
      isCancelling = true;
      notifyListeners();
      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (var doc in transferDocs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();


      await getWarehousePending();
      await getWarehouseApproved();
      isCancelling = false;
      notifyListeners();

    } catch (e) {
      print("Cancel error: $e");
    }
  }
}





