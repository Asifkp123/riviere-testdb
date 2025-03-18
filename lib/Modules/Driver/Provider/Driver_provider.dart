import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Constants/my_functions.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../SalesManager/views/drivers/views/stock_transfer.dart';
import '../../Store Operator/modals/class.dart';
import '../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'authProviderForDriver.dart';

class DriverProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final FirebaseFirestore db = FirebaseFirestore.instance;

  DriverProvider() {
    getAllDriverDetails().then((_) {
      _isLoading = false;
      notifyListeners();
    });
    getAllProducts();
    getStockTransferDriver();
    getApprovedStockTransfers();
  }
  ///navigation
  ///

  TextEditingController datePickerController = TextEditingController();
  TextEditingController datePickerControllerSalesByCard =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCredit =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOnlineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerSalesByOfflineCoupon =
      TextEditingController();
  TextEditingController datePickerControllerClearance = TextEditingController();
  TextEditingController datePickerControllerMaintenanceCharge =
      TextEditingController();
  TextEditingController datePickerControllerShortageCompansation =
      TextEditingController();
  TextEditingController datePickerControllerSalesByCash =
      TextEditingController();

  void updateDate(String date) {
    datePickerController.text = date;
    notifyListeners();
  }

  void updateDateSalesByCard(String date) {
    datePickerControllerSalesByCard.text = date;
    notifyListeners();
  }

  void updateDateSalesByCredit(String date) {
    datePickerControllerSalesByCredit.text = date;
    notifyListeners();
  }

  void updateDateSalesByOnlineCoupon(String date) {
    datePickerControllerSalesByOnlineCoupon.text = date;
    notifyListeners();
  }

  void updateDateSalesByOfflineCoupon(String date) {
    datePickerControllerSalesByOfflineCoupon.text = date;
    notifyListeners();
  }

  void updateDateClearance(String date) {
    datePickerControllerClearance.text = date;
    notifyListeners();
  }

  void updateDateMaintenanceCharge(String date) {
    datePickerControllerMaintenanceCharge.text = date;
    notifyListeners();
  }

  void updateDateShortageCompansation(String date) {
    datePickerControllerShortageCompansation.text = date;
    notifyListeners();
  }

  void updateDateSalesByCash(String date) {
    datePickerControllerSalesByCash.text = date;
    notifyListeners();
  }

  String currentTab = 'Pending';
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  /// Route_ForStoreManager Page dropdown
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

  // String _selectedRoute = 'Select Route';
  //
  // String get selectedRoute => _selectedRoute;
  //
  // void setSelectedRoute(String route) {
  //   _selectedRoute = route;
  //   notifyListeners();
  // }
  //
  // bool _isRouteSelected = false;
  // bool get isRouteSelected => _isRouteSelected;
  //
  // void setRouteSelection(bool isSelected) {
  //   _isRouteSelected = isSelected;
  //   notifyListeners();
  // }

  ///stock transfer
  int currentTabIndex = 0;

  void setTabIndex(int index) {
    currentTabIndex = index;

    notifyListeners();
  }

  void selectCategory(String category) {
    currentTab = category;
    notifyListeners();
  }

  // whatsApp Navigation Function

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // phone Navigation

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
  }

  // Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }

  // controller for tabBar Service Agreements

  TextEditingController todatePickerControllerNew = TextEditingController();

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

// date picker remove function

  String _dateValue = DateFormat('dd-MM-yyyy').format(DateTime.now());
  bool _isDateTextVisible = true;

  String get dateValue => _dateValue;
  bool get isDateTextVisible => _isDateTextVisible;

  void updateDateReport(String newDate) {
    _dateValue = newDate;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  void hideDateText() {
    _isDateTextVisible = false;
    notifyListeners();
  }

  void showDateText() {
    _isDateTextVisible = true;
    notifyListeners();
  }

  ////////////////////////////////////////////////////////////////////////////

  String _selectedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

  String get selectedDate => _selectedDate;

  // void updateDate(String newDate) {
  //   _selectedDate = newDate;
  //   notifyListeners();
  // }

  // Function for pending complete cancel tab bar
  String currentTabAssigned = 'Pending';

  void selectCategoryAssigned(String category) {
    currentTabAssigned = category;
    notifyListeners();
  }



  ///for customer details

  DateTime? _selectedfromDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrder => _selectedfromDateforPhoneOrder;

  // Method to update the date
  void fromDateforPhoneOrder(DateTime? date) {
    _selectedfromDateforPhoneOrder = date;
    notifyListeners();
  }


  DateTime? _selectedToDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedToDateforPhoneOrder => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrder(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }
  DateTime? _selectedfromDate; // Default to current date

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate; // Default to current date

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  DateTime? _selectedfromDateforSales; // Default to current date

  // Getter
  DateTime? get selectedfromDaterorSales => _selectedfromDateforSales;

  // Method to update the date
  void fromDateforSales(DateTime? date) {
    _selectedfromDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforSales; // Default to current date

  // Getter
  DateTime? get selectedToDateforSales => _selectedToDateforSales;

  // Method to update the date
  void toDateforSales(DateTime? date) {
    _selectedToDateforSales = date;
    notifyListeners();
  }

  /// Driver StockTransfer...................
  // dropDown region
  String _selectedRoute = '';
  bool _isRouteSelected = false;

  String get selectedRoute => _selectedRoute;
  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  // select staff...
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

  StaffDetailsClass? currentStaffDetails;
  List<StaffDetailsClass> loginStoreDriverList = [];
  Map<String, List<StaffDetailsClass>> regionDriver = {};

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


  Future<void> getAllDriverDetails() async {
    try {
      // Get all active drivers in one query
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
          .get();

      loginStoreDriverList = [];
      Set<String> regions = {};

      for (var doc in operatorsSnapshot.docs) {
        Map<String, dynamic> data = doc.data();

        StaffDetailsClass driver = StaffDetailsClass(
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
        loginStoreDriverList.add(driver);

        if (driver.staffRegion.isNotEmpty) {
          regions.add(driver.staffRegion);
        }
      }


      // Now fetch all Sales Executives for these regions
      for (String region in regions) {
        final salesExecSnapshot = await FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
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
        regionDriver[region] = salesExecs;
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    }
  }

// get alll products......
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
        notifyListeners();
      }
    } catch (error) {
      print("Error fetching products: $error");
    }
  }


  // check id user exist.......
  Future<bool> checkDriverLogin(BuildContext context) async {
    final authValue = Provider.of<AuthProviderForDriver>(context, listen: false);
    String enteredPhoneNumber = authValue.mobileController.text.trim();

    try {
      if (loginStoreDriverList.isEmpty) {
        await getAllDriverDetails();
      }

      bool isExists = false;

      for (StaffDetailsClass staff in loginStoreDriverList) {
        if (staff.staffPhoneNumber == enteredPhoneNumber && staff.staffJobRole == "Driver") {
          currentStaffDetails = staff; // currentStaffDetails സെറ്റ് ചെയ്യുന്നു
          isExists = true;
          notifyListeners();

          // SharedPreferences-ൽ ഡാറ്റ സംരക്ഷിക്കുക
          final prefs = await SharedPreferences.getInstance();
          prefs.setString('staffName', staff.staffName);
          prefs.setString('staffPhoneNumber', staff.staffPhoneNumber);
          prefs.setString('staffRegion', staff.staffRegion);
          prefs.setString('staffRegionId', staff.staffRegionId);

          print("Found driver: ${staff.staffName}");
          break;
        }
      }

      if (isExists) {
        print("Driver Found: ${currentStaffDetails?.staffName}");
        return true;
      } else {
        print("Driver not found with phone number: $enteredPhoneNumber");
        return false;
      }
    } catch (e) {
      print("Error checking driver: $e");
      return false;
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


  // add Stock Tranfer......
  void addStockTranferDriver() {
    if (currentStaffDetails == null) {
      print("Error: currentStaffDetails is null. Fetching from SharedPreferences...");
      return;
    }

    // Important: Use the SAME transfer ID for both loaded and unloaded
    String commonId = DateTime.now().millisecondsSinceEpoch.toString();

    String regionName = currentStaffDetails!.staffRegion;
    String regionId = currentStaffDetails!.staffRegionId;

    // Initialize OTHER PRODUCTS arrays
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
          'transferId': commonId,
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
          'transferId': commonId,
        });
      }
    }

    // Create document(s) in Firebase
    if (loadedProductsWithQuantity.isNotEmpty) {
      String loadedDocId = DateTime.now().millisecondsSinceEpoch.toString();
      db.collection("STOCK_TRANSFER_DRIVER").doc(loadedDocId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": commonId,
        "ID": loadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffJobRole,
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now().millisecondsSinceEpoch.toString(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty) {
      String unloadedDocId = DateTime.now().millisecondsSinceEpoch.toString();
      db.collection("STOCK_TRANSFER_DRIVER").doc(unloadedDocId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": commonId,  // Always use commonId
        "ID": unloadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE": int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": currentStaffDetails?.staffJobRole,
        "ADDED_BY_TYPE": '',
        "ADDED_DATE": DateTime.now().millisecondsSinceEpoch.toString(),
        "TRANSFER_TO": staffType,
        "TRANSFER_STATUS": "Pending",
        "APPROVED_DATE": '',
        "APPROVED_BY": '',
        "APPROVED_USER_TYPE": '',
      });
    }

    // Clear controllers after submission
    for (var product in loadingList) {
      product.controller.clear();
    }

    for (var product in unloadedList) {
      product.controller.clear();
    }

    // Clear gallon and bottle controllers
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
    notifyListeners();
  }

  // get StockTransfer............

  List<StockTransferClass> loadedOnlyList = [];
  List<StockTransferClass> unloadedOnlyList = [];
  List<StockTransferClass> loadedAndUnloadedList = [];

  String? getStringValue(dynamic value) {
    if (value == null) return '';
    if (value is Timestamp) return value.toDate().millisecondsSinceEpoch.toString();
    return value.toString();
  }

  Future<void> getStockTransferDriver() async {
    try {
      if (currentStaffDetails == null || currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }
      // print("Fetching stock transfers for driver: ${currentStaffDetails.staffName}");
      // Query documents with TRANSFER_STATUS = "Pending"
      QuerySnapshot snapshot = await db
          .collection("STOCK_TRANSFER_DRIVER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .get();

      print("Stock transfer query returned ${snapshot.docs.length} documents");

      // Clear current lists
      loadedOnlyList.clear();
      unloadedOnlyList.clear();
      loadedAndUnloadedList.clear();


      Map<String, List<StockTransferClass>> groupedByTransferId = {};

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null || !data.containsKey('TRANSFER_ID')) {
          print("Skipping document without TRANSFER_ID");
          continue;
        }

        String transferId = data['TRANSFER_ID'];
        String transferType = data['TRANSFER_TYPE'] ?? '';

        print("Processing doc with TRANSFER_ID: $transferId, TRANSFER_TYPE: $transferType");

        Map<String, dynamic> otherProductsMap = {};
        if (data['OTHER_PRODUCTS'] != null) {
          if (data['OTHER_PRODUCTS'] is List) {
            List<dynamic> productsList = List<dynamic>.from(data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap = Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
          }
        }

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          routeNumber: data['ROUTE_NUMBER'],
          regionName: data['REGION_NAME'],
          regionId: data['REGION_ID'],
          transferType: transferType,
          transferId: transferId,
          id: data['ID'],
          fiveGallonBottle: data['LOADED_FIVE_GALLON_BOTTLE'],
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'],
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',  // Handle both formats
          addedDate: getStringValue(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'],
          transferStatus: data['TRANSFER_STATUS'],
          approvedDate: data['APPROVED_DATE'],
          approvedBy: data['APPROVED_BY'],
          approvedUserType: data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',  // Handle both formats
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'],
          unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'],
        );

        // Add to grouped map
        if (!groupedByTransferId.containsKey(transferId)) {
          groupedByTransferId[transferId] = [];
        }
        groupedByTransferId[transferId]!.add(stockTransfer);
      }


      groupedByTransferId.forEach((transferId, items) {
        // print("TransferID: $transferId has ${items.length} documents");
      });


      for (var transferId in groupedByTransferId.keys) {
        var transferItems = groupedByTransferId[transferId]!;
        // print("TransferID: $transferId - Items: ${transferItems.length}");
        for (var item in transferItems) {
          print("    Item type: ${item.transferType}");
        }

        bool hasLoaded = transferItems.any((item) => item.transferType == "LOADED");
        bool hasUnloaded = transferItems.any((item) => item.transferType == "UNLOADED");

        // print("TransferID: $transferId - hasLoaded: $hasLoaded, hasUnloaded: $hasUnloaded");

        if (hasLoaded && hasUnloaded) {
          print("Adding ${transferItems.length} items to loadedAndUnloadedList - ID: $transferId");
          loadedAndUnloadedList.addAll(transferItems);
        }

        else if (hasLoaded) {
          var loadedItems = transferItems.where((item) => item.transferType == "LOADED").toList();
          // print("Adding ${loadedItems.length} items to loadedOnlyList - ID: $transferId");
          loadedOnlyList.addAll(loadedItems);
        }

        else if (hasUnloaded) {
          var unloadedItems = transferItems.where((item) => item.transferType == "UNLOADED").toList();
          // print("Adding ${unloadedItems.length} items to unloadedOnlyList - ID: $transferId");
          unloadedOnlyList.addAll(unloadedItems);
        }
      }


      notifyListeners();
    } catch (e, stackTrace) {
      print("Error getting stock transfers: $e");
      print(stackTrace);
    }
  }
  // get Aprrove passing.............

  Future<void> getApprovedStockTransfers() async {
    try {
      if (currentStaffDetails == null || currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      // print("Fetching approved stock transfers for driver: ${currentStaffDetails!.staffName}");

      // Query documents with TRANSFER_STATUS = "Approved"
      QuerySnapshot snapshot = await db
          .collection("STOCK_TRANSFER_DRIVER")
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .get();

      print("Approved stock transfers query returned ${snapshot.docs.length} documents");

      // Clear current approved lists
      approvedLoadedList.clear();
      approvedUnloadedList.clear();
      approvedLoadedAndUnloadedList.clear();


      Map<String, List<StockTransferClass>> groupedByTransferId = {};

      // First pass: Process all documents and group by TRANSFER_ID
      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null || !data.containsKey('TRANSFER_ID')) {
          print("Skipping approved document without TRANSFER_ID");
          continue;
        }

        String transferId = data['TRANSFER_ID'];
        String transferType = data['TRANSFER_TYPE'] ?? '';

        print("Processing approved doc with TRANSFER_ID: $transferId, TRANSFER_TYPE: $transferType");

        Map<String, dynamic> otherProductsMap = {};
        if (data['OTHER_PRODUCTS'] != null) {
          if (data['OTHER_PRODUCTS'] is List) {
            List<dynamic> productsList = List<dynamic>.from(data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap = Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
          }
        }

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          routeNumber: data['ROUTE_NUMBER'],
          regionName: data['REGION_NAME'],
          regionId: data['REGION_ID'],
          transferType: transferType,
          transferId: transferId,
          id: data['ID'],
          fiveGallonBottle: data['LOADED_FIVE_GALLON_BOTTLE'],
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'],
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',  // Handle both formats
          addedDate: getStringValue(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'],
          transferStatus: data['TRANSFER_STATUS'],
          approvedDate: data['APPROVED_DATE'],
          approvedBy: data['APPROVED_BY'],
          approvedUserType: data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',  // Handle both formats
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'],
          unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'],
        );

        // Add to grouped map
        if (!groupedByTransferId.containsKey(transferId)) {
          groupedByTransferId[transferId] = [];
        }
        groupedByTransferId[transferId]!.add(stockTransfer);
      }

      groupedByTransferId.forEach((transferId, items) {
        print("Approved TransferID: $transferId has ${items.length} documents");
      });

      // Second pass: Process all transfer ID groups
      for (var transferId in groupedByTransferId.keys) {
        var transferItems = groupedByTransferId[transferId]!;
        print("Approved TransferID: $transferId - Items: ${transferItems.length}");
        for (var item in transferItems) {
          print("    Approved item type: ${item.transferType}");
        }

        bool hasLoaded = transferItems.any((item) => item.transferType == "LOADED");
        bool hasUnloaded = transferItems.any((item) => item.transferType == "UNLOADED");

        if (hasLoaded && hasUnloaded) {
          // print("Adding ${transferItems.length} items to approvedLoadedAndUnloadedList - ID: $transferId");
          approvedLoadedAndUnloadedList.addAll(transferItems);
        }
        //  only loaded items
        else if (hasLoaded) {
          var loadedItems = transferItems.where((item) => item.transferType == "LOADED").toList();
          // print("Adding ${loadedItems.length} items to approvedLoadedList - ID: $transferId");
          approvedLoadedList.addAll(loadedItems);
        }
        // only  unloaded items
        else if (hasUnloaded) {
          var unloadedItems = transferItems.where((item) => item.transferType == "UNLOADED").toList();
          // print("Adding ${unloadedItems.length} items to approvedUnloadedList - ID: $transferId");
          approvedUnloadedList.addAll(unloadedItems);
        }
      }

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error getting approved stock transfers: $e");
      print(stackTrace);
    }
  }
  Map<String, bool> approvingItems = {};
  bool isItemBeingApproved(String itemId) {
    return approvingItems[itemId] == true;
  }



  List<StockTransferClass> approvedLoadedList = [];
  List<StockTransferClass> approvedUnloadedList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];

  Future approveTransfer(StockTransferClass item) async {
    try {
      approvingItems[item.transferId ?? ''] = true;
      notifyListeners();


      var querySnapshot = await db.collection("STOCK_TRANSFER_DRIVER")
          .where('TRANSFER_ID', isEqualTo: item.transferId)
          .get();

      print("Found ${querySnapshot.docs.length} documents with TRANSFER_ID: ${item.transferId}");

      if (querySnapshot.docs.isNotEmpty) {

        for (var doc in querySnapshot.docs) {
          await db.collection("STOCK_TRANSFER_DRIVER")
              .doc(doc.id)
              .update({
            'TRANSFER_STATUS': "Approved",
          });
          print("Updated document ID: ${doc.id}");
        }

        item.transferStatus = "Approved";
        notifyListeners();
        await Future.delayed(Duration(seconds: 2));

        // if (item.transferType == "LOADED") {
        //   approvedLoadedList.add(item);
        // } else if (item.transferType == "UNLOADED") {
        //   approvedUnloadedList.add(item);
        // } else {
        //   approvedLoadedAndUnloadedList.add(item);
        // }

        loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
        unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
        loadedAndUnloadedList.removeWhere((e) => e.transferId == item.transferId);

        await getStockTransferDriver();
      } else {

        print("Error: No document found with TRANSFER_ID: ${item.transferId}");
      }

      approvingItems[item.transferId ?? ''] = false;
    } catch (e) {
      print("Error: $e");
      approvingItems[item.transferId ?? ''] = false;
    }
  }


// save priffremce......
  Future<void> loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    String? staffName = prefs.getString('staffName');
    String? staffPhoneNumber = prefs.getString('staffPhoneNumber');

    if (staffName != null && staffPhoneNumber != null) {
      currentStaffDetails = StaffDetailsClass(
        '', // staffJobRole
        '', // staffId
        '', // staffRegion
        '', // staffRegionId
        '', // staffEmployeeId
        '', // staffEmiratesId
        staffName, // staffName
        '', // staffImage
        staffPhoneNumber, // staffPhoneNumber
        '', // staffWhatsappNumber
        [], // staffRoute (ശൂന്യമായ List<String>)
        [], // staffRouteId (ശൂന്യമായ List<String>)
        '', // activeCustomer
        isDeactivated: false, // isDeactivated
      );
      notifyListeners();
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




  //controller........

// controllers ........
  TextEditingController loadingFiveGallonBottleController = TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController = TextEditingController();



// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();

}
