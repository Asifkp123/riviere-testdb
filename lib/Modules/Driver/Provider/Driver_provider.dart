import 'package:riviere/Services/firestore_logger.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Widgets/backendCheck.dart';
import '../../../utils/api_urls.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/controllers/salesManProvider.dart';
import '../../Salesman/models/buildingDataModel.dart';
import '../../Salesman/models/ticketPendingModel.dart';
import '../../Store Operator/modals/class.dart';
import '../Dialogs/model/modelClass.dart';
import 'authProviderForDriver.dart';
import 'dart:math' as math;
import 'dart:collection';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import '../../Cashier(Web)/models/staff.dart';
class DriverProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final FirebaseFirestore db = FirebaseFirestore.instance;

  DriverProvider() {
    getAllDriverDetails().then((_) {
      _isLoading = false;
      // notifyListeners();
    });
    getAllProducts();
    // getStockTransferPending();
    // getStockTransferApproved();
    getAllProductsNameForReport();
    reloadStockTransferDataLists();
    // getExcessShortageData();
    // getSpecialOrders();
    // getDamageDataHome();
    startNotificationListener();
    // checkTodayDamageData();
    checkTodayClosingData();
  }

  String get selectedForStock => _selected;
  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      // Try querying by REGION_ID first
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();

      // If no routes found by ID, try by REGION_NAME
      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await FirebaseFirestore.instance
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionName)
            .get();
      }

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

  // for stcok transfer route dropdown .........
  TextEditingController routeController = TextEditingController();

  List<String> assignedRoutes = [];
  Future<void> loadRoutesForRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadRoutesForRegion',
    );
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
          session.trackRead('ROUTES', 'query', querySnapshot.size);

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      assignedRoutes = [];
      routes = [];

      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        String routeId = doc['ROUTE_ID'] ?? "";

        if (routeNo.isNotEmpty) {
          assignedRoutes.add(routeNo);
          routes.add({
            'routeNumber': routeNo,
            'routeId': routeId,
            'regionName': doc['REGION_NAME']
          });
        }
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching routes by region: $e");
    }
    finally {
      session.end();
    }
  }

  ///navigation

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
    searchQuery = '';
    initializeFilteredLists();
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

  DateTime? _selectedToDateforPhoneOrder;

  // Getter
  DateTime? get selectedToDateforPhoneOrder => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrder(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }

  DateTime? _selectedfromDate;

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate;

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  DateTime? _selectedfromDateforSales;

  // Getter
  DateTime? get selectedfromDaterorSales => _selectedfromDateforSales;

  // Method to update the date
  void fromDateforSales(DateTime? date) {
    _selectedfromDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforSales;

  // Getter
  DateTime? get selectedToDateforSales => _selectedToDateforSales;

  // Method to update the date
  void toDateforSales(DateTime? date) {
    _selectedToDateforSales = date;
    notifyListeners();
  }

  /// Driver StockTransfer...................
  // dropDown region
  List<Map<String, dynamic>> routes = [];
  Future<void> fetchRoutes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutes',
    );
    QuerySnapshot routesSnapshot = await db.collection("ROUTES").get();
    session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
    routes = routesSnapshot.docs.map((doc) {
      return {
        'routeNumber': doc['ROUTE_NUMBER'],
        'routeId': doc['ROUTE_ID'],
      };
    }).toList();
    notifyListeners();
    session.end();
  }

  String _selectedRoute = '';
  String _selectedRouteId = '';
  bool _isRouteSelected = false;

  String get selectedRoute => _selectedRoute;
  String get selectedRouteId => _selectedRouteId;
  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    var selectedRouteData = routes.firstWhere((r) => r['routeNumber'] == route,
        orElse: () => {'routeId': ''});
    _selectedRouteId = selectedRouteData['routeId'];

    _isRouteSelected = true;
    notifyListeners();
  }

  // select staff...
  // String _staffType = '';
  String _staffType = 'Route';

  String get staffType => _staffType;

  void selectStaffType(String value) {
    _staffType = value;
    _selectedRoute = '';
    _selectedRouteId = '';
    _selectedExecutive = '';
    _selectedExecutiveDetails = null;

    notifyListeners();
  }

  String _selected = '';
  String get selected => _selected;

  void selectType(String value) {
    _selected = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    if (value.isNotEmpty) {
      var selectedRouteData = routes.firstWhere(
          (route) => route['routeNumber'] == value,
          orElse: () => {'routeId': ''});
      _selectedRouteId = selectedRouteData['routeId'] ?? '';

      print("Selected Route: $value");
      print("Selected Route ID: $_selectedRouteId");
    } else {
      _selectedRouteId = '';
    }
    notifyListeners();
  }

  StaffDetailsClass? currentStaffDetails;
  List<StaffDetailsClass> loginStoreDriverList = [];
  Map<String, List<StaffDetailsClass>> regionDriver = {};

// Helper function to safely convert to List<String>

  // List<String> getStringList(dynamic value) {
  //   if (value == null) {
  //     return [];
  //   } else if (value is String) {
  //
  //     return [value];
  //   } else if (value is Iterable) {
  //
  //     return List<String>.from(value);
  //   }
  //   return [];
  // }

  List<String> getStringList(dynamic value) {
    if (value == null) {
      return [];
    } else if (value is List) {
      return value.map((item) => item.toString()).toList();
    } else if (value is String) {
      return value
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      return [value];
    } else if (value is Iterable) {
      return List<String>.from(value);
    }
    return [];
  }

//   Future<void> getAllDriverDetails() async {
//     try {
//       final operatorsSnapshot = await FirebaseFirestore.instance
//           .collection("STAFF_DETAILS")
//           .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
//           .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
//           .get();
//
//       loginStoreDriverList = [];
//       Set<String> regions = {};
//
//       for (var doc in operatorsSnapshot.docs) {
//         Map<String, dynamic> data = doc.data();
//         String addedDate = '';
//         if (data['ADDED_TIME'] != null) {
//           if (data['ADDED_TIME'] is Timestamp) {
//             addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
//           } else if (data['ADDED_TIME'] is String) {
//             addedDate = data['ADDED_TIME'];
//           }
//         }
//         String vacationFrom = '';
//         String vacationTo = '';
//
//         if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
//           vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
//         }
//
//         if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
//           vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
//         }
// // In SalesManagerMainProvider
//         final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
//         StaffDetailsClass driver = StaffDetailsClass(
//           data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
//           data['SECTION'] ??'',
//           data['TRANSFER_TO_ROUTE_ID'] ??'',
//           data['STAFF_JOB_ROLE'] ?? '',
//           data['STAFF_ID'] ?? '',
//           data['STAFF_REGION'] ?? '',
//           data['STAFF_REGION_ID'] ?? '',
//           data['STAFF_EMPLOYEE_ID'] ?? '',
//           data['STAFF_EMIRATES_ID'] ?? '',
//           data['STAFF_NAME'] ?? '',
//           data['STAFF_IMAGE_BASE64'] ?? '',
//           data['STAFF_PHONE_NUMBER'] ?? '',
//           data['STAFF_WHATSAPP_NUMBER'] ?? '',
//           data["STAFF_LATITUDE"]?.toString() ?? '',
//           data["STAFF_LONGITUDE"]?.toString() ?? '',
//           getStringList(data['STAFF_ROUTE']),
//           getStringList(data['STAFF_ROUTE_ID']),
//           data['ACTIVE_CUSTOMER'] ?? 'NO',
//             data['VACATION_STATUS'] ?? '',
//             addedDate, vacationFrom,
//           vacationTo,
//           (data['CREDIT_LIMIT'] ?? 0).toDouble(),
//         );
//         loginStoreDriverList.add(driver);
//
//         if (driver.staffRegion.isNotEmpty) {
//           regions.add(driver.staffRegion);
//         }
//       }
//
//
//       for (String region in regions) {
//         final salesExecSnapshot = await FirebaseFirestore.instance
//             .collection("STAFF_DETAILS")
//             .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
//             .where('STAFF_REGION', isEqualTo: region)
//             .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
//             .get();
//
//         print(
//             "Found ${salesExecSnapshot.docs.length} executives for region $region");
//
//         List<StaffDetailsClass> salesExecs = [];
//
//         for (var doc in salesExecSnapshot.docs) {
//           Map<String, dynamic> data = doc.data();
//           String addedDate = '';
//           if (data['ADDED_TIME'] != null) {
//             if (data['ADDED_TIME'] is Timestamp) {
//               addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
//             } else if (data['ADDED_TIME'] is String) {
//               addedDate = data['ADDED_TIME'];
//             }
//           }
//           String vacationFrom = '';
//           String vacationTo = '';
//
//           if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
//             vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
//           }
//
//           if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
//             vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
//           }
//
// // In SalesManagerMainProvider
//           final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
//           salesExecs.add(StaffDetailsClass(
//             data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
//             data['SECTION'] ??'',
//             data['TRANSFER_TO_ROUTE_ID'] ??'',
//             data['STAFF_JOB_ROLE'] ?? '',
//             data['STAFF_ID'] ?? '',
//             data['STAFF_REGION'] ?? '',
//             data['STAFF_REGION_ID'] ?? '',
//             data['STAFF_EMPLOYEE_ID'] ?? '',
//             data['STAFF_EMIRATES_ID'] ?? '',
//             data['STAFF_NAME'] ?? '',
//             data['STAFF_IMAGE_BASE64'] ?? '',
//             data['STAFF_PHONE_NUMBER'] ?? '',
//             data['STAFF_WHATSAPP_NUMBER'] ?? '',
//             data['STAFF_LATITUDE']?.toString() ?? '',
//             data['STAFF_LONGITUDE']?.toString() ?? '',
//             getStringList(data['STAFF_ROUTE']),
//             getStringList(data['STAFF_ROUTE_ID']),
//             data['ACTIVE_CUSTOMER'] ?? 'NO',
//               data['VACATION_STATUS'] ?? '',
//               addedDate, vacationFrom,
//             vacationTo,
//             (data['CREDIT_LIMIT'] ?? 0).toDouble(),
//           ));
//         }
//
//
//         regionDriver[region] = salesExecs;
//       }
//       notifyListeners();
//     } catch (e) {
//       print("Error fetching staff details: $e");
//     }
//   }

  List<StaffDetailsClass> _cachedLoginStoreDriverList = [];

  /// New driver details
  Future<void> getAllDriverDetails({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedLoginStoreDriverList.isNotEmpty) {
      debugPrint(
          "⚡ [CACHE HIT] Returning cached driver details in Driver_provider");
      loginStoreDriverList = List.from(_cachedLoginStoreDriverList);
      regionDriver.clear();
      for (var driver in loginStoreDriverList) {
        if (driver.staffRegion.isNotEmpty) {
          regionDriver.putIfAbsent(driver.staffRegion, () => []).add(driver);
        }
      }
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllDriverDetails',
    );
    try {
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', operatorsSnapshot.docs.length);

      loginStoreDriverList = [];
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

        StaffDetailsClass driver = StaffDetailsClass(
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
          data['STAFF_IMAGE_BASE64'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data["STAFF_LATITUDE"]?.toString() ?? '',
          data["STAFF_LONGITUDE"]?.toString() ?? '',
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          (data['CREDIT_LIMIT'] ?? 0).toDouble(),
        );

        loginStoreDriverList.add(driver);

        if (driver.staffRegion.isNotEmpty) {
          regions.add(driver.staffRegion);
        }
      }

      // Group drivers by region in memory without duplicate Firestore queries
      regionDriver.clear();
      for (var driver in loginStoreDriverList) {
        if (driver.staffRegion.isNotEmpty) {
          regionDriver
              .putIfAbsent(driver.staffRegion, () => [])
              .add(driver);
        }
      }

      _cachedLoginStoreDriverList = List.from(loginStoreDriverList);
      notifyListeners();
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      session.end();
    }
  }

// get alll products......

  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];

  Future<void> fetchFiveGallonBottles() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFiveGallonBottles',
    );
    try {
      if (fiveGallonList.isNotEmpty && emptyFiveGallonList.isNotEmpty) {
        return;
      }

      final snapshot = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Bottle')
          .get();
      session.trackRead('PRODUCTS', 'query', snapshot.size);

      final allProducts = snapshot.docs.map((doc) {
        return ProductClass.fromFirestore(doc.data());
      }).toList();

      fiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("filled"))
          .toList();

      emptyFiveGallonList = allProducts
          .where((product) =>
              product.productName.toLowerCase().contains("empty"))
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching bottles: $e");
    } finally {
      session.end();
    }
  }

  List<LoadedClass> loadingList = [];
  List<UnloadedClass> unloadedList = [];

  Future<void> getAllProducts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProducts',
    );
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      fiveGallonList.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'query', productData.docs.length);

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();

          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);

           LoadedClass loadedProduct = LoadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            regionalPrices: regionalPrices,
            itemCode: productMap['ITEM_CODE'] ?? '',
          );

          UnloadedClass unloadedProduct = UnloadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            regionalPrices: regionalPrices,
            itemCode: productMap['ITEM_CODE'] ?? '',
          );

          // Check product category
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
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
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
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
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
              fiveGallonList.add(fiveGallonProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);
              break;
          }
        }
        await fetchFiveGallonBottles();
        notifyListeners();
      }
    } catch (error) {
      print("Error fetching products: $error");
    }
    finally {
      session.end();
    }
  }

  Future<bool> checkDriverLogin(
      BuildContext context, String phoneNumber) async {
    final authValue =
        Provider.of<AuthProviderForDriver>(context, listen: false);
    String enteredPhoneNumber = phoneNumber;

    try {
      if (loginStoreDriverList.isEmpty) {
        await getAllDriverDetails();
      }

      bool isExists = false;

      for (StaffDetailsClass staff in loginStoreDriverList) {
        if (staff.staffPhoneNumber == enteredPhoneNumber &&
            staff.staffJobRole == "Driver") {
          currentStaffDetails = staff;
          isExists = true;
          notifyListeners();

          final prefs = await SharedPreferences.getInstance();
          prefs.setString('staffName', staff.staffName);
          prefs.setString('staffPhoneNumber', staff.staffPhoneNumber);
          prefs.setString('staffRegion', staff.staffRegion);
          prefs.setString('staffRegionId', staff.staffRegionId);
          prefs.setString('staffJobRole', staff.staffJobRole);
          prefs.setString('staffId', staff.staffId);
          prefs.setString('staffRoutes', jsonEncode(staff.staffRoute));
          prefs.setString('staffRouteIds', jsonEncode(staff.staffRouteId));

          if (staff.staffRoute != null && staff.staffRoute.isNotEmpty) {
            // prefs.setString('staffRoutes', jsonEncode(staff.staffRoute));
          }
          if (staff.staffRouteId != null && staff.staffRouteId.isNotEmpty) {
            // prefs.setString('staffRouteIds', jsonEncode(staff.staffRouteId));
          }

          break;
        }
      }

      if (isExists) {
        String userRegion = currentStaffDetails?.staffRegionId ?? "";
        if (userRegion.isEmpty) {
          userRegion = currentStaffDetails?.staffRegion ?? "";
        }
        if (userRegion.isNotEmpty) {
          await loadRoutesForRegionForReport(userRegion);
        }
        return true;
      } else {
        // print("Driver not found with phone number: $enteredPhoneNumber");
        return false;
      }
    } catch (e) {
      print("Error checking driver: $e");
      return false;
    }
  }

  Map<String, RegionPrice> _extractRegionalPrices(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCT_PRICE"] ?? {};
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

  Map<String, List<StaffDetailsClass>> regionSalesExecutives = {};
  String selectedExecutiveForStock = '';
  StaffDetailsClass? _selectedExecutiveDetails;
  String _selectedExecutive = '';
  String _selectedExecutiveForStock = '';
  String get selectedExecutive => _selectedExecutive;
  String get selectedExecutiveStock => _selectedExecutiveForStock;
  StaffDetailsClass? get selectedExecutiveDetails => _selectedExecutiveDetails;

  void selectExecutive(String name) {
    _selectedExecutiveForStock = name;
    _selectedExecutive = name;

    if (name.isEmpty) {
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }

    if (currentStaffDetails == null) {
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }

    String regionId = currentStaffDetails!.staffRegionId;

    print("Selecting executive from regionId: $regionId");
    if (!regionSalesExecutives.containsKey(regionId) ||
        regionSalesExecutives[regionId]?.isEmpty == true) {
      print("No executives found for regionId: $regionId");
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }

    try {
      final matchingExecutives = regionSalesExecutives[regionId]!
          .where((exec) => exec.staffName == name);

      if (matchingExecutives.isNotEmpty) {
        _selectedExecutiveDetails = matchingExecutives.first;
        print("Selected executive: ${_selectedExecutiveDetails?.staffName}");
        print("Selected executive ID: ${_selectedExecutiveDetails?.staffId}");
      } else {
        print("No executive found with name: $name");
        _selectedExecutiveDetails = null;
      }
    } catch (e) {
      print("Error selecting executive: $e");
      _selectedExecutiveDetails = null;
    }

    notifyListeners();
  }

  Future<void> loadSalesExecutives(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadSalesExecutives',
    );
    try {
      print("fetchingn starting............executive");
      final data = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();
          session.trackRead('STAFF_DETAILS', 'query', data.size);

      List<StaffDetailsClass> executives = [];

      for (var doc in data.docs) {
        Map<String, dynamic> staffData = doc.data();

        List<String> executiveRoutes = [];
        if (staffData['STAFF_ROUTE'] != null) {
          if (staffData['STAFF_ROUTE'] is List) {
            executiveRoutes = List<String>.from(staffData['STAFF_ROUTE']);
          } else if (staffData['STAFF_ROUTE'] is String) {
            try {
              executiveRoutes =
                  List<String>.from(jsonDecode(staffData['STAFF_ROUTE']));
            } catch (e) {
              executiveRoutes = [staffData['STAFF_ROUTE']];
            }
          }
        }

        List<String> executiveRouteIds = [];
        if (staffData['STAFF_ROUTE_ID'] != null) {
          if (staffData['STAFF_ROUTE_ID'] is List) {
            executiveRouteIds = List<String>.from(staffData['STAFF_ROUTE_ID']);
          } else if (staffData['STAFF_ROUTE_ID'] is String) {
            try {
              executiveRouteIds =
                  List<String>.from(jsonDecode(staffData['STAFF_ROUTE_ID']));
            } catch (e) {
              executiveRouteIds = [staffData['STAFF_ROUTE_ID']];
            }
          }
        }

        String addedDate = '';
        if (staffData['ADDED_TIME'] != null) {
          if (staffData['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((staffData['ADDED_TIME'] as Timestamp).toDate());
          } else if (staffData['ADDED_TIME'] is String) {
            addedDate = staffData['ADDED_TIME'];
          }
        }

        String latitude = staffData['STAFF_LATITUDE']?.toString() ?? '';
        String longitude = staffData['STAFF_LONGITUDE']?.toString() ?? '';
        String vacationFrom = staffData['VACATION_FROM'] is Timestamp
            ? DateFormat('dd-MM-yyyy')
                .format((staffData['VACATION_FROM'] as Timestamp).toDate())
            : '';
        String vacationTo = staffData['VACATION_TO'] is Timestamp
            ? DateFormat('dd-MM-yyyy')
                .format((staffData['VACATION_TO'] as Timestamp).toDate())
            : '';

        StaffDetailsClass staff = StaffDetailsClass(
          staffData['transferToRouteNumber'] ?? "",
          '',
          staffData['transferToRouteId'] ?? "",
          staffData['STAFF_JOB_ROLE'] ?? "",
          staffData['STAFF_ID'] ?? "",
          staffData['STAFF_REGION'] ?? "",
          staffData['STAFF_REGION_ID'] ?? "",
          staffData['STAFF_EMPLOYEE_ID'] ?? "",
          staffData['STAFF_EMIRATES_ID'] ?? "",
          staffData['STAFF_NAME'] ?? "",
          staffData['STAFF_IMAGE_BASE64'] ?? "",
          staffData['STAFF_PHONE_NUMBER'] ?? "",
          staffData['STAFF_WHATSAPP_NUMBER'] ?? "",
          latitude,
          longitude,
          executiveRoutes,
          executiveRouteIds,
          staffData['ACTIVE_CUSTOMER'] ?? "",
          staffData['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          (staffData['CREDIT_LIMIT'] ?? 0.0).toDouble(),
          isDeactivated: staffData['isDeactivated'] ?? false,
        );

        executives.add(staff);
        // print("Added executive: ${staff.staffName} with route ID: $routeId");
      }

      // Store in regionSalesExecutives with routeId as key
      regionSalesExecutives[regionId] = executives;
      // print("Filtered executives for route ID $routeId: ${executives.length} executives");


      notifyListeners();
    } catch (e) {
      print("Error loading sales executives: $e");
      regionSalesExecutives[regionId] = [];
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  // Add StockTransfer................
  bool isLoadingStock = false;
  Future<void> addStockTransferDriver() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addStockTransferDriver',
    );
    print(" Validation passed! Adding stock transfer...");
    print("Selected Route: $selectedRoute");
    print("Selected Executive: $selectedExecutive");

    try {
      isLoadingStock = true;
      notifyListeners();

      String targetRoute = this.selectedRoute;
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

      List<Map<String, dynamic>> loadedProducts = [];
      List<Map<String, dynamic>> unloadedProducts = [];

      if (stockTransferData?.otherProducts != null) {
        Map<String, dynamic> otherProducts =
            stockTransferData!.otherProducts as Map<String, dynamic>;

        if (otherProducts.containsKey('LOADED')) {
          List<dynamic> loadedOthersFromUI =
              otherProducts['LOADED'] as List<dynamic>;
          for (var product in loadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              loadedProducts.add({
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'LOADED',
                'transferId': '',
              });
            }
          }
        }

        if (otherProducts.containsKey('UNLOADED')) {
          List<dynamic> unloadedOthersFromUI =
              otherProducts['UNLOADED'] as List<dynamic>;
          for (var product in unloadedOthersFromUI) {
            if (product is Map && product['productCategory'] == 'Others') {
              unloadedProducts.add({
                'productName': product['productName'],
                'productCategory': 'Others',
                'productId': product['productId'] ?? '',
                'quantity': product['quantity'],
                'transferType': 'UNLOADED',
                'transferId': '',
              });
            }
          }
        }
      }

      List<LoadedClass> loadedProductsWithQuantity =
          loadingList.where((product) {
        try {
          int qty = int.tryParse(product.controller.text) ?? 0;

          bool isFiveGallon = product.productId ==
                  (fiveGallonList.isNotEmpty
                      ? fiveGallonList.first.productId
                      : null) ||
              product.productId ==
                  (emptyFiveGallonList.isNotEmpty
                      ? emptyFiveGallonList.first.productId
                      : null) ||
              (product.productName
                      ?.toLowerCase()
                      .contains("Filled Five Gallon Bottle") ??
                  false) ||
              (product.productName
                      ?.toLowerCase()
                      .contains("Empty Five Gallon Bottle") ??
                  false);

          return qty > 0 && !isFiveGallon;
        } catch (e) {
          return false;
        }
      }).toList();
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

      String addedDate =
          "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2,'0')}-"
          "${uaeDate.day.toString().padLeft(2,'0')} "
          "${uaeDate.hour.toString().padLeft(2,'0')}:"
          "${uaeDate.minute.toString().padLeft(2,'0')}:"
          "${uaeDate.second.toString().padLeft(2,'0')}";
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

      WriteBatch batch = db.batch();
      String stocksDocumentId;
      if (staffType == 'Sales Executive') {
        stocksDocumentId = _selectedExecutiveDetails?.staffId ?? '';
      } else {
        stocksDocumentId = selectedRouteId;
      }
      String stocksDocumentDriver =
          (currentStaffDetails?.staffRouteId != null &&
                  currentStaffDetails!.staffRouteId.isNotEmpty)
              ? currentStaffDetails!.staffRouteId.first
              : '';
      if (hasLoadedItems) {
        DocumentReference loadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(LdocumentId);

        var loadedData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "TRANSFER_TO_ROUTE_NUMBER": selectedRoute,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": LdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE": fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty ? emptyFiveGallonList.first.itemCode : '',
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
              int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_NAME": currentStaffDetails?.staffName,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        };

        if (staffType == 'Sales Executive') {
          loadedData["SALES_EXECUTIVE_NAME"] = selectedExecutive;
          loadedData["TRANSFER_TO_EXECUTIVE_ID"] =
              _selectedExecutiveDetails?.staffId ?? '';
        } else {
          loadedData["TRANSFER_TO_ROUTE_NUMBER"] = selectedRoute;
          loadedData["TRANSFER_TO_ROUTE_ID"] = selectedRouteId;
        }

        batch.set(loadedTransferRef, loadedData);
        session.trackWrite('STOCK_TRANSFER', 'doc');
        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
          session.trackWrite('STOCK_TRANSFER', 'doc');
        }
        if (stocksDocumentDriver.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentDriver)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedData);
          session.trackWrite('STOCK_TRANSFER', 'doc');
        }
      }

      if (hasUnloadedItems) {
        DocumentReference unloadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(UdocumentId);

        var unloadedData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "TRANSFER_TO_ROUTE_NUMBER": selectedRoute,
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
          "TRANSFER_ID": transferId,
          "ID": UdocumentId,
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE":
              int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE": fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty ? emptyFiveGallonList.first.itemCode : '',
          "OTHER_PRODUCTS": unloadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        };

        if (staffType == 'Sales Executive') {
          unloadedData["SALES_EXECUTIVE_NAME"] = selectedExecutive;
          unloadedData["TRANSFER_TO_EXECUTIVE_ID"] =
              _selectedExecutiveDetails?.staffId ?? '';
        } else {
          unloadedData["TRANSFER_TO_ROUTE_NUMBER"] = selectedRoute;
          unloadedData["TRANSFER_TO_ROUTE_ID"] = selectedRouteId;
        }

        // Debug: Print unloaded products including Others
        print("UNLOADED Products being sent to Firebase:");
        for (var product in unloadedProducts) {
          // print("  - ${product['productName']} (${product['productCategory']}): ${product['quantity']}");
        }

        batch.set(unloadedTransferRef, unloadedData);
        session.trackWrite('STOCK_TRANSFER', 'doc');
      }

      try {
        await batch.commit();

        if (staffType == 'Sales Executive') {
          await pendingStatusAdd(
            exeId: _selectedExecutiveDetails?.staffId,
            exeName: selectedExecutive,
          );
        } else {
          await pendingStatusAdd(
            routeNumber: selectedRoute,
            routeId: selectedRouteId,
          );
        }
        clearControllers();
        getStockTransferPending();
        isLoadingStock = false;
        notifyListeners();

        print("Driver-to-Driver stock transfer successfully initiated");
      } catch (e) {
        print("Batch write error: $e");
        isLoadingStock = false;
        notifyListeners();
      }
    } catch (e) {
      print("Driver-to-Driver stock transfer unexpected error: $e");
      isLoadingStock = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }
  // -------------------------------------------------------------
  // 🔍 CHECK PENDING STOCK TRANSFER (1. LOGGED-IN DRIVER'S ROUTE & 2. TARGET)
  // -------------------------------------------------------------
  // -------------------------------------------------------------
  // 🔍 CHECK PENDING STOCK TRANSFER (1. LOGGED-IN DRIVER'S ROUTE & 2. TARGET)
  // -------------------------------------------------------------
  String pendingTransferTargetName = '';
  String pendingTransferMessage = '';

  Future<bool> checkTodayPendingStockTransferExists() async {
    try {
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

      String todayDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')}";
      String todayStart = "$todayDate 00:00:00";
      String todayEnd = "$todayDate 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();

      // ============================================================
      // 🛑 STEP 1: CHECK LOGGED-IN DRIVER'S OWN ROUTE FOR PENDING
      // ============================================================

      String myDriverRouteId = prefs.getString('driverrouteId') ?? '';
      if (myDriverRouteId.isEmpty) {
        List<String>? rList = prefs.getStringList('routeId');
        if (rList != null && rList.isNotEmpty) {
          myDriverRouteId = rList.first;
        }
      }
      if (myDriverRouteId.isEmpty &&
          currentStaffDetails?.staffRouteId != null &&
          currentStaffDetails!.staffRouteId!.isNotEmpty) {
        myDriverRouteId = currentStaffDetails!.staffRouteId!.first;
      }

      String myDriverRouteNumber = prefs.getString('route') ??
          (currentStaffDetails?.staffRoute?.isNotEmpty == true
              ? currentStaffDetails!.staffRoute!.first
              : '');


      if (myDriverRouteId.isNotEmpty) {
        QuerySnapshot myRouteSnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO_ROUTE_ID", isEqualTo: myDriverRouteId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
            .get();

        bool myRoutePending = myRouteSnapshot.docs.any((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return (data["TRANSFER_STATUS"] ?? "") == "Pending";
        });

        if (myRoutePending) {
          String displayName = myDriverRouteNumber.isNotEmpty
              ? "Route $myDriverRouteNumber"
              : "Your Route";
          pendingTransferTargetName = displayName;
          pendingTransferMessage =
          "A stock transfer for $displayName is already Pending for today.\n\nPlease approve or complete the pending transfer before adding a new one.";
          return true;
        }
      } else if (myDriverRouteNumber.isNotEmpty) {

        QuerySnapshot myRouteSnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: myDriverRouteNumber)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
            .get();

        bool myRoutePending = myRouteSnapshot.docs.any((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return (data["TRANSFER_STATUS"] ?? "") == "Pending";
        });

        if (myRoutePending) {
          pendingTransferTargetName = "Route $myDriverRouteNumber";
          pendingTransferMessage =
          "A stock transfer for Route $myDriverRouteNumber is already Pending for today.\n\nPlease approve or complete the pending transfer before adding a new one.";
          return true;
        }
      }

      // ============================================================
      // 🛑 STEP 2: CHECK SELECTED TARGET (ROUTE / EXECUTIVE) FOR PENDING
      // ============================================================
      if (staffType == 'Sales Executive') {
        String effectiveExecId = _selectedExecutiveDetails?.staffId ?? '';
        if (effectiveExecId.isNotEmpty) {
          QuerySnapshot targetSnapshot = await db
              .collection("STOCK_TRANSFER")
              .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: effectiveExecId)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
              .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
              .get();

          bool targetPending = targetSnapshot.docs.any((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return (data["TRANSFER_STATUS"] ?? "") == "Pending";
          });

          if (targetPending) {
            String targetName = selectedExecutive.isNotEmpty
                ? selectedExecutive
                : "Sales Executive";
            pendingTransferTargetName = targetName;
            pendingTransferMessage =
            "A stock transfer for Sales Executive '$targetName' is already Pending for today.\n\nPlease approve or complete the pending transfer before adding a new one.";
            return true;
          }
        }
      } else {

        if (selectedRouteId.isNotEmpty) {
          QuerySnapshot targetSnapshot = await db
              .collection("STOCK_TRANSFER")
              .where("TRANSFER_TO_ROUTE_ID", isEqualTo: selectedRouteId)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
              .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
              .get();

          bool targetPending = targetSnapshot.docs.any((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return (data["TRANSFER_STATUS"] ?? "") == "Pending";
          });

          if (targetPending) {
            String targetName = selectedRoute.isNotEmpty
                ? "Route $selectedRoute"
                : "Route";
            pendingTransferTargetName = targetName;
            pendingTransferMessage =
            "A stock transfer for $targetName is already Pending for today.\n\nPlease approve or complete the pending transfer before adding a new one.";
            return true;
          }
        } else if (selectedRoute.isNotEmpty) {
          QuerySnapshot targetSnapshot = await db
              .collection("STOCK_TRANSFER")
              .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: selectedRoute)
              .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
              .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
              .get();

          bool targetPending = targetSnapshot.docs.any((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return (data["TRANSFER_STATUS"] ?? "") == "Pending";
          });

          if (targetPending) {
            pendingTransferTargetName = "Route $selectedRoute";
            pendingTransferMessage =
            "A stock transfer for Route $selectedRoute is already Pending for today.\n\nPlease approve or complete the pending transfer before adding a new one.";
            return true;
          }
        }
      }

      return false; // All Clear! No Pending Transfer
    } catch (e) {
      print("Error checking pending stock transfer in Driver: $e");
      return false;
    }
  }
  Future<void> pendingStatusAdd({
    String? exeId,
    String? exeName,
    String? routeNumber,
    String? routeId,
  })
  async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? staffName = prefs.getString('staffName');
      String? staffPhoneNumber = prefs.getString('staffPhoneNumber');
      String? staffRegion = prefs.getString('staffRegion');
      String? staffRegionId = prefs.getString('staffRegionId');
      String? staffJobRole = prefs.getString('staffJobRole');
      String? staffId = prefs.getString('staffId');
      String? transferToRouteId = prefs.getString('transferRouteId');
      String? transferToRouteNumber = prefs.getString('transferRouteNumber');
      String id = DateTime.now().millisecondsSinceEpoch.toString();

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      Timestamp getUAETimestamp() {
        final now = DateTime.now().toUtc();
        final uaeTime = DateTime(
          now.year, now.month, now.day,
          now.hour + 4, now.minute, now.second, 0, 0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(uaeTime.millisecondsSinceEpoch);
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();
      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      // ── Executive selected ──
      if (exeId != null) {
        QuerySnapshot existing = await db
            .collection("DAILY_CLOSING")
            .where("ADDED_EXECUTIVE_ID", isEqualTo: exeId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .get();

        if (existing.docs.isNotEmpty) {
          print("Already exists for executive $exeId. Skipping...");
          return;
        }

        await db.collection("DAILY_CLOSING").doc(id).set({
          "ID": id,
          "ADDED_BY_REGION_ID": staffRegionId,
          "ADDED_BY_REGION": staffRegion,
          "ADDED_BY_ID": staffId,
          // "ADDED_BY_PHONE": operatorPhone,
          "ADDED_BY_NAME": staffName,
          "ADDED_DATE": addedDate,
          "ADDED_EXECUTIVE_ID": exeId,
          "ADDED_EXECUTIVE_NAME": exeName,
          "STATUS": "Pending",
          "TYPE": "Executive",
        }, SetOptions(merge: true));

        print("Daily closing added for executive: $exeId");
      }

      // ── Route selected ──
      else if (routeNumber != null) {
        QuerySnapshot existing = await db
            .collection("DAILY_CLOSING")
            .where("ADDED_ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .get();

        if (existing.docs.isNotEmpty) {
          print("Already exists for route $routeNumber. Skipping...");
          return;
        }

        await db.collection("DAILY_CLOSING").doc(id).set({
          "ID": id,
          "ADDED_BY_REGION_ID": staffRegionId,
          "ADDED_BY_REGION": staffRegion,
          "ADDED_BY_ID": staffId,
          // "ADDED_BY_PHONE": operatorPhone,
          "ADDED_BY_NAME": staffName,
          "ADDED_DATE": addedDate,
          "ADDED_ROUTE_NUMBER": routeNumber,
          "ADDED_ROUTE_ID": routeId,
          "STATUS": "Pending",
          "TYPE": "Route",
        }, SetOptions(merge: true));

        print("Daily closing added for route: $routeNumber");
      }

    } catch (e) {
      print("Error adding pending status: $e");
    }
  }
  Map<String, bool> hasShownStockWarning = {};
  Timer? stockCheckTimer;
  Future<void> checkBottleStockRealTime(
      String bottleType, String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkBottleStockRealTime',
    );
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

      // await loadCurrentStaffDetails();
      String? routeId = currentStaffDetails?.staffRoute?.isNotEmpty == true
          ? currentStaffDetails!.staffRoute![0]
          : null;
      QuerySnapshot driverQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("TYPE_NAME", isEqualTo: routeId)
          .get();
      session.trackRead('STOCKS', 'query', driverQuery.docs.length);

      if (driverQuery.docs.isEmpty) {
        return;
      }

      String driverId = driverQuery.docs.first.id;
      Map<String, dynamic>? driverData =
          driverQuery.docs.first.data() as Map<String, dynamic>?;

      int currentStock = 0;
      String bottleName = "";

      if (bottleType == "FILLED") {
        currentStock = driverData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
        bottleName = "Filled 5 Gallon Bottle";
      } else if (bottleType == "EMPTY") {
        currentStock = driverData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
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

  Future<void> checkProductStockRealTime(String productId, String productName,
      String enteredQuantity, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkProductStockRealTime',
    );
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

      String? routeId = currentStaffDetails?.staffRoute?.isNotEmpty == true
          ? currentStaffDetails!.staffRoute![0]
          : null;
      QuerySnapshot driverQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("TYPE_NAME", isEqualTo: routeId)
          .get();
      session.trackRead('STOCKS', 'query', driverQuery.docs.length);

      if (driverQuery.docs.isEmpty) {
        return;
      }

      String driverId = driverQuery.docs.first.id;

      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(driverId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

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

  Future<String?> getProductId(
      String warehouseId, String productName, String categoryName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getProductId',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: categoryName)
          .where("NAME", isEqualTo: productName)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        return productQuery.docs.first.id;
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching product ID: $e");
      return null;
    } finally {
      session.end();
    }
  }

  bool isApprovingDriverApp = false;
  bool isCancellingDriverApp = false;

  Future<void> approveTransferForCalculation(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'approveTransferForCalculation',
    );
    try {
      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', transferDocs.size);

      for (var doc in transferDocs.docs) {
        var transferData = doc.data() as Map<String, dynamic>;
        await _processStockCalculation(transferData);
      }

      await getStockTransferPending();
    } catch (e) {
      print("Transfer approval error: $e");
    }
    finally {
      session.end();
    }
  }

  Future<void> _processStockCalculation(
      Map<String, dynamic> transferData) async {
    try {
      String transferTo = transferData["TRANSFER_TO"] ?? "";
      String addedByType = transferData["ADDED_BY_TYPE"] ?? "";

      if (transferTo == "Route") {
        if (addedByType == "Driver") {
          await _calculateDriverToDriverTransfer(transferData);
        } else if (addedByType == "Sales Executive") {
          await _calculateExecutiveToDriverTransfer(transferData);
        } else if (addedByType == "Store Operator" ||
            addedByType == "Store Manager") {
          await _calculateStoreToDriverTransfer(transferData);
        }
      }
    } catch (e) {
      print("Stock calculation error: $e");
    }
  }

  // Driver to Driver transfer calculation
  Future<void> _calculateDriverToDriverTransfer(
      Map<String, dynamic> data) async {
    var senderStock =
        await _getRouteStock(data["REGION_ID"], data["ROUTE_NUMBER"]);
    var receiverStock = await _getRouteStock(
        data["REGION_ID"], data["TRANSFER_TO_ROUTE_NUMBER"]);

    if (senderStock != null && receiverStock != null) {
      await _updateStockWithCalculation(senderStock, receiverStock, data);
    }
  }

  // Executive to Driver transfer calculation..
  Future<void> _calculateExecutiveToDriverTransfer(
      Map<String, dynamic> data) async {
    var senderStock =
        await _getExecutiveStock(data["ADDED_BY"], data["REGION_ID"]);
    var receiverStock = await _getRouteStock(
        data["REGION_ID"], data["TRANSFER_TO_ROUTE_NUMBER"]);

    if (senderStock != null && receiverStock != null) {
      await _updateStockWithCalculation(senderStock, receiverStock, data);
    }
  }

  // Store to Driver transfer calculation
  Future<void> _calculateStoreToDriverTransfer(
      Map<String, dynamic> data) async {
    var senderStock = await _getStoreStock(data["REGION_ID"]);
    var receiverStock = await _getRouteStock(
        data["REGION_ID"], data["TRANSFER_TO_ROUTE_NUMBER"]);

    if (senderStock != null && receiverStock != null) {
      await _updateStockWithCalculation(senderStock, receiverStock, data);
    }
  }

  // Core calculation: Loaded - Unloaded = Final Stock
  Future<void> _updateStockWithCalculation(DocumentSnapshot senderDoc,
      DocumentSnapshot receiverDoc, Map<String, dynamic> transferData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateStockWithCalculation',
    );
    try {
      var senderData = senderDoc.data() as Map<String, dynamic>;
      var receiverData = receiverDoc.data() as Map<String, dynamic>;

      int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
      int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

      int senderCurrentFilled =
          senderData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      int senderCurrentEmpty =
          senderData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

      int receiverCurrentFilled =
          receiverData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      int receiverCurrentEmpty =
          receiverData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

      int senderNewFilled =
          senderCurrentFilled - filledBottles; // Loaded - Unloaded
      int senderNewEmpty = senderCurrentEmpty - emptyBottles;

      int receiverNewFilled =
          receiverCurrentFilled + filledBottles; // Loaded + Received
      int receiverNewEmpty = receiverCurrentEmpty + emptyBottles;

      // Batch operations for parallel execution
      List<Future<void>> operations = [];

      // Update sender stock
      operations.add(senderDoc.reference.update({
        "FILLED_FIVE_GALLON_BOTTLE_STOCK": senderNewFilled,
        "EMPTY_FIVE_GALLON_BOTTLE_STOCK": senderNewEmpty,
        "LAST_UPDATED": Timestamp.now()
      }));
      session.trackUpdate('COLLECTION', 'doc');

      // Update receiver stock
      operations.add(receiverDoc.reference.update({
        "FILLED_FIVE_GALLON_BOTTLE_STOCK": receiverNewFilled,
        "EMPTY_FIVE_GALLON_BOTTLE_STOCK": receiverNewEmpty,
        "LAST_UPDATED": Timestamp.now()
      }));
      session.trackUpdate('COLLECTION', 'doc');

      // Update products subcollection
      if (filledBottles > 0) {
        operations.add(_updateProductStock(senderDoc.id,
            ProductConstants.FILLED_FIVE_GALLON_NAME, -filledBottles));
        operations.add(_updateProductStock(receiverDoc.id,
            ProductConstants.FILLED_FIVE_GALLON_NAME, filledBottles));
      }

      if (emptyBottles > 0) {
        operations.add(_updateProductStock(senderDoc.id,
            ProductConstants.EMPTY_FIVE_GALLON_NAME, -emptyBottles));
        operations.add(_updateProductStock(receiverDoc.id,
            ProductConstants.EMPTY_FIVE_GALLON_NAME, emptyBottles));
      }

      // Other products calculation
      for (var product in otherProducts) {
        String productId = product["productId"] ?? "";
        int quantity = product["quantity"] ?? 0;

        if (productId.isNotEmpty && quantity > 0) {
          operations.add(
              _updateOtherProductStock(senderDoc.id, productId, -quantity));
          operations.add(
              _updateOtherProductStock(receiverDoc.id, productId, quantity));
        }
      }

      // Execute all operations in parallel
      await Future.wait(operations);
    } catch (e) {
      print("Stock calculation update error: $e");
    } finally {
      session.end();
    }
  }

  // Helper function to get route stock
  Future<DocumentSnapshot?> _getRouteStock(
      String regionId, dynamic routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_getRouteStock',
    );
  try {
    String route = routeNumber is List
        ? routeNumber.first.toString()
        : routeNumber.toString();

    QuerySnapshot query = await FirebaseFirestore.instance
        .collection("STOCKS")
        .where("TYPE", isEqualTo: "Route")
        .where("REGION_ID", isEqualTo: regionId)
        .where("TYPE_NAME", isEqualTo: route)
        .get();
      session.trackRead('STOCKS', 'query', query.docs.length);

    return query.docs.isNotEmpty ? query.docs.first : null;
    } finally {
      session.end();
    }
  }

  // Helper function to get executive stock
  Future<DocumentSnapshot?> _getExecutiveStock(
      String executiveId, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_getExecutiveStock',
    );
  try {
    QuerySnapshot query = await FirebaseFirestore.instance
        .collection("STOCKS")
        .where("TYPE", isEqualTo: "Sales Executive")
        .where("TYPE_ID", isEqualTo: executiveId)
        .where("REGION_ID", isEqualTo: regionId)
        .get();
    session.trackRead('STOCKS', 'query', query.docs.length);

    return query.docs.isNotEmpty ? query.docs.first : null;
    } finally {
      session.end();
    }
  }

  // Helper function to get store stock
  Future<DocumentSnapshot?> _getStoreStock(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_getStoreStock',
    );
  try {
    QuerySnapshot query = await FirebaseFirestore.instance
        .collection("STOCKS")
        .where("TYPE", isEqualTo: "Store")
        .where("REGION_ID", isEqualTo: regionId)
        .get();
    session.trackRead('STOCKS', 'query', query.docs.length);

    return query.docs.isNotEmpty ? query.docs.first : null;
    } finally {
      session.end();
    }
  }

  // Simplified product stock update
  Future<void> _updateProductStock(
      String stockDocId, String productName, int quantity) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateProductStock',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("PRODUCT_NAME", isEqualTo: productName)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        await productQuery.docs.first.reference.update({
          "STOCK": FieldValue.increment(quantity),
          "LAST_UPDATE": Timestamp.now()
        });
        session.trackUpdate('PRODUCTS', 'doc');
      }
    } catch (e) {
      print("Product stock update error: $e");
    } finally {
      session.end();
    }
  }

  // Simplified other product stock update
  Future<void> _updateOtherProductStock(
      String stockDocId, String productId, int quantity) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateOtherProductStock',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        await productQuery.docs.first.reference.update({
          "STOCK": FieldValue.increment(quantity),
          "LAST_UPDATE": Timestamp.now()
        });
        session.trackUpdate('PRODUCTS', 'doc');
      }
    } catch (e) {
      print("Other product stock update error: $e");
    } finally {
      session.end();
    }
  }

  /// NEW FUNTIONS.................
  /// drivet to driver .. executive to driver , REGION TO DRIVER ...........
  bool transferCancelled = false;


  Future<void> incrementReceiverStockDriver({
    String? senderRouteId,
    String? senderDriverId,
    String? transferToRouteId,
    String? transferToExecutiveId,
    String? executiveId,
    String? regionId,
    String? routeNumber,
    String? transferToRouteNumber,
    String? from,
    String? transferId,     // ADD
    String? approvedBy,      // ADD
    String? staffJobRole,
    String? itemRouteId,          // ADD — item.routeId
    String? itemTransferToRouteId, // ADD — item.transferToRouteId
    String? itemAddedBy,
  })
  async {

    final prefs = await SharedPreferences.getInstance();
    final List<String>? routeIds = prefs.getStringList('routeId');
    final String routeId = routeIds?.join(",") ?? "";
    final String? userId = prefs.getString('userId');

    final url = Uri.parse("$backendUrl/api/increment-receiver-stock-driver");
    // final url = Uri.parse("$backendUrl/api/increment-receiver-stock-driver-test");

    log("🔵 incrementReceiverStockDriver: calling $url");
    log("🟣 [PARAMS] from                  : '$from'");
    log("🟣 [PARAMS] senderRouteId         : '$senderRouteId'");
    log("🟣 [PARAMS] senderDriverId        : '$senderDriverId'");
    log("🟣 [PARAMS] transferToRouteId     : '$transferToRouteId'");
    log("🟣 [PARAMS] transferToExecutiveId : '$transferToExecutiveId'");
    log("🟣 [PARAMS] executiveId           : '$executiveId'");
    log("🟣 [PARAMS] regionId              : '$regionId'");
    log("🟣 [PARAMS] routeNumber           : '$routeNumber'");
    log("🟣 [PARAMS] transferToRouteNumber : '$transferToRouteNumber'");
    log("🟣 [PARAMS] routeId (fromPrefs)   : '$routeId'");
    log("🟣 [PARAMS] userId (fromPrefs)    : '$userId'");
    final Map<String, dynamic> requestBody = {
      "routeId": routeId,
      "userId": userId,
      "from": from,
      "transferToRouteNumber": transferToRouteNumber,
      "routeNumber": routeNumber,
      "regionId": regionId,
    };
    if (transferId != null && transferId.isNotEmpty) {            // ADD
      requestBody["transferId"] = transferId;                       // ADD
    }
    if (approvedBy != null && approvedBy.isNotEmpty) {            // ADD
      requestBody["approvedBy"] = approvedBy;                        // ADD
    }
    if (staffJobRole != null && staffJobRole.isNotEmpty) {        // ADD
      requestBody["staffJobRole"] = staffJobRole;                     // ADD
    }
    if (itemRouteId != null && itemRouteId.isNotEmpty) {              // ADD
      requestBody["itemRouteId"] = itemRouteId;                         // ADD
    }
    if (itemTransferToRouteId != null && itemTransferToRouteId.isNotEmpty) { // ADD
      requestBody["itemTransferToRouteId"] = itemTransferToRouteId;      // ADD
    }
    if (itemAddedBy != null && itemAddedBy.isNotEmpty) {               // ADD
      requestBody["itemAddedBy"] = itemAddedBy;                           // ADD
    }
    if (senderRouteId != null && senderRouteId.isNotEmpty) {
      requestBody["senderRouteId"] = senderRouteId;
    }
    if (senderDriverId != null && senderDriverId.isNotEmpty) {
      requestBody["senderDriverId"] = senderDriverId;
    }
    if (transferToRouteId != null && transferToRouteId.isNotEmpty) {
      requestBody["transferToRouteId"] = transferToRouteId;
    }
    if (transferToExecutiveId != null && transferToExecutiveId.isNotEmpty) {
      requestBody["transferToExecutiveId"] = transferToExecutiveId;
    }
    if (executiveId != null && executiveId.isNotEmpty) {
      requestBody["executiveId"] = executiveId;
    }

    log("🔵 Final Safe Body: $requestBody");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestBody),
      ).timeout(const Duration(minutes: 5));

      log("🔵 incrementReceiverStockDriver: response ${response.statusCode} -> ${response.body}");

      if (response.statusCode != 200) {
        String message = "Stock update failed";
        try {
          final decoded = jsonDecode(response.body);
          message = decoded['message'] ?? message;
        } catch (_) {}
        throw Exception(message);
      }

      log("🟢 incrementReceiverStockDriver: success");
    } on TimeoutException catch (e) {
      log("🔴 incrementReceiverStockDriver TIMEOUT: $e");
      throw Exception("TIMEOUT_UNKNOWN_STATE");
    } catch (e, stack) {
      log("🔴 incrementReceiverStockDriver Error: $e");
      rethrow;
    }
  }


  // Future<void> incrementReceiverStockDriver(
  //     {String? senderRouteId,
  //       String? senderDriverId,
  //       String? transferToRouteId,
  //       String? transferToExecutiveId,
  //       String? executiveId,
  //       String? regionId,
  //       String? routeNumber,
  //       String? transferToRouteNumber,
  //       String? from})
  // async {
  //   print("╔══════════════════════════════════════════════════════════════╗");
  //   print("║         incrementReceiverStockDriver STARTED                 ║");
  //   print("╚══════════════════════════════════════════════════════════════╝");
  //   print("📌 PARAMS:");
  //   print("   senderRouteId       : $senderRouteId");
  //   print("   senderDriverId      : $senderDriverId");
  //   print("   transferToRouteId   : $transferToRouteId");
  //   print("   transferToExecutiveId: $transferToExecutiveId");
  //   print("   executiveId         : $executiveId");
  //   print("   regionId            : $regionId");
  //   print("   routeNumber         : $routeNumber");
  //   print("   transferToRouteNumber: $transferToRouteNumber");
  //   print("   from                : $from");
  //   try {
  //
  //     isApprovingDriverApp = true;
  //     notifyListeners();
  //
  //     final prefs = await SharedPreferences.getInstance();
  //     final List<String>? routeIds = prefs.getStringList('routeId');
  //     final String routeId = routeIds?.join(",") ?? "";
  //     final String? userId = prefs.getString('userId');
  //
  //     print("────────────────────────────────────────────────────────────────");
  //     print("📦 SHARED PREFS:");
  //     print("   routeIds  : $routeIds");
  //     print("   routeId   : $routeId");
  //     print("   userId    : $userId");
  //
  //     print("stock transger ......................");
  //     print("Route ID: $routeId, User ID: $userId, Routenumber$routeNumber");
  //
  //     final now = DateTime.now();
  //     final startDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     print("────────────────────────────────────────────────────────────────");
  //     print("📅 DATE RANGE:");
  //     print("   startDate : $startDate");
  //     print("   endDate   : $endDate");
  //
  //     // ─── STOCKS DOC LOOKUP ───────────────────────────────────────────────
  //     print("────────────────────────────────────────────────────────────────");
  //     print("🔍 Querying STOCKS where TYPE_ID == '$routeId'...");
  //
  //     final stockDoc = await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .where('TYPE_ID', isEqualTo: routeId)
  //         .get();
  //
  //     if (stockDoc.docs.isEmpty) {
  //       print("No STOCK document found for route $routeId");
  //       print("❌ No STOCK document found for routeId: '$routeId' — RETURNING");
  //
  //       return;
  //     }
  //
  //     final stockDocId = stockDoc.docs.first.id;
  //     print("✅ STOCKS doc found — stockDocId: $stockDocId");
  //
  //     final Map<String, int> loadedStock = {};
  //     final Map<String, int> unloadedStock = {};
  //     final Map<String, int> sentStock = {};
  //     final Map<String, int> damageStock = {};
  //
  //     String? filledBottleId;
  //     String? emptyBottleId;
  //
  //     // ─── PARALLEL FIRESTORE QUERIES ──────────────────────────────────────
  //     print("────────────────────────────────────────────────────────────────");
  //     print("🚀 Firing parallel Firestore queries...");
  //     print(
  //         "   [0] LOADED   : STOCK_TRANSFER where TRANSFER_TYPE=LOADED, TRANSFER_TO_ROUTE_ID=$routeId");
  //     print(
  //         "   [1] UNLOADED : STOCK_TRANSFER where TRANSFER_TYPE=UNLOADED, TRANSFER_TO_ROUTE_ID=$routeId");
  //     print("   [2] SENT     : STOCK_TRANSFER where ADDED_BY=$userId");
  //     print(
  //         "   [3] DAMAGE   : MARK_DAMAGE where ROUTE_ID arrayContains $transferToRouteId");
  //     print(
  //         "   [4] SALES    : STOCK_TRANSFER where ADDED_BY_DESIGNATION in [SALESMAN,DRIVER], ROUTE_NUMBER=$transferToRouteNumber, REGION_ID=$regionId");
  //     print(
  //         "   [5] SVC_RET  : BILLS where TRANSFER_TYPE=SERVICE_RETURN, ROUTE_NUMBER=$transferToRouteNumber, REGION_ID=$regionId");
  //
  //     // PARALLEL FIRESTORE QUERIES -
  //     final List<Future<QuerySnapshot>> futures = [
  //       // LOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // UNLOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
  //           .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // SENT stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('ADDED_BY', isEqualTo: userId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // DAMAGE stock query
  //       FirebaseFirestore.instance
  //           .collection('MARK_DAMAGE')
  //           .where('ROUTE_ID', arrayContains: transferToRouteId)
  //           .where('ADDED_BY_TYPE', isEqualTo: "Driver")
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //
  //       // SALES data query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
  //           .where('ROUTE_NUMBER', isEqualTo: transferToRouteNumber)
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       FirebaseFirestore.instance
  //           .collection('BILLS')
  //           .where('TRANSFER_TYPE', isEqualTo: 'SERVICE_RETURN')
  //           .where('ROUTE_NUMBER', isEqualTo: transferToRouteNumber)
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //     ];
  //
  //     final results = await Future.wait(futures);
  //     final loadedSnapshot = results[0];
  //     final unloadedSnapshot = results[1];
  //     final sentSnapshot = results[2];
  //     final damageSnapshot = results[3];
  //     final salesSnapshot = results[4];
  //     final serviceReturnSnapshot = results[5];
  //     // LOADED stock processing
  //
  //     print("✅ All queries complete:");
  //     print("   [0] LOADED docs      : ${loadedSnapshot.docs.length}");
  //     print("   [1] UNLOADED docs    : ${unloadedSnapshot.docs.length}");
  //     print("   [2] SENT docs        : ${sentSnapshot.docs.length}");
  //     print("   [3] DAMAGE docs      : ${damageSnapshot.docs.length}");
  //     print("   [4] SALES docs       : ${salesSnapshot.docs.length}");
  //     print("   [5] SVC_RETURN docs  : ${serviceReturnSnapshot.docs.length}");
  //
  //     // ─── LOADED STOCK PROCESSING ─────────────────────────────────────────
  //     print("────────────────────────────────────────────────────────────────");
  //     print("📥 LOADED STOCK PROCESSING (${loadedSnapshot.docs.length} docs)");
  //
  //     for (final d in loadedSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //       (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       print("  FILLED_BOTTLE_ID: '$currentFilledBottleId', qty: $filledQty");
  //
  //       if (currentFilledBottleId.isNotEmpty) {
  //         loadedStock[currentFilledBottleId] =
  //             (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //       (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         loadedStock[currentEmptyBottleId] =
  //             (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           if (pid.isNotEmpty) {
  //             loadedStock[pid] = (loadedStock[pid] ?? 0) + qty;
  //           }
  //         }
  //       }
  //     }
  //
  //     // UNLOADED stock processing
  //     for (final d in unloadedSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //       final transferId = data['TRANSFER_ID'];
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //       (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (currentFilledBottleId.isNotEmpty) {
  //         unloadedStock[currentFilledBottleId] =
  //             (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //       (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         unloadedStock[currentEmptyBottleId] =
  //             (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         bool hasDamageInThisUnload = false;
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           final productCategory = (m['productCategory'] ?? '') as String;
  //           if (pid.isNotEmpty) {
  //             unloadedStock[pid] = (unloadedStock[pid] ?? 0) + qty;
  //           }
  //           if (productCategory.contains('Damage')) {
  //             hasDamageInThisUnload = true;
  //           }
  //         }
  //         print(
  //             "💥 DAMAGE STOCK PROCESSING (${damageSnapshot.docs.length} docs)");
  //
  //         if (hasDamageInThisUnload && transferId.isNotEmpty) {
  //           print("Marking damage as UNLOADED for TRANSFER_ID: $transferId");
  //
  //           for (final damageDoc in damageSnapshot.docs) {
  //             final damageData = damageDoc.data() as Map<String, dynamic>;
  //             final damageTransferId =
  //             (damageData['TRANSFER_ID'] ?? '') as String;
  //
  //             if (damageTransferId == transferId &&
  //                 damageTransferId.isNotEmpty) {
  //               print("Updating damage doc ${damageDoc.id} to UNLOADED: YES");
  //               await damageDoc.reference.set(
  //                 {'UNLOADED': 'YES'},
  //                 SetOptions(merge: true),
  //               );
  //             } else {
  //               print(
  //                   "Skipping damage doc ${damageDoc.id} - TRANSFER_ID doesn't match");
  //             }
  //           }
  //         }
  //       }
  //       print("════ UNLOAD DOC: ${d.id} ════");
  //       print("   TRANSFER_ID          : $transferId");
  //       print(
  //           "   FILLED_FIVE_GALLON   : ${data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0}");
  //       print(
  //           "   EMPTY_FIVE_GALLON    : ${data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0}");
  //       print("   ADDED_DATE           : ${data['ADDED_DATE']}");
  //       print(
  //           "  UNLOAD - EMPTY_BOTTLE_ID: '$currentEmptyBottleId', qty: $emptyQty");
  //       print(
  //           "  unloadedStock[emptyBottle] running: ${unloadedStock[currentEmptyBottleId]}");
  //     }
  //
  //     // SENT stock processing
  //     for (final d in sentSnapshot.docs) {
  //       final data = d.data() as Map<String, dynamic>;
  //
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //       (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (currentFilledBottleId.isNotEmpty) {
  //         sentStock[currentFilledBottleId] =
  //             (sentStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //       (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         sentStock[currentEmptyBottleId] =
  //             (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //
  //       final other = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (other != null) {
  //         for (final p in other) {
  //           final m = p as Map<String, dynamic>;
  //           final pid = (m['productId'] ?? '') as String;
  //           final qty = (m['quantity'] ?? 0) as int;
  //           if (pid.isNotEmpty) {
  //             sentStock[pid] = (sentStock[pid] ?? 0) + qty;
  //           }
  //         }
  //       }
  //     }
  //
  //     // DAMAGE stock processing
  //     int totalDamagedFilled = 0;
  //     int totalDamagedEmpty = 0;
  //
  //     for (final damageDoc in damageSnapshot.docs) {
  //       final damageData = damageDoc.data() as Map<String, dynamic>;
  //       print("Processing damage document: ${damageDoc.id}");
  //
  //       final damagedFilledQty =
  //       (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedFilled += damagedFilledQty;
  //
  //       final damagedEmptyQty =
  //       (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedEmpty += damagedEmptyQty;
  //
  //       print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");
  //
  //       final filledBottleId =
  //       (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       final emptyBottleId =
  //       (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //
  //       if (filledBottleId.isNotEmpty && damagedFilledQty > 0) {
  //         damageStock[filledBottleId] =
  //             (damageStock[filledBottleId] ?? 0) + damagedFilledQty;
  //       }
  //       if (emptyBottleId.isNotEmpty && damagedEmptyQty > 0) {
  //         damageStock[emptyBottleId] =
  //             (damageStock[emptyBottleId] ?? 0) + damagedEmptyQty;
  //       }
  //       // await damageDoc.reference.set(
  //       //   {'UNLOADED': 'YES'},
  //       //   SetOptions(merge: true),
  //       // );
  //     }
  //
  //     print(
  //         "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");
  //
  //     // BASIC FINAL STOCK CALCULATION
  //     final Map<String, int> finalStock = {};
  //     final Set<String> allIds = {
  //       ...loadedStock.keys,
  //       ...unloadedStock.keys,
  //       ...sentStock.keys,
  //       ...damageStock.keys,
  //     };
  //
  //     for (final productId in allIds) {
  //       final loaded = loadedStock[productId] ?? 0;
  //       final unloaded = unloadedStock[productId] ?? 0;
  //       final sent = sentStock[productId] ?? 0;
  //       final damaged = damageStock[productId] ?? 0;
  //
  //       finalStock[productId] = loaded - (unloaded + sent + damaged);
  //       if (productId == emptyBottleId) {
  //         print("🔴 EMPTY BOTTLE BREAKDOWN:");
  //         print("   loaded   : $loaded");
  //         print("   unloaded : $unloaded");
  //         print("   sent     : $sent");
  //         print("   damaged  : $damaged");
  //         print(
  //             "   loaded - (unloaded+sent+damaged) = $loaded - ${unloaded + sent + damaged} = ${loaded - (unloaded + sent + damaged)}");
  //       }
  //     }
  //
  //     print(
  //         "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");
  //
  //     ///SALES DATA INTEGRATION =====
  //     print("Fetching sales data for stock calculation...");
  //
  //     int salesFilledBottles = 0;
  //     int salesReturnBottles = 0;
  //     int totalFocDeduction = 0;
  //     int focBottles = 0;
  //     int mfocNoReturn = 0;
  //     final Map<String, int> salesProducts = {};
  //
  //     for (final salesDoc in salesSnapshot.docs) {
  //       final salesData = salesDoc.data() as Map<String, dynamic>;
  //       print("route number sale ........." + transferToRouteNumber!);
  //       print("Processing sales document: ${salesDoc.id}");
  //
  //       /// FILLED bottles -decrement
  //       final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       salesFilledBottles += filledQty;
  //       print("Sales filled bottles: $filledQty");
  //
  //       final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
  //       final marketingFocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
  //       focBottles += (focQty + marketingFocQty);
  //
  //       /// RETURN bottles - increment
  //       final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
  //       salesReturnBottles += returnQty;
  //
  //       print("Sales return bottles: $returnQty");
  //       print("--- Sales Doc Debug ---");
  //       print("Doc ID: ${salesDoc.id}");
  //       print("Filled Qty: $filledQty");
  //       print("Return Qty: $returnQty");
  //       print("FOC: $focQty, Marketing FOC: $marketingFocQty");
  //       print(
  //           "Extra Approved FOC (Deduction): ${(salesData['EXTRA_APPROVED_FOC_COUNT'] ?? 0)}");
  //       // ═══════════════════════════════════════════════════════════
  //       // 🔍 EMPTY BOTTLE RUNNING TOTAL DEBUG (after each sales doc)
  //       // ═══════════════════════════════════════════════════════════
  //       print("┌─── EMPTY BOTTLE RUNNING TOTAL (after doc ${salesDoc.id}) ───");
  //       print("│  FOC_BOTTLES        (this doc) : $focQty");
  //       print("│  M_FOC_BOTTLES      (this doc) : $marketingFocQty");
  //       print("│  focBottles RUNNING TOTAL      : $focBottles");
  //       print("│  RETURN_BOTTLES     (this doc) : $returnQty");
  //       print("│  salesReturnBottles RUNNING    : $salesReturnBottles");
  //       print("└──────────────────────────────────────────────────────");
  //
  //       /// Extra Approved FOC
  //       final extraFoc = (salesData['EXTRA_APPROVED_FOC_COUNT'] ?? 0) as int;
  //       totalFocDeduction += extraFoc;
  //
  //       // ═══════════════════════════════════════════════════════════
  //       // 🔍 FOC DEDUCTION RUNNING TOTAL DEBUG
  //       // ═══════════════════════════════════════════════════════════
  //       print("┌─── FOC DEDUCTION DEBUG (after doc ${salesDoc.id}) ──────────");
  //       print("│  EXTRA_APPROVED_FOC_COUNT (this doc) : $extraFoc");
  //       print("│  totalFocDeduction RUNNING TOTAL     : $totalFocDeduction");
  //       print("└──────────────────────────────────────────────────────");
  //
  //       /// PRODUCTS - AGREEMENT_TYPE calculation
  //       final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
  //       if (products != null) {
  //         print("Found ${products.length} product types in sales");
  //
  //         for (final productEntry in products.entries) {
  //           final productName = productEntry.key;
  //           final productData = productEntry.value as Map<String, dynamic>;
  //           final productId = (productData['PRODUCT_ID'] ?? '') as String;
  //           final quantity = (productData['QUANTITY'] ?? 0) as int;
  //           final focCount = (productData['FOC'] ?? 0) as int;
  //           final totalQty = quantity + focCount;
  //           final agreementType =
  //           (productData['AGREEMENT_TYPE'] ?? '') as String;
  //           final returnProductId =
  //           (productData['RETURN_PRODUCT_ID'] ?? '') as String;
  //
  //           if (productId.isNotEmpty) {
  //             String targetProductId = productId;
  //             print(
  //                 "Product: $productName, ID: $productId, Qty: $totalQty, Agreement: $agreementType");
  //
  //             if ((agreementType.toUpperCase() == 'RETURN' ||
  //                 agreementType.toUpperCase() == 'CANCEL') &&
  //                 returnProductId.isNotEmpty) {
  //               targetProductId = returnProductId;
  //             }
  //             switch (agreementType.toUpperCase()) {
  //               case 'NEW':
  //               case 'NIL':
  //               case 'EXTRA':
  //               // decrement
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) - totalQty;
  //                 print(
  //                     "$agreementType - Decremented $totalQty for $targetProductId");
  //                 break;
  //
  //               case 'CANCEL':
  //               case 'RETURN':
  //               // increment (return/cancel adds back to stock)
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) + totalQty;
  //                 print(
  //                     "$agreementType - Incremented $totalQty for $targetProductId");
  //                 break;
  //             }
  //           }
  //         }
  //       }
  //
  //       final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;
  //       if (couponData != null) {
  //         for (final couponEntry in couponData.entries) {
  //           final couponName = couponEntry.key;
  //           final couponInfo = couponEntry.value as Map<String, dynamic>;
  //           final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;
  //
  //           if (couponName.contains('J Coupon- 28+Cooler') ||
  //               couponName.contains('U Coupon Cooler - 11')) {
  //             const targetProductId = "1747819277742";
  //             salesProducts[targetProductId] =
  //                 (salesProducts[targetProductId] ?? 0) - couponQuantity;
  //             print("COUPON SALE - $couponName matched");
  //             print(
  //                 "Reduced $couponQuantity from stock of ProductID: $targetProductId");
  //           }
  //         }
  //       }
  //     }
  //
  //     ///FINAL STOCK CALCULATION: STOCK + SALES ADJUSTMENTS
  //     // FILLED bottles: decrement
  //     if (filledBottleId != null) {
  //       finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) - (salesFilledBottles + focBottles);
  //       print(
  //           "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} (after deducting $salesFilledBottles sales)");
  //     }
  //
  //     // EMPTY bottles: increment
  //     if (emptyBottleId != null) {
  //       print("════════════════ EMPTY BOTTLE CALCULATION ════════════════");
  //       int initialEmptyStock = finalStock[emptyBottleId] ?? 0;
  //       // ═══════════════════════════════════════════════════════════
  //       // 🔍 PRE-CALCULATION EMPTY BOTTLE FINAL DEBUG
  //       // ═══════════════════════════════════════════════════════════
  //       print("📌 ALL SALES DOCS PROCESSED — FINAL TOTALS:");
  //       print(
  //           "   salesReturnBottles (total RETURN_BOTTLES)   : $salesReturnBottles");
  //       print("   focBottles         (total FOC + M_FOC)      : $focBottles");
  //       print(
  //           "   totalFocDeduction  (EXTRA_APPROVED_FOC sum) : $totalFocDeduction");
  //       print(
  //           "   initialEmptyStock  (loaded-unloaded-sent)   : $initialEmptyStock");
  //       print(
  //           "   FORMULA: $initialEmptyStock + $salesReturnBottles - $totalFocDeduction");
  //       print(
  //           "   EXPECTED RESULT: ${initialEmptyStock + salesReturnBottles - totalFocDeduction}");
  //       finalStock[emptyBottleId] = (finalStock[emptyBottleId] ?? 0) +
  //           salesReturnBottles -
  //           totalFocDeduction;
  //       print(
  //           "1. Initial Stock (Loaded - Unloaded - Sent - Damage): $initialEmptyStock");
  //       print("2. Total Return Bottles from Sales (+): $salesReturnBottles");
  //
  //       print("4. Extra Approved FOC Deduction (-): $totalFocDeduction");
  //       print("----------------------------------------------------------");
  //       print(
  //           "FORMULA: $initialEmptyStock + $salesReturnBottles - $totalFocDeduction");
  //       print("FINAL EMPTY BOTTLE STOCK: ${finalStock[emptyBottleId]}");
  //       print("══════════════════════════════════════════════════════════");
  //       print(
  //           "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} (after adding $salesReturnBottles returns) $totalFocDeduction FOC REDUCTION");
  //     }
  //
  //     // PRODUCTS: AGREEMENT_TYPE based
  //     for (final entry in salesProducts.entries) {
  //       final productId = entry.key;
  //       final calculatedQuantity = entry.value;
  //       finalStock[productId] =
  //           (finalStock[productId] ?? 0) + calculatedQuantity;
  //       print(
  //           "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
  //     }
  //     print(
  //         "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");
  //
  //     // BATCH WRITE OPERATIONS
  //     final batch = FirebaseFirestore.instance.batch();
  //     final mainDocUpdate = <String, dynamic>{};
  //
  //     if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
  //       mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
  //       finalStock[filledBottleId];
  //     }
  //
  //     if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
  //       mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
  //       finalStock[emptyBottleId];
  //     }
  //
  //     if (mainDocUpdate.isNotEmpty) {
  //       batch.update(
  //           FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
  //           mainDocUpdate);
  //     }
  //
  //     // ─── PRODUCT SUBCOLLECTION QUERIES ───────────────────────────────────
  //     print("────────────────────────────────────────────────────────────────");
  //     print(
  //         "🔍 QUERYING PRODUCTS SUBCOLLECTION for ${finalStock.length} products");
  //     print("   Product IDs to update: ${finalStock.keys.toList()}");
  //
  //     final productIds = finalStock.keys.toList();
  //     final productQueries = <Future<QuerySnapshot>>[];
  //
  //     for (final productId in productIds) {
  //       productQueries.add(FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('PRODUCTS')
  //           .where('PRODUCT_ID', isEqualTo: productId)
  //           .get());
  //     }
  //
  //     if (productQueries.isNotEmpty) {
  //       final productResults = await Future.wait(productQueries);
  //       print("✅ Product queries complete");
  //
  //       for (int i = 0; i < productResults.length; i++) {
  //         final productQuery = productResults[i];
  //         final productId = productIds[i];
  //         final stockValue = finalStock[productId]!;
  //
  //         if (productQuery.docs.isNotEmpty) {
  //           batch.update(productQuery.docs.first.reference, {
  //             'STOCK': stockValue,
  //             'LAST_UPDATE': Timestamp.now(),
  //           });
  //         }
  //       }
  //     }
  //
  //     // ✅ NEW: SERVICE_RETURN processing
  //     final Map<String, int> serviceReturnProducts = {};
  //
  //     for (final serviceReturnDoc in serviceReturnSnapshot.docs) {
  //       final serviceReturnData =
  //       serviceReturnDoc.data() as Map<String, dynamic>;
  //       print("Processing service return document: ${serviceReturnDoc.id}");
  //
  //       final otherProducts =
  //       serviceReturnData['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final productData in otherProducts) {
  //           final productMap = productData as Map<String, dynamic>;
  //           final String productId = productMap['productId'] ?? '';
  //           final int quantity = productMap['quantity'] ?? 0;
  //
  //           if (productId.isNotEmpty) {
  //             serviceReturnProducts[productId] =
  //                 (serviceReturnProducts[productId] ?? 0) + quantity;
  //             print("SERVICE_RETURN - product: $productId, qty: $quantity");
  //           }
  //         }
  //       }
  //     }
  //     print(
  //         "Service return products processed: ${serviceReturnProducts.length}");
  //
  //     // ✅ NEW: SERVICE_RETURN final calculation
  //     for (final entry in serviceReturnProducts.entries) {
  //       final productId = entry.key;
  //       final returnQuantity = entry.value;
  //
  //       if (loadedStock.containsKey(productId)) {
  //         finalStock[productId] = (finalStock[productId] ?? 0) + returnQuantity;
  //         print(
  //             "SERVICE_RETURN (loaded exists): $productId → ${finalStock[productId]}");
  //       } else {
  //         finalStock[productId] = (finalStock[productId] ?? 0) + returnQuantity;
  //         print(
  //             "SERVICE_RETURN (not loaded): $productId → ${finalStock[productId]}");
  //       }
  //     }
  //
  //     // ✅ NEW: SERVICE_RETURN stock batch update
  //     if (serviceReturnProducts.isNotEmpty) {
  //       final serviceReturnProductIds = serviceReturnProducts.keys.toList();
  //       final serviceReturnQueries = <Future<QuerySnapshot>>[];
  //
  //       for (final productId in serviceReturnProductIds) {
  //         serviceReturnQueries.add(FirebaseFirestore.instance
  //             .collection('STOCKS')
  //             .doc(stockDocId)
  //             .collection('PRODUCTS')
  //             .where('PRODUCT_ID', isEqualTo: productId)
  //             .get());
  //       }
  //
  //       final serviceReturnResults = await Future.wait(serviceReturnQueries);
  //
  //       for (int i = 0; i < serviceReturnResults.length; i++) {
  //         final productQuery = serviceReturnResults[i];
  //         final productId = serviceReturnProductIds[i];
  //
  //         // final int stockValue = loadedStock.containsKey(productId)
  //         //     ? (finalStock[productId] ?? 0)
  //         //     : 0;
  //         final int stockValue = finalStock[productId] ?? 0;
  //         print("SERVICE_RETURN stock update: $productId → $stockValue");
  //
  //         if (productQuery.docs.isNotEmpty) {
  //           batch.update(productQuery.docs.first.reference, {
  //             'STOCK': stockValue,
  //             'LAST_UPDATE': Timestamp.now(),
  //           });
  //         }
  //       }
  //     }
  //     print("🔍 [DEBUG] About to commit — transferCancelled: $transferCancelled");
  //     if (transferCancelled) {
  //       print("🚫 [DEBUG] BLOCKED — transferCancelled is true, skipping commit");
  //       transferCancelled = false;
  //       return;
  //     }
  //     print("✅ [DEBUG] COMMIT PROCEEDING — transferCancelled is false");
  //     await batch.commit();
  //     if (transferCancelled) {
  //       print("🚫 [DEBUG] BLOCKED after commit — skipping decrement");
  //       transferCancelled = false;
  //       return;
  //     }
  //     if (from == "driver") {
  //       print(
  //           "  → calling decrementSenderStockDriver(senderDriverId: $senderDriverId, transferToRouteId: $transferToRouteId, routeNumber: $routeNumber, regionId: $regionId)");
  //
  //       await decrementSenderStockDriver(senderDriverId ?? '',
  //           transferToRouteId ?? '', routeNumber ?? '', regionId ?? '');
  //     } else if (from == "executive") {
  //       print(
  //           "  → calling decrementSenderStockExecutive(executiveId: $executiveId)");
  //
  //       await decrementSenderStockExecutive(executiveId ?? '');
  //     } else if (from == "region") {
  //       print("  → calling decrementSenderStockRegion(regionId: $regionId)");
  //
  //       await decrementSenderStockRegion(regionId ?? '');
  //     }
  //
  //     print("╔══════════════════════════════════════════════════════════════╗");
  //     print("║     incrementReceiverStockDriver COMPLETED SUCCESSFULLY      ║");
  //     print("╚══════════════════════════════════════════════════════════════╝");
  //     print("📊 FINAL STOCK SUMMARY:");
  //     finalStock.forEach((productId, stock) {
  //       print("   $productId → $stock");
  //     });
  //     isApprovingDriverApp = false;
  //     transferCancelled = false;
  //     print("✅ [DEBUG] incrementReceiverStockDriver SUCCESS — transferCancelled reset to false");
  //     notifyListeners();
  //
  //     print("Driver stock updated directly with LOADED - (UNLOADED + SENT).");
  //   } catch (e, stackTrace) {
  //     print("Error in updateDriverDirectStock: $e");
  //     print("╔══════════════════════════════════════════════════════════════╗");
  //     print("║     ❌ ERROR in incrementReceiverStockDriver                 ║");
  //     print("╚══════════════════════════════════════════════════════════════╝");
  //     print("Error: $e");
  //     print("StackTrace: $stackTrace");
  //   }
  // }
  //
  // Future<void> decrementSenderStockDriver(String senderDriverId,
  //     String transferToRouteId, String routeNumber, String regionId)
  // async {
  //   try {
  //     print(
  //         "decrementSenderStock called with senderDriverId: $senderDriverId, transferToRouteId: $transferToRouteId");
  //     final now = DateTime.now();
  //     final startDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     final stockDoc = await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .where('TYPE_ID', isEqualTo: senderDriverId)
  //         .get();
  //
  //     if (stockDoc.docs.isEmpty) {
  //       print("No STOCK document found for route $senderDriverId");
  //       return;
  //     }
  //
  //     final stockDocId = stockDoc.docs.first.id;
  //     final Map<String, int> loadedStock = {};
  //     final Map<String, int> unloadedStock = {};
  //     final Map<String, int> sentStock = {};
  //     final Map<String, int> damageStock = {};
  //     String? filledBottleId;
  //     String? emptyBottleId;
  //
  //     // ── SPLIT INTO TWO PARALLEL GROUPS TO AVOID TYPE CONFLICT ──────────
  //     // Group 1: Regular QuerySnapshot queries
  //     final List<Future<QuerySnapshot>> futures = [
  //       // [0] LOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TRANSFER_TO_ROUTE_ID', isEqualTo: senderDriverId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [1] UNLOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
  //           .where('TRANSFER_TO_ROUTE_ID', isEqualTo: senderDriverId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [2] SENT stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('ADDED_BY', isEqualTo: transferToRouteId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [3] DAMAGE stock query
  //       FirebaseFirestore.instance
  //           .collection('MARK_DAMAGE')
  //           .where('ROUTE_ID', arrayContains: senderDriverId)
  //           .where('ADDED_BY_TYPE', isEqualTo: "Driver")
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [4] SALES data query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
  //           .where('ROUTE_NUMBER', isEqualTo: routeNumber)
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //     ];
  //
  //     // Group 2: Aggregate query — separate future to avoid type conflict
  //     final Future<AggregateQuerySnapshot> focDeductionFuture =
  //         FirebaseFirestore.instance
  //             .collection('STOCKS')
  //             .doc(stockDocId)
  //             .collection('STOCK_TRANSFER')
  //             .where('REGION_ID', isEqualTo: regionId)
  //             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
  //             .where('IS_EXTRA_APPROVED_FOC_BILL', isEqualTo: 'YES')
  //             .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //             .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //             .aggregate(sum('EXTRA_APPROVED_FOC_COUNT'))
  //             .get();
  //
  //     // Execute both groups in parallel
  //     final results = await Future.wait(futures);
  //     final totalFocDeductionSnapshot = await focDeductionFuture;
  //
  //     final loadedSnapshot = results[0];
  //     final unloadedSnapshot = results[1];
  //     final sentSnapshot = results[2];
  //     final damageSnapshot = results[3];
  //     final salesSnapshot = results[4];
  //
  //     final int totalFocDeduction = totalFocDeductionSnapshot
  //             .getSum('EXTRA_APPROVED_FOC_COUNT')
  //             ?.toInt() ??
  //         0;
  //     print("totalFocDeduction (EXTRA_APPROVED_FOC_COUNT): $totalFocDeduction");
  //
  //     // ── LOADED STOCK PROCESSING ─────────────────────────────────────────
  //     for (final doc in loadedSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         loadedStock[currentFilledBottleId] =
  //             (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         loadedStock[currentEmptyBottleId] =
  //             (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             loadedStock[productId] = (loadedStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── UNLOADED STOCK PROCESSING ───────────────────────────────────────
  //     for (final doc in unloadedSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         unloadedStock[currentFilledBottleId] =
  //             (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         unloadedStock[currentEmptyBottleId] =
  //             (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             unloadedStock[productId] =
  //                 (unloadedStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── SENT STOCK PROCESSING ───────────────────────────────────────────
  //     for (final doc in sentSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         sentStock[currentFilledBottleId] =
  //             (sentStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         sentStock[currentEmptyBottleId] =
  //             (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             sentStock[productId] = (sentStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── DAMAGE STOCK PROCESSING ─────────────────────────────────────────
  //     int totalDamagedFilled = 0;
  //     int totalDamagedEmpty = 0;
  //     for (final damageDoc in damageSnapshot.docs) {
  //       final damageData = damageDoc.data() as Map<String, dynamic>;
  //       print("Processing damage document: ${damageDoc.id}");
  //       final damagedFilledQty =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedFilled += damagedFilledQty;
  //       final damagedEmptyQty =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedEmpty += damagedEmptyQty;
  //       print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");
  //       final damageFilledId =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       final damageEmptyId =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (damageFilledId.isNotEmpty && damagedFilledQty > 0) {
  //         damageStock[damageFilledId] =
  //             (damageStock[damageFilledId] ?? 0) + damagedFilledQty;
  //       }
  //       if (damageEmptyId.isNotEmpty && damagedEmptyQty > 0) {
  //         damageStock[damageEmptyId] =
  //             (damageStock[damageEmptyId] ?? 0) + damagedEmptyQty;
  //       }
  //     }
  //     print(
  //         "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");
  //
  //     // ── BASIC FINAL STOCK CALCULATION ───────────────────────────────────
  //     final Map<String, int> finalStock = {};
  //     final Set<String> allIds = {
  //       ...loadedStock.keys,
  //       ...unloadedStock.keys,
  //       ...sentStock.keys,
  //       ...damageStock.keys,
  //     };
  //     for (final productId in allIds) {
  //       final loaded = loadedStock[productId] ?? 0;
  //       final unloaded = unloadedStock[productId] ?? 0;
  //       final sent = sentStock[productId] ?? 0;
  //       final damaged = damageStock[productId] ?? 0;
  //       finalStock[productId] = loaded - (unloaded + sent + damaged);
  //     }
  //     print(
  //         "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");
  //
  //     // ── SALES DATA INTEGRATION ──────────────────────────────────────────
  //     print("Fetching sales data for stock calculation...");
  //     print("route number sale .........$routeNumber");
  //     print("doc id of stock.........$stockDocId");
  //     print("region id .........$regionId");
  //
  //     int salesFilledBottles = 0;
  //     int salesReturnBottles = 0;
  //     int focBottles = 0;
  //     final Map<String, int> salesProducts = {};
  //
  //     for (final salesDoc in salesSnapshot.docs) {
  //       final salesData = salesDoc.data() as Map<String, dynamic>;
  //       print("Processing sales document: ${salesDoc.id}");
  //
  //       final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       salesFilledBottles += filledQty;
  //       print("Sales filled bottles: $filledQty");
  //
  //       final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
  //       final marketingFocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
  //       focBottles += (focQty + marketingFocQty);
  //
  //       final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
  //       salesReturnBottles += returnQty;
  //       print("Sales return bottles: $returnQty");
  //
  //       final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
  //       if (products != null) {
  //         print("Found ${products.length} product types in sales");
  //         for (final productEntry in products.entries) {
  //           final productName = productEntry.key;
  //           final productData = productEntry.value as Map<String, dynamic>;
  //           final productId = (productData['PRODUCT_ID'] ?? '') as String;
  //           final quantity = (productData['QUANTITY'] ?? 0) as int;
  //           final focCount = (productData['FOC'] ?? 0) as int;
  //           final totalQty = quantity + focCount;
  //           final agreementType =
  //               (productData['AGREEMENT_TYPE'] ?? '') as String;
  //           final returnProductId =
  //               (productData['RETURN_PRODUCT_ID'] ?? '') as String;
  //
  //           if (productId.isNotEmpty) {
  //             String targetProductId = productId;
  //             print(
  //                 "Product: $productName, ID: $productId, Qty: $quantity, Agreement: $agreementType");
  //
  //             if ((agreementType.toUpperCase() == 'RETURN' ||
  //                     agreementType.toUpperCase() == 'CANCEL') &&
  //                 returnProductId.isNotEmpty) {
  //               targetProductId = returnProductId;
  //             }
  //             switch (agreementType.toUpperCase()) {
  //               case 'NEW':
  //               case 'NIL':
  //               case 'EXTRA':
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) - totalQty;
  //                 print(
  //                     "$agreementType - Decremented $quantity for $targetProductId");
  //                 break;
  //               case 'CANCEL':
  //               case 'RETURN':
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) + totalQty;
  //                 print(
  //                     "$agreementType - Incremented $quantity for $targetProductId");
  //                 break;
  //             }
  //           }
  //         }
  //       }
  //
  //       final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;
  //       if (couponData != null) {
  //         for (final couponEntry in couponData.entries) {
  //           final couponName = couponEntry.key;
  //           final couponInfo = couponEntry.value as Map<String, dynamic>;
  //           final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;
  //           if (couponName.contains('J Coupon- 28+Cooler') ||
  //               couponName.contains('U Coupon Cooler - 11')) {
  //             const targetProductId = "1747819277742";
  //             salesProducts[targetProductId] =
  //                 (salesProducts[targetProductId] ?? 0) - couponQuantity;
  //             print("COUPON SALE - $couponName matched");
  //             print(
  //                 "Reduced $couponQuantity from stock of ProductID: $targetProductId");
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── FINAL STOCK CALCULATION: STOCK + SALES ADJUSTMENTS ─────────────
  //     // FILLED bottles: decrement sales + foc
  //     if (filledBottleId != null) {
  //       finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) -
  //           (salesFilledBottles + focBottles);
  //       print(
  //           "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} (after deducting $salesFilledBottles sales + $focBottles foc)");
  //     }
  //
  //     // EMPTY bottles: increment returns, then deduct FOC approved count
  //     if (emptyBottleId != null) {
  //       finalStock[emptyBottleId] = (finalStock[emptyBottleId] ?? 0) +
  //           salesReturnBottles -
  //           totalFocDeduction;
  //       print(
  //           "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} "
  //           "(returns: $salesReturnBottles, foc deduction: $totalFocDeduction)");
  //     }
  //
  //     // PRODUCTS: AGREEMENT_TYPE based
  //     for (final entry in salesProducts.entries) {
  //       final productId = entry.key;
  //       final calculatedQuantity = entry.value;
  //       finalStock[productId] =
  //           (finalStock[productId] ?? 0) + calculatedQuantity;
  //       print(
  //           "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
  //     }
  //     print(
  //         "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");
  //
  //     // ── BATCH WRITE OPERATIONS ──────────────────────────────────────────
  //     final batch = FirebaseFirestore.instance.batch();
  //     final mainDocUpdate = <String, dynamic>{};
  //     if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
  //       mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[filledBottleId];
  //     }
  //     if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
  //       mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[emptyBottleId];
  //     }
  //     if (mainDocUpdate.isNotEmpty) {
  //       batch.update(
  //           FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
  //           mainDocUpdate);
  //     }
  //
  //     // Parallel Product Queries
  //     final productIds = finalStock.keys.toList();
  //     final productQueries = <Future<QuerySnapshot>>[];
  //     for (final productId in productIds) {
  //       productQueries.add(
  //         FirebaseFirestore.instance
  //             .collection('STOCKS')
  //             .doc(stockDocId)
  //             .collection('PRODUCTS')
  //             .where('PRODUCT_ID', isEqualTo: productId)
  //             .get(),
  //       );
  //     }
  //
  //     if (productQueries.isNotEmpty) {
  //       final productResults = await Future.wait(productQueries);
  //       for (int i = 0; i < productResults.length; i++) {
  //         final productQuery = productResults[i];
  //         final productId = productIds[i];
  //         final stockValue = finalStock[productId]!;
  //         if (productQuery.docs.isNotEmpty) {
  //           batch.update(productQuery.docs.first.reference, {
  //             'STOCK': stockValue,
  //             'LAST_UPDATE': Timestamp.now(),
  //           });
  //         }
  //       }
  //     }
  //
  //     await batch.commit();
  //     print("Sender stock calculated and updated successfully.");
  //   } catch (e) {
  //     print("Error in decrementSenderStock: $e");
  //   }
  // }
  //
  // Future<void> decrementSenderStockExecutive(String executiveId) async {
  //   try {
  //     print("decrementSenderStock called with, executiveId: $executiveId");
  //
  //     final now = DateTime.now();
  //     final startDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     final stockDoc = await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .where('TYPE_ID', isEqualTo: executiveId)
  //         .get();
  //
  //     if (stockDoc.docs.isEmpty) {
  //       print("No STOCK document found for executive $executiveId");
  //       return;
  //     }
  //
  //     final stockDocId = stockDoc.docs.first.id;
  //     final Map<String, int> loadedStock = {};
  //     final Map<String, int> unloadedStock = {};
  //     final Map<String, int> sentStock = {};
  //     final Map<String, int> damageStock = {};
  //     String? filledBottleId;
  //     String? emptyBottleId;
  //
  //     // ── GROUP 1: Regular QuerySnapshot queries ──────────────────────────
  //     final List<Future<QuerySnapshot>> futures = [
  //       // [0] LOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [1] UNLOADED stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
  //           .where('TRANSFER_TO_EXECUTIVE_ID', isEqualTo: executiveId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [2] SENT stock query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('ADDED_BY', isEqualTo: executiveId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [3] DAMAGE stock query
  //       FirebaseFirestore.instance
  //           .collection('MARK_DAMAGE')
  //           .where('ADDED_BY', isEqualTo: executiveId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //       // [4] SALES data query
  //       FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(stockDocId)
  //           .collection('STOCK_TRANSFER')
  //           .where('ADDED_BY_ID', isEqualTo: executiveId)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //     ];
  //
  //     // ── GROUP 2: Aggregate query — separate to avoid type conflict ───────
  //     final Future<AggregateQuerySnapshot> focDeductionFuture =
  //         FirebaseFirestore.instance
  //             .collection('STOCKS')
  //             .doc(stockDocId)
  //             .collection('STOCK_TRANSFER')
  //             .where('ADDED_BY_ID', isEqualTo: executiveId)
  //             .where('IS_EXTRA_APPROVED_FOC_BILL', isEqualTo: 'YES')
  //             .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //             .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //             .aggregate(sum('EXTRA_APPROVED_FOC_COUNT'))
  //             .get();
  //
  //     // ── Execute both groups in parallel ──────────────────────────────────
  //     final results = await Future.wait(futures);
  //     final totalFocDeductionSnapshot = await focDeductionFuture;
  //
  //     final loadedSnapshot = results[0];
  //     final unloadedSnapshot = results[1];
  //     final sentSnapshot = results[2];
  //     final damageSnapshot = results[3];
  //     final salesSnapshot = results[4];
  //
  //     final int totalFocDeduction = totalFocDeductionSnapshot
  //             .getSum('EXTRA_APPROVED_FOC_COUNT')
  //             ?.toInt() ??
  //         0;
  //     print("totalFocDeduction (EXTRA_APPROVED_FOC_COUNT): $totalFocDeduction");
  //
  //     // ── LOADED STOCK PROCESSING ─────────────────────────────────────────
  //     for (final doc in loadedSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         loadedStock[currentFilledBottleId] =
  //             (loadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         loadedStock[currentEmptyBottleId] =
  //             (loadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             loadedStock[productId] = (loadedStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── UNLOADED STOCK PROCESSING ───────────────────────────────────────
  //     for (final doc in unloadedSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         unloadedStock[currentFilledBottleId] =
  //             (unloadedStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         unloadedStock[currentEmptyBottleId] =
  //             (unloadedStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             unloadedStock[productId] =
  //                 (unloadedStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── SENT STOCK PROCESSING ───────────────────────────────────────────
  //     for (final doc in sentSnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentFilledBottleId =
  //           (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentFilledBottleId.isNotEmpty) {
  //         sentStock[currentFilledBottleId] =
  //             (sentStock[currentFilledBottleId] ?? 0) + filledQty;
  //         if (filledBottleId == null) filledBottleId = currentFilledBottleId;
  //       }
  //       final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       final currentEmptyBottleId =
  //           (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (currentEmptyBottleId.isNotEmpty) {
  //         sentStock[currentEmptyBottleId] =
  //             (sentStock[currentEmptyBottleId] ?? 0) + emptyQty;
  //         if (emptyBottleId == null) emptyBottleId = currentEmptyBottleId;
  //       }
  //       final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //       if (otherProducts != null) {
  //         for (final product in otherProducts) {
  //           final productMap = product as Map<String, dynamic>;
  //           final productId = (productMap['productId'] ?? '') as String;
  //           final quantity = (productMap['quantity'] ?? 0) as int;
  //           if (productId.isNotEmpty) {
  //             sentStock[productId] = (sentStock[productId] ?? 0) + quantity;
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── DAMAGE STOCK PROCESSING ─────────────────────────────────────────
  //     int totalDamagedFilled = 0;
  //     int totalDamagedEmpty = 0;
  //     for (final damageDoc in damageSnapshot.docs) {
  //       final damageData = damageDoc.data() as Map<String, dynamic>;
  //       print("Processing damage document: ${damageDoc.id}");
  //       final damagedFilledQty =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedFilled += damagedFilledQty;
  //       final damagedEmptyQty =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       totalDamagedEmpty += damagedEmptyQty;
  //       print("Damage - Filled: $damagedFilledQty, Empty: $damagedEmptyQty");
  //       // ✅ Renamed to avoid shadowing outer filledBottleId / emptyBottleId
  //       final damageFilledId =
  //           (damageData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       final damageEmptyId =
  //           (damageData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //       if (damageFilledId.isNotEmpty && damagedFilledQty > 0) {
  //         damageStock[damageFilledId] =
  //             (damageStock[damageFilledId] ?? 0) + damagedFilledQty;
  //       }
  //       if (damageEmptyId.isNotEmpty && damagedEmptyQty > 0) {
  //         damageStock[damageEmptyId] =
  //             (damageStock[damageEmptyId] ?? 0) + damagedEmptyQty;
  //       }
  //     }
  //     print(
  //         "Damage calculation complete - Total damaged filled: $totalDamagedFilled, Total damaged empty: $totalDamagedEmpty");
  //
  //     // ── BASIC FINAL STOCK CALCULATION ───────────────────────────────────
  //     final Map<String, int> finalStock = {};
  //     final Set<String> allIds = {
  //       ...loadedStock.keys,
  //       ...unloadedStock.keys,
  //       ...sentStock.keys,
  //       ...damageStock.keys,
  //     };
  //     for (final productId in allIds) {
  //       final loaded = loadedStock[productId] ?? 0;
  //       final unloaded = unloadedStock[productId] ?? 0;
  //       final sent = sentStock[productId] ?? 0;
  //       final damaged = damageStock[productId] ?? 0;
  //       finalStock[productId] = loaded - (unloaded + sent + damaged);
  //     }
  //     print(
  //         "Basic stock calculation complete - LOADED: ${loadedStock.length} items, UNLOADED: ${unloadedStock.length} items, SENT: ${sentStock.length} items");
  //
  //     // ── SALES DATA INTEGRATION ──────────────────────────────────────────
  //     print("Fetching sales data for stock calculation...");
  //     int salesFilledBottles = 0;
  //     int salesReturnBottles = 0;
  //     int focBottles = 0;
  //     int mfocBottles = 0;
  //     final Map<String, int> salesProducts = {};
  //
  //     for (final salesDoc in salesSnapshot.docs) {
  //       final salesData = salesDoc.data() as Map<String, dynamic>;
  //       print("Processing sales document: ${salesDoc.id}");
  //
  //       final filledQty = (salesData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //       salesFilledBottles += filledQty;
  //       print("Sales filled bottles: $filledQty");
  //
  //       final focQty = (salesData['FOC_BOTTLES'] ?? 0) as int;
  //       final mfocQty = (salesData['M_FOC_BOTTLES'] ?? 0) as int;
  //       focBottles += focQty;
  //       mfocBottles += mfocQty;
  //
  //       final returnQty = (salesData['RETURN_BOTTLES'] ?? 0) as int;
  //       salesReturnBottles += returnQty;
  //       print("Sales return bottles: $returnQty");
  //
  //       final products = salesData['PRODUCTS'] as Map<String, dynamic>?;
  //       if (products != null) {
  //         print("Found ${products.length} product types in sales");
  //         for (final productEntry in products.entries) {
  //           final productName = productEntry.key;
  //           final productData = productEntry.value as Map<String, dynamic>;
  //           final productId = (productData['PRODUCT_ID'] ?? '') as String;
  //           final quantity = (productData['QUANTITY'] ?? 0) as int;
  //           final focCount = (productData['FOC'] ?? 0) as int;
  //           final totalQty = quantity + focCount;
  //           final agreementType =
  //               (productData['AGREEMENT_TYPE'] ?? '') as String;
  //           final returnProductId =
  //               (productData['RETURN_PRODUCT_ID'] ?? '') as String;
  //
  //           if (productId.isNotEmpty) {
  //             String targetProductId = productId;
  //             print(
  //                 "Product: $productName, ID: $productId, Qty: $quantity, Agreement: $agreementType");
  //
  //             if ((agreementType.toUpperCase() == 'RETURN' ||
  //                     agreementType.toUpperCase() == 'CANCEL') &&
  //                 returnProductId.isNotEmpty) {
  //               targetProductId = returnProductId;
  //             }
  //             switch (agreementType.toUpperCase()) {
  //               case 'NEW':
  //               case 'NIL':
  //               case 'EXTRA':
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) - totalQty;
  //                 print(
  //                     "$agreementType - Decremented $totalQty for $targetProductId");
  //                 break;
  //               case 'CANCEL':
  //               case 'RETURN':
  //                 salesProducts[targetProductId] =
  //                     (salesProducts[targetProductId] ?? 0) + totalQty;
  //                 print(
  //                     "$agreementType - Incremented $totalQty for $targetProductId");
  //                 break;
  //             }
  //           }
  //         }
  //       }
  //
  //       final couponData = salesData['COUPON_DATA'] as Map<String, dynamic>?;
  //       if (couponData != null) {
  //         for (final couponEntry in couponData.entries) {
  //           final couponName = couponEntry.key;
  //           final couponInfo = couponEntry.value as Map<String, dynamic>;
  //           final couponQuantity = (couponInfo['QUANTITY'] ?? 0) as int;
  //           if (couponName.contains('28 Bottles + Cooler')) {
  //             const targetProductId = "1747819277742";
  //             salesProducts[targetProductId] =
  //                 (salesProducts[targetProductId] ?? 0) - couponQuantity;
  //             print("COUPON SALE - $couponName matched");
  //             print(
  //                 "Reduced $couponQuantity from stock of ProductID: $targetProductId");
  //           }
  //         }
  //       }
  //     }
  //
  //     // ── FINAL STOCK CALCULATION: STOCK + SALES ADJUSTMENTS ─────────────
  //     // FILLED bottles: decrement sales + foc + mfoc
  //     if (filledBottleId != null) {
  //       finalStock[filledBottleId] = (finalStock[filledBottleId] ?? 0) -
  //           (salesFilledBottles + focBottles + mfocBottles);
  //       print(
  //           "Final filled bottle stock for $filledBottleId: ${finalStock[filledBottleId]} "
  //           "(sales: $salesFilledBottles, foc: $focBottles, mfoc: $mfocBottles)");
  //     }
  //
  //     // EMPTY bottles: increment returns, then deduct FOC approved count
  //     if (emptyBottleId != null) {
  //       finalStock[emptyBottleId] = (finalStock[emptyBottleId] ?? 0) +
  //           salesReturnBottles -
  //           totalFocDeduction;
  //       print(
  //           "Final empty bottle stock for $emptyBottleId: ${finalStock[emptyBottleId]} "
  //           "(returns: $salesReturnBottles, foc deduction: $totalFocDeduction)");
  //     }
  //
  //     // PRODUCTS: AGREEMENT_TYPE based
  //     for (final entry in salesProducts.entries) {
  //       final productId = entry.key;
  //       final calculatedQuantity = entry.value;
  //       finalStock[productId] =
  //           (finalStock[productId] ?? 0) + calculatedQuantity;
  //       print(
  //           "Final stock for product $productId: ${finalStock[productId]} (adjustment: $calculatedQuantity)");
  //     }
  //     print(
  //         "Sales calculation complete - Filled bottles sold: $salesFilledBottles, Return bottles: $salesReturnBottles, Products processed: ${salesProducts.length}");
  //
  //     // ── BATCH WRITE OPERATIONS ──────────────────────────────────────────
  //     final batch = FirebaseFirestore.instance.batch();
  //     final mainDocUpdate = <String, dynamic>{};
  //     if (filledBottleId != null && finalStock.containsKey(filledBottleId)) {
  //       mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[filledBottleId];
  //     }
  //     if (emptyBottleId != null && finalStock.containsKey(emptyBottleId)) {
  //       mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] =
  //           finalStock[emptyBottleId];
  //     }
  //     if (mainDocUpdate.isNotEmpty) {
  //       batch.update(
  //           FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
  //           mainDocUpdate);
  //     }
  //
  //     // Parallel Product Queries
  //     final productIds = finalStock.keys.toList();
  //     final productQueries = <Future<QuerySnapshot>>[];
  //     for (final productId in productIds) {
  //       productQueries.add(
  //         FirebaseFirestore.instance
  //             .collection('STOCKS')
  //             .doc(stockDocId)
  //             .collection('PRODUCTS')
  //             .where('PRODUCT_ID', isEqualTo: productId)
  //             .get(),
  //       );
  //     }
  //
  //     if (productQueries.isNotEmpty) {
  //       final productResults = await Future.wait(productQueries);
  //       for (int i = 0; i < productResults.length; i++) {
  //         final productQuery = productResults[i];
  //         final productId = productIds[i];
  //         final stockValue = finalStock[productId]!;
  //         if (productQuery.docs.isNotEmpty) {
  //           batch.update(productQuery.docs.first.reference, {
  //             'STOCK': stockValue,
  //             'LAST_UPDATE': Timestamp.now(),
  //           });
  //         }
  //       }
  //     }
  //
  //     await batch.commit();
  //     print("Sender stock calculated and updated successfully.");
  //   } catch (e) {
  //     print("Error in decrementSenderStock: $e");
  //   }
  // }
  //
  // Future<void> decrementSenderStockRegion(String regionId) async {
  //   try {
  //     print("calculateRegionStock called with regionId: $regionId");
  //     final now = DateTime.now();
  //     final startDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endDate =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     // Stock Maps
  //     final Map<String, int> inventoryInStock = {};
  //     final Map<String, int> inventoryOutStock = {};
  //     final Map<String, int> sentStock = {};
  //     final Map<String, int> receivedStock = {};
  //     final Map<String, int> loadedStock = {};
  //     final Map<String, int> unloadedStock = {};
  //     final Map<String, int> damageStock = {};
  //
  //     String? filledBottleId;
  //     String? emptyBottleId;
  //
  //     // ------------------- FIRESTORE QUERIES PARALLEL -------------------
  //     final futures = await Future.wait([
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('INVENTORY_STATUS', isEqualTo: "Inventory In")
  //           .get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('INVENTORY_STATUS', isEqualTo: 'OUT')
  //           .get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TYPE', isEqualTo: 'wareHouse')
  //           .get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_TO_ID', isEqualTo: regionId)
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('TYPE', isEqualTo: 'wareHouse')
  //           .get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ADDED_BY_TYPE', whereIn: [
  //         "Store Operator",
  //         "Store Manager"
  //       ]).where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"]).get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //           .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('ADDED_BY_TYPE', whereIn: [
  //         "Store Operator",
  //         "Store Manager"
  //       ]).where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"]).get(),
  //       FirebaseFirestore.instance
  //           .collection('STOCK_TRANSFER')
  //           .where('REGION_ID', isEqualTo: regionId)
  //           .where('TRANSFER_TYPE', isEqualTo: 'DAMAGE')
  //           .get(),
  //     ]);
  //
  //     final inventoryInSnapshot = futures[0];
  //     final inventoryOutSnapshot = futures[1];
  //     final sentSnapshot = futures[2];
  //     final receivedSnapshot = futures[3];
  //     final loadedSnapshot = futures[4];
  //     final unloadedSnapshot = futures[5];
  //     final damageSnapshot = futures[6];
  //
  //     print("Damage Query Count: ${damageSnapshot.docs.length}");
  //     print("Damage Query regionId used: $regionId");
  //     for (final doc in damageSnapshot.docs) {
  //       print("Damage Doc ID: ${doc.id} | Data: ${doc.data()}");
  //     }
  //
  //     // ------------------- COMMON PROCESSOR -------------------
  //     void processStock(QuerySnapshot snapshot, Map<String, int> stockMap) {
  //       for (final doc in snapshot.docs) {
  //         final data = doc.data() as Map<String, dynamic>;
  //
  //         // Filled
  //         final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //         final filledId =
  //             (data['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //         if (filledId.isNotEmpty) {
  //           stockMap[filledId] = (stockMap[filledId] ?? 0) + filledQty;
  //           filledBottleId ??= filledId;
  //         }
  //
  //         // Empty
  //         final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
  //         final emptyId = (data['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? '') as String;
  //         if (emptyId.isNotEmpty) {
  //           stockMap[emptyId] = (stockMap[emptyId] ?? 0) + emptyQty;
  //           emptyBottleId ??= emptyId;
  //         }
  //
  //         // Other Products
  //         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
  //         if (otherProducts != null) {
  //           for (final product in otherProducts) {
  //             final p = product as Map<String, dynamic>;
  //             final productId = (p['productId'] ?? '') as String;
  //             final qty = (p['quantity'] ?? 0) as int;
  //             if (productId.isNotEmpty) {
  //               stockMap[productId] = (stockMap[productId] ?? 0) + qty;
  //             }
  //           }
  //         }
  //       }
  //     }
  //
  //     // Process all
  //     processStock(inventoryInSnapshot, inventoryInStock);
  //     print("--- Inventory In Stock Map: $inventoryInStock");
  //
  //     processStock(inventoryOutSnapshot, inventoryOutStock);
  //     print("--- Inventory Out Stock Map: $inventoryOutStock");
  //
  //     processStock(sentSnapshot, sentStock);
  //     print("--- Sent Stock Map: $sentStock");
  //
  //     processStock(receivedSnapshot, receivedStock);
  //     print("--- Received Stock Map: $receivedStock");
  //
  //     processStock(loadedSnapshot, loadedStock);
  //     print("--- Loaded Stock Map: $loadedStock");
  //
  //     processStock(unloadedSnapshot, unloadedStock);
  //     print("--- Unloaded Stock Map: $unloadedStock");
  //
  //     processStock(damageSnapshot, damageStock);
  //     print("--- Damage Stock Map: $damageStock");
  //
  //     if (damageStock.isEmpty) {
  //       print("⚠️ Damage Stock Map is EMPTY — no damage quantities processed");
  //     } else {
  //       print("✅ Damage Stock Map has ${damageStock.length} product(s)");
  //       damageStock.forEach((productId, qty) {
  //         print("   Damage Product ID: $productId | Quantity: $qty");
  //       });
  //     }
  //
  //     // ------------------- MAIN REGION STOCK DOC -------------------
  //     final mainRegionStockDoc = await FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .where('TYPE_ID', isEqualTo: regionId)
  //         .where('TYPE', isEqualTo: 'WAREHOUSE')
  //         .get();
  //
  //     if (mainRegionStockDoc.docs.isEmpty) {
  //       print("No main STOCK document found for region $regionId");
  //       return;
  //     }
  //
  //     final mainRegionStockDocId = mainRegionStockDoc.docs.first.id;
  //     final batch = FirebaseFirestore.instance.batch();
  //     final mainDocUpdate = <String, dynamic>{};
  //
  //     // ------------------- FINAL CALCULATION FILLED -------------------
  //     if (filledBottleId != null) {
  //       final invIn = inventoryInStock[filledBottleId] ?? 0;
  //       final invOut = inventoryOutStock[filledBottleId] ?? 0;
  //       final received = receivedStock[filledBottleId] ?? 0;
  //       final sent = sentStock[filledBottleId] ?? 0;
  //       final loaded = loadedStock[filledBottleId] ?? 0;
  //       final unloaded = unloadedStock[filledBottleId] ?? 0;
  //
  //       final newFilled =
  //           invIn + received + unloaded - (invOut + sent + loaded);
  //       mainDocUpdate['FILLED_FIVE_GALLON_BOTTLE_STOCK'] = newFilled;
  //
  //       print("Filled Stock Final: $newFilled");
  //     }
  //
  //     // ------------------- FINAL CALCULATION EMPTY -------------------
  //     if (emptyBottleId != null) {
  //       final invIn = inventoryInStock[emptyBottleId] ?? 0;
  //       final invOut = inventoryOutStock[emptyBottleId] ?? 0;
  //       final received = receivedStock[emptyBottleId] ?? 0;
  //       final sent = sentStock[emptyBottleId] ?? 0;
  //       final loaded = loadedStock[emptyBottleId] ?? 0;
  //       final unloaded = unloadedStock[emptyBottleId] ?? 0;
  //
  //       final newEmpty = invIn + received + unloaded - (invOut + sent + loaded);
  //       mainDocUpdate['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] = newEmpty;
  //
  //       print("Empty Stock Final: $newEmpty");
  //     }
  //
  //     mainDocUpdate['LAST_UPDATED'] = Timestamp.now();
  //
  //     if (mainDocUpdate.isNotEmpty) {
  //       batch.update(
  //           FirebaseFirestore.instance
  //               .collection('STOCKS')
  //               .doc(mainRegionStockDocId),
  //           mainDocUpdate);
  //     }
  //
  //     // ------------------- UPDATE OTHER PRODUCTS -------------------
  //     final productIds = <String>{
  //       ...inventoryInStock.keys,
  //       ...inventoryOutStock.keys,
  //       ...receivedStock.keys,
  //       ...sentStock.keys,
  //       ...loadedStock.keys,
  //       ...unloadedStock.keys,
  //       ...damageStock.keys,
  //     };
  //
  //     // for (final productId in productIds) {
  //     //   final productQuery = await FirebaseFirestore.instance
  //     //       .collection('STOCKS')
  //     //       .doc(mainRegionStockDocId)
  //     //       .collection('PRODUCTS')
  //     //       .where('PRODUCT_ID', isEqualTo: productId)
  //     //       .get();
  //
  //     //   final invIn = inventoryInStock[productId] ?? 0;
  //     //   if (productQuery.docs.isNotEmpty) {
  //     //     final invOut = inventoryOutStock[productId] ?? 0;
  //     //     final received = receivedStock[productId] ?? 0;
  //     //     final sent = sentStock[productId] ?? 0;
  //     //     final loaded = loadedStock[productId] ?? 0;
  //     //     final unloaded = unloadedStock[productId] ?? 0;
  //
  //     //     final damage = damageStock[productId] ?? 0;
  //
  //     //     final newStock =
  //     //         invIn + received + unloaded - (invOut + sent + loaded + damage);
  //
  //     //     batch.update(productQuery.docs.first.reference, {
  //     //       'STOCK': newStock,
  //     //       'LAST_UPDATE': Timestamp.now(),
  //     //     });
  //
  //     //     print("Product $productId Final Stock: $newStock");
  //     //   }
  //     // }
  //
  //     for (final productId in productIds) {
  //       final productQuery = await FirebaseFirestore.instance
  //           .collection('STOCKS')
  //           .doc(mainRegionStockDocId)
  //           .collection('PRODUCTS')
  //           .where('PRODUCT_ID', isEqualTo: productId)
  //           .get();
  //
  //       if (productQuery.docs.isNotEmpty) {
  //         final damage = damageStock[productId] ?? 0;
  //
  //         int newStock;
  //
  //         if (damage > 0) {
  //           final currentData =
  //               productQuery.docs.first.data() as Map<String, dynamic>;
  //           final currentStock = (currentData['STOCK'] ?? 0) as int;
  //           newStock = currentStock;
  //           print("Product $productId — damage product");
  //           print("   currentStock (from STOCKS): $currentStock");
  //           print("   damage qty: $damage");
  //           print("   keeping newStock: $newStock");
  //           print(
  //               "Product $productId — damage product | keeping currentStock: $currentStock");
  //         } else {
  //           final invIn = inventoryInStock[productId] ?? 0;
  //           final invOut = inventoryOutStock[productId] ?? 0;
  //           final received = receivedStock[productId] ?? 0;
  //           final sent = sentStock[productId] ?? 0;
  //           final loaded = loadedStock[productId] ?? 0;
  //           final unloaded = unloadedStock[productId] ?? 0;
  //           newStock = invIn + received + unloaded - (invOut + sent + loaded);
  //           print("Product $productId — normal calc | newStock: $newStock");
  //         }
  //
  //         batch.update(productQuery.docs.first.reference, {
  //           'STOCK': newStock,
  //           'LAST_UPDATE': Timestamp.now(),
  //         });
  //       }
  //     }
  //
  //     await batch.commit();
  //     print("Region stock calculated and updated successfully.");
  //   } catch (e, s) {
  //     print("Error in calculateRegionStock: $e");
  //     print(s);
  //   }
  // }

  Future<void> updateDriverApproval(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateDriverApproval',
    );
    try {
      isApprovingDriverApp = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', transferDocs.size);

      List<Future<void>> parallelOperations = [];

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;

        String transferTo = data["TRANSFER_TO"] ?? "";
        String addedByType = data["ADDED_BY_TYPE"] ?? "";

        if (transferTo == "Route" && addedByType == "Driver") {
          // Add parallel operations instead of sequential await
          parallelOperations.add(updateSenderDriverStock(data));
          parallelOperations.add(updateReceiverDriverStock(data));
        } else if (transferTo == "Route" && addedByType == "Sales Executive") {
          parallelOperations.add(updateSenderExecutiveStock(data));
          parallelOperations.add(updateReceiverDriverStock(data));
        }
      }

      // Execute all stock updates in parallel
      await Future.wait(parallelOperations);

      // Only after all updates, refresh pending transfers
      await getStockTransferPending();

      isApprovingDriverApp = false;
      notifyListeners();
    } catch (e) {
      print("Driver Approval error: $e");
      isApprovingDriverApp = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  Future<void> updateSenderDriverStock(
      Map<String, dynamic> transferData)
  async {
    try {
      String senderDriverId = transferData["ADDED_BY"] ?? "";
      String senderRegionId = transferData["REGION_ID"] ?? "";
      String routeNumber = transferData['ROUTE_NUMBER'] is List
          ? (transferData['ROUTE_NUMBER'] as List).first.toString()
          : transferData['ROUTE_NUMBER'].toString();

      if (senderDriverId.isEmpty || senderRegionId.isEmpty) {
        print("Sender driver ID or region ID is empty");
        return;
      }

      QuerySnapshot senderDriverStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("REGION_ID", isEqualTo: senderRegionId)
          .where("TYPE_NAME", isEqualTo: routeNumber)
          .get();

      if (senderDriverStock.docs.isNotEmpty) {
        String stockDocId = senderDriverStock.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<Future<void>> batchOperations = [];
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          // Main stock update
          batchOperations.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(stockDocId)
              .update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          }));

          // Filled bottles product update
          if (filledBottles > 0) {
            batchOperations.add(_updateSenderProductStock(
                stockDocId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                -filledBottles,
                "Filled bottles"));
          }

          // Empty bottles product update
          if (emptyBottles > 0) {
            batchOperations.add(_updateSenderProductStock(
                stockDocId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                -emptyBottles,
                "Empty bottles"));
          }
        }

        // Other products updates
        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"] ?? "";
          int quantity = product["quantity"] ?? 0;

          if (productId.isNotEmpty && quantity > 0) {
            batchOperations.add(_updateSenderOtherProductStock(
                stockDocId, productId, -quantity));
          }
        }

        // Execute all operations in parallel
        await Future.wait(batchOperations);
      } else {
        print("Sender driver stock document not found");
      }
    } catch (e) {
      print("Error updating sender driver stock: $e");
    }
  }

  Future<void> updateReceiverDriverStock(
      Map<String, dynamic> transferData)
  async {
    try {
      String receiverRouteNumber =
          transferData["TRANSFER_TO_ROUTE_NUMBER"] ?? "";
      String regionId = transferData["REGION_ID"] ?? "";

      if (receiverRouteNumber.isEmpty || regionId.isEmpty) {
        print("Receiver route number or region ID is empty");
        return;
      }

      QuerySnapshot receiverDriverStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_NAME", isEqualTo: receiverRouteNumber)
          .get();

      if (receiverDriverStock.docs.isNotEmpty) {
        String stockDocId = receiverDriverStock.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<Future<void>> batchOperations = [];
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          // Main stock update
          batchOperations.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(stockDocId)
              .update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          }));

          // Filled bottles product update
          if (filledBottles > 0) {
            batchOperations.add(_updateReceiverProductStock(
                stockDocId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                filledBottles,
                "Filled bottles"));
          }

          // Empty bottles product update
          if (emptyBottles > 0) {
            batchOperations.add(_updateReceiverProductStock(
                stockDocId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                emptyBottles,
                "Empty bottles"));
          }
        }

        // Other products updates
        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"] ?? "";
          int quantity = product["quantity"] ?? 0;

          if (productId.isNotEmpty && quantity > 0) {
            batchOperations.add(_updateReceiverOtherProductStock(
                stockDocId, productId, quantity));
          }
        }
        await Future.wait(batchOperations);
      } else {
        print(
            "Receiver driver stock document not found for route $receiverRouteNumber");
      }
    } catch (e) {
      print("Error updating receiver driver stock: $e");
    }
  }

  Future<void> _updateSenderProductStock(String stockDocId, String productName,
      String productCategory, int increment, String productType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateSenderProductStock',
    );
    try {
      String? productId =
          await getProductId(stockDocId, productName, productCategory);

      if (productId != null) {
        QuerySnapshot productQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();
        session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

        if (productQuery.docs.isNotEmpty) {
          await productQuery.docs.first.reference.update({
            "STOCK": FieldValue.increment(
                increment), // Sender decrement (negative value)
            "LAST_UPDATE": Timestamp.now()
          });
          session.trackUpdate('PRODUCTS', 'doc');
        }
      }
    } catch (e) {
      print("Sender product stock update error for $productType: $e");
    } finally {
      session.end();
    }
  }

//  receiver product stock updates (INCREMENT)
  Future<void> _updateReceiverProductStock(
      String stockDocId,
      String productName,
      String productCategory,
      int increment,
      String productType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateReceiverProductStock',
    );
    try {
      String? productId =
          await getProductId(stockDocId, productName, productCategory);

      if (productId != null) {
        QuerySnapshot productQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();
        session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

        if (productQuery.docs.isNotEmpty) {
          await productQuery.docs.first.reference.update({
            "STOCK": FieldValue.increment(
                increment), // Receiver increment (positive value)
            "LAST_UPDATE": Timestamp.now()
          });
          session.trackUpdate('PRODUCTS', 'doc');
        }
      }
    } catch (e) {
      print("Receiver product stock update error for $productType: $e");
    } finally {
      session.end();
    }
  }

//  sender other products stock updates (DECREMENT)
  Future<void> _updateSenderOtherProductStock(
      String stockDocId, String productId, int quantityIncrement) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateSenderOtherProductStock',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        await productQuery.docs.first.reference.update({
          "STOCK": FieldValue.increment(
              quantityIncrement), // Sender decrement (negative value)
          "LAST_UPDATE": Timestamp.now()
        });
        session.trackUpdate('PRODUCTS', 'doc');
      } else {
        print("Product $productId not found in sender driver stock");
      }
    } catch (e) {
      print("Sender other product stock update error: $e");
    } finally {
      session.end();
    }
  }

//  receiver other products stock updates (INCREMENT)
  Future<void> _updateReceiverOtherProductStock(
      String stockDocId, String productId, int quantityIncrement) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateReceiverOtherProductStock',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        await productQuery.docs.first.reference.update({
          "STOCK": FieldValue.increment(quantityIncrement),
          "LAST_UPDATE": Timestamp.now()
        });
        session.trackUpdate('PRODUCTS', 'doc');
      }
    } catch (e) {
      print("Receiver other product stock update error: $e");
    } finally {
      session.end();
    }
  }

  Future<void> updateSenderExecutiveStock(
      Map<String, dynamic> transferData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateSenderExecutiveStock',
    );
    try {
      String senderExecutiveId = transferData["ADDED_BY"] ?? "";
      String senderRegionId = transferData["REGION_ID"] ?? "";

      if (senderExecutiveId.isEmpty || senderRegionId.isEmpty) {
        return;
      }

      QuerySnapshot senderExecutiveStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("TYPE_ID", isEqualTo: senderExecutiveId)
          .where("REGION_ID", isEqualTo: senderRegionId)
          .get();
      session.trackRead('STOCKS', 'query', senderExecutiveStock.docs.length);

      if (senderExecutiveStock.docs.isNotEmpty) {
        String stockDocId = senderExecutiveStock.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        // Create batch operations list for parallel execution
        List<Future<void>> batchOperations = [];

        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          // Main stock update
          batchOperations.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(stockDocId)
              .update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(-emptyBottles),
            "LAST_UPDATED": Timestamp.now()
          }));
          session.trackUpdate('STOCKS', 'doc');

          // Filled bottles product update
          if (filledBottles > 0) {
            batchOperations.add(_updateExecutiveProductStock(
                stockDocId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                -filledBottles,
                "Filled bottles"));
          }

          // Empty bottles product update
          if (emptyBottles > 0) {
            batchOperations.add(_updateExecutiveProductStock(
                stockDocId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                -emptyBottles,
                "Empty bottles"));
          }
        }

        // Other products updates
        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"] ?? "";
          int quantity = product["quantity"] ?? 0;

          if (productId.isNotEmpty && quantity > 0) {
            batchOperations.add(_updateExecutiveOtherProductStock(
                stockDocId, productId, -quantity));
          }
        }

        // Execute all operations in parallel
        await Future.wait(batchOperations);
      } else {
        print("Sender executive stock document not found");
      }
    } catch (e) {
      print("Error updating sender executive stock: $e");
    } finally {
      session.end();
    }
  }

//  executive product stock updates (DECREMENT)
  Future<void> _updateExecutiveProductStock(
      String stockDocId,
      String productName,
      String productCategory,
      int increment,
      String productType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateExecutiveProductStock',
    );
    try {
      String? productId =
          await getProductId(stockDocId, productName, productCategory);

      if (productId != null) {
        QuerySnapshot productQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();
        session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

        if (productQuery.docs.isNotEmpty) {
          await productQuery.docs.first.reference.update({
            "STOCK": FieldValue.increment(
                increment), // Executive decrement (negative value)
            "LAST_UPDATE": Timestamp.now()
          });
          // print("Executive - $productType subcollection decremented by ${increment.abs()}");
          session.trackUpdate('PRODUCTS', 'doc');
        }
      }
    } catch (e) {
      print("Executive product stock update error for $productType: $e");
    } finally {
      session.end();
    }
  }

//  executive other products stock updates (DECREMENT)
  Future<void> _updateExecutiveOtherProductStock(
      String stockDocId, String productId, int quantityIncrement) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateExecutiveOtherProductStock',
    );
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();
      session.trackRead('PRODUCTS', 'query', productQuery.docs.length);

      if (productQuery.docs.isNotEmpty) {
        await productQuery.docs.first.reference.update({
          "STOCK": FieldValue.increment(
              quantityIncrement), // Executive decrement (negative value)
          "LAST_UPDATE": Timestamp.now()
        });
        session.trackUpdate('PRODUCTS', 'doc');
      } else {
        print("Product $productId not found in sender executive stock");
      }
    } catch (e) {
      print("Executive other product stock update error: $e");
    } finally {
      session.end();
    }
  }

  Future<void> cancelRouteTransfer(String transferId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'cancelRouteTransfer',
    );
    try {
      isCancellingDriverApp = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', transferDocs.size);

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (var doc in transferDocs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();

      // await getDriverPending();
      // await getDriverApproved();

      isCancellingDriverApp = false;
      notifyListeners();
    } catch (e) {
      print("Cancel driver transfer error: $e");
      isCancellingDriverApp = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

// Clear controllers
  void clearControllers() {
    loadingList.forEach((product) => product.controller.clear());
    unloadedList.forEach((product) => product.controller.clear());

    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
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

  //  function end .....

//.........................................................................................

  // For Pending stock data ...

  DateTime getFormattedDateTime(dynamic firestoreDate) {
    try {
      if (firestoreDate is DateTime) {
        return firestoreDate;
      } else if (firestoreDate is Timestamp) {
        return firestoreDate.toDate();
      } else if (firestoreDate is int) {
        return DateTime.fromMillisecondsSinceEpoch(firestoreDate);
      } else if (firestoreDate is String && firestoreDate.isNotEmpty) {
        try {
          return DateTime.parse(firestoreDate);
        } catch (_) {
          try {
            final parts = firestoreDate.split(' at ');
            if (parts.length == 2) {
              final datePart = parts[0];
              String timePart = parts[1];

              // Parse date
              final dateComponents = datePart.split(' ');
              final month = _getMonthNumber(dateComponents[0]);
              final day = int.parse(dateComponents[1].replaceAll(',', ''));
              final year = int.parse(dateComponents[2]);

              // Parse time
              final timeComponents = timePart.split(' ');
              final timePieces = timeComponents[0].split(':');
              int hour = int.parse(timePieces[0]);
              final minute = int.parse(timePieces[1]);
              final second = int.parse(timePieces[2]);

              // Adjust for AM/PM
              if (timeComponents[1] == 'PM' && hour < 12) {
                hour += 12;
              } else if (timeComponents[1] == 'AM' && hour == 12) {
                hour = 0;
              }

              return DateTime(year, month, day, hour, minute, second);
            }
          } catch (_) {
            print('Failed to parse date string: $firestoreDate');
          }
        }
      }

      return DateTime.now();
    } catch (e) {
      print('Error parsing date: $e');
      return DateTime.now();
    }
  }

// Helper function to convert month name to number
  int _getMonthNumber(String monthName) {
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
    return months[monthName] ?? 1;
  }

// Formatting functions to use in UI
  String formatDateForUI(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  String formatTimeForUI(DateTime date) {
    final hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return "$displayHour:$minute $period";
  }

  // get StockTransfer............

  List<StockTransferClass> loadedOnlyList = [];
  List<StockTransferClass> unloadedOnlyList = [];
  List<StockTransferClass> loadedAndUnloadedList = [];

  String? getStringValue(dynamic value) {
    if (value == null) return '';
    if (value is Timestamp) return value.toDate().toIso8601String();
    return value.toString();
  }

  // get penidng .......
  bool isFetching = false;

  StreamSubscription<QuerySnapshot>? stockTransferPendingSubscription;
  StreamSubscription<QuerySnapshot>? stockTransferPendingSubscription2;

  bool isProcessing = false;
  Set<String> processedTransferIds = <String>{};

  Future<void> getStockTransferPending({bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferPending',
    );
    try {
      print("Fetching pending stock transfers...");
      // if (!forceRefresh && stockTransferPendingSubscription != null && (loadedOnlyList.isNotEmpty || unloadedOnlyList.isNotEmpty || loadedAndUnloadedList.isNotEmpty)) {
      //   print("🚀 [DRIVER PENDING STREAM ACTIVE] Reusing active pending stream data immediately");
      //   notifyListeners();
      //   return;
      // }
      if (isProcessing) return;
      isProcessing = true;

      await stockTransferPendingSubscription?.cancel();
      await stockTransferPendingSubscription2?.cancel();

      SharedPreferences prefs = await SharedPreferences.getInstance();

      bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      if (!isLoggedIn) {
        isProcessing = false;
        return;
      }

      String? staffRegionId = prefs.getString('regionId') ?? prefs.getString('userRegionId') ?? prefs.getString('driverRegionId');
      String? staffRoute = prefs.getString('route') ?? prefs.getString('userRouteNumber') ?? prefs.getString('driverRoute');
      String? staffName = prefs.getString('userName') ?? prefs.getString('name') ?? 'Driver';
      String? jobRole = prefs.getString('job_role');
      String? userId = prefs.getString('userId') ?? prefs.getString('id');
      String routeString = '';
      print("--- PREFS DATA CHECK ---");
      print("Staff Name: '$staffName'");
      print("User ID: '$userId'");
      print("Job Role: '$jobRole'");
      print("Region ID: '$staffRegionId'");
      print("Staff Route: '$staffRoute'");
      print("------------------------");

      if (staffName == null || staffName.isEmpty) {
        isProcessing = false;
        return;
      }

      if (staffRegionId == null || staffRegionId.isEmpty) {
        print("No region ID found in SharedPreferences - RETURNING");
        isProcessing = false;
        return;
      }

      if (staffRoute == null || staffRoute.isEmpty) {
        print("No route found in SharedPreferences - RETURNING");
        isProcessing = false;
        return;
      }

      String routeNumber = staffRoute.trim();
      print("routeId...............$routeNumber");
      loadedOnlyList.clear();
      unloadedOnlyList.clear();
      loadedAndUnloadedList.clear();
      processedTransferIds.clear();

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      stockTransferPendingSubscription?.cancel();
      stockTransferPendingSubscription = db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('ADDED_BY_TYPE', whereIn: [
            "Driver",
            "Store Operator",
            "Store Manager",
            "Sales Executive"
          ])
          .where('REGION_ID', isEqualTo: staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .snapshots()
          .listen((QuerySnapshot allPendingSnapshot) {
            // Original filtering logic - no changes
            List<QueryDocumentSnapshot> filteredDocs = [];

            for (var doc in allPendingSnapshot.docs) {
              print("doc............... $doc");
              Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

              if (data == null) continue;

              String transferTo = data['TRANSFER_TO'] ?? '';
              String transferToRouteNumber =
                  data['TRANSFER_TO_ROUTE_NUMBER'] ?? '';

              if ((transferTo == "Sales Executive" || transferTo == "Route") &&
                  transferToRouteNumber == routeNumber) {
                filteredDocs.add(doc);
                print("Document matched and added to filtered list");
              }
            }

            Map<String, List<StockTransferClass>> groupedByTransferId = {};

            for (var doc in filteredDocs) {
              Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

              if (data == null || !data.containsKey('TRANSFER_ID')) {
                continue;
              }

              String transferId = data['TRANSFER_ID'];
              String transferType = data['TRANSFER_TYPE'] ?? '';

              Map<String, dynamic> otherProductsMap = {};
              if (data['OTHER_PRODUCTS'] != null) {
                if (data['OTHER_PRODUCTS'] is List) {
                  List<dynamic> productsList =
                      List<dynamic>.from(data['OTHER_PRODUCTS']);
                  for (int i = 0; i < productsList.length; i++) {
                    otherProductsMap[i.toString()] = productsList[i];
                  }
                } else if (data['OTHER_PRODUCTS'] is Map) {
                  otherProductsMap =
                      Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
                }
              }

              dynamic routeNumberData = data['ROUTE_NUMBER'];
              String routeNumberValue;

              if (routeNumberData is List && routeNumberData.isNotEmpty) {
                routeNumberValue = routeNumberData[0].toString();
              } else if (routeNumberData is String) {
                routeNumberValue = routeNumberData;
              } else {
                routeNumberValue = '';
              }
              dynamic routeIdData = data['ROUTE_ID'];
              String routeIdValue;

              if (routeIdData is List && routeIdData.isNotEmpty) {
                routeIdValue = routeIdData[0].toString();
              } else if (routeIdData is String) {
                routeIdValue = routeIdData;
              } else {
                routeIdValue = '';
              }

              StockTransferClass stockTransfer = StockTransferClass(
                transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
                transferToRouteId: data['TRANSFER_TO_ROUTE_ID'] ?? '',
                routeNumber: routeNumberValue,
                routeId: routeIdValue,
                regionName: data['REGION_NAME'] ?? '',
                regionId: data['REGION_ID'] ?? '',
                transferType: transferType,
                transferId: transferId,
                id: data['ID'] ?? '',
                fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
                emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
                otherProducts: otherProductsMap,
                addedBy: data['ADDED_BY'] ?? '',
                addedByType:
                    data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
                addedDate: getStringValue(data['ADDED_DATE']),
                transferTo: data['TRANSFER_TO'] ?? '',
                transferStatus: data['TRANSFER_STATUS'] ?? '',
                approvedDate: getStringValue(data['APPROVED_DATE']),
                approvedBy: data['APPROVED_BY'] ?? '',
                approvedUserType: data['APPROVED_USER_TYPE'] ??
                    data['APPROVED_USER TYPE'] ??
                    '',
                unloadedFiveGallonBottle:
                    data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
                unloadedEmptyFiveGallonBottle:
                    data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
                executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
              );

              if (!groupedByTransferId.containsKey(transferId)) {
                groupedByTransferId[transferId] = [];
              }
              groupedByTransferId[transferId]!.add(stockTransfer);
            }

            _processFirstQueryData(groupedByTransferId);
          });

      stockTransferPendingSubscription2?.cancel();
      stockTransferPendingSubscription2 = db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', whereIn: ["Route", "Sales Executive"])
          .where('ADDED_BY', isEqualTo: userId)
          .orderBy('ADDED_DATE', descending: true)
          .snapshots()
          .listen((QuerySnapshot salesExecutiveSnapshot) {
            List<QueryDocumentSnapshot> filteredDocs = [];

            for (var doc in salesExecutiveSnapshot.docs) {
              Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

              if (data == null) continue;

              filteredDocs.add(doc);
              print(
                  "Sales Executive Query - Document added: ${data['TRANSFER_ID']}");
            }

            Map<String, List<StockTransferClass>> groupedByTransferId = {};

            for (var doc in filteredDocs) {
              Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

              if (data == null || !data.containsKey('TRANSFER_ID')) {
                continue;
              }

              String transferId = data['TRANSFER_ID'];
              String transferType = data['TRANSFER_TYPE'] ?? '';

              Map<String, dynamic> otherProductsMap = {};
              if (data['OTHER_PRODUCTS'] != null) {
                if (data['OTHER_PRODUCTS'] is List) {
                  List<dynamic> productsList =
                      List<dynamic>.from(data['OTHER_PRODUCTS']);
                  for (int i = 0; i < productsList.length; i++) {
                    otherProductsMap[i.toString()] = productsList[i];
                  }
                } else if (data['OTHER_PRODUCTS'] is Map) {
                  otherProductsMap =
                      Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
                }
              }

              dynamic routeNumberData = data['ROUTE_NUMBER'];
              String routeNumberValue;

              if (routeNumberData is List && routeNumberData.isNotEmpty) {
                routeNumberValue = routeNumberData[0].toString();
              } else if (routeNumberData is String) {
                routeNumberValue = routeNumberData;
              } else {
                routeNumberValue = '';
              }

              StockTransferClass stockTransfer = StockTransferClass(
                transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
                routeNumber: routeNumberValue,
                regionName: data['REGION_NAME'] ?? '',
                regionId: data['REGION_ID'] ?? '',
                transferType: transferType,
                transferId: transferId,
                id: data['ID'] ?? '',
                fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
                emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
                otherProducts: otherProductsMap,
                addedBy: data['ADDED_BY'] ?? '',
                addedByType:
                    data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
                addedDate: getStringValue(data['ADDED_DATE']),
                transferTo: data['TRANSFER_TO'] ?? '',
                transferStatus: data['TRANSFER_STATUS'] ?? '',
                approvedDate: getStringValue(data['APPROVED_DATE']),
                approvedBy: data['APPROVED_BY'] ?? '',
                approvedUserType: data['APPROVED_USER_TYPE'] ??
                    data['APPROVED_USER TYPE'] ??
                    '',
                unloadedFiveGallonBottle:
                    data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
                unloadedEmptyFiveGallonBottle:
                    data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
                executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
              );

              if (!groupedByTransferId.containsKey(transferId)) {
                groupedByTransferId[transferId] = [];
              }
              groupedByTransferId[transferId]!.add(stockTransfer);
            }

            _processSecondQueryData(groupedByTransferId);
          });

      isProcessing = false;
      print("Listener setup completed successfully");
    } catch (e, stackTrace) {
      print("Error getting stock transfers for pending: $e");
      print("Stack trace: $stackTrace");
      isProcessing = false;
    }
    finally {
      session.end();
    }
  }

  void _processFirstQueryData(
      Map<String, List<StockTransferClass>> groupedByTransferId) {
    for (var transferId in groupedByTransferId.keys) {
      if (processedTransferIds.contains(transferId)) continue;

      var transferItems = groupedByTransferId[transferId]!;
      processedTransferIds.add(transferId);

      bool hasLoaded =
          transferItems.any((item) => item.transferType == "LOADED");
      bool hasUnloaded =
          transferItems.any((item) => item.transferType == "UNLOADED");

      if (hasLoaded && hasUnloaded) {
        loadedAndUnloadedList.addAll(transferItems);
      } else if (hasLoaded) {
        var loadedItems = transferItems
            .where((item) => item.transferType == "LOADED")
            .toList();
        loadedOnlyList.addAll(loadedItems);
      } else if (hasUnloaded) {
        var unloadedItems = transferItems
            .where((item) => item.transferType == "UNLOADED")
            .toList();
        unloadedOnlyList.addAll(unloadedItems);
      }
    }

    _sortAllLists();
    _updateFilteredLists();
  }

  void _processSecondQueryData(
      Map<String, List<StockTransferClass>> groupedByTransferId) {
    for (var transferId in groupedByTransferId.keys) {
      if (processedTransferIds.contains(transferId)) continue;

      var transferItems = groupedByTransferId[transferId]!;
      processedTransferIds.add(transferId);

      bool hasLoaded =
          transferItems.any((item) => item.transferType == "LOADED");
      bool hasUnloaded =
          transferItems.any((item) => item.transferType == "UNLOADED");

      if (hasLoaded && hasUnloaded) {
        loadedAndUnloadedList.addAll(transferItems);
      } else if (hasLoaded) {
        var loadedItems = transferItems
            .where((item) => item.transferType == "LOADED")
            .toList();
        loadedOnlyList.addAll(loadedItems);
      } else if (hasUnloaded) {
        var unloadedItems = transferItems
            .where((item) => item.transferType == "UNLOADED")
            .toList();
        unloadedOnlyList.addAll(unloadedItems);
      }
    }

    _sortAllLists();
    _updateFilteredLists();
  }

  void _sortAllLists() {
    loadedOnlyList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);

      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;

      return dateB.compareTo(dateA);
    });

    unloadedOnlyList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);

      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;

      return dateB.compareTo(dateA);
    });

    loadedAndUnloadedList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);

      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;

      return dateB.compareTo(dateA);
    });
  }

  DateTime? _parseAddedDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;

    try {
      return DateTime.parse(dateString);
    } catch (e) {
      try {
        int timestamp = int.parse(dateString);
        return DateTime.fromMillisecondsSinceEpoch(timestamp);
      } catch (e2) {
        print("Error parsing date: $dateString - $e2");
        return null;
      }
    }
  }

  void _updateFilteredLists() {
    filteredLoadedOnlyList = List.from(loadedOnlyList);
    filteredUnloadedOnlyList = List.from(unloadedOnlyList);
    filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);
    filteredLoadedOnlyList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);
      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;
      return dateB.compareTo(dateA);
    });

    filteredUnloadedOnlyList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);
      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;
      return dateB.compareTo(dateA);
    });

    filteredLoadedAndUnloadedList.sort((a, b) {
      DateTime? dateA = _parseAddedDate(a.addedDate);
      DateTime? dateB = _parseAddedDate(b.addedDate);
      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;
      return dateB.compareTo(dateA);
    });

    notifyListeners();
  }

  void cancelPendingSubscription() {
    stockTransferPendingSubscription?.cancel();
    stockTransferPendingSubscription2?.cancel();
    _notificationSubscription?.cancel();
    stockTransferPendingSubscription = null;
    stockTransferPendingSubscription2 = null;
    _notificationSubscription = null;
    isProcessing = false;
  }

  @override
  void dispose() {
    cancelPendingSubscription();
    super.dispose();
  }


  List<StockTransferClass> filteredLoadedOnlyList = [];
  List<StockTransferClass> filteredUnloadedOnlyList = [];
  List<StockTransferClass> filteredLoadedAndUnloadedList = [];

  List<StockTransferClass> filteredApprovedLoadedList = [];
  List<StockTransferClass> filteredApprovedUnloadedList = [];
  List<StockTransferClass> filteredApprovedLoadedAndUnloadedList = [];

// date filter using only APPROVED_DATE ..........

  Future<void> filterApprovedListsByDate(DateTime selectedDate) async {
    filteredApprovedLoadedList = [];
    filteredApprovedUnloadedList = [];
    filteredApprovedLoadedAndUnloadedList = [];

    DateTime startOfDay =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
    DateTime endOfDay = DateTime(
        selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59);

    for (var item in approvedLoadedList) {
      DateTime? itemDate = getDateFromItem(item);
      // print("LOADED Item ${item.id}: approvedDate: ${item.approvedDate}, parsed date: $itemDate");
    }

    filteredApprovedLoadedList = approvedLoadedList.where((item) {
      DateTime? itemDate = getDateFromItem(item);

      if (itemDate != null) {
        bool isInRange =
            itemDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
                itemDate.isBefore(endOfDay.add(const Duration(seconds: 1)));
        // print("Item ${item.id}: date $itemDate, in range: $isInRange");
        return isInRange;
      }
      return false;
    }).toList();

    filteredApprovedUnloadedList = approvedUnloadedList.where((item) {
      DateTime? itemDate = getDateFromItem(item);
      return itemDate != null &&
          itemDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
          itemDate.isBefore(endOfDay.add(const Duration(seconds: 1)));
    }).toList();

    filteredApprovedLoadedAndUnloadedList =
        approvedLoadedAndUnloadedList.where((item) {
      DateTime? itemDate = getDateFromItem(item);
      return itemDate != null &&
          itemDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
          itemDate.isBefore(endOfDay.add(const Duration(seconds: 1)));
    }).toList();

    await getStockTransferApproved(filterDate: selectedDate);
    notifyListeners();
  }

  DateTime? getDateFromItem(StockTransferClass item) {
    if (item.addedDate != null) {
      if (item.addedDate is Timestamp) {
        return (item.addedDate as Timestamp).toDate();
      } else if (item.addedDate is DateTime) {
        return item.addedDate as DateTime;
      } else if (item.addedDate is String &&
          (item.addedDate as String).isNotEmpty) {
        return parseDate(item.addedDate as String);
      }
    }

    if (item.approvedDate != null) {
      if (item.approvedDate is Timestamp) {
        return (item.approvedDate as Timestamp).toDate();
      } else if (item.approvedDate is DateTime) {
        return item.approvedDate as DateTime;
      } else if (item.approvedDate is String &&
          (item.approvedDate as String).isNotEmpty) {
        return parseApprovedDate(item.approvedDate as String);
      }
    }

    return null;
  }

  DateTime? parseDate(String dateString) {
    try {
      return parseApprovedDate(dateString);
    } catch (e) {
      print("Error parsing date: $e");
      return null;
    }
  }

  DateTime? parseApprovedDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;

    try {
      // Try parsing with the standard format
      // Format like: "April 9, 2025 at 12:49:06 PM UTC+5:30"
      RegExp dateRegex = RegExp(
          r"([A-Za-z]+)\s+(\d+),\s+(\d+)\s+at\s+(\d+):(\d+):(\d+)\s+([AP]M)\s+UTC([+-])(\d+):(\d+)");

      var match = dateRegex.firstMatch(dateString);
      if (match != null) {
        String month = match.group(1)!;
        int day = int.parse(match.group(2)!);
        int year = int.parse(match.group(3)!);
        int hour = int.parse(match.group(4)!);
        int minute = int.parse(match.group(5)!);
        int second = int.parse(match.group(6)!);
        String amPm = match.group(7)!;

        // Convert from 12-hour to 24-hour format
        if (amPm == "PM" && hour < 12) {
          hour += 12;
        } else if (amPm == "AM" && hour == 12) {
          hour = 0;
        }

        DateTime parsedDate =
            DateTime(year, getMonthNumber(month), day, hour, minute, second);

        return parsedDate;
      }
      try {
        int milliseconds = int.parse(dateString);
        DateTime parsedDate = DateTime.fromMillisecondsSinceEpoch(milliseconds);

        return parsedDate;
      } catch (e) {
        // Not a milliseconds format, continue to next format
      }

      // Try ISO 8601 format
      try {
        DateTime parsedDate = DateTime.parse(dateString);

        return parsedDate;
      } catch (e) {
        // Not ISO 8601 format, continue
      }

      print("Failed to parse date string with any format");
      return null;
    } catch (e) {
      print("Error parsing date: $e");
      return null;
    }
  }

  int getMonthNumber(String monthName) {
    const monthMap = {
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

    return monthMap[monthName] ?? 1;
  }

// search function ...

  String searchQuery = '';
  void searchStockTransfers(String query) {
    searchQuery = query.toLowerCase().trim();
    print("Search query: '$searchQuery'");

    if (currentTabIndex == 0) {
      if (searchQuery.isEmpty) {
        filteredLoadedOnlyList = List.from(loadedOnlyList);
        filteredUnloadedOnlyList = List.from(unloadedOnlyList);
        filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);
        notifyListeners();
        return;
      }

      bool isRouteSearch = false;
      if (searchQuery.contains(RegExp(r'[0-9]'))) {
        isRouteSearch = true;
      }

      filteredLoadedOnlyList = loadedOnlyList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = false;
        if (transfer.routeNumber != null) {
          String routeNum = transfer.routeNumber!.toLowerCase();
          matchesRouteNumber = routeNum.contains(searchQuery);
        }

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();

      filteredUnloadedOnlyList = unloadedOnlyList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber =
            (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();

      filteredLoadedAndUnloadedList = loadedAndUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber =
            (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();
    } else if (currentTabIndex == 1) {
      if (searchQuery.isEmpty) {
        filteredApprovedLoadedList = List.from(approvedLoadedList);
        filteredApprovedUnloadedList = List.from(approvedUnloadedList);
        filteredApprovedLoadedAndUnloadedList =
            List.from(approvedLoadedAndUnloadedList);
        notifyListeners();
        return;
      }

      bool isRouteSearch = false;
      if (searchQuery.contains(RegExp(r'[0-9]'))) {
        isRouteSearch = true;
      }

      filteredApprovedLoadedList = approvedLoadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = false;
        if (transfer.routeNumber != null) {
          String routeNum = transfer.routeNumber!.toLowerCase();
          matchesRouteNumber = routeNum.contains(searchQuery);
        }

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();

      filteredApprovedUnloadedList = approvedUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber =
            (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();

      filteredApprovedLoadedAndUnloadedList =
          approvedLoadedAndUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName =
            (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber =
            (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum =
              transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber =
              transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName ||
            matchesRouteNumber ||
            matchesTransferToRouteNumber;
      }).toList();
    }

    notifyListeners();
  }

  void initializeFilteredLists() {
    // Initialize pending filtered lists
    filteredLoadedOnlyList = List.from(loadedOnlyList);
    filteredUnloadedOnlyList = List.from(unloadedOnlyList);
    filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);

    filteredApprovedLoadedList = List.from(approvedLoadedList);
    filteredApprovedUnloadedList = List.from(approvedUnloadedList);
    filteredApprovedLoadedAndUnloadedList =
        List.from(approvedLoadedAndUnloadedList);
  }

  // Dropdown filtter for pending  ..................

  String currentSourceFilterForPending = "All";
  String getSourceEmptyMessageForPending(String sourceType) {
    if (sourceType == "Warehouse") {
      return "No warehouse items found";
    } else if (sourceType == "Route") {
      return "No route items found";
    } else {
      return "No items found";
    }
  }

  void filterStockTransfersBySource(String filterType) {
    String currentSearchQuery = searchQuery;

    filteredLoadedOnlyList = List.from(loadedOnlyList);
    filteredUnloadedOnlyList = List.from(unloadedOnlyList);
    filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);

    if (filterType == 'Warehouse') {
      filteredLoadedOnlyList = filteredLoadedOnlyList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();

      filteredLoadedAndUnloadedList =
          filteredLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();
    } else if (filterType == 'Route or Executive') {
      filteredLoadedOnlyList = filteredLoadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredLoadedAndUnloadedList =
          filteredLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();
    }

    if (currentSearchQuery.isNotEmpty) {
      searchStockTransfers(currentSearchQuery);
    }
    currentSourceFilterForPending = filterType;

    notifyListeners();
  }

  // Dropdown filtter for Approve  ..................

  String currentSourceFilterForApprove = "All";
  String getSourceEmptyMessageForApprove(String sourceType) {
    if (sourceType == "Warehouse") {
      return "No warehouse items found";
    } else if (sourceType == "Route or Executive") {
      return "No route items found";
    } else {
      return "No items found";
    }
  }

  void filterApprovedStockTransfersBySource(String filterType) {
    String currentSearchQuery = searchQuery;

    filteredApprovedLoadedList = List.from(approvedLoadedList);
    filteredApprovedUnloadedList = List.from(approvedUnloadedList);
    filteredApprovedLoadedAndUnloadedList =
        List.from(approvedLoadedAndUnloadedList);

    if (filterType == 'Warehouse') {
      filteredApprovedLoadedList = filteredApprovedLoadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();

      filteredApprovedUnloadedList =
          filteredApprovedUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();

      filteredApprovedLoadedAndUnloadedList =
          filteredApprovedLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" ||
            transfer.addedByType == "Store Manager";
      }).toList();
    } else if (filterType == "Route or Executive") {
      filteredApprovedLoadedList = filteredApprovedLoadedList.where((transfer) {
        return transfer.addedByType == "Driver" ||
            transfer.addedByType == "Sales Executive";
      }).toList();

      filteredApprovedUnloadedList =
          filteredApprovedUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver" ||
            transfer.addedByType == "Sales Executive";
      }).toList();

      filteredApprovedLoadedAndUnloadedList =
          filteredApprovedLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver" ||
            transfer.addedByType == "Sales Executive";
      }).toList();
    }

    if (currentSearchQuery.isNotEmpty) {
      searchStockTransfers(currentSearchQuery);
    }
    currentSourceFilterForApprove = filterType;
    notifyListeners();
  }

  // get Aprrove passing.............
  String getStringValueForApprove(dynamic value) {
    if (value == null) {
      return '';
    } else if (value is Timestamp) {
      // Convert Timestamp to String
      return value.toDate().toString();
    } else {
      return value.toString();
    }
  }

  String getStringValueForApproveDriver(dynamic value) {
    if (value == null) {
      return '';
    } else if (value is Timestamp) {
      DateTime dt = value.toDate();
      return dt.toIso8601String();
    } else if (value is DateTime) {
      return value.toIso8601String();
    } else {
      return value.toString();
    }
  }

  List<StockTransferClass> approvedLoadedList = [];
  List<StockTransferClass> approvedUnloadedList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];
  Future<void> getStockTransferApproved({DateTime? filterDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferApproved',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('regionId');

    try {
      if (currentStaffDetails == null ||
          currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      if (currentStaffDetails?.staffRoute == null ||
          currentStaffDetails!.staffRoute.isEmpty) {
        return;
      }

      String routeNumber = currentStaffDetails!.staffRoute[0].trim();
      DateTime selectedDay = filterDate ?? DateTime.now();
      String firstDate = "${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate = "${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot allApprovedSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_TYPE', whereIn: [
            "Store Manager",
            "Driver",
            "Store Operator",
            "Sales Executive"
          ])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('APPROVED_USER_TYPE', isEqualTo: "Driver")
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', allApprovedSnapshot.size);

      QuerySnapshot allApprovedSnapshot2 = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY', isEqualTo: currentStaffDetails?.staffId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', allApprovedSnapshot2.size);

      approvedLoadedList.clear();
      approvedUnloadedList.clear();
      approvedLoadedAndUnloadedList.clear();

      List<QueryDocumentSnapshot> allDocs = [];
      allDocs.addAll(allApprovedSnapshot.docs);
      allDocs.addAll(allApprovedSnapshot2.docs);

      Map<String, QueryDocumentSnapshot> uniqueDocs = {};
      for (var doc in allDocs) {
        uniqueDocs[doc.id] = doc;
      }

      List<QueryDocumentSnapshot> filteredDocs = uniqueDocs.values.toList();

      filteredDocs.sort((a, b) {
        DateTime? dateA;
        DateTime? dateB;
        try {
          if (a['ADDED_DATE'] is String) {
            dateA = DateTime.tryParse(a['ADDED_DATE']);
          } else if (a['ADDED_DATE'] is Timestamp) {
            dateA = (a['ADDED_DATE'] as Timestamp).toDate();
          }
        } catch (_) {}
        try {
          if (b['ADDED_DATE'] is String) {
            dateB = DateTime.tryParse(b['ADDED_DATE']);
          } else if (b['ADDED_DATE'] is Timestamp) {
            dateB = (b['ADDED_DATE'] as Timestamp).toDate();
          }
        } catch (_) {}

        if (dateA == null && dateB == null) return 0;
        if (dateA == null) return 1;
        if (dateB == null) return -1;
        return dateB.compareTo(dateA);
      });

      for (var doc in filteredDocs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;

        DateTime? actualAddedDate;
        try {
          if (data['ADDED_DATE'] is String) {
            actualAddedDate = DateTime.tryParse(data['ADDED_DATE']);
          } else if (data['ADDED_DATE'] is Timestamp) {
            actualAddedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else if (data['ADDED_DATE'] is DateTime) {
            actualAddedDate = data['ADDED_DATE'];
          }
        } catch (_) {}

        Map<String, dynamic> otherProductsMap = {};
        if (data['OTHER_PRODUCTS'] != null) {
          if (data['OTHER_PRODUCTS'] is List) {
            List<dynamic> productsList =
                List<dynamic>.from(data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap =
                Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
          }
        }

        StockTransferClass stockTransfer = StockTransferClass(
          transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          routeNumber: data['ROUTE_NUMBER'] is List
              ? (data['ROUTE_NUMBER'].isNotEmpty
                  ? data['ROUTE_NUMBER'][0].toString()
                  : '')
              : (data['ROUTE_NUMBER'] ?? ''),
          regionName: data['REGION_NAME'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          transferType: data['TRANSFER_TYPE'] ?? '',
          transferId: data['TRANSFER_ID'] ?? '',
          id: data['ID'] ?? '',
          fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedEmptyFiveGallonBottle:
              data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'] ?? '',
          addedByType: data['ADDED_BY_TYPE'] ?? '',
          addedDate: getStringValueForApproveDriver(actualAddedDate),
          approvedDate: getStringValueForApproveDriver(
              data['APPROVED_DATE'] is Timestamp
                  ? (data['APPROVED_DATE'] as Timestamp).toDate()
                  : data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'] ?? '',
          approvedUserType: data['APPROVED_USER_TYPE'] ?? '',
          transferTo: data['TRANSFER_TO'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? '',
          executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
          actualAddedDate: actualAddedDate,
        );

        if (stockTransfer.transferType == "LOADED") {
          approvedLoadedList.add(stockTransfer);
        } else if (stockTransfer.transferType == "UNLOADED") {
          approvedUnloadedList.add(stockTransfer);
        }

        approvedLoadedAndUnloadedList.add(stockTransfer);
      }

      approvedLoadedAndUnloadedList.sort((a, b) {
        DateTime? dateA =
            a.actualAddedDate ?? DateTime.tryParse(a.addedDate ?? '');
        DateTime? dateB =
            b.actualAddedDate ?? DateTime.tryParse(b.addedDate ?? '');
        if (dateA == null && dateB == null) return 0;
        if (dateA == null) return 1;
        if (dateB == null) return -1;
        return dateB.compareTo(dateA);
      });
      filteredApprovedLoadedList = List.from(approvedLoadedList);
      filteredApprovedUnloadedList = List.from(approvedUnloadedList);
      filteredApprovedLoadedAndUnloadedList =
          List.from(approvedLoadedAndUnloadedList);

      notifyListeners();
    } catch (e, st) {
      print("Error getting approved stock transfers: $e");
      print(st);
    }
    finally {
      session.end();
    }
  }

  List<StockTransferClass> rejectedLoadedList = [];
  List<StockTransferClass> rejectedUnloadedList = [];
  List<StockTransferClass> rejectedLoadedAndUnloadedList = [];
  List<StockTransferClass> filteredRejectedLoadedAndUnloadedList = [];
  List<StockTransferClass> filteredRejectedUnloadedList = [];
  List<StockTransferClass> filteredRejectedLoadedList = [];

  Future<void> getStockTransferRejected({DateTime? filterDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferRejected',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('regionId');

    try {
      if (currentStaffDetails == null ||
          currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      if (currentStaffDetails?.staffRoute == null ||
          currentStaffDetails!.staffRoute.isEmpty) {
        return;
      }

      String routeNumber = currentStaffDetails!.staffRoute[0].trim();
      DateTime selectedDay = filterDate ?? DateTime.now();
      String firstDate =
          "${selectedDay.year}-${selectedDay.month.toString().padLeft(2,'0')}-${selectedDay.day.toString().padLeft(2,'0')} 00:00:00";
      String endDate =
          "${selectedDay.year}-${selectedDay.month.toString().padLeft(2,'0')}-${selectedDay.day.toString().padLeft(2,'0')} 23:59:59";
      // Query for rejected transfers where current driver is receiver
      QuerySnapshot allRejectedSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Rejected')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_TYPE', whereIn: [
            "Store Manager",
            "Driver",
            "Store Operator",
            "Sales Executive"
          ])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REJECTED_USER_TYPE', isEqualTo: "Driver")
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', allRejectedSnapshot.size);

      // Query for rejected transfers added by this driver
      QuerySnapshot allRejectedSnapshot2 = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Rejected')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY', isEqualTo: currentStaffDetails?.staffId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', allRejectedSnapshot2.size);

      rejectedLoadedList.clear();
      rejectedUnloadedList.clear();
      rejectedLoadedAndUnloadedList.clear();

      List<QueryDocumentSnapshot> allDocs = [];
      allDocs.addAll(allRejectedSnapshot.docs);
      allDocs.addAll(allRejectedSnapshot2.docs);

      // Deduplicate by document ID
      Map<String, QueryDocumentSnapshot> uniqueDocs = {};
      for (var doc in allDocs) {
        uniqueDocs[doc.id] = doc;
      }

      List<QueryDocumentSnapshot> filteredDocs = uniqueDocs.values.toList();

      // Sort by ADDED_DATE descending
      filteredDocs.sort((a, b) {
        DateTime? dateA;
        DateTime? dateB;
        try {
          if (a['ADDED_DATE'] is String) {
            dateA = DateTime.tryParse(a['ADDED_DATE']);
          } else if (a['ADDED_DATE'] is Timestamp) {
            dateA = (a['ADDED_DATE'] as Timestamp).toDate();
          }
        } catch (_) {}
        try {
          if (b['ADDED_DATE'] is String) {
            dateB = DateTime.tryParse(b['ADDED_DATE']);
          } else if (b['ADDED_DATE'] is Timestamp) {
            dateB = (b['ADDED_DATE'] as Timestamp).toDate();
          }
        } catch (_) {}

        if (dateA == null && dateB == null) return 0;
        if (dateA == null) return 1;
        if (dateB == null) return -1;
        return dateB.compareTo(dateA);
      });

      // Convert each document into StockTransferClass
      for (var doc in filteredDocs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;
        if (data == null) continue;

        DateTime? actualAddedDate;
        try {
          if (data['ADDED_DATE'] is String) {
            actualAddedDate = DateTime.tryParse(data['ADDED_DATE']);
          } else if (data['ADDED_DATE'] is Timestamp) {
            actualAddedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else if (data['ADDED_DATE'] is DateTime) {
            actualAddedDate = data['ADDED_DATE'];
          }
        } catch (_) {}

        Map<String, dynamic> otherProductsMap = {};
        if (data['OTHER_PRODUCTS'] != null) {
          if (data['OTHER_PRODUCTS'] is List) {
            List<dynamic> productsList =
                List<dynamic>.from(data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap =
                Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
          }
        }

        StockTransferClass stockTransfer = StockTransferClass(
          transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          routeNumber: data['ROUTE_NUMBER'] is List
              ? (data['ROUTE_NUMBER'].isNotEmpty
                  ? data['ROUTE_NUMBER'][0].toString()
                  : '')
              : (data['ROUTE_NUMBER'] ?? ''),
          regionName: data['REGION_NAME'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          transferType: data['TRANSFER_TYPE'] ?? '',
          transferId: data['TRANSFER_ID'] ?? '',
          id: data['ID'] ?? '',
          fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedEmptyFiveGallonBottle:
              data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'] ?? '',
          addedByType: data['ADDED_BY_TYPE'] ?? '',
          addedDate: getStringValueForApproveDriver(actualAddedDate),
          approvedDate: getStringValueForApproveDriver(
              data['REJECTED_DATE'] is Timestamp
                  ? (data['REJECTED_DATE'] as Timestamp).toDate()
                  : data['REJECTED_DATE']),
          approvedBy: data['REJECTED_BY'] ?? '',
          approvedUserType: data['REJECTED_USER_TYPE'] ?? '',
          transferTo: data['TRANSFER_TO'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? '',
          executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
          actualAddedDate: actualAddedDate,
        );

        if (stockTransfer.transferType == "LOADED") {
          rejectedLoadedList.add(stockTransfer);
        } else if (stockTransfer.transferType == "UNLOADED") {
          rejectedUnloadedList.add(stockTransfer);
        }

        rejectedLoadedAndUnloadedList.add(stockTransfer);
      }

      // Sort final combined list by newest first
      rejectedLoadedAndUnloadedList.sort((a, b) {
        DateTime? dateA =
            a.actualAddedDate ?? DateTime.tryParse(a.addedDate ?? '');
        DateTime? dateB =
            b.actualAddedDate ?? DateTime.tryParse(b.addedDate ?? '');
        if (dateA == null && dateB == null) return 0;
        if (dateA == null) return 1;
        if (dateB == null) return -1;
        return dateB.compareTo(dateA);
      });

      filteredRejectedLoadedList = List.from(rejectedLoadedList);
      filteredRejectedUnloadedList = List.from(rejectedUnloadedList);
      filteredRejectedLoadedAndUnloadedList =
          List.from(rejectedLoadedAndUnloadedList);

      notifyListeners();
    } catch (e, st) {
      print("Error getting rejected stock transfers: $e");
      print(st);
    }
    finally {
      session.end();
    }
  }



  Map<String, bool> approvingItems = {};
  bool isItemBeingApproved(String itemId) {
    return approvingItems[itemId] == true;
  }

  Map<String, bool> _itemLoadingStatus = {};
  bool isItemLoading(String itemId) {
    return _itemLoadingStatus[itemId] ?? false;
  }

  void setItemLoading(String itemId, bool isLoading) {
    _itemLoadingStatus[itemId] = isLoading;
    notifyListeners();
  }

  // Future approveTransfer(StockTransferClass item) async {
  //   try {
  //     print(
  //         "STOCKS staringgggggggggggggggggggggggggg errrroprororo: ${item.transferId}");
  //     setItemLoading(item.id ?? '', true);
  //     approvingItems[item.transferId ?? ''] = true;
  //     notifyListeners();
  //
  //     String approvedBy = currentStaffDetails?.staffId?.isNotEmpty == true
  //         ? currentStaffDetails!.staffId
  //         : currentStaffDetails?.staffId ?? "Staff";
  //
  //     var querySnapshot;
  //     var querySnapshotString = await db
  //         .collection("STOCK_TRANSFER")
  //         .where('TRANSFER_ID', isEqualTo: item.transferId)
  //         .where('TRANSFER_TO_ROUTE_NUMBER',
  //             isEqualTo: item.transferToRouteNumber)
  //         .get();
  //
  //     if (querySnapshotString.docs.isEmpty) {
  //       var querySnapshotArray = await db
  //           .collection("STOCK_TRANSFER")
  //           .where('TRANSFER_ID', isEqualTo: item.transferId)
  //           .where('TRANSFER_TO_ROUTE_NUMBER',
  //               arrayContains: item.transferToRouteNumber)
  //           .get();
  //       querySnapshot = querySnapshotArray;
  //     } else {
  //       querySnapshot = querySnapshotString;
  //     }
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       for (var doc in querySnapshot.docs) {
  //         await db.collection("STOCK_TRANSFER").doc(doc.id).set({
  //           'APPROVED_BY': approvedBy,
  //           'APPROVED_DATE': DateTime.now(),
  //           'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
  //           'TRANSFER_STATUS': "Approved"
  //         }, SetOptions(merge: true));
  //       }
  //
  //       await updateStocksSubcollection(item, approvedBy);
  //       item.transferStatus = "Approved";
  //
  //       loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
  //       unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
  //       loadedAndUnloadedList
  //           .removeWhere((e) => e.transferId == item.transferId);
  //
  //       notifyListeners();
  //     }
  //   } catch (e) {
  //     print("Error in approveTransfer: $e");
  //   } finally {
  //     setItemLoading(item.id ?? '', false);
  //     approvingItems[item.transferId ?? ''] = false;
  //     notifyListeners();
  //   }
  // }
  void applyApprovedLocalState(StockTransferClass item) {
    item.transferStatus = "Approved";

    loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
    unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
    loadedAndUnloadedList.removeWhere((e) => e.transferId == item.transferId);

    notifyListeners();
  }
  Future ErorrTransfer(StockTransferClass item) async {
    try {
      print(
          "STOCKS staringgggggggggggggggggggggggggg errrroprororo: ${item.transferId}");
      setItemLoading(item.id ?? '', true);
      approvingItems[item.transferId ?? ''] = true;
      notifyListeners();

      String approvedBy = currentStaffDetails?.staffId?.isNotEmpty == true
          ? currentStaffDetails!.staffId
          : currentStaffDetails?.staffId ?? "Staff";

      var querySnapshot;
      var querySnapshotString = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_ID', isEqualTo: item.transferId)
          .where('TRANSFER_TO_ROUTE_NUMBER',
              isEqualTo: item.transferToRouteNumber)
          .get();

      if (querySnapshotString.docs.isEmpty) {
        var querySnapshotArray = await db
            .collection("STOCK_TRANSFER")
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .where('TRANSFER_TO_ROUTE_NUMBER',
                arrayContains: item.transferToRouteNumber)
            .get();
        querySnapshot = querySnapshotArray;
      } else {
        querySnapshot = querySnapshotString;
      }

      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          await db.collection("STOCK_TRANSFER").doc(doc.id).set({
            'APPROVED_BY': approvedBy,
            'APPROVED_DATE': DateTime.now(),
            'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
            'TRANSFER_STATUS': "Pending",
          }, SetOptions(merge: true));
        }
        await Future.wait([
          _updateReceiverStock(item),
          _updateSenderStock(item),
          _updateAddedByStock(item),
        ]);
        item.transferStatus = "Pending";
        await getStockTransferPending();
        notifyListeners();
      }
    } catch (e) {
      print("Error in approveTransfer: $e");
    } finally {
      setItemLoading(item.id ?? '', false);
      approvingItems[item.transferId ?? ''] = false;
      notifyListeners();
    }
  }
  Future<void> _updateReceiverStock(StockTransferClass item) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateReceiverStock',
    );
    final receiverStockDoc = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: item.transferToRouteId)
        .get();
        session.trackRead('STOCKS', 'query', receiverStockDoc.size);
    if (receiverStockDoc.docs.isNotEmpty) {
      final receiverTransferQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(receiverStockDoc.docs.first.id)
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: item.transferId)
          .get();
          session.trackRead('STOCKS', 'query', receiverTransferQuery.size);
      for (var doc in receiverTransferQuery.docs) {
        await doc.reference.set({'TRANSFER_STATUS': "Pending"}, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');
      }
    }
    session.end();
  }

  Future<void> _updateSenderStock(StockTransferClass item) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateSenderStock',
    );
    if (item.routeId == item.transferToRouteId) return;
    final senderStockDoc = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: item.routeId)
        .get();
        session.trackRead('STOCKS', 'query', senderStockDoc.size);
    if (senderStockDoc.docs.isNotEmpty) {
      final senderTransferQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(senderStockDoc.docs.first.id)
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: item.transferId)
          .get();
          session.trackRead('STOCKS', 'query', senderTransferQuery.size);
      for (var doc in senderTransferQuery.docs) {
        await doc.reference.set({'TRANSFER_STATUS': "Pending"}, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');
      }
    }
    session.end();
  }

  Future<void> _updateAddedByStock(StockTransferClass item) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_updateAddedByStock',
    );
    final addedByStockDoc = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: item.addedBy)
        .get();
        session.trackRead('STOCKS', 'query', addedByStockDoc.size);
    if (addedByStockDoc.docs.isNotEmpty) {
      final addedByTransferQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(addedByStockDoc.docs.first.id)
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_ID', isEqualTo: item.transferId)
          .get();
          session.trackRead('STOCKS', 'query', addedByTransferQuery.size);
      for (var doc in addedByTransferQuery.docs) {
        await doc.reference.set({'TRANSFER_STATUS': "Pending"}, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');
      }
    }
    session.end();
  }
  bool isRejected = false;
  Future rejectTransfer(StockTransferClass item) async {
    isRejected = true;
    final session = FirestoreLogger.I.startSession(
      functionName: 'rejectTransfer',
    );
  try {
    notifyListeners();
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

    String addedDate =
        "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2,'0')}-"
        "${uaeDate.day.toString().padLeft(2,'0')} "
        "${uaeDate.hour.toString().padLeft(2,'0')}:"
        "${uaeDate.minute.toString().padLeft(2,'0')}:"
        "${uaeDate.second.toString().padLeft(2,'0')}";
    String rejectedBy = currentStaffDetails?.staffId?.isNotEmpty == true
        ? currentStaffDetails!.staffId
        : currentStaffDetails?.staffId ?? "Staff";

    String rejectedByName = currentStaffDetails?.staffId?.isNotEmpty == true
        ? currentStaffDetails!.staffName
        : currentStaffDetails?.staffName ?? "Staff";


    bool isLoadedAndUnloaded = loadedAndUnloadedList
        .any((e) => e.transferId == item.transferId);

    if (isLoadedAndUnloaded) {

      List<StockTransferClass> relatedItems = loadedAndUnloadedList
          .where((e) => e.transferId == item.transferId)
          .toList();


      for (var relatedItem in relatedItems) {
        await db.collection("STOCK_TRANSFER").doc(relatedItem.id).set({
          'REJECTED_BY_ID': rejectedBy,
          'REJECTED_BY_NAME': rejectedByName,
          'REJECTED_DATE': addedDate,
          'REJECTED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
          'TRANSFER_STATUS': "Rejected"
        }, SetOptions(merge: true));
        session.trackWrite('STOCK_TRANSFER', 'doc');

        await db
            .collection("STOCKS")
            .doc(relatedItem.transferToRouteId)
            .collection("STOCK_TRANSFER")
            .doc(relatedItem.id)
            .set({
          'REJECTED_BY_ID': rejectedBy,
          'REJECTED_BY_NAME': rejectedByName,
          'REJECTED_DATE': addedDate,
          'REJECTED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
          'TRANSFER_STATUS': "Rejected"
        }, SetOptions(merge: true));
        session.trackWrite('STOCK_TRANSFER', 'doc');
      }
    } else {

      await db.collection("STOCK_TRANSFER").doc(item.id).set({
        'REJECTED_BY_ID': rejectedBy,
        'REJECTED_BY_NAME': rejectedByName,
        'REJECTED_DATE': addedDate,
        'REJECTED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
        'TRANSFER_STATUS': "Rejected"
      }, SetOptions(merge: true));
      session.trackWrite('STOCK_TRANSFER', 'doc');

      await db
          .collection("STOCKS")
          .doc(item.transferToRouteId)
          .collection("STOCK_TRANSFER")
          .doc(item.id)
          .set({
        'REJECTED_BY_ID': rejectedBy,
        'REJECTED_BY_NAME': rejectedByName,
        'REJECTED_DATE': addedDate,
        'REJECTED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
        'TRANSFER_STATUS': "Rejected"
      }, SetOptions(merge: true));
      session.trackWrite('STOCK_TRANSFER', 'doc');
    }

    item.transferStatus = "Rejected";

    loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
    unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
    loadedAndUnloadedList.removeWhere((e) => e.transferId == item.transferId);

    await getStockTransferPending();
    await getStockTransferRejected();
    isRejected = false;
    notifyListeners();
  } finally {
    session.end();
  }
  }

  Future<void> updateStocksSubcollection(
      StockTransferClass item, String approvedBy) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateStocksSubcollection',
    );
    try {
      // ===== Receiver STOCK update =====
      final receiverStockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: item.transferToRouteId)
          .get();

      if (receiverStockDoc.docs.isNotEmpty) {
        final receiverStockDocId = receiverStockDoc.docs.first.id;

        final receiverTransferQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(receiverStockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .get();
        session.trackRead('STOCKS', 'query', receiverTransferQuery.docs.length);

        for (var doc in receiverTransferQuery.docs) {
          await doc.reference.set({
            'APPROVED_BY': approvedBy,
            'APPROVED_DATE': DateTime.now(),
            'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
            'TRANSFER_STATUS': "Approved",
          }, SetOptions(merge: true));
          session.trackWrite('STOCKS', 'doc');
        }
      }

      // ===== Sender STOCK update =====
      if (item.routeId != item.transferToRouteId) {
        final senderStockDoc = await FirebaseFirestore.instance
            .collection('STOCKS')
            .where('TYPE_ID', isEqualTo: item.routeId)
            .get();
        session.trackRead('STOCKS', 'query', senderStockDoc.docs.length);

        if (senderStockDoc.docs.isNotEmpty) {
          final senderStockDocId = senderStockDoc.docs.first.id;

          final senderTransferQuery = await FirebaseFirestore.instance
              .collection('STOCKS')
              .doc(senderStockDocId)
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_ID', isEqualTo: item.transferId)
              .get();
          session.trackRead('STOCKS', 'query', senderTransferQuery.docs.length);

          for (var doc in senderTransferQuery.docs) {
            await doc.reference.set({
              'APPROVED_BY': approvedBy,
              'APPROVED_DATE': DateTime.now(),
              'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
              'TRANSFER_STATUS': "Approved",
            }, SetOptions(merge: true));
          }
        }
      }

      final addedByStockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: item.addedBy)
          .get();
      session.trackRead('STOCKS', 'query', addedByStockDoc.docs.length);

      if (addedByStockDoc.docs.isNotEmpty) {
        final addedByStockDocId = addedByStockDoc.docs.first.id;

        final addedByTransferQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(addedByStockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .get();
        session.trackRead('STOCKS', 'query', addedByTransferQuery.docs.length);

        for (var doc in addedByTransferQuery.docs) {
          await doc.reference.set({
            'APPROVED_BY': approvedBy,
            'APPROVED_DATE': DateTime.now(),
            'APPROVED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
            'TRANSFER_STATUS': "Approved",
          }, SetOptions(merge: true));
        }
        session.trackWrite('STOCKS', 'doc',addedByTransferQuery.size);
      }

      print(
          "STOCKS subcollection updated successfully for transfer ID: ${item.transferId}");
    } catch (e) {
      print("Error updating STOCKS subcollection: $e");
    } finally {
      session.end();
    }
  }

  Future<void> updateStocksSubcollectionErorr(
      StockTransferClass item, String approvedBy) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateStocksSubcollectionErorr',
    );
    try {
      print(
          "STOCKS subcollection startedddddddddddddddddddddddd: ${item.transferId}");
      // ===== Receiver STOCK update =====
      final receiverStockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: item.transferToRouteId)
          .get();

      if (receiverStockDoc.docs.isNotEmpty) {
        final receiverStockDocId = receiverStockDoc.docs.first.id;

        final receiverTransferQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(receiverStockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .get();
        session.trackRead('STOCKS', 'query', receiverTransferQuery.docs.length);

        for (var doc in receiverTransferQuery.docs) {
          await doc.reference.set({

            'TRANSFER_STATUS': "Pending",
          }, SetOptions(merge: true));
          session.trackWrite('STOCKS', 'doc');
        }
      }

      // ===== Sender STOCK update =====
      if (item.routeId != item.transferToRouteId) {
        final senderStockDoc = await FirebaseFirestore.instance
            .collection('STOCKS')
            .where('TYPE_ID', isEqualTo: item.routeId)
            .get();

        if (senderStockDoc.docs.isNotEmpty) {
          final senderStockDocId = senderStockDoc.docs.first.id;

          final senderTransferQuery = await FirebaseFirestore.instance
              .collection('STOCKS')
              .doc(senderStockDocId)
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_ID', isEqualTo: item.transferId)
              .get();

          for (var doc in senderTransferQuery.docs) {
            await doc.reference.set({
              'TRANSFER_STATUS': "Pending",
            }, SetOptions(merge: true));
          }
        }
      }

      final addedByStockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: item.addedBy)
          .get();

      if (addedByStockDoc.docs.isNotEmpty) {
        final addedByStockDocId = addedByStockDoc.docs.first.id;

        final addedByTransferQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(addedByStockDocId)
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .get();

        for (var doc in addedByTransferQuery.docs) {
          await doc.reference.set({
            'TRANSFER_STATUS': "Pending",
          }, SetOptions(merge: true));
        }
      }

      print(
          "STOCKS subcollection updated successfully for transfer ID erererereoooo: ${item.transferId}");
    } catch (e) {
      print("Error updating STOCKS subcollection: $e");
    } finally {
      session.end();
    }
  }

// save priffremce......

  Future<void> loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    String? staffName = prefs.getString('staffName');
    String? staffPhoneNumber = prefs.getString('staffPhoneNumber');
    String? staffRegion = prefs.getString('staffRegion');
    String? staffRegionId = prefs.getString('staffRegionId');
    String? staffJobRole = prefs.getString('staffJobRole');
    String? staffId = prefs.getString('staffId');
    String? transferToRouteId = prefs.getString('transferRouteId');
    String? transferToRouteNumber = prefs.getString('transferRouteNumber');

    List<String> staffRoutes = [];
    List<String> staffRouteIds = [];

    String? routesString = prefs.getString('staffRoutes');
    if (routesString != null) {
      staffRoutes = List<String>.from(jsonDecode(routesString));
      print("Parsed staffRoutes: $staffRoutes");
      print("Set staffJobRole in : ${currentStaffDetails?.staffJobRole}");
    }

    String? routeIdsString = prefs.getString('staffRouteIds');
    if (routeIdsString != null) {
      staffRouteIds = List<String>.from(jsonDecode(routeIdsString));
    }

    if (staffName != null && staffPhoneNumber != null) {
      currentStaffDetails = StaffDetailsClass(
          transferToRouteId ?? "",
          "", // section
          transferToRouteNumber ?? "",
          staffJobRole ?? 'Driver',
          staffId ?? '',
          staffRegion ?? '',
          staffRegionId ?? '',
          '', // staffEmployeeId
          '', // staffEmiratesId
          staffName, // staffName
          '', // staffImage
          staffPhoneNumber,
          '', // staffWhatsappNumber
          '',
          '',
          staffRoutes,
          staffRouteIds,
          '',
          '',
          '',
          '',
          '', // activeCustomer
          isDeactivated: false,
          0);
      // await loadSalesExecutives(staffRegion ?? '');
      await getStockTransferPending();
      await getExcessShortageDataForSalesReport();

      String userRegion = currentStaffDetails?.staffRegionId ?? "";
      if (userRegion.isEmpty) {
        userRegion = currentStaffDetails?.staffRegion ?? "";
      }
      if (userRegion.isNotEmpty) {
        await loadRoutesForRegionForReport(userRegion);
      }

      notifyListeners();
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

  Map<String, dynamic> calculateRemainingInventory(
    dynamic stockDetails,
    List<Map<String, dynamic>> loadedPetBottles,
    List<Map<String, dynamic>> unloadedPetBottles,
    List<Map<String, dynamic>> loadedAccessories,
    List<Map<String, dynamic>> unloadedAccessories,
    List<Map<String, dynamic>> loadedOthers,
    List<Map<String, dynamic>> unloadedOthers,
  ) {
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
    List<Map<String, dynamic>> remainingOthers =
        calculateProductRemaining(loadedOthers, unloadedOthers);

    // Return all calculated values in a structured format
    return {
      'filledBottlesRemaining': filledBottlesRemaining,
      'emptyBottlesRemaining': emptyBottlesRemaining,
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories,
      'remainingOthers': remainingOthers,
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
    result.sort(
        (a, b) => (a['productName'] ?? '').compareTo(b['productName'] ?? ''));

    return result;
  }


  DriverStock? driverCurrentStatus;
  bool istockLoading = false;
  Future<void> fetchDriverStatus(String routeId) async {
    print(routeId);
    print("routeId123");
    istockLoading = true;
    notifyListeners();

    final result = await getDriverStockHome(routeId);
    if (result != null) {
      driverCurrentStatus = result;
    }

    istockLoading = false;
    notifyListeners();
  }

  // Future<DriverStock?> getDriverStockHome(String routeId) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'getDriverStockHome',
  //   );
  //   try {
  //     DocumentSnapshot stockSnapshot =
  //         await db.collection("STOCKS").doc(routeId).get();
  //         session.trackRead('STOCKS', 'query', 1);
  //     if (!stockSnapshot.exists) {
  //       return null;
  //     }
  //
  //     Map<String, dynamic> driverData =
  //         stockSnapshot.data() as Map<String, dynamic>;
  //     String driverId = driverData["TYPE_ID"] ?? "";
  //     String driverName = driverData["TYPE_NAME"] ?? "";
  //     String regionId = driverData["REGION_ID"] ?? "";
  //     String regionName = driverData["REGION_NAME"] ?? "";
  //
  //     List<String> routes = (driverData["ROUTE"] as List<dynamic>?)
  //             ?.map((e) => e.toString())
  //             .toList() ??
  //         [];
  //
  //     List<String> routeIds = (driverData["ROUTE_ID"] as List<dynamic>?)
  //             ?.map((e) => e.toString())
  //             .toList() ??
  //         [];
  //
  //     int filledStock = driverData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
  //     int emptyStock = driverData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
  //     DateTime lastUpdated = driverData["LAST_UPDATED"] is Timestamp
  //         ? (driverData["LAST_UPDATED"] as Timestamp).toDate()
  //         : DateTime.now();
  //     // GetOptions options = const GetOptions(source: Source.serverAndCache);
  //     QuerySnapshot productsSnapshot = await db
  //         .collection("STOCKS")
  //         .doc(routeId)
  //         .collection("PRODUCTS")
  //         .get();
  //         session.trackRead('STOCKS', 'query', productsSnapshot.docs.length);
  //
  //     List<StockItem> petBottles = [];
  //     List<StockItem> accessories = [];
  //     List<StockItem> others = [];
  //     List<CouponItem> coupons = [];
  //     List<StockItem> serviceCoolers = [];
  //     for (var productDoc in productsSnapshot.docs) {
  //       try {
  //         Map<String, dynamic> productData =
  //             productDoc.data() as Map<String, dynamic>;
  //         StockItem item = StockItem.fromMap(productData);
  //         switch (item.categoryName) {
  //           case "Pet Bottles":
  //             petBottles.add(item);
  //             print(petBottles.map(
  //               (e) => e.name,
  //             ));
  //             break;
  //           case "Accessories":
  //             accessories.add(item);
  //             break;
  //           case "Others":
  //             others.add(item);
  //             break;
  //           case "Service":
  //             serviceCoolers.add(item);
  //             break;
  //           default:
  //             break;
  //         }
  //       } catch (e) {
  //         print("Error parsing for driver current stock : $e");
  //       }
  //     }
  //
  //     return DriverStock(
  //       driverId: driverId,
  //       driverName: driverName,
  //       regionId: regionId,
  //       regionName: regionName,
  //       routes: routes,
  //       routeIds: routeIds,
  //       filledFiveGallonStock: filledStock,
  //       emptyFiveGallonStock: emptyStock,
  //       petBottles: petBottles,
  //       accessories: accessories,
  //       others: others,
  //       coupons: coupons,
  //       serviceCoolers: serviceCoolers,
  //       lastUpdated: lastUpdated,
  //     );
  //   } catch (e, stackTrace) {
  //     print("Error fetching driver stock: $e");
  //     print("StackTrace: $stackTrace");
  //     return null;
  //   }
  //   finally {
  //     session.end();
  //   }
  // }
  Future<DriverStock?> getDriverStockHome(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverStockHome',
    );
    try {
      print("getDriverStockHome: calling API for routeId=$routeId");

      final response = await http.post(
        Uri.parse("$backendUrl/api/get-driver-stock-home"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"routeId": routeId}),
      );

      print("getDriverStockHome: statusCode=${response.statusCode}");
      print("getDriverStockHome: rawBody=${response.body}");

      if (response.statusCode != 200) {
        throw Exception("Server error ${response.statusCode}: ${response.body}");
      }

      final data = jsonDecode(response.body);
      if (data == null) {
        print("getDriverStockHome: response data is null");
        return null;
      }

      print("getDriverStockHome: petBottles raw = ${data['petBottles']}");
      print("getDriverStockHome: accessories raw = ${data['accessories']}");
      print("getDriverStockHome: others raw = ${data['others']}");
      print("getDriverStockHome: serviceCoolers raw = ${data['serviceCoolers']}");

      return DriverStock(
        driverId: data['driverId'] ?? '',
        driverName: data['driverName'] ?? '',
        regionId: data['regionId'] ?? '',
        regionName: data['regionName'] ?? '',
        routes: List<String>.from(data['routes'] ?? []),
        routeIds: List<String>.from(data['routeIds'] ?? []),
        filledFiveGallonStock: data['filledFiveGallonStock'] ?? 0,
        emptyFiveGallonStock: data['emptyFiveGallonStock'] ?? 0,
        petBottles: (data['petBottles'] as List? ?? [])
            .map((e) {
          try {
            return StockItem.fromMap(e);
          } catch (err) {
            print("getDriverStockHome: error parsing petBottle item=$e err=$err");
            rethrow;
          }
        })
            .toList(),
        accessories: (data['accessories'] as List? ?? [])
            .map((e) {
          try {
            return StockItem.fromMap(e);
          } catch (err) {
            print("getDriverStockHome: error parsing accessory item=$e err=$err");
            rethrow;
          }
        })
            .toList(),
        others: (data['others'] as List? ?? [])
            .map((e) {
          try {
            return StockItem.fromMap(e);
          } catch (err) {
            print("getDriverStockHome: error parsing other item=$e err=$err");
            rethrow;
          }
        })
            .toList(),
        coupons: [],
        serviceCoolers: (data['serviceCoolers'] as List? ?? [])
            .map((e) {
          try {
            return StockItem.fromMap(e);
          } catch (err) {
            print("getDriverStockHome: error parsing serviceCooler item=$e err=$err");
            rethrow;
          }
        })
            .toList(),
        lastUpdated: DateTime.parse(data['lastUpdated']),
      );
    } catch (e, stackTrace) {
      print("Error fetching driver stock: $e");
      print("StackTrace: $stackTrace");
      return null;
    } finally {
      session.end();
    }
  }
  List<CouponItem> staffCoupons = [];
  Future<void> getStaffCoupons(String staffId) async {
    await getStaffCouponsHome(staffId, forceRefresh: true);
  }

  String? expandedCouponId;
  Map<String, List<String>> couponNumbersCache = {};
  Set<String> loadingCouponIds = {};

  void clearCouponExpansion() {
    expandedCouponId = null;
    couponNumbersCache.clear();
    loadingCouponIds.clear();
    notifyListeners();
  }

  Future<void> toggleCouponExpanded(String staffId, String couponId) async {
    if (expandedCouponId == couponId) {
      expandedCouponId = null;
      notifyListeners();
      return;
    }

    expandedCouponId = couponId;
    loadingCouponIds.add(couponId);
    notifyListeners();

    try {
      final numbers = await fetchHeldCouponNumbers(staffId, couponId);
      couponNumbersCache[couponId] = numbers;

      // Synchronize staffCoupons stock and Firestore STOCKS with actual held physical books only if physical books exist
      final index = staffCoupons.indexWhere((c) => c.couponId == couponId);
      if (numbers.isNotEmpty && index != -1 && staffCoupons[index].stock != numbers.length) {
        staffCoupons[index].stock = numbers.length;
        db
            .collection("STOCKS")
            .doc(staffId)
            .collection("PRODUCTS")
            .doc(couponId)
            .set(
          {'STOCK': numbers.length},
          SetOptions(merge: true),
        );
      }
    } catch (e) {
      debugPrint("Error fetching coupon numbers for $couponId: $e");
      couponNumbersCache[couponId] = [];
    } finally {
      loadingCouponIds.remove(couponId);
      notifyListeners();
    }
  }

  Future<List<String>> fetchHeldCouponNumbers(
      String staffId, String couponId) async {
    List<String> list = [];
    try {
      // 1. Gather all pending incoming book IDs for this staff to exclude unaccepted transfers
      final Set<String> pendingIncomingBooks = {};

      try {
        final pendingStSnap = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO_STAFF_ID', isEqualTo: staffId)
            .get();

        for (var doc in pendingStSnap.docs) {
          final d = doc.data();
          final status = (d['TRANSFER_STATUS'] ?? d['status'] ?? '').toString().toUpperCase();
          if (status == 'PENDING') {
            final coupons = d['COUPONS'];
            if (coupons is List) {
              for (var c in coupons) {
                if (c is Map) {
                  var bIds = c['bookIds'] ?? c['BOOK_IDS'];
                  if (bIds is List && bIds.isNotEmpty) {
                    for (var b in bIds) {
                      if (b != null && b.toString().trim().isNotEmpty) {
                        final str = b.toString().trim();
                        pendingIncomingBooks.add(str.toUpperCase());
                        pendingIncomingBooks.add(str.replaceAll(' ', '').toUpperCase());
                      }
                    }
                  } else if (c['startBookNumber'] != null && c['endBookNumber'] != null) {
                    int s = (c['startBookNumber'] as num).toInt();
                    int e = (c['endBookNumber'] as num).toInt();
                    String ser = (c['seriesName'] ?? c['serialNumber'] ?? '').toString().trim();
                    for (int i = s; i <= e; i++) {
                      pendingIncomingBooks.add(ser.isNotEmpty ? "$ser $i".toUpperCase() : "$i");
                      pendingIncomingBooks.add(ser.isNotEmpty ? "$ser$i".toUpperCase() : "$i");
                    }
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error fetching pending STOCK_TRANSFER for staff: $e");
      }

      try {
        final pendingCbtSnap = await db
            .collection('COUPON_BOOK_TRANSFERS')
            .where('toHolderId', isEqualTo: staffId)
            .get();

        for (var doc in pendingCbtSnap.docs) {
          final d = doc.data();
          final status = (d['status'] ?? d['TRANSFER_STATUS'] ?? '').toString().toUpperCase();
          if (status == 'PENDING') {
            var bIds = d['bookIds'];
            if (bIds is List && bIds.isNotEmpty) {
              for (var b in bIds) {
                if (b != null && b.toString().trim().isNotEmpty) {
                  final str = b.toString().trim();
                  pendingIncomingBooks.add(str.toUpperCase());
                  pendingIncomingBooks.add(str.replaceAll(' ', '').toUpperCase());
                }
              }
            } else if (d['startBookNumber'] != null && d['endBookNumber'] != null) {
              int s = (d['startBookNumber'] as num).toInt();
              int e = (d['endBookNumber'] as num).toInt();
              String ser = (d['seriesName'] ?? d['serialNumber'] ?? '').toString().trim();
              for (int i = s; i <= e; i++) {
                pendingIncomingBooks.add(ser.isNotEmpty ? "$ser $i".toUpperCase() : "$i");
                pendingIncomingBooks.add(ser.isNotEmpty ? "$ser$i".toUpperCase() : "$i");
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error fetching pending COUPON_BOOK_TRANSFERS for staff: $e");
      }

      // 2. Query COUPONBOOKS where currentHolderId == staffId
      final snap = await db
          .collection('COUPONBOOKS')
          .where('currentHolderId', isEqualTo: staffId)
          .get();

      for (var doc in snap.docs) {
        final d = doc.data();
        final bool isSold =
            d['salesStatus'] == true || d['salesstatus'] == true || d['status'] == 'SOLD';
        if (isSold) continue;

        // Keep books in current hold until accepted by recipient; do not skip pending out transfers
        final cId =
            (d['couponId'] ?? d['COUPON_ID'] ?? '').toString().trim();
        if (cId == couponId || couponId.isEmpty) {
          final bId = (d['bookId'] ?? doc.id).toString().trim();
          if (bId.isNotEmpty) {
            final upperBId = bId.toUpperCase();
            final cleanBId = bId.replaceAll(' ', '').toUpperCase();
            // Skip books that are part of an unaccepted incoming pending transfer
            if (pendingIncomingBooks.contains(upperBId) || pendingIncomingBooks.contains(cleanBId)) {
              continue;
            }

            final m = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(bId);
            if (m != null) {
              list.add("${m.group(1)} ${m.group(2)}");
            } else {
              list.add(bId);
            }
          }
        }
      }

      // Natural alphanumeric sort
      list.sort((a, b) {
        final numA =
            int.tryParse(a.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        final numB =
            int.tryParse(b.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        if (numA != numB) return numA.compareTo(numB);
        return a.compareTo(b);
      });
    } catch (e) {
      debugPrint("Error querying COUPONBOOKS: $e");
    }

    // 3. Fallback to recent approved transfers if COUPONBOOKS empty
    if (list.isEmpty) {
      try {
        final stSnap = await db
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO_STAFF_ID', isEqualTo: staffId)
            .get();

        final allDocs = [...stSnap.docs];

        final s2sSnap = await db
            .collection('STOCK_TRANSFER')
            .where('RECIPIENT_ID', isEqualTo: staffId)
            .get();
        allDocs.addAll(s2sSnap.docs);

        for (var doc in allDocs) {
          final d = doc.data();
          final status = (d['TRANSFER_STATUS'] ?? '').toString().toUpperCase();
          if (status != 'APPROVED') continue;
          final coupons = d['COUPONS'];
          if (coupons is List) {
            for (var c in coupons) {
              if (c is Map) {
                final cId = (c['couponId'] ?? c['COUPON_ID'] ?? '').toString().trim();
                if (cId == couponId || couponId.isEmpty) {
                  var bIds = c['bookIds'] ?? c['BOOK_IDS'];
                  if (bIds is List && bIds.isNotEmpty) {
                    for (var b in bIds) {
                      if (b != null && b.toString().trim().isNotEmpty) {
                        String str = b.toString().trim();
                        final m =
                            RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
                        if (m != null) {
                          list.add("${m.group(1)} ${m.group(2)}");
                        } else {
                          list.add(str);
                        }
                      }
                    }
                  } else if (c['startBookNumber'] != null &&
                      c['endBookNumber'] != null) {
                    int s = (c['startBookNumber'] as num).toInt();
                    int e = (c['endBookNumber'] as num).toInt();
                    String ser = (c['seriesName'] ??
                            c['serialNumber'] ??
                            '')
                        .toString();
                    for (int i = s; i <= e; i++) {
                      list.add(ser.isNotEmpty ? "$ser $i" : "$i");
                    }
                  }
                }
              }
            }
          }
        }
        list = list.toSet().toList();
        list.sort((a, b) {
          final numA =
              int.tryParse(a.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
          final numB =
              int.tryParse(b.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
          if (numA != numB) return numA.compareTo(numB);
          return a.compareTo(b);
        });
      } catch (e) {
        debugPrint("Error fallback STOCK_TRANSFER: $e");
      }
    }

    return list;
  }

  Future<DriverStock?> getDriverStockHome2() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverStockHome2',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? routeId = prefs.getString('routeId');
      print("Route Number.....: $routeId");
      // Await the document snapshot properly
      DocumentSnapshot stockSnapshot =
          await db.collection("STOCKS").doc(routeId).get();
          session.trackRead('STOCKS', 'query', 1);
      if (!stockSnapshot.exists) {
        return null;
      }

      Map<String, dynamic> driverData =
          stockSnapshot.data() as Map<String, dynamic>;
      String driverId = driverData["TYPE_ID"] ?? "";
      String driverName = driverData["TYPE_NAME"] ?? "";
      String regionId = driverData["REGION_ID"] ?? "";
      String regionName = driverData["REGION_NAME"] ?? "";
      List<String> routes = List<String>.from(driverData["ROUTE"] ?? []);
      List<String> routeIds = List<String>.from(driverData["ROUTE_ID"] ?? []);
      int filledStock = driverData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      int emptyStock = driverData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;
      DateTime lastUpdated = driverData["LAST_UPDATED"] is Timestamp
          ? (driverData["LAST_UPDATED"] as Timestamp).toDate()
          : DateTime.now();

      QuerySnapshot productsSnapshot = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("PRODUCTS")
          .get();
          session.trackRead('STOCKS', 'query', productsSnapshot.size);

      List<StockItem> petBottles = [];
      List<StockItem> accessories = [];
      List<StockItem> others = [];
      List<CouponItem> coupons = [];
      List<StockItem> serviceCoolers = [];

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;
        StockItem item = StockItem.fromMap(productData);

        switch (item.categoryName) {
          case "Pet Bottles":
            petBottles.add(item);
            break;
          case "Accessories":
            accessories.add(item);
            break;
          case "Others":
            others.add(item);
            break;
          case "Service":
            serviceCoolers.add(item);
            break;
          default:
            break;
        }
      }

      return DriverStock(
        driverId: driverId,
        driverName: driverName,
        regionId: regionId,
        regionName: regionName,
        routes: routes,
        routeIds: routeIds,
        filledFiveGallonStock: filledStock,
        emptyFiveGallonStock: emptyStock,
        petBottles: petBottles,
        accessories: accessories,
        others: others,
        coupons: coupons,
        serviceCoolers: serviceCoolers,
        lastUpdated: lastUpdated,
      );
    } catch (e, stackTrace) {
      print("Error fetching driver stockkkkkkkk: $e");
      print("StackTrace: $stackTrace");
      return null;
    }
    finally {
      session.end();
    }
  }

  String dailyClosingStatus = "No Status";
  String accountClosingStatus = "No Status";

  fetchDailyClosingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> routeIdList = prefs.getStringList('routeId') ?? [];
    String routeId = routeIdList.first;
    print("Route id.....: $routeId");
    dailyClosingStatus = "No Status";
    final now = DateTime.now();
    final firstDate =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
    final endDate =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";


    try {
      final query = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        dailyClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily closing status found: $dailyClosingStatus");
      } else {
        dailyClosingStatus = "No Status";
        print("No daily closing data found for route: $routeId");
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      dailyClosingStatus = "Error";
      notifyListeners();
    }
  }

  fetchDailyClosingStatusForBM(String routeId) async {
    dailyClosingStatus = "No Status";
    final now = DateTime.now();
    final firstDate =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
    final endDate =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";


    try {
      final query = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        dailyClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily closing status found: $dailyClosingStatus");
      } else {
        dailyClosingStatus = "No Status";
        print("No daily closing data found for route: $routeId");
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching daily closing status: $e');
      dailyClosingStatus = "Error";
      notifyListeners();
    }
  }

  fetchAccountClosingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');
    accountClosingStatus = "No Status";
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      final query = await db
          .collection("CASHIER_SETTLEMENT")
          .where("STAFF_ID", isEqualTo: userId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        accountClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily Account closing status found: $accountClosingStatus");
      } else {
        accountClosingStatus = "No Status";
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching daily  Account  closing status: $e');
      accountClosingStatus = "Error";
      notifyListeners();
    }
  }

  fetchAccountClosingStatusForBM(String? userId) async {
    accountClosingStatus = "No Status";
    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      final query = await db
          .collection("CASHIER_SETTLEMENT")
          .where("STAFF_ID", isEqualTo: userId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      if (query.docs.isNotEmpty) {
        Map<String, dynamic> map = query.docs.first.data();
        accountClosingStatus = map["STATUS"] ?? "No Status";
        print("Daily Account closing status found: $accountClosingStatus");
      } else {
        accountClosingStatus = "No Status";
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching daily  Account  closing status: $e');
      accountClosingStatus = "Error";
      notifyListeners();
    }
  }

  String _transferStatus = "";

  String get transferStatus => _transferStatus;

  void setTransferStatus(String status) {
    _transferStatus = status;
    notifyListeners();
  }

// calculate the loaded and unloaded data.............
  Map<String, dynamic> calculateNetInventory(
      List<StockTransferClass> transfersList) {
    int netFilledBottles = 0;
    int netEmptyBottles = 0;

    // Maps to track product quantities by category and name
    Map<String, int> petBottlesMap = {};
    Map<String, int> accessoriesMap = {};

    for (var transfer in transfersList) {
      // Process 5 gallon bottles
      if (transfer.transferType == "LOADED") {
        netFilledBottles += transfer.fiveGallonBottle ?? 0;
        netEmptyBottles += transfer.emptyFiveGallonBottle ?? 0;

        // Process other products
        if (transfer.otherProducts != null) {
          // Process PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) + quantity;
          }

          // Process accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            accessoriesMap[productName] =
                (accessoriesMap[productName] ?? 0) + quantity;
          }
        }
      } else if (transfer.transferType == "UNLOADED") {
        netFilledBottles -= transfer.fiveGallonBottle ?? 0;
        netEmptyBottles -= transfer.emptyFiveGallonBottle ?? 0;

        // Process other products for unloaded items
        if (transfer.otherProducts != null) {
          // Process PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            petBottlesMap[productName] =
                (petBottlesMap[productName] ?? 0) - quantity;
          }

          // Process accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            String productName = product["productName"];
            int quantity = product["quantity"] ?? 0;
            accessoriesMap[productName] =
                (accessoriesMap[productName] ?? 0) - quantity;
          }
        }
      } else if (transfer.transferType == "LOADED_AND_UNLOADED") {
        // For combined transfers, calculate net quantities
        int loadedFilled = transfer.fiveGallonBottle ?? 0;
        int loadedEmpty = transfer.emptyFiveGallonBottle ?? 0;
        int unloadedFilled = transfer.unloadedFiveGallonBottle ?? 0;
        int unloadedEmpty = transfer.unloadedEmptyFiveGallonBottle ?? 0;

        netFilledBottles += (loadedFilled - unloadedFilled);
        netEmptyBottles += (loadedEmpty - unloadedEmpty);

        // Process other products for combined transfers
        if (transfer.otherProducts != null) {
          // Process loaded PET bottles
          List<dynamic> petBottles =
              transfer.otherProducts?["PET_BOTTLES"] ?? [];
          for (var product in petBottles) {
            if (product["transferType"] == "LOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              petBottlesMap[productName] =
                  (petBottlesMap[productName] ?? 0) + quantity;
            } else if (product["transferType"] == "UNLOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              petBottlesMap[productName] =
                  (petBottlesMap[productName] ?? 0) - quantity;
            }
          }

          // Process loaded accessories
          List<dynamic> accessories =
              transfer.otherProducts?["ACCESSORIES"] ?? [];
          for (var product in accessories) {
            if (product["transferType"] == "LOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              accessoriesMap[productName] =
                  (accessoriesMap[productName] ?? 0) + quantity;
            } else if (product["transferType"] == "UNLOADED") {
              String productName = product["productName"];
              int quantity = product["quantity"] ?? 0;
              accessoriesMap[productName] =
                  (accessoriesMap[productName] ?? 0) - quantity;
            }
          }
        }
      }
    }

    return {
      "filledBottles": netFilledBottles,
      "emptyBottles": netEmptyBottles,
      "petBottles": petBottlesMap,
      "accessories": accessoriesMap,
    };
  }

  // get Status .......
  String _status = "Loading...";

  String get status => _status;

  Future<void> fetchTransferStatus() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTransferStatus',
    );
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc('your_document_id')
          .get();
      session.trackRead('STOCK_TRANSFER', 'doc', snapshot.exists ? 1 : 0);

      if (snapshot.exists) {
        _status = snapshot["TRANSFER_STATUS"] ?? "Unknown";
      } else {
        _status = "Unknown";
      }
    } catch (e) {
      _status = "Error";
    } finally {
      notifyListeners();
      session.end();
    }
  }

  // shortage ....

  // List<Map<String, dynamic>> _shortageItems = [];
  //
  // List<Map<String, dynamic>> get shortageItems => _shortageItems;
  // void addShortageItem(String name, int count) {
  //   final existingIndex =
  //       _shortageItems.indexWhere((item) => item['name'] == name);
  //   if (existingIndex != -1) {
  //     _shortageItems[existingIndex]['count'] += count;
  //   } else {
  //     _shortageItems.add({'name': name, 'count': count});
  //   }
  //   notifyListeners();
  // }
  //
  // Future<void> submitShortageToFirebase() async {
  //   if (_shortageItems.isEmpty) return;
  //
  //   final CollectionReference shortageRef =
  //       FirebaseFirestore.instance.collection('shortages');
  //
  //   for (var item in _shortageItems) {
  //     QuerySnapshot query =
  //         await shortageRef.where('name', isEqualTo: item['name']).get();
  //
  //     if (query.docs.isNotEmpty) {
  //       // If item exists, update the count
  //       await shortageRef
  //           .doc(query.docs.first.id)
  //           .update({'count': FieldValue.increment(item['count'])});
  //     } else {
  //       // If item does not exist, add new
  //       await shortageRef.add(item);
  //     }
  //   }
  //
  //   _shortageItems.clear();
  //   notifyListeners();
  // }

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

  bool isBuildingLoad = false;
  int sharedBuildingCustomersCount = 0;
  BuildingsData? sharedBuildingsData;
  BuildingsData? filterSharedBuildingsData;
  bool _isLoadingForDriver = false;
  bool get isLoadingForDriver => _isLoadingForDriver;

  void setLoading(bool loading) {
    _isLoadingForDriver = loading;
    notifyListeners();
  }

  Future<void> fetchSharedToDriverAllBuildings(
      DateTime startDate, DateTime endDate, String region) async {
    sharedBuildingCustomersCount = 0;
    isBuildingLoad = true;
    notifyListeners();

    sharedBuildingsData =
        await fetchAllSharedBuildings(startDate, endDate, region);
    filterSharedBuildingsData = sharedBuildingsData;

    sharedBuildingCustomersCount =
        sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
              return total +
                  building.floors.values.fold<int>(0, (floorTotal, floor) {
                    return floorTotal + floor.enquiries.length;
                  });
            }) ??
            0;

    isBuildingLoad = false;
    notifyListeners();
    debugPrint(
        "fetchSharedToDriverAllBuildings : $sharedBuildingCustomersCount");
  }

  Future<BuildingsData> fetchAllSharedBuildings(
      DateTime startDate, DateTime endDate, String region) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchAllSharedBuildings',
        );
    isBuildingLoad = true;
    notifyListeners();

    final driverSalesSnapshot = await db
        .collection("DRIVER_SALES")
        .where("REGION", isEqualTo: region)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();
        session.trackRead('DRIVER_SALES', 'query', driverSalesSnapshot.size);

    List<String> buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .toSet()
        .toList();

    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }

    // Fetch all customers for those buildings without filtering
    final customerSnapshot = await db
        .collection('CUSTOMERS')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();
        session.trackRead('DRIVER_SALES', 'query', 1);

    List<Map<String, dynamic>> allCustomers = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    isBuildingLoad = false;
    notifyListeners();

    session.end();
    return BuildingsData.fromEnquiries(allCustomers, buildingIds, {}, {});
  }

  // Future<void> fetchSharedToDriverPendingBuilding (var startDate,var endDate,String routeNumber,String regionId) async {
  //   sharedBuildingCustomersCount=0;
  //   isBuildingLoad = true;
  //   notifyListeners();
  //   sharedBuildingsData = await fetchSharedPendingBuildings(startDate,endDate,routeNumber,regionId);
  //   filterSharedBuildingsData=sharedBuildingsData;
  //   sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
  //     return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
  //       return floorTotal + floor.enquiries.length;});})?? 0;
  //   isBuildingLoad = false;
  //   notifyListeners();
  //   debugPrint("fetchSharedToDriverPendingBuilding : $sharedBuildingCustomersCount");
  //
  //
  // }

  Future<void> fetchSharedToDriverPendingBuilding(
    DateTime? startDate,
    DateTime? endDate,
    String routeNumber,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSharedToDriverPendingBuilding',
    );
    sharedBuildingCustomersCount = 0;
    isBuildingLoad = true;
    notifyListeners();

    try {
      final DateTime effectiveDate = startDate ?? DateTime.now();
      final String deliveryDay = DateFormat('EEEE').format(effectiveDate);

      sharedBuildingsData = await fetchSharedPendingBuildings(
        startDate!,
        endDate!,
        routeNumber,
        regionId,
      );

      if (sharedBuildingsData == null ||
          sharedBuildingsData!.buildings.isEmpty) {
        filterSharedBuildingsData = sharedBuildingsData;
        return;
      }

      /// Get order field based on day
      final String orderField = getOrderFieldFromDay(deliveryDay);

      /// Fetch building order numbers
      final buildingsSnap = await FirebaseFirestore.instance
          .collection("BUILDINGS")
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get();
          session.trackRead('BUILDINGS', 'query', buildingsSnap.size);

      final Map<String, int> buildingOrderMap = {};

      for (final doc in buildingsSnap.docs) {
        final data = doc.data();

        final String buildingId = (data["BUILDING_ID"] ?? "").toString().trim();

        final dynamic rawValue = data[orderField];

        int orderNo = 0;
        if (rawValue != null) {
          if (rawValue is int) {
            orderNo = rawValue;
          } else if (rawValue is String) {
            orderNo = int.tryParse(rawValue) ?? 0;
          }
        }

        if (buildingId.isNotEmpty) {
          buildingOrderMap[buildingId] = orderNo;
        }
      }

      /// Sort buildings using order number
      final sortedEntries = sharedBuildingsData!.buildings.entries.toList()
        ..sort((a, b) {
          final idA = a.value.buildingId.trim();
          final idB = b.value.buildingId.trim();

          final orderA = buildingOrderMap[idA] ?? 0;
          final orderB = buildingOrderMap[idB] ?? 0;

          if (orderA == 0 && orderB == 0) return 0;
          if (orderA == 0) return 1;
          if (orderB == 0) return -1;

          return orderA.compareTo(orderB);
        });

      /// Apply sorted result
      filterSharedBuildingsData = sharedBuildingsData!.copyWith(
        buildings: LinkedHashMap.fromEntries(sortedEntries),
      );

      /// Calculate customer count
      sharedBuildingCustomersCount =
          filterSharedBuildingsData!.buildings.values.fold<int>(
        0,
        (total, building) =>
            total +
            building.floors.values.fold<int>(
              0,
              (floorTotal, floor) => floorTotal + floor.enquiries.length,
            ),
      );
    } catch (e, st) {
      debugPrint('fetchSharedToDriverPendingBuilding error: $e\n$st');
    } finally {
      isBuildingLoad = false;
      notifyListeners();
      session.end();
    }

    debugPrint(
        "fetchSharedToDriverPendingBuilding : $sharedBuildingCustomersCount");
  }

  String getOrderFieldFromDay(String day) {
    print(day);
    switch (day.toLowerCase()) {
      case "monday":
        return "MONDAY_ORDER_NUMBER";
      case "tuesday":
        return "TUESDAY_ORDER_NUMBER";
      case "wednesday":
        return "WEDNESDAY_ORDER_NUMBER";
      case "thursday":
        return "THURSDAY_ORDER_NUMBER";
      case "friday":
        return "FRIDAY_ORDER_NUMBER";
      case "saturday":
        return "SATURDAY_ORDER_NUMBER";
      case "sunday":
        return "SUNDAY_ORDER_NUMBER";
      default:
        return "MONDAY_ORDER_NUMBER";
    }
  }

  Future<BuildingsData> fetchSharedPendingBuildings(
    DateTime startDate,
    DateTime endDate,
    String routeNumber,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(functionName: 'fetchSharedPendingBuildings');
    isBuildingLoad = true;
    notifyListeners();

    try {
      String today = DateFormat('EEEE').format(startDate);
      log("🚀 Starting ultra-fast fetch for route: $routeNumber");
      log("🚀 $today : $startDate");

      final String startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      final String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      // 1. PARALLEL FETCH - DRIVER_SALES + BILLS
      final driverSalesFuture = db
          .collection("DRIVER_SALES")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      final billsFuture = db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .get();

      final results = await Future.wait([driverSalesFuture, billsFuture]);
      final driverSalesSnapshot = results[0];
      final billSnapshot = results[1];
      session.trackRead('DRIVER_SALES', 'query', driverSalesSnapshot.size);
      session.trackRead('BILLS', 'query', billSnapshot.size);

      if (driverSalesSnapshot.docs.isEmpty) {
        print("❌ No driver sales found");
        return BuildingsData(buildings: {});
      }

      Set<String> buildingIdsSet = {};
      Set<String> sectionsSet = {};
      Set<String> billedCustomerIds = {};

      Map<String, String> dsShareTypeMap = {};
      Map<String, String> dsBuildingMap = {};
      Map<String, List<String>> dsSelectedMap = {};

      // ---------- PROCESS DRIVER_SALES ----------
      for (var doc in driverSalesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final buildingId = data["BUILDING_ID"]?.toString().trim();
        final section = data["SECTION"]?.toString().trim();

        if (buildingId?.isNotEmpty == true) buildingIdsSet.add(buildingId!);
        if (section?.isNotEmpty == true) sectionsSet.add(section!);

        final shareType = data["SHARE_TYPE"]?.toString().trim() ?? "FULL";
        dsShareTypeMap[doc.id] = shareType;
        if (buildingId?.isNotEmpty == true) {
          dsBuildingMap[doc.id] = buildingId!;
        }
      }

      // ---------- PROCESS BILLS ----------
      for (var doc in billSnapshot.docs) {
        final customerId = (doc.data() as Map<String, dynamic>)["CUSTOMER_ID"]
            ?.toString()
            .trim();
        if (customerId?.isNotEmpty == true) billedCustomerIds.add(customerId!);
      }

      List<String> buildingIds = buildingIdsSet.toList();
      List<String> sections = sectionsSet.toList();

      if (buildingIds.isEmpty) {
        print("❌ No valid building IDs");
        return BuildingsData(buildings: {});
      }

      print(
          "📍 Processed ${buildingIds.length} buildings, ${sections.length} sections ${dsShareTypeMap}");

      // ---------- LOAD PARTIAL ASSIGNMENT CUSTOMER IDs ----------
      final partialDsDocs = driverSalesSnapshot.docs
          .where((d) => dsShareTypeMap[d.id] == "PARTIAL")
          .toList();

      if (partialDsDocs.isNotEmpty) {
        final subcollectionResults = await Future.wait(
          partialDsDocs.map((dsDoc) => db
              .collection("DRIVER_SALES")
              .doc(dsDoc.id)
              .collection("SELECTED_CUSTOMERS")
              .get()),
        );

        for (int i = 0; i < partialDsDocs.length; i++) {
          final snap = subcollectionResults[i];
          session.trackRead('DRIVER_SALES', 'query', snap.size);
          dsSelectedMap[partialDsDocs[i].id] =
              snap.docs.map((d) => d.id).toList();
        }
      }

      // ---------- CUSTOMER FETCH ----------
      List<Map<String, dynamic>> allCustomers = [];

      if (buildingIds.length <= 10 && sections.length <= 10) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where("DELIVERY_DAY", arrayContains: today) // ✅ FIXED
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", whereIn: sections)
            .where("BUILDING_ID", whereIn: buildingIds)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .get();
            session.trackRead('DRIVER_SALES', 'query', customerSnapshot.size);

        allCustomers = customerSnapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id;
          return data;
        }).toList();
      } else if (buildingIds.length <= 10) {
        final customerSnapshot = await db
            .collection('CUSTOMERS')
            .where("DELIVERY_DAY", arrayContains: today) // ✅ FIXED
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .where("BUILDING_ID", whereIn: buildingIds)
            .get();
            session.trackRead('DRIVER_SALES', 'query', customerSnapshot.size);

        allCustomers = customerSnapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id;
          return data;
        }).where((data) {
          final section = data["SECTION"]?.toString().trim() ?? "";
          return sections.isEmpty || sectionsSet.contains(section);
        }).toList();
      } else {
        List<Future<QuerySnapshot>> customerFutures = [];
        for (int i = 0; i < buildingIds.length; i += 10) {
          final chunk =
              buildingIds.sublist(i, math.min(i + 10, buildingIds.length));

          customerFutures.add(db
              .collection('CUSTOMERS')
              .where("DELIVERY_DAY", arrayContains: today) // ✅ FIXED
              .where("REGION_ID", isEqualTo: regionId)
              .where("ROUTE_NUMBER", isEqualTo: routeNumber)
              .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
              .where("BUILDING_ID", whereIn: chunk)
              .get());
        }

        final customerSnapshots = await Future.wait(customerFutures);
        final Set<String> processedCustomerIds = {};

        for (var snapshot in customerSnapshots) {
          for (var doc in snapshot.docs) {
            final data = doc.data() as Map<String, dynamic>?;

            if (data != null) {
              final customerId = data["CUSTOMER_ID"]?.toString().trim() ?? "";
              final section = data["SECTION"]?.toString().trim() ?? "";

              if (customerId.isNotEmpty &&
                  (sections.isEmpty || sectionsSet.contains(section)) &&
                  !processedCustomerIds.contains(customerId)) {
                data['id'] = doc.id;
                allCustomers.add(data);
                processedCustomerIds.add(customerId);
              }
            }
          }
        }
      }

      // ---------- BUILD MAPS FOR BuildingsData ----------
      Map<String, List<String>> selectedIdsByBuilding = {};
      Map<String, String> shareTypeByBuilding = {};

      for (var dsDoc in driverSalesSnapshot.docs) {
        final data = dsDoc.data() as Map<String, dynamic>;
        final buildingId = data["BUILDING_ID"]?.toString().trim();

        if (buildingId?.isNotEmpty == true) {
          final shareType = dsShareTypeMap[dsDoc.id] ?? "FULL";
          final selectedIds = dsSelectedMap[dsDoc.id] ?? [];

          if (shareTypeByBuilding.containsKey(buildingId!)) {
            final existingShareType = shareTypeByBuilding[buildingId]!;

            if (shareType == "FULL" || existingShareType == "FULL") {
              shareTypeByBuilding[buildingId] = "FULL";
              selectedIdsByBuilding[buildingId] = [];
            } else {
              final existingIds = selectedIdsByBuilding[buildingId] ?? [];
              selectedIdsByBuilding[buildingId] =
                  [...existingIds, ...selectedIds].toSet().toList();
            }
          } else {
            shareTypeByBuilding[buildingId] = shareType;
            selectedIdsByBuilding[buildingId] =
                shareType == "PARTIAL" ? selectedIds : [];
          }

          print(
              "🏢 Building $buildingId: ShareType=${shareTypeByBuilding[buildingId]}, SelectedIds=${selectedIdsByBuilding[buildingId]}");
        }
      }

      print("📊 Final maps: ShareTypes=$shareTypeByBuilding");
      print("📊 Final maps: SelectedIds=$selectedIdsByBuilding");

      // ---------- FINAL FILTERING ----------
      List<Map<String, dynamic>> pendingCustomers = [];
      Set<String> addedCustomerIds = {};

      for (var customer in allCustomers) {
        final customerId = customer["CUSTOMER_ID"]?.toString().trim() ?? "";
        final customerBuildingId =
            customer["BUILDING_ID"]?.toString().trim() ?? "";

        if (customerId.isEmpty || customerBuildingId.isEmpty) continue;
        if (billedCustomerIds.contains(customerId)) continue;
        if (addedCustomerIds.contains(customerId)) continue;

        final buildingShareType =
            shareTypeByBuilding[customerBuildingId] ?? "FULL";
        final buildingSelectedIds =
            selectedIdsByBuilding[customerBuildingId] ?? [];

        bool shouldAdd = false;

        if (buildingShareType == "FULL") {
          shouldAdd = true;
        } else if (buildingShareType == "PARTIAL") {
          shouldAdd = buildingSelectedIds.contains(customerId);
        }

        if (shouldAdd) {
          pendingCustomers.add(customer);
          addedCustomerIds.add(customerId);
        }
      }

      print("✅ Final customer count: ${pendingCustomers.length}");

      return BuildingsData.fromEnquiries(
        pendingCustomers,
        buildingIds,
        selectedIdsByBuilding,
        shareTypeByBuilding,
      );
    } catch (e, stackTrace) {
      print("❌ ERROR: $e");
      print("❌ STACK: $stackTrace");
      return BuildingsData(buildings: {});
    } finally {
      isBuildingLoad = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchSharedToDriverCompletedBuilding(
      var startDate, var endDate, String routeNumber, String regionId) async {
    sharedBuildingCustomersCount = 0;
    isBuildingLoad = true;
    notifyListeners();
    sharedBuildingsData = await fetchSharedCompletedBuildings(
        startDate, endDate, routeNumber, regionId);
    filterSharedBuildingsData = sharedBuildingsData;
    sharedBuildingCustomersCount =
        sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
              return total +
                  building.floors.values.fold<int>(0, (floorTotal, floor) {
                    return floorTotal + floor.enquiries.length;
                  });
            }) ??
            0;
    isBuildingLoad = false;
    notifyListeners();
    debugPrint("fetchSharedCompletedBuildings : $sharedBuildingCustomersCount");
  }

  Future<BuildingsData> fetchSharedCompletedBuildings(
    DateTime startDate,
    DateTime endDate,
    String routeNumber,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(functionName: "fetchSharedCompletedBuildings");
    isBuildingLoad = true;
    notifyListeners();

    debugPrint("route number completed is : $routeNumber");

    final String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    // Run DRIVER_SALES and BILLS queries in parallel (saves time)
    final driverSalesFuture = db
        .collection("DRIVER_SALES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
        .get();

    final billFuture = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get();

    // Wait for both together
    final results = await Future.wait([driverSalesFuture, billFuture]);
    final driverSalesSnapshot = results[0];
    final billSnapshot = results[1];
    session.trackRead('DRIVER_SALES', 'query', driverSalesSnapshot.size);
    session.trackRead('BILLS', 'query', billSnapshot.size);

    // Get unique building IDs
    final buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();

    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }

    // Fetch customers in buildings (handle Firestore whereIn limit of 10 by batching in parallel)
    List<Map<String, dynamic>> rawData = [];
    List<Future<QuerySnapshot<Map<String, dynamic>>>> customerFutures = [];
    for (var i = 0; i < buildingIds.length; i += 10) {
      final chunk = buildingIds.sublist(
          i, math.min(i + 10, buildingIds.length));
      customerFutures.add(
        db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("BUILDING_ID", whereIn: chunk)
            .get(),
      );
    }

    final customerSnapshots = await Future.wait(customerFutures);
    for (var snapshot in customerSnapshots) {
      session.trackRead('CUSTOMERS', 'query', snapshot.size);
      rawData.addAll(snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }));
    }

    // Get billed customer IDs
    final billedCustomerIds = billSnapshot.docs
        .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet();

    // Keep only completed customers (fast lookup using Set)
    final completedCustomers = rawData
        .where((data) =>
            billedCustomerIds.contains((data["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    isBuildingLoad = false;
    notifyListeners();

    session.end();
    return BuildingsData.fromEnquiries(completedCustomers, buildingIds, {}, {});
  }

  Future<void> fetchSharedToDriverCancelledBuilding(
      var startDate, var endDate, String routeNumber, String regionId) async {
    sharedBuildingCustomersCount = 0;
    isBuildingLoad = true;
    notifyListeners();
    sharedBuildingsData = await fetchSharedCancelledBuildings(
        startDate, endDate, routeNumber, regionId);
    filterSharedBuildingsData = sharedBuildingsData;
    sharedBuildingCustomersCount =
        sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
              return total +
                  building.floors.values.fold<int>(0, (floorTotal, floor) {
                    return floorTotal + floor.enquiries.length;
                  });
            }) ??
            0;
    notifyListeners();
    isBuildingLoad = false;
    debugPrint("fetchSharedCompletedBuildings : $sharedBuildingCustomersCount");
  }

  Future<BuildingsData> fetchSharedCancelledBuildings(
    DateTime startDate,
    DateTime endDate,
    String routeNumber,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(functionName: "fetchSharedCancelledBuildings");
    isBuildingLoad = true;
    notifyListeners();

    debugPrint("route number cancelled is : $routeNumber");

    final String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    // Run DRIVER_SALES and CANCELLED BILLS queries in parallel
    final driverSalesFuture = db
        .collection("DRIVER_SALES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
        .get();

    // Fetch ALL bills to determine the latest status
    final billFuture = db
        .collection("BILLS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        // .where("STATUS", isEqualTo: "CANCELLED") // Removed to check latest status
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get();

    final results = await Future.wait([driverSalesFuture, billFuture]);
    final driverSalesSnapshot = results[0];
    final billSnapshot = results[1];
    session.trackRead('DRIVER_SALES', 'query', driverSalesSnapshot.size);
    session.trackRead('BILLS', 'query', billSnapshot.size);

    // Get unique building IDs
    final buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();

    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }

    // Fetch customers in batches (to avoid Firestore whereIn limit of 10 by batching in parallel)
    List<Map<String, dynamic>> rawData = [];
    List<Future<QuerySnapshot<Map<String, dynamic>>>> customerFutures = [];
    for (var i = 0; i < buildingIds.length; i += 10) {
      final chunk = buildingIds.sublist(
          i, math.min(i + 10, buildingIds.length));

      customerFutures.add(
        db
            .collection("CUSTOMERS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("BUILDING_ID", whereIn: chunk)
            .get(),
      );
    }

    final customerSnapshots = await Future.wait(customerFutures);
    for (var snapshot in customerSnapshots) {
      session.trackRead('CUSTOMERS', 'query', snapshot.size);
      rawData.addAll(snapshot.docs.map((doc) {
        final data = doc.data();
        data["id"] = doc.id;
        return data;
      }));
    }

    // Identify customers whose LATEST bill status is CANCELLED
    Map<String, Map<String, dynamic>> latestBills = {};
    Map<String, DateTime> latestBillDates = {};

    for (var doc in billSnapshot.docs) {
      final data = doc.data();
      final customerId = (data["CUSTOMER_ID"] ?? "").toString();
      if (customerId.isEmpty) continue;

      DateTime? addedDate;
      if (data["ADDED_BY_DATE"] is Timestamp) {
        addedDate = (data["ADDED_BY_DATE"] as Timestamp).toDate();
      } else if (data["ADDED_BY_DATE"] is String) {
        addedDate = DateTime.tryParse(data["ADDED_BY_DATE"]);
      }

      if (addedDate == null) continue;

      if (!latestBillDates.containsKey(customerId) ||
          addedDate.isAfter(latestBillDates[customerId]!)) {
        latestBillDates[customerId] = addedDate;
        latestBills[customerId] = data;
      }
    }

    final billedCustomerIds = latestBills.entries
        .where((entry) => (entry.value["STATUS"] ?? "") == "CANCELLED")
        .map((entry) => entry.key)
        .toSet();

    // Keep only customers with cancelled bills (as latest status)
    final cancelledCustomers = rawData
        .where((data) =>
            billedCustomerIds.contains((data["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    isBuildingLoad = false;
    notifyListeners();

    session.end();
    return BuildingsData.fromEnquiries(cancelledCustomers, buildingIds, {}, {});
  }

  bool isLocationSearch = false;
  searchSharedCustomerOrBuildings(String searchQuery) {
    filterSharedBuildingsData = sharedBuildingsData?.searchEnquiries(searchQuery, isLocationSearch);
    if (filterSharedBuildingsData!.buildings.isNotEmpty) {
      if (filterSharedBuildingsData == null ||
          filterSharedBuildingsData!.buildings.isEmpty) return;
      final updatedBuildings =
          filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
        });
        return MapEntry(
            key, building.copyWith(isExpanded: true, floors: updatedFloors));
      });
      filterSharedBuildingsData =
          filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    } else {
      final updatedBuildings =
          filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
        });
        return MapEntry(
            key, building.copyWith(isExpanded: false, floors: updatedFloors));
      });
      filterSharedBuildingsData =
          filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }
    notifyListeners();
  }

  TextEditingController searchSharedDataCt = TextEditingController();
  clearSharedDataCt() {
    searchSharedDataCt.clear();
    notifyListeners();
  }

  bool isBuildingExpanded(String buildingKey) {
    return filterSharedBuildingsData?.buildings[buildingKey]?.isExpanded ??
        false;
  }

  void toggleBuilding(String buildingKey) {
    if (filterSharedBuildingsData == null) return;

    final building =
        filterSharedBuildingsData!.buildings[buildingKey]; // ✅ now finds it
    if (building == null) return;

    final updatedBuilding = building.copyWith(isExpanded: !building.isExpanded);

    final newBuildings =
        Map<String, Building>.from(filterSharedBuildingsData!.buildings);
    newBuildings[buildingKey] = updatedBuilding;
    filterSharedBuildingsData =
        filterSharedBuildingsData!.copyWith(buildings: newBuildings);

    notifyListeners();
  }

// ✅ Updated provider methods (just rename param for clarity)
  void toggleFloor(String buildingKey, String floorName) {
    print('$buildingKey RFRKFNRF $floorName');
    if (filterSharedBuildingsData == null) return;

    final building = filterSharedBuildingsData!.buildings[buildingKey];
    if (building == null) return;
    print('$building KFRKJFRKJF building');
    final floor = building.floors[floorName];
    print('$floor KFMKWRFMRE FMKWKRLMF');
    if (floor == null) return;

    final updatedFloor = floor.copyWith(floorExpanded: !floor.floorExpanded);
    final updatedFloors = Map<String, Floor>.from(building.floors);
    updatedFloors[floorName] = updatedFloor;

    final updatedBuilding = building.copyWith(floors: updatedFloors);
    final updatedBuildings =
        Map<String, Building>.from(filterSharedBuildingsData!.buildings);
    updatedBuildings[buildingKey] = updatedBuilding;

    filterSharedBuildingsData =
        filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }

  bool isFloorExpanded(String buildingKey, String floorName) {
    return filterSharedBuildingsData
            ?.buildings[buildingKey]?.floors[floorName]?.floorExpanded ??
        false;
  }

  searchCustomerOrBuildingsFromShared(String searchQuery) {
    filterSharedBuildingsData = sharedBuildingsData?.searchEnquiries(searchQuery, isLocationSearch);
    if (filterSharedBuildingsData!.buildings.isNotEmpty) {
      if (filterSharedBuildingsData == null ||
          filterSharedBuildingsData!.buildings.isEmpty) return;
      final updatedBuildings =
          filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
        });
        return MapEntry(
            key, building.copyWith(isExpanded: true, floors: updatedFloors));
      });
      filterSharedBuildingsData =
          filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    } else {
      final updatedBuildings =
          filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
        });
        return MapEntry(
            key, building.copyWith(isExpanded: false, floors: updatedFloors));
      });
      filterSharedBuildingsData =
          filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }
    notifyListeners();
  }

  /// Inventory Report ................

  Future<List<StockTransferClass>> fetchStockTransferData() async {
    print("clicked...............");

    List<StockTransferClass> stockTransfers = [];
    Set<String> processedTransferIds = {};

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? routeNumber = prefs.getString('route');

      String startDate = "${_fromDateForReport.year}-${_fromDateForReport.month.toString().padLeft(2,'0')}-${_fromDateForReport.day.toString().padLeft(2,'0')} 00:00:00";

      String endDate = "${_toDateForReport.year}-${_toDateForReport.month.toString().padLeft(2,'0')}-${_toDateForReport.day.toString().padLeft(2,'0')} 23:59:59";




      List<Query> queries = [];

      // ROUTE_NUMBER present
      if (routeNumber != null && routeNumber.isNotEmpty) {
        queries.add(
          FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_BY_TYPE',
                  whereIn: ["Store Manager", "Driver", "Store Operator"])
              .where('ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where('TRANSFER_TYPE', whereIn: ["LOADED", "UNLOADED"]), // fixed
        );

        queries.add(
          FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_BY_TYPE',
                  whereIn: ["Store Manager", "Driver", "Store Operator"])
              .where('ROUTE_NUMBER', arrayContains: routeNumber)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where('TRANSFER_TYPE', whereIn: ["LOADED", "UNLOADED"]),
        );

        queries.add(
          FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('TRANSFER_TO', isEqualTo: 'Route')
              .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where('TRANSFER_TYPE', whereIn: ["LOADED", "UNLOADED"]),
        );

        queries.add(
          FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('TRANSFER_TO', isEqualTo: 'Route')
              .where('TRANSFER_TO_ROUTE_NUMBER', arrayContains: routeNumber)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where('TRANSFER_TYPE', whereIn: ["LOADED", "UNLOADED"]),
        );
      } else {
        // No route filter
        queries.add(
          FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
              .where('TRANSFER_STATUS', isEqualTo: 'Approved')
              .where('ADDED_BY_TYPE',
                  whereIn: ["Store Manager", "Driver", "Store Operator"])
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .where('TRANSFER_TYPE', whereIn: ["LOADED", "UNLOADED"]),
        );
      }

      // Fetch all queries
      for (var query in queries) {
        final snapshot = await query.get();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          String transferId = data['TRANSFER_ID'] ?? '';
          if (transferId.isNotEmpty &&
              !processedTransferIds.contains(transferId)) {
            StockTransferClass transfer = _createStockTransferFromData(data);
            stockTransfers.add(transfer);
            processedTransferIds.add(transferId);
            print("Added Transfer ID: $transferId"); // debug log
          }
        }
      }
    } catch (e) {
      print('Error fetching stock transfers: $e');
    }

    print("Total transfers fetched: ${stockTransfers.length}");
    return stockTransfers;
  }

  StockTransferClass _createStockTransferFromData(Map<String, dynamic> data) {
    return StockTransferClass(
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
  }

  List<List<String>> prepareRouteData(List<StockTransferClass> transfers,
      {bool showAllRoutes = false}) {
    List<List<String>> rows = [];

    print(
        "==== DEBUG: prepareRouteData called with ${transfers.length} transfers ====");
    print("selectedProduct: $selectedProduct");

    for (var transfer in transfers) {
      print("Transfer ID: ${transfer.transferId}");
      print("Transfer Type: ${transfer.transferType}");
      print("Transfer To: ${transfer.transferTo}");
      print("Added By Type: ${transfer.addedByType}");
      print("Route Number: ${transfer.routeNumber}");
      print("Transfer To Route Number: ${transfer.transferToRouteNumber}");

      // Modified condition to include warehouse transfers
      if ((transfer.transferTo == "Route" &&
              (selectedRouteForReport.isEmpty ||
                  transfer.transferToRouteNumber == selectedRouteForReport)) ||
          (transfer.addedByType == "Store Manager" ||
              transfer.addedByType == "Store Operator")) {
        print("✅ Transfer passed condition check");

        final date = transfer.addedDate != null
            ? DateFormat('dd/MM/yyyy')
                .format(DateTime.parse(transfer.addedDate!))
            : '';
        final time = transfer.addedDate != null
            ? DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!))
            : '';

        // Modified to handle warehouse transfers
        String routeName = "";
        if (transfer.transferTo == "Route") {
          routeName = transfer.transferToRouteNumber != null &&
                  transfer.transferToRouteNumber!.isNotEmpty
              ? " ${transfer.transferToRouteNumber}"
              : " ${transfer.routeNumber}";
        } else {
          // For warehouse transfers, show the route number from ROUTE_NUMBER field
          routeName =
              transfer.routeNumber != null && transfer.routeNumber!.isNotEmpty
                  ? " ${transfer.routeNumber}"
                  : " Warehouse";
        }

        print("Route Name: $routeName");

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          print("Processing LOADED transfer");

          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              print("Added LOADED five gallon: $loadedValue");
              rows.add([date, time, routeName, loadedValue, unloadedValue]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
              loadedValue = "${transfer.emptyFiveGallonBottle}";
              print("Added LOADED empty five gallon: $loadedValue");
              rows.add([date, time, routeName, loadedValue, unloadedValue]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            print("Other products count: ${products.length}");
            for (var product in products) {
              print(
                  "Product: ${product['productName']}, Quantity: ${product['quantity']}");
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
                loadedValue = "${product['quantity']}";
                print(
                    "Added LOADED other product: ${product['productName']} = $loadedValue");
                rows.add([date, time, routeName, loadedValue, unloadedValue]);
              }
            }
          }
        } else if (transfer.transferType == "UNLOADED") {
          print("Processing UNLOADED transfer");

          if (transfer.fiveGallonBottle != null &&
              transfer.fiveGallonBottle! > 0) {
            print("Five gallon bottle: ${transfer.fiveGallonBottle}");
            print(
                "Selected product: '$selectedProduct', fiveGallonProductName: '$fiveGallonProductName'");
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
              unloadedValue = "${transfer.fiveGallonBottle}";
              print("✅ Added UNLOADED five gallon: $unloadedValue");
              rows.add([date, time, routeName, loadedValue, unloadedValue]);
            } else {
              print("❌ Product filter not matched for five gallon");
            }
          }

          if (transfer.emptyFiveGallonBottle != null &&
              transfer.emptyFiveGallonBottle! > 0) {
            print(
                "Empty five gallon bottle: ${transfer.emptyFiveGallonBottle}");
            if (selectedProduct.isEmpty ||
                selectedProduct == emptyFiveGallonProductName) {
              unloadedValue = "${transfer.emptyFiveGallonBottle}";
              print("✅ Added UNLOADED empty five gallon: $unloadedValue");
              rows.add([date, time, routeName, loadedValue, unloadedValue]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            print("UNLOADED Other products count: ${products.length}");
            for (var product in products) {
              print(
                  "UNLOADED Product: ${product['productName']}, Quantity: ${product['quantity']}");
              print(
                  "Selected product check: '$selectedProduct' == '${product['productName']}'");
              if (selectedProduct.isEmpty ||
                  selectedProduct == product['productName']) {
                unloadedValue = "${product['quantity']}";
                print(
                    "✅ Added UNLOADED other product: ${product['productName']} = $unloadedValue");
                rows.add([date, time, routeName, loadedValue, unloadedValue]);
              } else {
                print(
                    "❌ Product filter not matched for: ${product['productName']}");
              }
            }
          } else {
            print("❌ No other products found or null");
          }
        }
        print("--- End of transfer processing ---");
      } else {
        print("❌ Transfer failed condition check");
      }
      print("==========================================");
    }

    print("Final rows count: ${rows.length}");
    return rows;
  }

  List<List<String>> prepareExecutiveData(List<StockTransferClass> transfers) {
    List<List<String>> rows = [];

    for (var transfer in transfers) {
      if (transfer.transferTo == "Sales Executive") {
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
            if (selectedProduct.isEmpty ||
                selectedProduct == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
                // "0",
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
                // "0",
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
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
                  // "0",
                ]);
              }
            }
          }
        } else if (transfer.transferType == "UNLOADED") {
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
                // "0",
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
                // "0",
              ]);
            }
          }

          if (transfer.otherProducts != null &&
              transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products =
                transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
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
                  // "0",
                ]);
              }
            }
          }
        }
      }
    }
    return rows;
  }

  /// Product Drop Down   and Filtter function .......

  List<String> productNamesListForReport = [];
  Map<String, String> productCategoryMap = {};
  String fiveGallonProductName = "";
  String emptyFiveGallonProductName = "";
  TextEditingController productController = TextEditingController();
  bool isDefaultSet = false;
  String selectedFilter = '';

  void setSelectedProduct(String productName) {
    productController.text = productName;
    notifyListeners();
  }

  Future<void> getAllProductsNameForReport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsNameForReport',
    );
    try {
      final productData =
          await FirebaseFirestore.instance.collection("PRODUCTS").get();
          session.trackRead('PRODUCTS', 'query', productData.size);
      Set<String> uniqueProductNames = {};

      for (var doc in productData.docs) {
        if (doc.data().containsKey('PRODUCT_NAME') &&
            doc.data().containsKey('PRODUCT_CATEGORY_NAME')) {
          String productName = doc['PRODUCT_NAME'];
          String categoryName = doc['PRODUCT_CATEGORY_NAME'];

          uniqueProductNames.add(productName);
          productCategoryMap[productName] = categoryName;

          if (categoryName == "Five Gallon Bottle") {
            if (productName.toLowerCase().contains("filled")) {
              fiveGallonProductName = productName;
            } else if (productName.toLowerCase().contains("empty")) {
              emptyFiveGallonProductName = productName;
            }
          }
        }
      }

      productNamesListForReport = uniqueProductNames.toList();

      if (!isDefaultSet && fiveGallonProductName.isNotEmpty) {
        productController.text = fiveGallonProductName;
        selectedProduct = fiveGallonProductName;
        isDefaultSet = true;
      }

      notifyListeners();
    } catch (e) {
      print("Errrrror fetching products...... $e");
    }
    finally {
      session.end();
    }
  }

  // filtter function ...

  String selectedProduct = '';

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

  /// Route Filtter ............

  String selectedRouteForReport = '';
  List<String> assignedRoutesForReport = [];
  void setSelectedRouteForReport(String route) {
    selectedRouteForReport = route;
    notifyListeners();
  }

  Future<void> loadRoutesForRegionForReport(String regionName) async {
    assignedRoutesForReport = await getRouteNumbersByRegion(regionName);

    if (assignedRoutesForReport.isEmpty) {
      assignedRoutesForReport = ['No routes found for your region'];
    }

    notifyListeners();
  }

  // date filtter .........
  DateTime _fromDateForReport = DateTime.now();
  DateTime _toDateForReport = DateTime.now();
  bool _isForReport = false;

  DateTime get fromDateForReport => _fromDateForReport;
  DateTime get toDateForReport => _toDateForReport;
  bool get isForReport => _isForReport;

  void resetDates() {
    _fromDateForReport = DateTime.now(); // Or set to null
    _toDateForReport = DateTime.now(); // Or set to null
    notifyListeners();
  }

  void setFromDateForReport(DateTime date) {
    _fromDateForReport = date;
    // If the new from date is after the to date, reset or adjust to date
    if (_toDateForReport != null && _toDateForReport!.isBefore(date)) {
      _toDateForReport = date;
    }
    notifyListeners();
    if (_toDateForReport != null) {
      fetchStockTransferData();
    }
  }

  void setToDateForReport(DateTime date) {
    if (_fromDateForReport != null && date.isBefore(_fromDateForReport!)) {
      print('Invalid to date: $date is before $_fromDateForReport');
      return;
    }
    _toDateForReport = date;
    notifyListeners();
    fetchStockTransferData();
  }

  void toggleForReport(bool value) {
    _isForReport = value;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  Future<void> selectDateForReport(BuildContext context, DateTime initialDate,
      Function(DateTime) onDateSelected,
      {required bool isToDate}) async {
    print(
        'Selecting date: isToDate=$isToDate, _fromDateForReport=$_fromDateForReport');

    // Handle case where _fromDateForReport is null for "to" date picker
    if (isToDate && _fromDateForReport == null) {
      print('Cannot select to date: fromDateForReport is null');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a from date first'),
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    // Set firstDate: for "to" date, use _fromDateForReport; for "from" date, use 2000
    final DateTime firstDate = isToDate && _fromDateForReport != null
        ? _fromDateForReport!
        : DateTime(2000);

    // Set lastDate to today to prevent selecting tomorrow
    final DateTime lastDate = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );

    // Ensure initialDate is within bounds
    final DateTime validInitialDate = initialDate.isBefore(firstDate)
        ? firstDate
        : initialDate.isAfter(lastDate)
            ? lastDate
            : initialDate;

    print(
        'Date picker config: firstDate=$firstDate, initialDate=$validInitialDate, lastDate=$lastDate');

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: validInitialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    print('Picked date: $pickedDate');

    if (pickedDate != null) {
      // Additional validation for "to" date (fallback, should be rare due to firstDate)
      if (isToDate &&
          _fromDateForReport != null &&
          pickedDate.isBefore(_fromDateForReport!)) {
        print(
            'Invalid to date selected: $pickedDate is before $_fromDateForReport');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('To date cannot be before from date'),
            duration: Duration(seconds: 3),
          ),
        );
        return;
      }
      print('Valid date selected: $pickedDate');
      onDateSelected(pickedDate);
    } else {
      print('No date picked');
    }
  }

  /// Special Order Request ........

  List<LoadedClass> productList = [];

  Future<void> reloadStockTransferDataLists() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'reloadStockTransferDataLists',
    );
    try {
      productList.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'query', productData.docs.length);

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();
        Map<String, RegionPrice> regionalPrices =
            _extractRegionalPrices(productMap);
        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          productImage: productMap['PRODUCT_IMAGE'] ?? '',
          quantity: 0,
          regionalPrices: regionalPrices,
        );

        UnloadedClass unloadedProduct = UnloadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          subCategoryId: productMap['SUB_CATEGORY_ID'] ?? '',
          subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
          productImage: productMap['PRODUCT_IMAGE'] ?? '',
          quantity: 0,
        );
        productList.add(loadedProduct);
        unloadedList.add(unloadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    }
    finally {
      session.end();
    }
  }

  // for excesss....

  Future<void> productsForShortageAndExcess() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'productsForShortageAndExcess',
    );
    try {
      loadingList.clear();

      var productData = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'query', productData.docs.length);

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();
        Map<String, RegionPrice> regionalPrices =
            _extractRegionalPrices(productMap);
        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          productImage: productMap['PRODUCT_IMAGE'] ?? '',
          quantity: 0,
          regionalPrices: regionalPrices,
          itemCode: productMap['ITEM_CODE'] ?? '',
        );

        loadingList.add(loadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    }
    finally {
      session.end();
    }
  }

  // add Special Order .......

  Future<void> addSpecialRequest() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addSpecialRequest',
    );
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    String transferId = DateTime.now().millisecondsSinceEpoch.toString();

    List<LoadedClass> petBottlesWithQuantity = loadingList
        .where((product) =>
            product.productCategory == "Pet Bottles" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<LoadedClass> accessoriesWithQuantity = productList
        .where((product) =>
            product.productCategory == "Accessories" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<LoadedClass> othersWithQuantity = productList
        .where((product) =>
            product.productCategory == "Others" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<Map<String, dynamic>> loadedProducts = [];

    for (var product in petBottlesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
      });
    }

    // Add accessories
    for (var product in accessoriesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
      });
    }

    for (var product in othersWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
      });
    }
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

    String addedDate =
        "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2,'0')}-"
        "${uaeDate.day.toString().padLeft(2,'0')} "
        "${uaeDate.hour.toString().padLeft(2,'0')}:"
        "${uaeDate.minute.toString().padLeft(2,'0')}:"
        "${uaeDate.second.toString().padLeft(2,'0')}";
    if (loadedProducts.isNotEmpty ||
        int.tryParse(loadingFiveGallonBottleController.text)! > 0) {
      DateTime now = DateTime.now();
      DateTime forOperator = DateTime(now.year, now.month, now.day + 1);

      Map<String, dynamic> orderDate = {
        "ID": id,
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "ROUTE_ID": currentStaffDetails?.staffRouteId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": addedDate,
        "VIEW_DATE": forOperator,
        "FILLED_FIVE_GALLON_BOTTLE":
            int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
      };

      db.collection("SPECIAL_ORDER_REQUEST").doc(id).set(orderDate);
      session.trackWrite('SPECIAL_ORDER_REQUEST', 'doc');
      this.specialOrderItems = [];

      int fiveGallonQuantity =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      if (fiveGallonQuantity > 0) {
        this.specialOrderItems.add({
          'label': 'Filled Five Gallon Bottle',
          'count': fiveGallonQuantity
        });
      }

      for (var product in loadedProducts) {
        this.specialOrderItems.add(
            {'label': product['productName'], 'count': product['quantity']});
      }

      // await getSpecialOrders();
      notifyListeners();

      loadingFiveGallonBottleController.clear();

      for (var product in loadingList) {
        product.controller.clear();
      }

      for (var product in productList) {
        product.controller.clear();
      }
    }
    session.end();
  }

  List<Map<String, dynamic>> specialOrderItems = [];
  List<SpecialOrderModelClass> specialOrderList = [];
  bool isLoadingSpecialOrders = false;

  Future<void> getSpecialOrders() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSpecialOrders',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? routeNumber = prefs.getString('route');
    try {
      isLoadingSpecialOrders = true;
      notifyListeners();

      specialOrderItems = [];
      specialOrderList = [];

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final db = FirebaseFirestore.instance;
      QuerySnapshot querySnapshot = await db
          .collection("SPECIAL_ORDER_REQUEST")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .get();
          session.trackRead('SPECIAL_ORDER_REQUEST', 'query', querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        SpecialOrderModelClass orderModel =
            SpecialOrderModelClass.fromFirestore(doc.id, data);
        specialOrderList.add(orderModel);

        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          specialOrderItems
              .add({'label': '5 Gallon Bottle', 'count': filledBottles});
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          specialOrderItems.add(
              {'label': product['productName'], 'count': product['quantity']});
        }
      }

      isLoadingSpecialOrders = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching special orders: $error");
      isLoadingSpecialOrders = false;
      clearControllers();
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  /// addDamage ........

  int _totalDamagedCount = 0;

  int get totalDamagedCount => _totalDamagedCount;
  bool _isSubmittingDamage = false;
  bool get isSubmittingDamage => _isSubmittingDamage;
  Future<void> addDamage() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDamage',
    );
    String id = DateTime.now().millisecondsSinceEpoch.toString();

    int filledFiveGallonCount =
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    int emptyFiveGallonCount =
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

    if (filledFiveGallonCount > 0 || emptyFiveGallonCount > 0) {
      DateTime now = DateTime.now();
      _isSubmittingDamage = true;
      notifyListeners();
      List<Map<String, dynamic>> damageItems = [];

      for (var item in unloadedList) {
        int quantity = int.tryParse(item.controller.text) ?? 0;
        if (quantity > 0) {
          damageItems.add({
            "productCategory": item.productCategory,
            "productId": item.productId,
            "productName": item.productName,
            "quantity": quantity,
          });
        }
      }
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

      String addedDate =
          "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2,'0')}-"
          "${uaeDate.day.toString().padLeft(2,'0')} "
          "${uaeDate.hour.toString().padLeft(2,'0')}:"
          "${uaeDate.minute.toString().padLeft(2,'0')}:"
          "${uaeDate.second.toString().padLeft(2,'0')}";
      Map<String, dynamic> damageData = {
        "ID": id,
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "ROUTE_ID": currentStaffDetails?.staffRouteId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": addedDate,
        "UNLOADED": "NO",
        "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
        "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
        "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
        "DAMAGE_ITEMS": damageItems,
      };

      await db.collection("MARK_DAMAGE").doc(id).set(damageData);
      session.trackWrite('MARK_DAMAGE', 'doc');

      await calculateCurrentStock();
      String routeId = (currentStaffDetails?.staffRouteId ?? []).join();
      await getDamageDataHome();
      await fetchDriverStatus(routeId);
      print("Before fetch: $_totalDamagedCount");
      print("After fetch: $_totalDamagedCount");

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      _isSubmittingDamage = false;
      notifyListeners();
    }
    session.end();
  }

  /// for salesMen replace clik time add the damage.........

  bool isReplacing = false;
  Future<void> addReplacementDamageAdd({
    required int count,
    required String ticketId,
    required String routeNumber,
    required String regionId,
    required String routeId,
    required Map<String, dynamic> customerData,
    required BuildContext context,
  })
  async {
    try {
      final salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      DateTime now = DateTime.now();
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

      String addedDate =
          "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2,'0')}-"
          "${uaeDate.day.toString().padLeft(2,'0')} "
          "${uaeDate.hour.toString().padLeft(2,'0')}:"
          "${uaeDate.minute.toString().padLeft(2,'0')}:"
          "${uaeDate.second.toString().padLeft(2,'0')}";
      isReplacing = true;
      notifyListeners();
      salesManProvider.ticketPendingTasks
          .removeWhere((task) => task.docId == ticketId);
      salesManProvider.notifyListeners();
      Map<String, dynamic> damageData = {
        "ID": id,
        "ROUTE_NUMBER": [routeNumber],
        "REGION_ID": regionId,
        "ROUTE_ID": [routeId],
        "ADDED_BY_TYPE": "Driver",
        "ADDED_DATE": addedDate,
        "UNLOADED": "NO",
        "FROM": "SALESMAN_REPLACE",
        "FILLED_FIVE_GALLON_BOTTLE": count,
        "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
        "CUSTOMER_DATA": customerData,
      };

      await db.collection("MARK_DAMAGE").doc(id).set(damageData);

      await calculateCurrentStockReplacement(regionId, routeId, routeNumber);
      await getDamageDataHomeReplace(routeNumber, regionId);
      await fetchDriverStatus(routeId);

      isReplacing = false;
      notifyListeners();
    } catch (e) {
      print(" Error adding replacement damage: $e");
      isReplacing = false;
      notifyListeners();
    }
  }

  Future<void> addReplacementDamageAddExecutive({
    required int count,
    required String ticketId,
    required String routeNumber,
    required String regionId,
    required String staffId,
    required BuildContext context,
    required Map<String, dynamic> customerData,
  })
  async {
    try {
      final salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      DateTime now = DateTime.now();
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

      String addedDate =
          "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2,'0')}-"
          "${uaeDate.day.toString().padLeft(2,'0')} "
          "${uaeDate.hour.toString().padLeft(2,'0')}:"
          "${uaeDate.minute.toString().padLeft(2,'0')}:"
          "${uaeDate.second.toString().padLeft(2,'0')}";
      final value = Provider.of<SalesExecutiveProvider>(context, listen: false);
      isReplacing = true;
      notifyListeners();
      salesManProvider.ticketPendingTasks
          .removeWhere((task) => task.docId == ticketId);
      salesManProvider.notifyListeners();
      Map<String, dynamic> damageData = {
        "ID": id,
        "ROUTE_NUMBER": [routeNumber],
        "REGION_ID": regionId,
        'ADDED_BY': staffId,
        "ADDED_BY_TYPE": "Sales Executive",
        "ADDED_DATE": addedDate,
        "UNLOADED": "NO",
        "FROM": "SALES_EXECUTIVE_REPLACE",
        "FILLED_FIVE_GALLON_BOTTLE": count,
        "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
        "CUSTOMER_DATA": customerData,
      };

      await db.collection("MARK_DAMAGE").doc(id).set(damageData);

      await value.calculateCurrentStockReplace(staffId!);
      await value.getDamageExeReplace(staffId!);
      await value.fetchVehicleStatus(staffId!);

      isReplacing = false;
      notifyListeners();
    } catch (e) {
      print(" Error adding replacement damage: $e");
      isReplacing = false;
      notifyListeners();
    }
  }

  Future<void> calculateCurrentStock() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateCurrentStock',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String? routeNumber = prefs.getString('route');
      String routeId = routeIdList.first;
      print(
          "Calculating stock for routeId: $routeId, routeNumber: $routeNumber, regionId: $regionId");
      DateTime now = DateTime.now();
      DateTime startOfToday = DateTime(now.year, now.month, now.day);
      DateTime startOfTomorrow = startOfToday.add(Duration(days: 1));

      String startDate = "${startOfToday.year}-${startOfToday.month.toString().padLeft(2,'0')}-${startOfToday.day.toString().padLeft(2,'0')} 00:00:00";
      String endDate = "${startOfTomorrow.year}-${startOfTomorrow.month.toString().padLeft(2,'0')}-${startOfTomorrow.day.toString().padLeft(2,'0')} 00:00:00";

      print("Fetching damage data...");
      var damageFilledQuery = db
          .collection('MARK_DAMAGE')
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where('ROUTE_ID', arrayContains: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThan: endDate);

      final damageFilledAgg = await damageFilledQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
          session.trackRead('MARK_DAMAGE', 'query', 1);
      final damageEmptyAgg = await damageFilledQuery
          .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
          .get();
          session.trackRead('MARK_DAMAGE', 'query', 1);

      int totalDamagedFilled =
          damageFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalDamagedEmpty =
          damageEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var loadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final loadedFilledAgg =
          await loadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
          session.trackRead('MARK_DAMAGE', 'query', 1);
      final loadedEmptyAgg =
          await loadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();
          session.trackRead('MARK_DAMAGE', 'query', 1);

      int totalLoadedFilled =
          loadedFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalLoadedEmpty =
          loadedEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var unloadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final unloadedFilledAgg =
          await unloadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
          session.trackRead('MARK_DAMAGE', 'query', 1);
      final unloadedEmptyAgg =
          await unloadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();
          session.trackRead('MARK_DAMAGE', 'query', 1);

      int totalUnloadedFilled =
          unloadedFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalUnloadedEmpty =
          unloadedEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var sentQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where('ROUTE_ID', arrayContains: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final sentFilledAgg =
          await sentQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final sentEmptyAgg =
          await sentQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();

      int totalSentFilled =
          sentFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalSentEmpty =
          sentEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var salesQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER','CUSTOMER CARE'])
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);

      final salesFilledAgg =
          await salesQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final salesReturnAgg =
          await salesQuery.aggregate(sum('RETURN_BOTTLES')).get();
      final focBottlesAgg =
          await salesQuery.aggregate(sum('FOC_BOTTLES')).get();
      final mfocBottlesAgg =
          await salesQuery.aggregate(sum('M_FOC_BOTTLES')).get();
      print(focBottlesAgg);
      print(mfocBottlesAgg);
      print("mfocBottlesAgg123");
      int totalSoldFilled =
          salesFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalReturnedEmpty =
          salesReturnAgg.getSum('RETURN_BOTTLES')?.toInt() ?? 0;
      int totalFocBottles = focBottlesAgg.getSum('FOC_BOTTLES')?.toInt() ?? 0;
      int totalmFocBottles =
          mfocBottlesAgg.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;

      int finalFilledStock = totalLoadedFilled -
          totalUnloadedFilled -
          totalSoldFilled -
          totalDamagedFilled -
          totalSentFilled -
          totalFocBottles -
          totalmFocBottles;
      int finalEmptyStock = totalLoadedEmpty -
          totalUnloadedEmpty +
          totalReturnedEmpty -
          totalDamagedEmpty -
          totalSentEmpty;

      print(totalFocBottles);
      print(totalmFocBottles);
      print("mfocBottlesAgg123456");

      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: routeId)
          .get();
          session.trackRead('STOCKS', 'query', stockDoc.size);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for route $routeId");
        return;
      }

      final stockDocId = stockDoc.docs.first.id;
      final stockData = stockDoc.docs.first.data();
      final batch = FirebaseFirestore.instance.batch();

      final mainDocUpdate = <String, dynamic>{
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': finalFilledStock,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': finalEmptyStock,
        'LAST_UPDATED': Timestamp.now(),
      };

      batch.update(
          FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
          mainDocUpdate);
      session.trackUpdate('STOCKS', 'doc');
      String? filledBottleId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString();
      String? emptyBottleId =
          stockData['EMPTY_FIVE_GALLON_BOTTLE_ID']?.toString();

      print(
          "Updating products - FilledID: $filledBottleId, EmptyID: $emptyBottleId");

      if (filledBottleId != null && filledBottleId.isNotEmpty) {
        final filledProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: filledBottleId)
            .get();
            session.trackRead('STOCKS', 'query', 1);

        if (filledProductQuery.docs.isNotEmpty) {
          batch.update(filledProductQuery.docs.first.reference, {
            'STOCK': finalFilledStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          session.trackUpdate('STOCKS', 'doc');
          print("Filled product batch update added");
        } else {
          print("Filled product document not found in PRODUCTS subcollection");
        }
      }

      if (emptyBottleId != null && emptyBottleId.isNotEmpty) {
        final emptyProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: emptyBottleId)
            .get();
            session.trackRead('STOCKS', 'query', 1);

        if (emptyProductQuery.docs.isNotEmpty) {
          batch.update(emptyProductQuery.docs.first.reference, {
            'STOCK': finalEmptyStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          session.trackUpdate('STOCKS', 'doc');
          print("Empty product batch update added");
        } else {
          print("Empty product document not found in PRODUCTS subcollection");
        }
      }

      print(
          "Final Stock => Filled: $finalFilledStock, Empty: $finalEmptyStock, DamageFilled: $totalDamagedFilled, DamageEmpty: $totalDamagedEmpty");

      await batch.commit();
      print("STOCKS and PRODUCTS updated successfully");
    } catch (e) {
      print("Error calculating stock: $e");
    }
    finally {
      session.end();
    }
  }

  Future<void> calculateCurrentStockReplacement(
      String regionId, String routeId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateCurrentStockReplacement',
    );
    try {
      print("Calculating stock for routeId: $routeId,  regionId: $regionId");
      DateTime now = DateTime.now();
      DateTime startOfToday = DateTime(now.year, now.month, now.day);
      DateTime startOfTomorrow = startOfToday.add(Duration(days: 1));

      String startDate = "${startOfToday.year}-${startOfToday.month.toString().padLeft(2,'0')}-${startOfToday.day.toString().padLeft(2,'0')} 00:00:00";
      String endDate = "${startOfTomorrow.year}-${startOfTomorrow.month.toString().padLeft(2,'0')}-${startOfTomorrow.day.toString().padLeft(2,'0')} 00:00:00";
      print("Fetching damage data...");
      var damageFilledQuery = db
          .collection('MARK_DAMAGE')
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where('ROUTE_ID', arrayContains: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThan: endDate);

      final damageFilledAgg = await damageFilledQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      final damageEmptyAgg = await damageFilledQuery
          .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
          .get();

      int totalDamagedFilled =
          damageFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalDamagedEmpty =
          damageEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var loadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final loadedFilledAgg =
          await loadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final loadedEmptyAgg =
          await loadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();

      int totalLoadedFilled =
          loadedFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalLoadedEmpty =
          loadedEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var unloadedQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final unloadedFilledAgg =
          await unloadedQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final unloadedEmptyAgg =
          await unloadedQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();

      int totalUnloadedFilled =
          unloadedFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalUnloadedEmpty =
          unloadedEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var sentQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where('ROUTE_ID', arrayContains: routeId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      final sentFilledAgg =
          await sentQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final sentEmptyAgg =
          await sentQuery.aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE')).get();

      int totalSentFilled =
          sentFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalSentEmpty =
          sentEmptyAgg.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;

      var salesQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER','CUSTOMER CARE'])
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);

      final salesFilledAgg =
          await salesQuery.aggregate(sum('FILLED_FIVE_GALLON_BOTTLE')).get();
      final salesReturnAgg =
          await salesQuery.aggregate(sum('RETURN_BOTTLES')).get();
      final focBottlesAgg =
          await salesQuery.aggregate(sum('FOC_BOTTLES')).get();
      final mfocBottlesAgg =
          await salesQuery.aggregate(sum('M_FOC_BOTTLES')).get();

      int totalSoldFilled =
          salesFilledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      int totalReturnedEmpty =
          salesReturnAgg.getSum('RETURN_BOTTLES')?.toInt() ?? 0;
      int totalFocBottles = focBottlesAgg.getSum('FOC_BOTTLES')?.toInt() ?? 0;
      int totalmFocBottles =
          mfocBottlesAgg.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;

      int finalFilledStock = totalLoadedFilled -
          totalUnloadedFilled -
          totalSoldFilled -
          totalDamagedFilled -
          totalSentFilled -
          totalFocBottles -
          totalmFocBottles;
      int finalEmptyStock = totalLoadedEmpty -
          totalUnloadedEmpty +
          totalReturnedEmpty -
          totalDamagedEmpty -
          totalSentEmpty;

      final stockDoc = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: routeId)
          .get();
      session.trackRead('STOCKS', 'query', stockDoc.size);

      if (stockDoc.docs.isEmpty) {
        print("No STOCK document found for route $routeId");
        return;
      }

      final stockDocId = stockDoc.docs.first.id;
      final stockData = stockDoc.docs.first.data();
      final batch = FirebaseFirestore.instance.batch();

      final mainDocUpdate = <String, dynamic>{
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': finalFilledStock,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': finalEmptyStock,
        'LAST_UPDATED': Timestamp.now(),
      };

      batch.update(
          FirebaseFirestore.instance.collection('STOCKS').doc(stockDocId),
          mainDocUpdate);
      session.trackUpdate('STOCKS', 'doc');
      String? filledBottleId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString();
      String? emptyBottleId =
          stockData['EMPTY_FIVE_GALLON_BOTTLE_ID']?.toString();

      print(
          "Updating products - FilledID: $filledBottleId, EmptyID: $emptyBottleId");

      if (filledBottleId != null && filledBottleId.isNotEmpty) {
        final filledProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: filledBottleId)
            .get();
        session.trackRead('STOCKS', 'query', 1);

        if (filledProductQuery.docs.isNotEmpty) {
          batch.update(filledProductQuery.docs.first.reference, {
            'STOCK': finalFilledStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          session.trackUpdate('STOCKS', 'doc');
          print("Filled product batch update added");
        } else {
          print("Filled product document not found in PRODUCTS subcollection");
        }
      }

      if (emptyBottleId != null && emptyBottleId.isNotEmpty) {
        final emptyProductQuery = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(stockDocId)
            .collection('PRODUCTS')
            .where('PRODUCT_ID', isEqualTo: emptyBottleId)
            .get();
        session.trackRead('STOCKS', 'query', emptyProductQuery.size);

        if (emptyProductQuery.docs.isNotEmpty) {
          batch.update(emptyProductQuery.docs.first.reference, {
            'STOCK': finalEmptyStock,
            'LAST_UPDATE': Timestamp.now(),
          });
          session.trackUpdate('STOCKS', 'doc');
          print("Empty product batch update added");
        } else {
          print("Empty product document not found in PRODUCTS subcollection");
        }
      }

      print(
          "Final Stock => Filled replace: $finalFilledStock, Empty: $finalEmptyStock, DamageFilled: $totalDamagedFilled, DamageEmpty: $totalDamagedEmpty");

      await batch.commit();
      print("STOCKS and PRODUCTS updated successfully");
    } catch (e) {
      print("Error calculating stock: $e");
    } finally {
      session.end();
    }
  }

  Future<DamageModel?> fetchTodayDamage() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayDamage',
    );
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final startOfTomorrow = startOfToday.add(const Duration(days: 1));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    List<String> routeIdList = prefs.getStringList('routeId') ?? [];
    String? routeNumber = prefs.getString('route');
    String routeId = routeIdList.first;
    String startDate = "${startOfToday.year}-${startOfToday.month.toString().padLeft(2,'0')}-${startOfToday.day.toString().padLeft(2,'0')} 00:00:00";
    String endDate = "${startOfTomorrow.year}-${startOfTomorrow.month.toString().padLeft(2,'0')}-${startOfTomorrow.day.toString().padLeft(2,'0')} 00:00:00";
    final snapshot = await db
        .collection("MARK_DAMAGE")
        .where('ADDED_BY_TYPE', isEqualTo: "Driver")
        .where('ROUTE_ID', arrayContains: routeId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_DATE", isLessThan: endDate)
        .get();
        session.trackRead('MARK_DAMAGE', 'query', snapshot.size);

    session.end();
    if (snapshot.docs.isNotEmpty) {
      return DamageModel.fromMap(snapshot.docs.first.data());
    }
    return null;
  }

  Future<void> updateDamage(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateDamage',
    );
    int filledFiveGallonCount =
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    int emptyFiveGallonCount =
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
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

    String addedDate =
        "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2,'0')}-"
        "${uaeDate.day.toString().padLeft(2,'0')} "
        "${uaeDate.hour.toString().padLeft(2,'0')}:"
        "${uaeDate.minute.toString().padLeft(2,'0')}:"
        "${uaeDate.second.toString().padLeft(2,'0')}";
    await db.collection("MARK_DAMAGE").doc(docId).update({
      "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
      "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
      "ADDED_DATE": addedDate,
    });
    session.trackUpdate('MARK_DAMAGE', 'doc');

    await calculateCurrentStock();
    String routeId = (currentStaffDetails?.staffRouteId ?? []).join();
    await getDamageDataHome();
    await fetchDriverStatus(routeId);

    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();

    notifyListeners();
    session.end();
  }

  bool hasTodayDamageData = false;
  bool hasTodayClosingData = false;
  String damageButtonText = "Mark Damage";

  Future<void> checkTodayDamageData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkTodayDamageData',
    );
    print("Checking today's damage data...");
    try {
      DateTime today = DateTime.now();
      String todayDateString =
          "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String routeId = routeIdList.first;
      print(
          "Checking damage for userId: $userId, routeId: $routeId, today: $todayDateString");
      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where("ROUTE_ID", arrayContains: routeId)
          .where("ADDED_BY", isEqualTo: userId)
          .get();
      session.trackRead('MARK_DAMAGE', 'query', querySnapshot.size);
      if (querySnapshot.docs.isEmpty) {
        print("No damage data found for today.");
        return;
      }
      bool foundTodayData = false;

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['ADDED_DATE'] != null) {
          DateTime addedDate;

          if (data['ADDED_DATE'] is Timestamp) {
            addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else if (data['ADDED_DATE'] is DateTime) {
            addedDate = data['ADDED_DATE'];
          } else {
            continue;
          }

          String addedDateString =
              "${addedDate.year}-${addedDate.month.toString().padLeft(2, '0')}-${addedDate.day.toString().padLeft(2, '0')}";

          if (addedDateString == todayDateString) {
            foundTodayData = true;
            break;
          }
        }
      }

      hasTodayDamageData = foundTodayData;
      damageButtonText = hasTodayDamageData ? "Edit Damage" : "Mark Damage";

      notifyListeners();

      print("Today damage data exists: $hasTodayDamageData");
      print("Button text: $damageButtonText");
    } catch (e) {
      print("Error checking today damage dataAAAAAAAAAAAA: $e");
      hasTodayDamageData = false;
      damageButtonText = "Mark Damage";
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  Future<void> checkTodayClosingData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkTodayClosingData',
    );
    try {
      DateTime today = DateTime.now();
      String todayDateString =
          "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String routeId = routeIdList.first;

      QuerySnapshot querySnapshot = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("STATUS", isEqualTo: "Closed")
          .get();
          session.trackRead('DAILY_CLOSING', 'query', querySnapshot.size);
      if (querySnapshot.docs.isEmpty) {
        print("No damage data found for today.");
        return;
      }
      bool foundTodayData = false;

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        if (data['CLOSED_BY_DATE'] != null) {
          DateTime closedDate;

          if (data['CLOSED_BY_DATE'] is Timestamp) {
            closedDate = (data['CLOSED_BY_DATE'] as Timestamp).toDate();
          } else if (data['CLOSED_BY_DATE'] is DateTime) {
            closedDate = data['CLOSED_BY_DATE'];
          } else {
            continue;
          }

          String closedDateString =
              "${closedDate.year}-${closedDate.month.toString().padLeft(2, '0')}-${closedDate.day.toString().padLeft(2, '0')}";

          if (closedDateString == todayDateString) {
            foundTodayData = true;
            break;
          }
        }
      }

      hasTodayClosingData = foundTodayData;
      notifyListeners();

      print("Today closing data exists: $hasTodayClosingData");
      print("Button text: $damageButtonText");
    } catch (e) {
      print("Error checking today closing dataaaaaaaaaaaaaaaaa: $e");
      hasTodayClosingData = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  int _totalDamagedCountHome = 0;
  int _stockTransferDamageSum = 0;
  int _finalDamagedCount = 0;
  int get stockTransferDamageSum => _stockTransferDamageSum;
  int get finalDamagedCount => _finalDamagedCount;

  int get totalDamagedCountHome => _totalDamagedCountHome;

  Future<void> getDamageDataHome() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDamageDataHome',
    );
    print("cndvdufvzcxczxczxczxbdubu $istockLoading");
    if (istockLoading) {
      print("Already loading... prevent double call");
      return;
    }
    try {
      istockLoading = true;
      notifyListeners();
      _totalDamagedCountHome = 0;
      _finalDamagedCount = 0;
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? routeNumber = prefs.getString('route');
      String? regionId = prefs.getString('regionId');
      print("regionid $regionId");
      print("route $routeNumber");

      final baseQuery = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where("ROUTE_NUMBER", arrayContains: routeNumber);

      final countSnapshot = await baseQuery.count().get();
      session.trackRead('MARK_DAMAGE', 'query', countSnapshot.count ?? 0);

      if ((countSnapshot.count ?? 0) == 0) {
        log("No damage data found for today.");
        return;
      }


      final filledResult = await baseQuery
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      totalFilledDamage =
          (filledResult.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0).toInt();


      final emptyResult = await baseQuery
          .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
          .get();
      totalEmptyDamage =
          (emptyResult.getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0).toInt();

      int totalDamagedBottles = totalFilledDamage + totalEmptyDamage;
      _totalDamagedCountHome = totalDamagedBottles;
      print("total damage  $totalDamagedBottles");

      await getStockTransferDamageSum();
      istockLoading = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
    }
    finally {
      session.end();
    }
  }

  Future<void> getDamageDataHomeReplace(
      String routeNumber, String regionId) async {
    print("cndvdufvbdasdsdsdubu $istockLoading");
    if (istockLoading) {
      print("Already loading... prevent double call");
      return;
    }
    final session = FirestoreLogger.I.startSession(functionName: "getDamageDataHomeReplace");
    try {
      istockLoading = true;
      notifyListeners();
      _totalDamagedCountHome = 0;
      _finalDamagedCount = 0;
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          // .where("UNLOADED", isEqualTo: "NO")
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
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
      _totalDamagedCountHome = totalDamagedBottles;
      print("total damage  $totalDamagedBottles");

      await getStockTransferDamageSumReplace(routeNumber, regionId);
      istockLoading = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
    } finally {
      session.end();
    }
  }

  Future<void> getStockTransferDamageSum() async {
    print("asdfadfawgsdgasdgsdf");
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferDamageSum',
    );
    try {
      _finalDamagedCount = 0;
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? routeNumber = prefs.getString('route');
      String? regionId = prefs.getString('regionId');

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
        _finalDamagedCount = _totalDamagedCountHome - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCountHome;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCountHome");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCountHome");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCountHome;
    }
    finally {
      session.end();
    }
  }

  Future<void> getStockTransferDamageSumReplace(

      String routeNumber, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockTransferDamageSumReplace',
    );
    try {
      print("Affsfasdfasfsdfsfsdfsdf");
      _finalDamagedCount = 0;
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";


      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', querySnapshot.docs.length);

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
        _finalDamagedCount = _totalDamagedCountHome - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCountHome;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCountHome");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCountHome");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCountHome;
    } finally {
      session.end();
    }
  }

  Future<void> getDamageDataForSalesManager(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDamageDataForSalesManager',
    );
    try {
      _totalDamagedCountHome = 0;
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";


      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_ID", arrayContains: routeId)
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

      _totalDamagedCountHome = totalDamagedBottles;
      print("total damage  $totalDamagedBottles");
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
    }
    finally {
      session.end();
    }
  }

  String _selectedExcessShortageTab = "Shortage";
  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  bool isLoadingExcessShortage = false;

  String get selectedExcessShortageTab => _selectedExcessShortageTab;

  void setExcessShortageTab(String tab) {
    _selectedExcessShortageTab = tab;
    notifyListeners();
  }

  bool isShortageLoading = false;
  String? currentRemark;
  Future<void> addExcessOrShortage() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addExcessOrShortage',
    );
    //
    // isShortageLoading = true;
    // notifyListeners();
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    String transferId = DateTime.now().millisecondsSinceEpoch.toString();
    String userRegion = currentStaffDetails?.staffRegion ?? '';

    List<LoadedClass> petBottlesWithQuantity = productList
        .where((product) =>
            product.productCategory == "Pet Bottles" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<LoadedClass> accessoriesWithQuantity = productList
        .where((product) =>
            product.productCategory == "Accessories" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<LoadedClass> othersWithQuantity = productList
        .where((product) =>
            product.productCategory == "Others" &&
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    List<Map<String, dynamic>> loadedProducts = [];
    Map<String, dynamic> getRegionPrice(LoadedClass product) {
      if (product.regionalPrices != null &&
          product.regionalPrices!.containsKey(userRegion)) {
        RegionPrice regionPrice = product.regionalPrices![userRegion]!;
        return {
          'PRICE': regionPrice.price,
          'OFFER_PRICE': regionPrice.offerPrice,
          'OFF_PRICE': regionPrice.offPrice,
        };
      }
      return {
        'PRICE': 0.0,
        'OFFER_PRICE': 0.0,
        'OFF_PRICE': 0.0,
      };
    }

    Map<String, dynamic> getRegionPriceFromProductClass(ProductClass product) {
      RegionPrice? regionPrice = product.getPriceForRegion(userRegion);
      if (regionPrice != null) {
        return {
          'PRICE': regionPrice.price,
          'OFFER_PRICE': regionPrice.offerPrice,
          'OFF_PRICE': regionPrice.offPrice,
        };
      }
      return {
        'PRICE': 0.0,
        'OFFER_PRICE': 0.0,
        'OFF_PRICE': 0.0,
      };
    }

    for (var product in petBottlesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      Map<String, dynamic> priceData = getRegionPrice(product);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
        'PRICE': priceData['PRICE'],
        'OFFER_PRICE': priceData['OFFER_PRICE'],
        'OFF_PRICE': priceData['OFF_PRICE'],
      });
    }

    // Add accessories
    for (var product in accessoriesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      Map<String, dynamic> priceData = getRegionPrice(product);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
        'PRICE': priceData['PRICE'],
        'OFFER_PRICE': priceData['OFFER_PRICE'],
        'OFF_PRICE': priceData['OFF_PRICE'],
      });
    }

    for (var product in othersWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      Map<String, dynamic> priceData = getRegionPrice(product);
      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
        'PRICE': priceData['PRICE'],
        'OFFER_PRICE': priceData['OFFER_PRICE'],
        'OFF_PRICE': priceData['OFF_PRICE'],
      });
    }
    int filledBottleQuantity =
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    if (filledBottleQuantity > 0) {
      Map<String, dynamic> filledBottlePrice = {
        'PRICE': 0.0,
        'OFFER_PRICE': 0.0,
        'OFF_PRICE': 0.0
      };

      if (fiveGallonList.isNotEmpty) {
        ProductClass filledBottle = fiveGallonList.first;
        filledBottlePrice = getRegionPriceFromProductClass(filledBottle);
      }

      loadedProducts.add({
        'productName': fiveGallonList.isNotEmpty
            ? fiveGallonList.first.productName
            : 'Filled Five Gallon Bottle',
        'productCategory': 'Five Gallon Bottle',
        'productId':
            fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
        'quantity': filledBottleQuantity,
        'transferId': transferId,
        'PRICE': filledBottlePrice['PRICE'],
        'OFFER_PRICE': filledBottlePrice['OFFER_PRICE'],
        'OFF_PRICE': filledBottlePrice['OFF_PRICE'],
      });
    }

    int emptyBottleQuantity =
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
    if (emptyBottleQuantity > 0) {
      Map<String, dynamic> emptyBottlePrice = {
        'PRICE': 0.0,
        'OFFER_PRICE': 0.0,
        'OFF_PRICE': 0.0
      };

      if (emptyFiveGallonList.isNotEmpty) {
        ProductClass emptyBottle = emptyFiveGallonList.first;
        emptyBottlePrice = getRegionPriceFromProductClass(emptyBottle);
      }

      loadedProducts.add({
        'productName': emptyFiveGallonList.isNotEmpty
            ? emptyFiveGallonList.first.productName
            : 'Empty Five Gallon Bottle',
        'productCategory': 'Five Gallon Bottle',
        'productId': emptyFiveGallonList.isNotEmpty
            ? emptyFiveGallonList.first.productId
            : '',
        'quantity': emptyBottleQuantity,
        'transferId': transferId,
        'PRICE': emptyBottlePrice['PRICE'],
        'OFFER_PRICE': emptyBottlePrice['OFFER_PRICE'],
        'OFF_PRICE': emptyBottlePrice['OFF_PRICE'],
      });
    }

    if (loadedProducts.isNotEmpty ||
        int.tryParse(loadingFiveGallonBottleController.text)! > 0) {
      DateTime now = DateTime.now();
      DateTime forOperator = DateTime(now.year, now.month, now.day + 1);

      Map<String, dynamic> orderDate = {
        "ID": id,
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "ROUTE_ID": currentStaffDetails?.staffRouteId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_NAME": currentStaffDetails?.staffName ?? "",
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": now,
        "ORDER_STATUS": 'PENDING',
        "APPROVAL_STATUS": 'PENDING',
        "TYPE": _selectedExcessShortageTab,
        "FILLED_FIVE_GALLON_BOTTLE":
            int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
            int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "REMARK": currentRemark ?? "",
      };

      await db.collection("SHORTAGE_OR_EXCESS").doc(id).set(orderDate);
      session.trackWrite('SHORTAGE_OR_EXCESS', 'doc');
      this.shortageItems = [];

      int fiveGallonQuantity =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      if (fiveGallonQuantity > 0) {
        this.shortageItems.add({
          'label': 'Filled Five Gallon Bottle',
          'count': fiveGallonQuantity
        });
      }

      for (var product in loadedProducts) {
        this.shortageItems.add(
            {'label': product['productName'], 'count': product['quantity']});
      }

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      for (var product in loadingList) {
        product.controller.clear();
      }

      for (var product in productList) {
        product.controller.clear();
      }
      // isShortageLoading = true;
      await getExcessShortageDataForSalesReport();
      notifyListeners();
    }
    session.end();
  }

  Future<void> getExcessShortageData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageData',
    );
    try {
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems.clear();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      if (currentStaffDetails == null ||
          currentStaffDetails!.staffRoute.isEmpty) {
        // print("ERROR: currentStaffDetails is null or staffRoute is empty");
        isLoadingExcessShortage = false;
        notifyListeners();
        return;
      }

      String routeToQuery = currentStaffDetails!.staffRoute.first;
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: routeToQuery)
          .get();
          session.trackRead('SHORTAGE_OR_EXCESS', 'query', querySnapshot.size);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          Map<String, dynamic> item = {
            'name': product['productName'],
            'count': product['quantity'],
            'type': data['TYPE'] ?? "EXCESS",
            'status': data['ORDER_STATUS'] ?? "PENDING"
          };

          shortageItems.add(item);
        }
      }

      isLoadingExcessShortage = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  /// for salesReport...
  List<Map<String, dynamic>> shortageItemsForReport = [];
  List<Map<String, dynamic>> excessItemsForReport = [];
  String shortageStatus = 'not Approved yet';
  List<String> shortageRemarks = [];
  List<String> excessRemarks = [];
  Future<void> getExcessShortageDataForSalesReport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageDataForSalesReport',
    );
    if (isLoadingExcessShortage) {
      print("Already loading... prevent double call");
      return;
    }
    try {
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItemsForReport.clear();
      excessItemsForReport.clear();
      shortageRemarks.clear();
      excessRemarks.clear();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      if (currentStaffDetails == null ||
          currentStaffDetails!.staffRoute.isEmpty) {
        isLoadingExcessShortage = false;
        notifyListeners();
        return;
      }

      String routeToQuery = currentStaffDetails!.staffRoute.first;
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: routeToQuery)
          .get();
          session.trackRead('SHORTAGE_OR_EXCESS', 'query', querySnapshot.size);
      String? shortageApprovalStatus;
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        String recordType = data['TYPE'] ?? 'EXCESS';
        String? remark = data['REMARK'];

        // if (recordType.toLowerCase() == "shortage") {
        //   shortageApprovalStatus = data['APPROVAL_STATUS'] ?? 'not Approved yet';
        //   print("Shortage document found with status: $shortageApprovalStatus");
        // }

        if (recordType.toLowerCase() == "shortage") {
          shortageApprovalStatus =
              data['APPROVAL_STATUS'] ?? 'not Approved yet';
          if (remark != null && remark.isNotEmpty) {
            shortageRemarks.add(remark);
          }
          print("Shortage document found with status: $shortageApprovalStatus");
        } else if (recordType.toLowerCase() == "excess") {
          if (remark != null && remark.isNotEmpty) {
            excessRemarks.add(remark);
          }
        }

        for (var product in otherProducts) {
          Map<String, dynamic> item = {
            'name': product['productName'],
            'count': product['quantity'],
            'price': product['PRICE'] ?? 0.0,
            'type': data['TYPE'] ?? "EXCESS",
          };

          if (item['type'] == "Shortage") {
            shortageItemsForReport.add(item);
          } else if (item['type'] == "Excess") {
            excessItemsForReport.add(item);
          }
        }
      }
      shortageStatus = shortageApprovalStatus ?? 'not Approved yet';
      print("Final shortageStatus: $shortageStatus");

      isLoadingExcessShortage = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
      isLoadingExcessShortage = false;
      notifyListeners();
    }
    finally {
      session.end();
    }
  }

  List<NotificationModel> notificationList = [];
  int unreadCount = 0;
  StreamSubscription<QuerySnapshot>? _notificationSubscription;
  void startNotificationListener() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'startNotificationListener',
    );
    try {
      await _notificationSubscription?.cancel();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? userId = prefs.getString('userId');
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      final String routeId =
          routeIdList.isNotEmpty ? routeIdList.first.trim() : '';

      _notificationSubscription?.cancel();
      _notificationSubscription = FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where('NOTIFICATION_JOB_ROLE', arrayContains: "Driver")
          .limit(100)
          .snapshots()
          .listen((querySnapshot) {
        notificationList.clear();
        unreadCount = 0;
        final String? trimmedRegion = regionId?.trim();

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          List<String> routesId =
              List<String>.from(data['NOTIFICATION_ROUTES_ID'] ?? []);
          List<String> regionIds =
              List<String>.from(data['NOTIFICATION_REGION_ID'] ?? []);

          final bool regionMatch = trimmedRegion != null &&
              trimmedRegion.isNotEmpty &&
              regionIds.any((r) => r.trim() == trimmedRegion);
          final bool routeMatch = routeId.isNotEmpty &&
              routesId.any((r) => r.trim() == routeId);

          if (!regionMatch && !routeMatch) {
            continue;
          }

          NotificationModel notification = NotificationModel(
            data['NOTIFICATION_ID'] ?? doc.id,
            data['NOTIFICATION_TITLE'] ?? '',
            data['NOTIFICATION_DESCRIPTION'] ?? '',
            (data['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            List<String>.from(data['NOTIFICATION_ROUTES'] ?? []),
          );
          notificationList.add(notification);

          List<String> viewedBy = List<String>.from(data['VIEWED_BY'] ?? []);
          if (userId != null &&
              userId.isNotEmpty &&
              !viewedBy.contains(userId)) {
            unreadCount++;
          }
        }

        notificationList.sort((a, b) => (b.time ?? DateTime.now())
            .compareTo(a.time ?? DateTime.now()));

        notifyListeners();
      });
    } catch (e) {
      print('Error starting notification listener: $e');
    }
    finally {
      session.end();
    }
  }

  Future<void> markNotificationsAsRead() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markNotificationsAsRead',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      if (userId != null) {
        for (var notification in notificationList) {
          await FirebaseFirestore.instance
              .collection('NOTIFICATIONS')
              .where('NOTIFICATION_ID', isEqualTo: notification.id)
              .get()
              .then((querySnapshot) {
              session.trackRead('NOTIFICATIONS', 'query', querySnapshot.size);
            for (var doc in querySnapshot.docs) {
              List<String> viewedBy =
                  List<String>.from(doc.data()['VIEWED_BY'] ?? []);
              if (!viewedBy.contains(userId)) {
                viewedBy.add(userId);
                doc.reference.update({'VIEWED_BY': viewedBy});
                session.trackUpdate('NOTIFICATIONS', 'doc');
              }
            }
          });
        }
        unreadCount = 0;
        notifyListeners();
      }
    } catch (e) {
      print('Error marking notifications as read: $e');
    } finally {
      session.end();
    }
  }

  void stopNotificationListener() {
    _notificationSubscription?.cancel();
    _notificationSubscription = null;
  }

  void clearShortageAndExcessValue() {
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();
  }

  /// fetch credit Amount..........
  double totalCreditAmount = 0.0;
  bool isLoadingCreditAmount = false;

  Future<void> fetchCreditAmount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmount',
    );
    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    String? routeNumber = prefs.getString('route');
    String? staffID = prefs.getString('userId');

    print("Staff ID: $staffID");
    print("Region ID: $regionId");

    totalCreditAmount = 0.0;

    try {
      /// -------- Pendings from CASHIER_SETTLEMENT --------
      final pendingQuery = await db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_ID', isEqualTo: staffID)
          .aggregate(sum('PENDING_AMOUNT'))
          .get();
          session.trackRead('CASHIER_SETTLEMENT', 'agg', 1);

      double pendingAmount =
          (pendingQuery.getSum('PENDING_AMOUNT') ?? 0).toDouble();
      print("Total Pending Amount: $pendingAmount");

      /// -------- Received from CREDIT_SETTLEMENT --------
      final receivedQuery = await db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_ID', isEqualTo: staffID)
          .aggregate(sum('RECEIVED_AMOUNT'))
          .get();
          session.trackRead('CASHIER_SETTLEMENT', 'agg', 1);

      double receivedAmount =
          (receivedQuery.getSum('RECEIVED_AMOUNT') ?? 0).toDouble();
      print("Total Received Amount: $receivedAmount");

      final shortageTakenQuery = await db
          .collection('CASHIER_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffID)
          .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
          .get();
          session.trackRead('CASHIER_SETTLEMENT', 'agg', 1);

      double shortageTakenAmount =
      (shortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0).toDouble();

      print("Shortage Taken Amount: $shortageTakenAmount");

      /// -------- Final Credit (Pending - Received) -------
      totalCreditAmount = pendingAmount - (receivedAmount + shortageTakenAmount);
      print("Total Credit Amount (Pending - Received): $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchCreditAmountForBM(
      String? regionId, String? routeNumber) async {
    isLoadingCreditAmount = true;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmountForBM',
    );
    notifyListeners();

    totalCreditAmount = 0.0;

    try {
      final creditSnapshot = await db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', arrayContains: routeNumber)
          .get();
      session.trackRead('CASHIER_SETTLEMENT', 'query', creditSnapshot.docs.length);

      for (var doc in creditSnapshot.docs) {
        final data = doc.data();
        final pendingAmount =
            double.tryParse(data['PENDING_AMOUNT'].toString()) ?? 0.0;
        totalCreditAmount += pendingAmount;
      }

      print("Total Credit Amount: $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> loadTodayDamageData() async {
    final damageData = await fetchTodayDamageNew();

    if (damageData != null) {
      hasTodayDamageData = true;

      loadingFiveGallonBottleController.text =
          (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toString();
      loadedEmptyFiveGallonBottleController.text =
          (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0).toString();

      List<dynamic> damageItems = damageData['DAMAGE_ITEMS'] ?? [];

      for (var damageItem in damageItems) {
        try {
          var matchingProduct = unloadedList.firstWhere(
            (item) => item.productId == damageItem['productId'],
          );

          matchingProduct.controller.text =
              (damageItem['quantity'] ?? 0).toString();
        } catch (e) {
          print("Product not found: ${damageItem['productId']}");
        }
      }

      notifyListeners();
    } else {
      hasTodayDamageData = false;
    }
  }

  Future<Map<String, dynamic>?> fetchTodayDamageNew() async {
    final prefs = await SharedPreferences.getInstance();
    final String? staffId = prefs.getString('staffId');

    if (staffId == null) return null;

    try {
      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where("ADDED_BY", isEqualTo: staffId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (querySnapshot.docs.isEmpty) return null;

      Map<String, dynamic> mergedData = {
        'FILLED_FIVE_GALLON_BOTTLE': 0,
        'EMPTY_FIVE_GALLON_BOTTLE': 0,
        'DAMAGE_ITEMS': [],
      };

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        mergedData['FILLED_FIVE_GALLON_BOTTLE'] +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;

        mergedData['EMPTY_FIVE_GALLON_BOTTLE'] +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;

        List<dynamic> damageItems = data['DAMAGE_ITEMS'] ?? [];
        (mergedData['DAMAGE_ITEMS'] as List<dynamic>).addAll(damageItems);

        if (!mergedData.containsKey('documentId')) {
          mergedData['documentId'] = doc.id;
        }
      }

      return mergedData;
    } catch (e) {
      print("Error fetching today damage: $e");
      return null;
    }
  }

  Future<void> submitDamageSeparately({
    required int totalFilledCount,
    required int totalEmptyCount,
  }) async {
    final now = DateTime.now();
    final startOfDay =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
    final endOfDay =
        "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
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

    String addedDate =
        "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2,'0')}-"
        "${uaeDate.day.toString().padLeft(2,'0')} "
        "${uaeDate.hour.toString().padLeft(2,'0')}:"
        "${uaeDate.minute.toString().padLeft(2,'0')}:"
        "${uaeDate.second.toString().padLeft(2,'0')}";

    final prefs = await SharedPreferences.getInstance();
    final String? staffId = prefs.getString('staffId');
    try {
      if (totalFilledCount > 0) {
        List<Map<String, dynamic>> filledItems = [];
        for (var item in unloadedList) {
          if (item.productCategory == "Five Gallon Filled Damage Bottle") {
            int qty = int.tryParse(item.controller.text) ?? 0;
            if (qty > 0) {
              filledItems.add({
                "productCategory": item.productCategory,
                "productId": item.productId,
                "productName": item.productName,
                "quantity": qty,
              });
            }
          }
        }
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

        String addedDate =
            "${uaeDate.year}-"
            "${uaeDate.month.toString().padLeft(2,'0')}-"
            "${uaeDate.day.toString().padLeft(2,'0')} "
            "${uaeDate.hour.toString().padLeft(2,'0')}:"
            "${uaeDate.minute.toString().padLeft(2,'0')}:"
            "${uaeDate.second.toString().padLeft(2,'0')}";
        QuerySnapshot filledDocs = await db
            .collection("MARK_DAMAGE")
            .where("ADDED_BY", isEqualTo: staffId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .where("FILLED_FIVE_GALLON_BOTTLE", isGreaterThan: 0)
            .get();

        Map<String, dynamic> filledData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "UNLOADED": "NO",
          "FILLED_FIVE_GALLON_BOTTLE": totalFilledCount,
          "EMPTY_FIVE_GALLON_BOTTLE": 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "DAMAGE_ITEMS": filledItems,
        };

        String docId = DateTime.now().millisecondsSinceEpoch.toString();
        filledData["ID"] = docId;
        await db.collection("MARK_DAMAGE").doc(docId).set(filledData);
      }

      if (totalEmptyCount > 0) {
        List<Map<String, dynamic>> emptyItems = [];
        for (var item in unloadedList) {
          if (item.productCategory == "Empty Gallon Damage Bottle") {
            int qty = int.tryParse(item.controller.text) ?? 0;
            if (qty > 0) {
              emptyItems.add({
                "productCategory": item.productCategory,
                "productId": item.productId,
                "productName": item.productName,
                "quantity": qty,
              });
            }
          }
        }

        QuerySnapshot emptyDocs = await db
            .collection("MARK_DAMAGE")
            .where("ADDED_BY", isEqualTo: staffId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
            .where("EMPTY_FIVE_GALLON_BOTTLE", isGreaterThan: 0)
            .get();

        Map<String, dynamic> emptyData = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "UNLOADED": "NO",
          "FILLED_FIVE_GALLON_BOTTLE": 0,
          "EMPTY_FIVE_GALLON_BOTTLE": totalEmptyCount,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledFiveGallonId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonId,
          "DAMAGE_ITEMS": emptyItems,
        };

        String docId = DateTime.now().millisecondsSinceEpoch.toString();
        emptyData["ID"] = docId;
        await db.collection("MARK_DAMAGE").doc(docId).set(emptyData);
      }

      await calculateCurrentStock();
      String routeId = (currentStaffDetails?.staffRouteId ?? []).join();
      await getDamageDataHome();
      await fetchDriverStatus(routeId);

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      notifyListeners();
    } catch (e) {
      print("Error submitting damage: $e");
    }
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
      final prefs = await SharedPreferences.getInstance();
      final List<String>? routeIds = prefs.getStringList('routeId');
      final String routeId = routeIds?.join(",") ?? "";
      print('ROUTEiD.........' + routeId);
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: routeId)
          .get();
          session.trackRead('STOCKS', 'query', warehouseQuery.size);

      if (warehouseQuery.docs.isEmpty) {
        return true;
      }

      String routeIdd = warehouseQuery.docs.first.id;
      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(routeIdd)
          .get();
          session.trackRead('STOCKS', 'query', 1);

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
              .doc(routeId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: item.productId)
              .get();
              session.trackRead('STOCKS', 'query', productQuery.size);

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

  Future<bool> validateDamageStockBeforeSubmit(
    BuildContext context,
    String staffId,
    int totalFilledCount,
    int totalEmptyCount,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateDamageStockBeforeSubmit',
    );
    try {
      List<Map<String, dynamic>> stockErrors = [];

      DocumentSnapshot staffStockDoc =
          await db.collection("STOCKS").doc(staffId).get();
      session.trackRead('STOCKS', 'doc', staffStockDoc.exists ? 1 : 0);

      if (!staffStockDoc.exists) {
        return true;
      }

      Map<String, dynamic>? staffStockData =
          staffStockDoc.data() as Map<String, dynamic>?;

      if (totalFilledCount > 0) {
        int availableFilledStock =
            staffStockData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (totalFilledCount > availableFilledStock) {
          stockErrors.add({
            'name': 'Filled 5 Gallon Bottle',
            'available': availableFilledStock,
            'entered': totalFilledCount,
            'shortage': totalFilledCount - availableFilledStock,
          });
        }
      }

      if (totalEmptyCount > 0) {
        int availableEmptyStock =
            staffStockData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

        if (totalEmptyCount > availableEmptyStock) {
          stockErrors.add({
            'name': 'Empty 5 Gallon Bottle',
            'available': availableEmptyStock,
            'entered': totalEmptyCount,
            'shortage': totalEmptyCount - availableEmptyStock,
          });
        }
      }

      if (stockErrors.isNotEmpty) {
        Navigator.pop(context);
        showStockErrorDialog(context, stockErrors);
        return false;
      }

      return true;
    } catch (e) {
      print("Error in validateDamageStockBeforeSubmit: $e");
      return true;
    } finally {
      session.end();
    }
  }

  /// driver coupon approve .............
  List<TransferModel> driverCouponPendingList = [];
  List<TransferModel> driverCouponApprovedList = [];
  List<TransferModel> driverCouponRejectedList = [];

  bool isLoadingDriverCouponPending = false;
  bool isLoadingDriverCouponApproved = false;
  bool isLoadingDriverCouponRejected = false;

  Future<void> getStaffCouponsHome(String staffId,
      {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStaffCouponsHome',
    );
    try {
      final Map<String, CouponItem> couponMap = {};

      // 1. Fetch current STOCKS/{staffId}/PRODUCTS
      QuerySnapshot productsSnapshot = await db
          .collection("STOCKS")
          .doc(staffId)
          .collection("PRODUCTS")
          .get();
      session.trackRead('STOCKS', 'query', productsSnapshot.size);

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          if (productData.containsKey('COUPON_ID') &&
              productData['COUPON_ID'] != null &&
              productData['COUPON_ID'].toString().isNotEmpty) {
            CouponItem couponItem = CouponItem.fromMap(productData);
            if (couponItem.couponId.isNotEmpty) {
              couponMap[couponItem.couponId] = couponItem;
            }
          }
        } catch (e) {
          print("Error parsing coupon: $e");
        }
      }

      // 2. Query physical books held by this staff in COUPONBOOKS
      try {
        final booksSnapshot = await db
            .collection('COUPONBOOKS')
            .where('currentHolderId', isEqualTo: staffId)
            .get();
        session.trackRead('COUPONBOOKS', 'query', booksSnapshot.size);

        final Map<String, int> heldCountsByCouponId = {};
        final Map<String, Map<String, dynamic>> sampleBookByCouponId = {};

        for (var doc in booksSnapshot.docs) {
          final d = doc.data();
          final bool isSold =
              d['salesStatus'] == true || d['salesstatus'] == true || d['status'] == 'SOLD';
          if (isSold) continue;

          final cId = (d['couponId'] ?? d['COUPON_ID'] ?? '').toString().trim();
          if (cId.isNotEmpty) {
            heldCountsByCouponId[cId] = (heldCountsByCouponId[cId] ?? 0) + 1;
            if (!sampleBookByCouponId.containsKey(cId)) {
              sampleBookByCouponId[cId] = d;
            }
          }
        }

        for (var entry in heldCountsByCouponId.entries) {
          final cId = entry.key;
          final heldCount = entry.value;
          final sampleData = sampleBookByCouponId[cId] ?? {};

          if (couponMap.containsKey(cId)) {
            couponMap[cId]!.stock = heldCount;
          } else {
            couponMap[cId] = CouponItem(
              couponId: cId,
              name: (sampleData['couponName'] ?? sampleData['NAME'] ?? 'Coupon').toString(),
              serialNumber: (sampleData['seriesname'] ?? sampleData['seriesName'] ?? sampleData['SERIAL_NUMBER'] ?? '').toString(),
              leafCount: (sampleData['leafCount'] is num)
                  ? (sampleData['leafCount'] as num).toInt()
                  : 0,
              stock: heldCount,
              image: (sampleData['image'] ?? sampleData['COUPON_IMAGE'] ?? '').toString(),
            );
          }

          // Fetch master details if name or image is missing
          if (couponMap[cId]!.name.isEmpty || couponMap[cId]!.name == 'Coupon') {
            try {
              final masterDoc = await db.collection("COUPONS").doc(cId).get();
              session.trackRead('COUPONS', 'doc', 1);
              if (masterDoc.exists) {
                final md = masterDoc.data() ?? {};
                couponMap[cId] = couponMap[cId]!.copyWith(
                  name: (md['NAME'] ?? md['name'] ?? couponMap[cId]!.name).toString(),
                  leafCount: (md['LEAF_COUNT'] is num)
                      ? (md['LEAF_COUNT'] as num).toInt()
                      : couponMap[cId]!.leafCount,
                  image: (md['COUPON_IMAGE'] ?? md['IMAGE'] ?? couponMap[cId]!.image).toString(),
                  serialNumber: (md['SERIAL_NUMBER'] ?? couponMap[cId]!.serialNumber).toString(),
                );
              }
            } catch (_) {}
          }

          // Sync / self-heal to STOCKS subcollection
          db
              .collection("STOCKS")
              .doc(staffId)
              .collection("PRODUCTS")
              .doc(cId)
              .set(
            {
              'COUPON_ID': cId,
              'NAME': couponMap[cId]!.name,
              'SERIAL_NUMBER': couponMap[cId]!.serialNumber,
              'LEAF_COUNT': couponMap[cId]!.leafCount,
              'STOCK': couponMap[cId]!.stock,
              'COUPON_IMAGE': couponMap[cId]!.image,
            },
            SetOptions(merge: true),
          );
        }
      } catch (e) {
        debugPrint("Error fetching COUPONBOOKS in getStaffCouponsHome: $e");
      }

      // 3. Check COUPON_STOCKS (for bulk / day closing quantities)
      try {
        final now = DateTime.now();
        final todayStr = DateFormat('yyyy-MM-dd').format(now);
        final todayDocId = "${staffId}_$todayStr";

        DocumentSnapshot couponStockDoc =
            await db.collection('COUPON_STOCKS').doc(todayDocId).get();
        session.trackRead('COUPON_STOCKS', 'doc', 1);

        Map? couponsMap;
        if (couponStockDoc.exists &&
            couponStockDoc.data() != null &&
            (couponStockDoc.data() as Map).containsKey('COUPONS') &&
            (couponStockDoc.data() as Map)['COUPONS'] is Map) {
          couponsMap = (couponStockDoc.data() as Map)['COUPONS'] as Map;
        } else {
          final prevSnap = await db
              .collection('COUPON_STOCKS')
              .where(FieldPath.documentId, isGreaterThan: '${staffId}_')
              .where(FieldPath.documentId, isLessThanOrEqualTo: '${staffId}_\uf8ff')
              .orderBy(FieldPath.documentId, descending: true)
              .limit(1)
              .get();
          session.trackRead('COUPON_STOCKS', 'query', prevSnap.size);
          if (prevSnap.docs.isNotEmpty &&
              prevSnap.docs.first.data()['COUPONS'] is Map) {
            couponsMap = prevSnap.docs.first.data()['COUPONS'] as Map;
          }
        }

        if (couponsMap != null) {
          couponsMap.forEach((cId, val) {
            if (val is Map) {
              final int currentStock =
                  (val['current'] is num) ? (val['current'] as num).toInt() : 0;
              final String cIdStr = cId.toString().trim();
              if (cIdStr.isNotEmpty && currentStock > 0) {
                if (!couponMap.containsKey(cIdStr)) {
                  couponMap[cIdStr] = CouponItem(
                    couponId: cIdStr,
                    name: (val['couponName'] ?? val['NAME'] ?? 'Coupon').toString(),
                    serialNumber: (val['ITEM_CODE'] ?? '').toString(),
                    leafCount: (val['leafCount'] is num)
                        ? (val['leafCount'] as num).toInt()
                        : 0,
                    stock: currentStock,
                    image: (val['image'] ?? val['COUPON_IMAGE'] ?? '').toString(),
                  );
                } else {
                  if (couponMap[cIdStr]!.stock < currentStock) {
                    couponMap[cIdStr]!.stock = currentStock;
                  }
                }
              }
            }
          });
        }
      } catch (e) {
        debugPrint("Error checking COUPON_STOCKS in getStaffCouponsHome: $e");
      }

      staffCoupons = couponMap.values.toList();
      print("Fetched ${staffCoupons.length} coupons for staff: $staffId");
      notifyListeners();
    } catch (e) {
      print("Error fetching staff coupons: $e");
    } finally {
      session.end();
    }
  }

  Future<void> getDriverPendingCoupons(String driverId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverPendingCoupons',
    );
    if (isLoadingDriverCouponPending) return;
    isLoadingDriverCouponPending = true;
    notifyListeners();

    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";


      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: driverId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', snapshot.size);

      driverCouponPendingList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
        data['ID'] = doc.id;
        await _enrichTransferDataWithCbt(data, doc.id);
        TransferModel transfer = TransferModel.fromJson(data);
        driverCouponPendingList.add(transfer);
      }
    } catch (e) {
      print("Error fetching driver pending coupons: $e");
    } finally {
      isLoadingDriverCouponPending = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> _enrichTransferDataWithCbt(Map<String, dynamic> data, String docId) async {
    bool hasBookInfo = (data['BOOK_IDS'] is List && (data['BOOK_IDS'] as List).isNotEmpty) ||
        (data['bookIds'] is List && (data['bookIds'] as List).isNotEmpty) ||
        (data['COUPONS'] is List &&
            (data['COUPONS'] as List).any((c) =>
                c is Map &&
                ((c['bookIds'] is List && (c['bookIds'] as List).isNotEmpty) ||
                    (c['startBookNumber'] != null && c['startBookNumber'].toString().isNotEmpty))));

    if (!hasBookInfo) {
      try {
        final cbtDoc = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .doc(docId)
            .get();
        if (cbtDoc.exists) {
          final cbtData = cbtDoc.data();
          if (cbtData != null) {
            if (cbtData['bookIds'] != null) {
              data['BOOK_IDS'] = cbtData['bookIds'];
              data['bookIds'] = cbtData['bookIds'];
            }
            if (cbtData['startBookNumber'] != null) {
              data['START_BOOK_NUMBER'] = cbtData['startBookNumber'];
            }
            if (cbtData['endBookNumber'] != null) {
              data['END_BOOK_NUMBER'] = cbtData['endBookNumber'];
            }
            if (cbtData['seriesName'] != null) {
              data['SERIES_NAME'] = cbtData['seriesName'];
            }
            if (data['COUPONS'] is List) {
              for (var c in data['COUPONS']) {
                if (c is Map) {
                  if (c['bookIds'] == null && cbtData['bookIds'] != null) {
                    c['bookIds'] = cbtData['bookIds'];
                  }
                  if (c['startBookNumber'] == null && cbtData['startBookNumber'] != null) {
                    c['startBookNumber'] = cbtData['startBookNumber'];
                  }
                  if (c['endBookNumber'] == null && cbtData['endBookNumber'] != null) {
                    c['endBookNumber'] = cbtData['endBookNumber'];
                  }
                  if (c['seriesName'] == null && cbtData['seriesName'] != null) {
                    c['seriesName'] = cbtData['seriesName'];
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error enriching coupon transfer with CBT: $e");
      }
    }
  }

  Future<void> getDriverApprovedCoupons(String driverId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverApprovedCoupons',
    );
    if (isLoadingDriverCouponApproved) return;
    isLoadingDriverCouponApproved = true;
    notifyListeners();

    try {
      DateTime day = DateTime.now();
      String firstDate = "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate = "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: driverId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', snapshot.size);

      driverCouponApprovedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
        data['ID'] = doc.id;
        await _enrichTransferDataWithCbt(data, doc.id);
        TransferModel transfer = TransferModel.fromJson(data);
        driverCouponApprovedList.add(transfer);
      }
    } catch (e) {
      print("Error fetching driver approved coupons: $e");
    } finally {
      isLoadingDriverCouponApproved = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> getDriverRejectedCoupons(String driverId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverRejectedCoupons',
    );
    if (isLoadingDriverCouponRejected) return;
    isLoadingDriverCouponRejected = true;
    notifyListeners();

    try {
      DateTime day = DateTime.now();
      String firstDate = "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate = "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Rejected")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: driverId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', snapshot.size);

      driverCouponRejectedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
        data['ID'] = doc.id;
        await _enrichTransferDataWithCbt(data, doc.id);
        TransferModel transfer = TransferModel.fromJson(data);
        driverCouponRejectedList.add(transfer);
      }
    } catch (e) {
      print("Error fetching driver rejected coupons: $e");
    } finally {
      isLoadingDriverCouponRejected = false;
      notifyListeners();
      session.end();
    }
  }


  /// comented for new coupon logic ......................sreerag
  Future<void> approveDriverCouponTransfer(
      BuildContext context,
      TransferModel transfer,
      String currentDriverId,
      )
  async {
    print("[approveDriverCouponTransfer] STEP 1 - dialog shown transferId=${transfer.id} currentDriverId=$currentDriverId");

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Approval'),
          content:
          Text('Are you sure you want to approve this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('OK'),
            ),
          ],
        );
      },
    );

    print("[approveDriverCouponTransfer] STEP 2 - user confirm=$confirm transferId=${transfer.id}");

    if (confirm != true) {
      print("[approveDriverCouponTransfer] STEP 2 - user cancelled transferId=${transfer.id}");
      return;
    }

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Center(
            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
          );
        },
      );

      print("[approveDriverCouponTransfer] STEP 3 - calling backend API transferId=${transfer.id} currentDriverId=$currentDriverId url=$backendUrl/api/approve-driver-coupon-transfer");

      final response = await http.post(
        Uri.parse('$backendUrl/api/approve-driver-coupon-transfer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'transferId': transfer.id,
          'currentDriverId': currentDriverId,
        }),
      );

      print("[approveDriverCouponTransfer] STEP 4 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        print("[approveDriverCouponTransfer] STEP 5 - SUCCESS transferId=${transfer.id} currentDriverId=$currentDriverId");

        // Finalize COUPON_BOOK_TRANSFERS and COUPONBOOKS on approval
        try {
          final cbtDoc = await FirebaseFirestore.instance
              .collection('COUPON_BOOK_TRANSFERS')
              .doc(transfer.id)
              .get();
          if (cbtDoc.exists) {
            final cbtData = cbtDoc.data()!;
            final bIds = cbtData['bookIds'];
            final isUnload = (cbtData['transferType'] == 'STAFF_TO_CASHIER') ||
                (transfer.type == 'UNLOADING') ||
                (cbtData['toHolderRole'] == 'Cashier') ||
                (cbtData['toHolderType'] == 'CASHIER');
            final cbtBatch = FirebaseFirestore.instance.batch();
            cbtBatch.update(cbtDoc.reference, {
              'status': 'Approved',
              'approvedBy': currentDriverId,
              'approvedAt': FieldValue.serverTimestamp(),
            });
            if (bIds is List) {
              for (var bId in bIds) {
                if (bId != null) {
                  final bRef = FirebaseFirestore.instance
                      .collection('COUPONBOOKS')
                      .doc(bId.toString());
                  if (isUnload) {
                    cbtBatch.update(bRef, {
                      'currentHolderId': cbtData['toHolderId'] ?? transfer.addedBy,
                      'currentHolderName': cbtData['toHolderName'] ?? transfer.addedByName ?? 'Cashier',
                      'currentHolderRole': cbtData['toHolderRole'] ?? 'Cashier',
                      'currentHolderType': 'CASHIER',
                      'status': 'WITH_CASHIER',
                      'pendingTransferId': FieldValue.delete(),
                      'pendingRecipientId': FieldValue.delete(),
                      'pendingRecipientName': FieldValue.delete(),
                      'lastTransferredAt': FieldValue.serverTimestamp(),
                    });
                  } else {
                    cbtBatch.update(bRef, {
                      'currentHolderId': currentDriverId,
                      'currentHolderName': transfer.transferToStaffName ?? '',
                      'currentHolderRole': 'Driver',
                      'currentHolderType': 'DRIVER',
                      'status': 'WITH_STAFF',
                      'pendingTransferId': FieldValue.delete(),
                      'pendingRecipientId': FieldValue.delete(),
                      'pendingRecipientName': FieldValue.delete(),
                      'lastTransferredAt': FieldValue.serverTimestamp(),
                    });
                  }
                }
              }
            }
            await cbtBatch.commit();
          }
        } catch (e) {
          debugPrint("Error finalizing COUPONBOOKS on approval: $e");
        }

        Navigator.of(context).pop();

        // Update local lists
        driverCouponPendingList.removeWhere((t) => t.id == transfer.id);
        transfer.transferStatus = 'Approved';
        transfer.approvedBy = currentDriverId;
        driverCouponApprovedList.insert(0, transfer);

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Coupon transfer approved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print("[approveDriverCouponTransfer] STEP 5 - BACKEND RETURNED FAILURE transferId=${transfer.id} message=${responseData['message']} error=${responseData['error']}");

        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${responseData['message'] ?? 'Approval failed'}')),
        );
      }
    } catch (e) {
      print("[approveDriverCouponTransfer] STEP X - EXCEPTION transferId=${transfer.id} currentDriverId=$currentDriverId error=$e");

      Navigator.of(context).pop();
      print("Error approving transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  /// new coupon code logic for driver approve transfer ...............
  //  Future<void> approveDriverCouponTransfer(
  //     BuildContext context,
  //     TransferModel transfer,
  //     String currentDriverId,
  //     )
  //  async {
  //   print('>>> DRV-APPROVE STEP 1 dialog transferId=${transfer.id} '
  //       'driver=$currentDriverId');
  //
  //   // ---------------- 1. CONFIRMATION ----------------
  //   bool? confirm = await showDialog<bool>(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: const Text('Confirm Approval'),
  //         content: const Text(
  //             'Are you sure you want to approve this coupon transfer?'),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(false),
  //             child: const Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(true),
  //             child: const Text('OK'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  //
  //   print('>>> DRV-APPROVE STEP 2 confirm=$confirm');
  //   if (confirm != true) return;
  //
  //   final db = FirebaseFirestore.instance;
  //
  //   try {
  //     // ---------------- 2. COUPON_STOCKS (driver latest doc) ----------------
  //     int n(dynamic v) => (v as num?)?.toInt() ?? 0;
  //
  //     final latestSnap = await db
  //         .collection('COUPON_STOCKS')
  //         .where(FieldPath.documentId, isGreaterThan: '${currentDriverId}_')
  //         .where(FieldPath.documentId,
  //         isLessThan: '${currentDriverId}_\uf8ff')
  //         .orderBy(FieldPath.documentId, descending: true)
  //         .limit(1)
  //         .get();
  //
  //     if (latestSnap.docs.isEmpty) {
  //       print('>>> DRV-APPROVE no COUPON_STOCKS doc for driver=$currentDriverId');
  //       if (context.mounted) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text('Error: stock document not found')),
  //         );
  //       }
  //       return;
  //     }
  //
  //     final DocumentReference<Map<String, dynamic>> targetRef =
  //         latestSnap.docs.first.reference;
  //     print('>>> DRV-APPROVE STEP 3 driver=$currentDriverId '
  //         'latestDoc=${targetRef.id}');
  //
  //     await db.runTransaction((tx) async {
  //       final snap = await tx.get(targetRef);
  //       final data = snap.data() ?? {};
  //
  //       final Map coupons =
  //       data['COUPONS'] is Map ? data['COUPONS'] as Map : {};
  //       final Map pending = data['PENDING_COUPONS'] is Map
  //           ? data['PENDING_COUPONS'] as Map
  //           : {};
  //
  //       // PENDING_COUPONS.stock = COUPONS.current, status = Approved
  //       final bool isUnloadTransfer = transfer.type == 'UNLOADING';
  //       final Map<String, dynamic> updates = {};
  //       pending.forEach((id, p) {
  //         final String st = p is Map ? (p['status'] ?? '').toString() : '';
  //         if (p is Map && (st == 'Pending' || st == 'Approved' || isUnloadTransfer)) {
  //           final dynamic c = coupons[id];
  //           final int cur = c is Map ? n(c['current']) : 0;
  //           print('>>> SM-APPROVE coupon=$id stock=$cur');
  //           updates['PENDING_COUPONS.$id.stock'] = cur;
  //           if (!isUnloadTransfer) {
  //             updates['PENDING_COUPONS.$id.status'] = 'Approved';
  //           }
  //         }
  //       });
  //
  //       if (updates.isNotEmpty) {
  //         updates['TRANSFER_STATUS'] = 'Approved';
  //         updates['APPROVED_BY'] = currentDriverId;
  //         tx.update(targetRef, updates);
  //       }
  //       print('>>> DRV-APPROVE doc=${targetRef.id} '
  //           'updatedFields=${updates.length}');
  //     });
  //
  //     // ---------------- 3. STOCK_TRANSFER status -> Approved ----------------
  //     final String cashierId = transfer.addedBy ?? '';
  //     final Map<String, dynamic> statusData = {
  //       'TRANSFER_STATUS': 'Approved',
  //       'APPROVED_BY': currentDriverId,
  //       'APPROVED_DATE': FieldValue.serverTimestamp(),
  //     };
  //
  //     final statusBatch = db.batch();
  //     statusBatch.set(
  //       db.collection('STOCK_TRANSFER').doc(transfer.id),
  //       statusData,
  //       SetOptions(merge: true),
  //     );
  //     if (cashierId.isNotEmpty) {
  //       statusBatch.set(
  //         db
  //             .collection('STOCKS')
  //             .doc(cashierId)
  //             .collection('STOCK_TRANSFER')
  //             .doc(transfer.id),
  //         statusData,
  //         SetOptions(merge: true),
  //       );
  //     }
  //     statusBatch.set(
  //       db
  //           .collection('STOCKS')
  //           .doc(currentDriverId)
  //           .collection('STOCK_TRANSFER')
  //           .doc(transfer.id),
  //       statusData,
  //       SetOptions(merge: true),
  //     );
  //     await statusBatch.commit();
  //     print('>>> DRV-APPROVE STEP 4 STOCK_TRANSFER status Approved');
  //
  //     // ---------------- 4. COUPONBOOKS finalize (existing logic) ----------------
  //     try {
  //       final cbtDoc =
  //       await db.collection('COUPON_BOOK_TRANSFERS').doc(transfer.id).get();
  //       if (cbtDoc.exists) {
  //         final cbtData = cbtDoc.data()!;
  //         final bIds = cbtData['bookIds'];
  //         final isUnload = (cbtData['transferType'] == 'STAFF_TO_CASHIER') ||
  //             (transfer.type == 'UNLOADING') ||
  //             (cbtData['toHolderRole'] == 'Cashier') ||
  //             (cbtData['toHolderType'] == 'CASHIER');
  //         final cbtBatch = db.batch();
  //         cbtBatch.update(cbtDoc.reference, {
  //           'status': 'Approved',
  //           'approvedBy': currentDriverId,
  //           'approvedAt': FieldValue.serverTimestamp(),
  //         });
  //         if (bIds is List) {
  //           for (var bId in bIds) {
  //             if (bId == null) continue;
  //             final bRef = db.collection('COUPONBOOKS').doc(bId.toString());
  //             if (isUnload) {
  //               cbtBatch.update(bRef, {
  //                 'currentHolderId':
  //                 cbtData['toHolderId'] ?? transfer.addedBy,
  //                 'currentHolderName': cbtData['toHolderName'] ??
  //                     transfer.addedByName ??
  //                     'Cashier',
  //                 'currentHolderRole': cbtData['toHolderRole'] ?? 'Cashier',
  //                 'currentHolderType': 'CASHIER',
  //                 'status': 'WITH_CASHIER',
  //                 'pendingTransferId': FieldValue.delete(),
  //                 'pendingRecipientId': FieldValue.delete(),
  //                 'pendingRecipientName': FieldValue.delete(),
  //                 'lastTransferredAt': FieldValue.serverTimestamp(),
  //               });
  //             } else {
  //               cbtBatch.update(bRef, {
  //                 'currentHolderId': currentDriverId,
  //                 'currentHolderName': transfer.transferToStaffName ?? '',
  //                 'currentHolderRole': 'Driver',
  //                 'currentHolderType': 'DRIVER',
  //                 'status': 'WITH_STAFF',
  //                 'pendingTransferId': FieldValue.delete(),
  //                 'pendingRecipientId': FieldValue.delete(),
  //                 'pendingRecipientName': FieldValue.delete(),
  //                 'lastTransferredAt': FieldValue.serverTimestamp(),
  //               });
  //             }
  //           }
  //         }
  //         await cbtBatch.commit();
  //       }
  //     } catch (e) {
  //       debugPrint('Error finalizing COUPONBOOKS on driver approval: $e');
  //     }
  //
  //     // ---------------- 5. LIST REMOVE ----------------
  //     driverCouponPendingList.removeWhere((t) => t.id == transfer.id);
  //     transfer.transferStatus = 'Approved';
  //     transfer.approvedBy = currentDriverId;
  //     driverCouponApprovedList.insert(0, transfer);
  //     notifyListeners();
  //     print('>>> DRV-APPROVE STEP 5 list updated, DONE');
  //
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text('Coupon transfer approved successfully'),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //     }
  //   } catch (e, st) {
  //     print('>>> DRV-APPROVE EXCEPTION transferId=${transfer.id} error=$e\n$st');
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Error: ${e.toString()}')),
  //       );
  //     }
  //   }
  // }

  Future<void> rejectDriverCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentDriverId,
  )
  async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Rejection'),
          content:
              Text('Are you sure you want to reject this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('OK'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Center(
            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
          );
        },
      );
      await _revertCashierToStaffOnReject(
        transferId: transfer.id,
        staffId: currentDriverId,
        isUnloading: transfer.type == 'UNLOADING',
      );

      await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentDriverId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      String cashierId = transfer.addedBy!;
      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(cashierId)
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentDriverId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(currentDriverId)
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentDriverId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // Revert COUPON_BOOK_TRANSFERS and COUPONBOOKS
      try {
        final cbtDoc = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .doc(transfer.id)
            .get();
        if (cbtDoc.exists) {
          final cbtData = cbtDoc.data()!;
          final bIds = cbtData['bookIds'];
          final isUnload = (cbtData['transferType'] == 'STAFF_TO_CASHIER') ||
              (transfer.type == 'UNLOADING') ||
              (cbtData['toHolderRole'] == 'Cashier') ||
              (cbtData['toHolderType'] == 'CASHIER');
          final cbtBatch = FirebaseFirestore.instance.batch();
          cbtBatch.update(cbtDoc.reference, {
            'status': 'Rejected',
            'rejectedBy': currentDriverId,
            'rejectedAt': FieldValue.serverTimestamp(),
          });
          if (bIds is List) {
            for (var bId in bIds) {
              if (bId != null) {
                final bRef = FirebaseFirestore.instance
                    .collection('COUPONBOOKS')
                    .doc(bId.toString());
                if (isUnload) {
                  cbtBatch.update(bRef, {
                    'currentHolderId': currentDriverId,
                    'currentHolderName': transfer.transferToStaffName ?? '',
                    'currentHolderRole': 'Driver',
                    'currentHolderType': 'DRIVER',
                    'status': 'WITH_STAFF',
                    'pendingTransferId': FieldValue.delete(),
                    'pendingRecipientId': FieldValue.delete(),
                    'pendingRecipientName': FieldValue.delete(),
                    'lastTransferredAt': FieldValue.serverTimestamp(),
                  });
                } else {
                  cbtBatch.update(bRef, {
                    'currentHolderId': transfer.addedBy,
                    'currentHolderName': transfer.addedByName ?? 'Cashier',
                    'currentHolderRole': 'Cashier',
                    'currentHolderType': 'CASHIER',
                    'status': 'WITH_CASHIER',
                    'pendingTransferId': FieldValue.delete(),
                    'pendingRecipientId': FieldValue.delete(),
                    'pendingRecipientName': FieldValue.delete(),
                    'lastTransferredAt': FieldValue.serverTimestamp(),
                  });
                }
              }
            }
          }
          await cbtBatch.commit();
        }
      } catch (e) {
        debugPrint("Error reverting COUPONBOOKS on rejection: $e");
      }

      Navigator.of(context).pop();

      driverCouponPendingList.removeWhere((t) => t.id == transfer.id);
      transfer.transferStatus = 'Rejected';
      driverCouponRejectedList.insert(0, transfer);

      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Coupon transfer rejected'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      Navigator.of(context).pop();
      print("Error rejecting transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }
  Future<void> _revertCashierToStaffOnReject({
    required String? transferId,
    required String staffId,
    bool isUnloading = false,
  })
  async {
    final db = FirebaseFirestore.instance;

    // Firestore number -> int (null safe)
    int n(dynamic v) => (v as num?)?.toInt() ?? 0;

    if (transferId == null || transferId.isEmpty) {
      print('C2S REJECT REVERT: transferId null/empty, skip');
      return;
    }

    // ---- transfer doc: cashier, date, coupon qty ----
    final transferRef = db.collection('STOCK_TRANSFER').doc(transferId);
    final transferSnap = await transferRef.get();
    if (!transferSnap.exists) {
      print('C2S REJECT REVERT: transfer $transferId not found');
      return;
    }
    final Map<String, dynamic> tData = transferSnap.data() ?? {};

    // already approved / rejected -> do nothing (no double revert)
    if (tData['TRANSFER_STATUS'] != 'Pending') {
      print('C2S REJECT REVERT: status=${tData['TRANSFER_STATUS']}, skip');
      return;
    }

    final String cashierId = (tData['ADDED_BY'] ?? '').toString();
    final String addedDate = (tData['ADDED_DATE'] ?? '').toString();
    if (cashierId.isEmpty || addedDate.length < 10) {
      print('C2S REJECT REVERT: cashierId/ADDED_DATE missing, skip');
      return;
    }
    final String date = addedDate.substring(0, 10);

    // couponId -> quantity (same count added at transfer time)
    final Map<String, int> qtyMap = {};
    final dynamic rawList = tData['COUPONS'];
    if (rawList is List) {
      for (final c in rawList) {
        if (c is Map) {
          final String id = (c['couponId'] ?? '').toString();
          if (id.isEmpty) continue;
          qtyMap[id] = (qtyMap[id] ?? 0) + n(c['quantity']);
        }
      }
    }
    if (qtyMap.isEmpty) {
      print('C2S REJECT REVERT: no coupons in transfer, skip');
      return;
    }

    // same day docs written at transfer time
    DocumentReference<Map<String, dynamic>> cashierRef =
    db.collection('COUPON_STOCKS').doc('${cashierId}_$date');
    if (!(await cashierRef.get()).exists) {
      final lastSnap = await db
          .collection('COUPON_STOCKS')
          .where(FieldPath.documentId, isGreaterThan: '${cashierId}_')
          .where(FieldPath.documentId, isLessThan: cashierRef.id)
          .orderBy(FieldPath.documentId, descending: true)
          .limit(1)
          .get();
      if (lastSnap.docs.isNotEmpty) {
        cashierRef = lastSnap.docs.first.reference;
      }
    }
    final staffRef = db.collection('COUPON_STOCKS').doc('${staffId}_$date');
    print('C2S REJECT REVERT transfer=$transferId cashierDoc=${cashierRef.id} '
        'staffDoc=${staffRef.id} isUnloading=$isUnloading');

    await db.runTransaction((tx) async {
      // all reads first
      final tSnap = await tx.get(transferRef);
      if (tSnap.data()?['TRANSFER_STATUS'] != 'Pending') {
        print('C2S REJECT REVERT: status changed, skip');
        return;
      }
      final cSnap = await tx.get(cashierRef);
      final sSnap = await tx.get(staffRef);

      // ---------- CASHIER ----------
      // sending : sent -= qty, current += qty, rejected += qty
      // unloading: unloaded -= qty, current -= qty
      if (cSnap.exists) {
        final Map cData = cSnap.data() ?? {};
        final Map cCoupons =
        cData['COUPONS'] is Map ? cData['COUPONS'] as Map : {};
        final Map cPending = cData['PENDING_COUPONS'] is Map
            ? cData['PENDING_COUPONS'] as Map
            : {};

        final Map<String, dynamic> cUpdates = {};
        qtyMap.forEach((id, q) {
          final dynamic c = cCoupons[id];
          if (c is! Map) {
            print('  [CASHIER REVERT] coupon=$id not in cashier doc, skip');
            return;
          }
          final int oldCurrent = n(c['current']);
          late final int newCurrent;

          if (isUnloading) {
            int newUnloaded = n(c['unloaded']) - q;
            if (newUnloaded < 0) newUnloaded = 0;
            newCurrent = oldCurrent - q;
            cUpdates['COUPONS.$id.unloaded'] = newUnloaded;
          } else {
            int newSent = n(c['sent']) - q;
            if (newSent < 0) newSent = 0;
            newCurrent = oldCurrent + q;
            cUpdates['COUPONS.$id.sent'] = newSent;
            cUpdates['COUPONS.$id.rejected'] = n(c['rejected']) + q;
          }
          cUpdates['COUPONS.$id.current'] = newCurrent;

          // cashier pending stock follows current (same as transfer time)
          if (cPending[id] is Map) {
            cUpdates['PENDING_COUPONS.$id.stock'] = newCurrent;
          }
          print('  [CASHIER REVERT] coupon=$id current=$oldCurrent -> '
              '$newCurrent');
        });

        if (cUpdates.isNotEmpty) {
          tx.update(cashierRef, cUpdates);
        }
      }

      // ---------- STAFF ----------
      // sending : loaded -= qty, current -= qty
      // unloading: unloaded -= qty, current += qty
      // pending entry -> Rejected
      if (sSnap.exists) {
        final Map sData = sSnap.data() ?? {};
        final Map sCoupons =
        sData['COUPONS'] is Map ? sData['COUPONS'] as Map : {};
        final Map sPending = sData['PENDING_COUPONS'] is Map
            ? sData['PENDING_COUPONS'] as Map
            : {};

        final Map<String, dynamic> sUpdates = {};
        qtyMap.forEach((id, q) {
          final dynamic s = sCoupons[id];
          if (s is! Map) {
            print('  [STAFF REVERT] coupon=$id not in staff doc, skip');
            return;
          }
          final int oldCurrent = n(s['current']);
          late final int newCurrent;
          int remainingLoaded = n(s['loaded']);

          if (isUnloading) {
            int newUnloaded = n(s['unloaded']) - q;
            if (newUnloaded < 0) newUnloaded = 0;
            newCurrent = oldCurrent + q;
            sUpdates['COUPONS.$id.unloaded'] = newUnloaded;
          } else {
            int newLoaded = n(s['loaded']) - q;
            if (newLoaded < 0) newLoaded = 0;
            remainingLoaded = newLoaded;
            newCurrent = oldCurrent - q;
            sUpdates['COUPONS.$id.loaded'] = newLoaded;
          }
          sUpdates['COUPONS.$id.current'] = newCurrent;

          // Rejected only if staff has no other load left for this coupon
          final dynamic p = sPending[id];
          if (p is Map && p['status'] == 'Pending' && remainingLoaded <= 0) {
            sUpdates['PENDING_COUPONS.$id.status'] = 'Rejected';
          }
          print('  [STAFF REVERT] coupon=$id current=$oldCurrent -> '
              '$newCurrent');
        });

        if (sUpdates.isNotEmpty) {
          tx.update(staffRef, sUpdates);
        }
      }
    });

    print('C2S REJECT REVERT done transfer=$transferId');
  }
  // ================= updateCashierStockForDriver =================
  Future<void> updateCashierStockForDriver(
      String cashierId,
      String regionId,
      String driverId,
      List coupons,
      ) async {
    print("[updateCashierStockForDriver] STEP 1 - calling backend cashierId=$cashierId regionId=$regionId driverId=$driverId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-cashier-stock-driver'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'cashierId': cashierId,
          'regionId': regionId,
          'driverId': driverId,
          'coupons': coupons,
        }),
      );

      print("[updateCashierStockForDriver] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print("[updateCashierStockForDriver] STEP 3 - SUCCESS cashierId=$cashierId");
      } else {
        print("[updateCashierStockForDriver] STEP 3 - FAILED cashierId=$cashierId error=${responseData['error']}");
      }
    } catch (e) {
      print("[updateCashierStockForDriver] STEP X - EXCEPTION cashierId=$cashierId error=$e");
    }
  }

// ================= updateDriverStock =================
  Future<void> updateDriverStock(
      String driverId,
      String regionId,
      List coupons,
      ) async {
    print("[updateDriverStock] STEP 1 - calling backend driverId=$driverId regionId=$regionId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-driver-stock'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'driverId': driverId,
          'regionId': regionId,
          'coupons': coupons,
        }),
      );

      print("[updateDriverStock] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print("[updateDriverStock] STEP 3 - SUCCESS driverId=$driverId");
      } else {
        print("[updateDriverStock] STEP 3 - FAILED driverId=$driverId error=${responseData['error']}");
      }
    } catch (e) {
      print("[updateDriverStock] STEP X - EXCEPTION driverId=$driverId error=$e");
    }
  }
  // Future<void> updateCashierStockForDriver(
  //   WriteBatch batch,
  //   String cashierId,
  //   String regionId,
  //   String driverId,
  //   List coupons,
  // )
  // async {
  //   final receivedSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_CASHIER_ID', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .get();
  //
  //   final loadingSentSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('ADDED_BY', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'LOADING')
  //       .get();
  //
  //   final unloadingBackSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('ADDED_BY', isEqualTo: cashierId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'UNLOADING')
  //       .get();
  //
  //   Map<String, int> receivedTotals = {};
  //   Map<String, int> loadingSentTotals = {};
  //   Map<String, int> unloadingReceivedTotals = {};
  //
  //   for (var doc in receivedSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         receivedTotals[couponId] = (receivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in loadingSentSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         loadingSentTotals[couponId] =
  //             (loadingSentTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in unloadingBackSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         unloadingReceivedTotals[couponId] =
  //             (unloadingReceivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var coupon in coupons) {
  //     String couponId = coupon['couponId'] ?? '';
  //     int totalReceived = receivedTotals[couponId] ?? 0;
  //     int totalSent = loadingSentTotals[couponId] ?? 0;
  //     int totalUnloadReceived = unloadingReceivedTotals[couponId] ?? 0;
  //
  //     int currentStock = totalReceived + totalUnloadReceived - totalSent;
  //
  //     final stockDoc = FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(cashierId)
  //         .collection('PRODUCTS')
  //         .doc(couponId);
  //
  //     batch.set(
  //       stockDoc,
  //       {
  //         'STOCK': currentStock,
  //         'LAST_UPDATE': FieldValue.serverTimestamp(),
  //       },
  //       SetOptions(merge: true),
  //     );
  //   }
  // }
  //
  // Future<void> updateDriverStock(
  //   WriteBatch batch,
  //   String driverId,
  //   String regionId,
  //   List coupons,
  // )
  // async {
  //   final loadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: driverId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'LOADING')
  //       .get();
  //
  //   final unloadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: driverId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'UNLOADING')
  //       .get();
  //
  //   Map<String, int> receivedTotals = {};
  //   Map<String, int> unloadingTotals = {};
  //
  //   for (var doc in loadingSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         receivedTotals[couponId] = (receivedTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   for (var doc in unloadingSnapshot.docs) {
  //     List? docCoupons = doc.data()['COUPONS'] as List?;
  //     if (docCoupons != null) {
  //       for (var coupon in docCoupons) {
  //         String couponId = coupon['couponId'] ?? '';
  //         int quantity = coupon['quantity'] ?? 0;
  //         unloadingTotals[couponId] =
  //             (unloadingTotals[couponId] ?? 0) + quantity;
  //       }
  //     }
  //   }
  //
  //   final billsSnapshot = await FirebaseFirestore.instance
  //       .collection('BILLS')
  //       .where('ADDED_BY_ID', isEqualTo: driverId)
  //       .where('COUPON_BOOK', isEqualTo: 'YES')
  //       .where('BILL_TYPE', isEqualTo: 'SALE')
  //       .get();
  //
  //   Map<String, int> soldTotals = {};
  //   for (var billDoc in billsSnapshot.docs) {
  //     Map<String, dynamic> billData = billDoc.data();
  //     if (billData.containsKey('COUPON_DATA') &&
  //         billData['COUPON_DATA'] != null) {
  //       Map<String, dynamic> couponData =
  //           billData['COUPON_DATA'] as Map<String, dynamic>;
  //       couponData.forEach((couponName, couponDetails) {
  //         if (couponDetails is Map) {
  //           String couponId =
  //               couponDetails['COUPON_ID'] ?? couponDetails['PRODUCT_ID'] ?? '';
  //           int quantity = couponDetails['QUANTITY'] ?? 0;
  //           if (couponId.isNotEmpty && quantity > 0) {
  //             soldTotals[couponId] = (soldTotals[couponId] ?? 0) + quantity;
  //           }
  //         }
  //       });
  //     }
  //   }
  //
  //   for (var coupon in coupons) {
  //     String couponId = coupon['couponId'] ?? '';
  //     int totalReceived = receivedTotals[couponId] ?? 0;
  //     int totalUnloaded = unloadingTotals[couponId] ?? 0;
  //     int totalSold = soldTotals[couponId] ?? 0;
  //
  //     // LOADING received - UNLOADING returned - SOLD
  //     int finalStock = totalReceived - totalUnloaded - totalSold;
  //
  //     final stockDoc = FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(driverId)
  //         .collection('PRODUCTS')
  //         .doc(couponId);
  //
  //     batch.set(
  //       stockDoc,
  //       {
  //         'STOCK': finalStock,
  //         'LAST_UPDATE': FieldValue.serverTimestamp(),
  //       },
  //       SetOptions(merge: true),
  //     );
  //   }
  // }

  /// COUPON REPORT ..................

  DateTime? driverSelectedReportDate;
  String driverSelectedReportCoupon = 'All';
  List<Map<String, dynamic>> driverReportCouponList = [];
  List<Map<String, dynamic>> driverAllReportData = [];
  List<Map<String, dynamic>> driverFilteredReportData = [];
  bool isDriverLoadingReport = false;
  void selectDriverReportDate(DateTime date) {
    driverSelectedReportDate = date;
    notifyListeners();
  }

  void selectDriverReportCoupon(String couponId) {
    driverSelectedReportCoupon = couponId;
    notifyListeners();
  }

  Future<void> fetchDriverCouponReport(String driverId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDriverCouponReport',
    );
    if (isDriverLoadingReport) return;

    isDriverLoadingReport = true;
    notifyListeners();

    try {
      DateTime targetDate = driverSelectedReportDate ?? DateTime.now();
      String startDate = "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate = "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TO_STAFF_ID',
              isEqualTo: driverId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
          session.trackRead('STOCK_TRANSFER', 'query', snapshot.size);

      driverAllReportData.clear();
      Set<String> couponIds = {};

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List coupons = data['COUPONS'] ?? [];
        DateTime displayDate = DateTime.now();
        if (data['ADDED_DATE'] is String) {
          displayDate = DateTime.tryParse(data['ADDED_DATE']) ?? DateTime.now();
        } else if (data['ADDED_DATE'] is Timestamp) {
          displayDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }
        for (var coupon in coupons) {
          couponIds.add(coupon['couponId']);

          driverAllReportData.add({
            'date': DateFormat('dd/MM/yyyy').format(displayDate),
            'time': DateFormat('hh:mm a').format(displayDate),
            'from': data['ADDED_BY_NAME'] ?? 'Cashier',
            'count': coupon['quantity'],
            'couponId': coupon['couponId'],
            'couponName': coupon['couponName'],
            'transferId': doc.id,
            'couponData': Map<String, dynamic>.from(coupon),
          });
        }
      }

      driverReportCouponList.clear();

      if (couponIds.isNotEmpty) {
        List<Future<DocumentSnapshot>> futures = [];
        for (String couponId in couponIds) {
          futures.add(db.collection('COUPONS').doc(couponId).get());
        }
          session.trackRead('STOCK_TRANSFER', 'query', couponIds.length);

        List<DocumentSnapshot> couponDocs = await Future.wait(futures);

        for (var couponDoc in couponDocs) {
          if (couponDoc.exists) {
            Map<String, dynamic> couponData =
                couponDoc.data() as Map<String, dynamic>;
            driverReportCouponList.add({
              'couponId': couponDoc.id,
              'name': couponData['NAME'] ?? '',
            });
          }
        }
      }

      filterDriverReportData();
    } catch (e) {
      print('Error fetching driver report: $e');
    } finally {
      isDriverLoadingReport = false;
      notifyListeners();
      session.end();
    }
  }

  void filterDriverReportData() {
    driverFilteredReportData = driverAllReportData.where((data) {
      bool couponMatch = driverSelectedReportCoupon == 'All' ||
          data['couponId'] == driverSelectedReportCoupon;

      return couponMatch;
    }).toList();

    notifyListeners();
  }

  String filledFiveGallonId = '';
  String emptyFiveGallonId = '';

  Future<void> fetchBottleProductIds() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBottleProductIds',
    );
    try {
      // Filled Five Gallon Bottle — exact name match
      final filledSnap = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
          .limit(1)
          .get();
          session.trackRead('PRODUCTS', 'query', 1);

      if (filledSnap.docs.isNotEmpty) {
        filledFiveGallonId = filledSnap.docs.first.data()['PRODUCT_ID'] ?? '';
      } else {
        filledFiveGallonId = '';
        print("⚠️ WARNING: 'Filled Five Gallon Bottle' product not found in PRODUCTS collection");
      }

      // Empty Five Gallon Bottle — exact name match
      final emptySnap = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_NAME', isEqualTo: 'Empty Five Gallon Bottle')
          .limit(1)
          .get();
          session.trackRead('PRODUCTS', 'query', 1);

      if (emptySnap.docs.isNotEmpty) {
        emptyFiveGallonId = emptySnap.docs.first.data()['PRODUCT_ID'] ?? '';
      } else {
        emptyFiveGallonId = '';
        print("⚠️ WARNING: 'Empty Five Gallon Bottle' product not found in PRODUCTS collection");
      }

      print("✅ Bottle IDs fetched — Filled: $filledFiveGallonId, Empty: $emptyFiveGallonId");
    } catch (e) {
      print("Error fetching bottle product IDs: $e");
    }
    finally {
      session.end();
    }
  }

  // ================= STAFF COUPON TRANSFER STATE & METHODS =================
  final TextEditingController transferBarcodeInputController = TextEditingController();
  final TextEditingController transferRecipientSearchController = TextEditingController();

  String? transferEffectiveRegionId;
  String? transferEffectiveRegionName;
  String? transferEffectiveRouteId;
  String? currentTransferSenderId;
  bool isTransferInitialized = false;

  bool isTransferLoadingStaff = false;
  bool isTransferProcessingBarcode = false;
  bool isTransferSubmitting = false;
  bool transferShowCamera = false;

  List<StaffModel> transferAvailableStaffList = [];
  StaffModel? transferSelectedRecipient;
  String transferStaffSearchQuery = '';
  final List<Map<String, dynamic>> transferStagedBooks = [];

  void toggleTransferShowCamera() {
    transferShowCamera = !transferShowCamera;
    notifyListeners();
  }

  void setTransferStaffSearchQuery(String query) {
    transferStaffSearchQuery = query;
    notifyListeners();
  }

  void clearTransferRecipientSearch() {
    transferRecipientSearchController.clear();
    transferStaffSearchQuery = '';
    notifyListeners();
  }

  void selectTransferRecipient(StaffModel? staff) {
    transferSelectedRecipient = staff;
    transferRecipientSearchController.clear();
    transferStaffSearchQuery = '';
    notifyListeners();
  }

  void removeTransferStagedBook(int index) {
    if (index >= 0 && index < transferStagedBooks.length) {
      transferStagedBooks.removeAt(index);
      notifyListeners();
    }
  }

  void clearAllTransferStagedBooks() {
    transferStagedBooks.clear();
    notifyListeners();
  }

  void clearStaffCouponTransfer() {
    transferBarcodeInputController.clear();
    transferRecipientSearchController.clear();
    transferSelectedRecipient = null;
    transferStaffSearchQuery = '';
    transferStagedBooks.clear();
    transferShowCamera = false;
    isTransferLoadingStaff = false;
    isTransferProcessingBarcode = false;
    isTransferSubmitting = false;
    isTransferInitialized = false;
    currentTransferSenderId = null;
    notifyListeners();
  }

  String? _getSafePrefString(SharedPreferences prefs, String key) {
    try {
      final val = prefs.get(key);
      if (val == null) return null;
      if (val is String) return val;
      if (val is List && val.isNotEmpty) return val.first.toString();
      return val.toString();
    } catch (_) {
      return null;
    }
  }

  Future<void> initStaffCouponTransfer({
    required String senderId,
    String? senderRegionId,
    String? senderRegionName,
    String? senderRouteId,
  }) async {
    isTransferLoadingStaff = true;
    currentTransferSenderId = senderId;
    isTransferInitialized = true;
    transferSelectedRecipient = null;
    transferStaffSearchQuery = '';
    transferStagedBooks.clear();
    transferBarcodeInputController.clear();
    transferRecipientSearchController.clear();
    transferShowCamera = false;
    notifyListeners();

    try {
      transferEffectiveRegionId = senderRegionId;
      transferEffectiveRegionName = senderRegionName;
      transferEffectiveRouteId = senderRouteId;

      final prefs = await SharedPreferences.getInstance();
      if (transferEffectiveRegionId == null || transferEffectiveRegionId!.isEmpty) {
        transferEffectiveRegionId = _getSafePrefString(prefs, 'regionId') ??
            _getSafePrefString(prefs, 'staffRegionId') ??
            _getSafePrefString(prefs, 'userRegionId');
        transferEffectiveRegionName = _getSafePrefString(prefs, 'region') ??
            _getSafePrefString(prefs, 'staffRegion') ??
            _getSafePrefString(prefs, 'userRegion');
      }

      if (transferEffectiveRouteId == null || transferEffectiveRouteId!.isEmpty) {
        transferEffectiveRouteId = _getSafePrefString(prefs, 'routeId') ??
            _getSafePrefString(prefs, 'staffRouteId') ??
            _getSafePrefString(prefs, 'userRouteId');
      }

      if (transferEffectiveRegionId == null ||
          transferEffectiveRegionId!.isEmpty ||
          transferEffectiveRouteId == null ||
          transferEffectiveRouteId!.isEmpty) {
        final doc = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .doc(senderId)
            .get();
        if (doc.exists) {
          final data = doc.data()!;
          if (transferEffectiveRegionId == null || transferEffectiveRegionId!.isEmpty) {
            final regId = data['STAFF_REGION_ID'];
            if (regId is List && regId.isNotEmpty) {
              transferEffectiveRegionId = regId.first.toString();
            } else if (regId != null) {
              transferEffectiveRegionId = regId.toString();
            }
            final regName = data['STAFF_REGION'];
            if (regName is List && regName.isNotEmpty) {
              transferEffectiveRegionName = regName.first.toString();
            } else if (regName != null) {
              transferEffectiveRegionName = regName.toString();
            }
          }
          if (transferEffectiveRouteId == null || transferEffectiveRouteId!.isEmpty) {
            final rId = data['STAFF_ROUTE_ID'] ?? data['ROUTE_ID'];
            if (rId is List && rId.isNotEmpty) {
              transferEffectiveRouteId = rId.first.toString();
            } else if (rId != null) {
              transferEffectiveRouteId = rId.toString();
            }
          }
        }
      }

      await fetchTransferColleagues(senderId);
    } catch (e) {
      debugPrint("Error initializing staff coupon transfer: $e");
    } finally {
      isTransferLoadingStaff = false;
      notifyListeners();
    }
  }

  Future<void> fetchTransferColleagues(String senderId) async {
    try {
      QuerySnapshot snapshot;
      try {
        if (transferEffectiveRegionId != null && transferEffectiveRegionId!.isNotEmpty) {
          snapshot = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_REGION_ID', isEqualTo: transferEffectiveRegionId)
              .get();
        } else {
          snapshot = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .get();
        }
      } catch (e) {
        debugPrint("Error with region query in STAFF_DETAILS, fallback to all: $e");
        snapshot = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .get();
      }

      if (snapshot.docs.isEmpty) {
        snapshot = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .get();
      }

      final List<StaffModel> list = [];

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final staffId = (data['STAFF_ID'] ?? doc.id).toString();
        if (staffId == senderId || doc.id == senderId) continue; // Exclude self

        final status = (data['STATUS'] ?? data['status'] ?? '').toString().toUpperCase();
        final activeCustomer = (data['ACTIVE_CUSTOMER'] ?? '').toString().toUpperCase();
        if (status == 'INACTIVE' || status == 'DELETED' || activeCustomer == 'NO') {
          continue;
        }

        final name = (data['STAFF_NAME'] ?? data['name'] ?? '').toString().trim();
        if (name.isEmpty) continue;

        try {
          list.add(StaffModel.fromJson(data));
        } catch (err) {
          debugPrint("Error parsing staff doc ${doc.id}: $err");
        }
      }

      list.sort((a, b) => a.staffName.toLowerCase().compareTo(b.staffName.toLowerCase()));
      transferAvailableStaffList = list;
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching transfer colleagues: $e");
    }
  }

  Future<bool> verifyAndAddTransferBook({
    required String rawCode,
    required String senderId,
    required Function(String error) onError,
    required Function(String success) onSuccess,
  }) async {
    final cleanCode = rawCode.trim().toUpperCase();
    if (cleanCode.isEmpty) return false;

    if (isTransferProcessingBarcode) return false;

    if (transferStagedBooks.any((b) => b['bookId'] == cleanCode)) {
      onError("Book $cleanCode is already in your transfer list!");
      return false;
    }

    isTransferProcessingBarcode = true;
    notifyListeners();

    try {
      final doc = await FirebaseFirestore.instance
          .collection('COUPONBOOKS')
          .doc(cleanCode)
          .get();

      if (!doc.exists) {
        onError("Book $cleanCode not found in COUPONBOOKS inventory!");
        return false;
      }

      final data = doc.data()!;

      final isSold = (data['salesStatus'] == true) || (data['status'] == 'SOLD');
      if (isSold) {
        onError("Book $cleanCode has already been sold to a customer!");
        return false;
      }

      final currentHolderId = (data['currentHolderId'] ?? '').toString();
      if (currentHolderId.isNotEmpty && currentHolderId != senderId) {
        final holderName = data['currentHolderName'] ?? 'another staff';
        onError("Book $cleanCode is currently held by $holderName! You can only transfer books in your own stock.");
        return false;
      }

      final cleanUpper = cleanCode.replaceAll(' ', '').toUpperCase();
      bool isPendingIncoming = false;

      try {
        final pendingCbt = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .where('toHolderId', isEqualTo: senderId)
            .get();

        for (var pDoc in pendingCbt.docs) {
          final pData = pDoc.data();
          final status = (pData['status'] ?? pData['TRANSFER_STATUS'] ?? '').toString().toUpperCase();
          if (status == 'PENDING') {
            var bIds = pData['bookIds'];
            if (bIds is List) {
              for (var b in bIds) {
                if (b != null && b.toString().replaceAll(' ', '').toUpperCase() == cleanUpper) {
                  isPendingIncoming = true;
                  break;
                }
              }
            } else if (pData['startBookNumber'] != null && pData['endBookNumber'] != null) {
              int s = (pData['startBookNumber'] as num).toInt();
              int e = (pData['endBookNumber'] as num).toInt();
              String ser = (pData['seriesName'] ?? pData['serialNumber'] ?? '').toString().trim().toUpperCase();
              final m = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(cleanUpper);
              if (m != null) {
                String codeSer = m.group(1)!.toUpperCase();
                int codeNum = int.tryParse(m.group(2)!) ?? -1;
                if (codeSer == ser && codeNum >= s && codeNum <= e) {
                  isPendingIncoming = true;
                  break;
                }
              }
            }
          }
          if (isPendingIncoming) break;
        }
      } catch (e) {
        debugPrint("Error checking pending CBT: $e");
      }

      if (!isPendingIncoming) {
        try {
          final pendingSt = await FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .where('TRANSFER_TO_STAFF_ID', isEqualTo: senderId)
              .get();

          for (var pDoc in pendingSt.docs) {
            final pData = pDoc.data();
            final status = (pData['TRANSFER_STATUS'] ?? pData['status'] ?? '').toString().toUpperCase();
            if (status == 'PENDING') {
              final coupons = pData['COUPONS'];
              if (coupons is List) {
                for (var c in coupons) {
                  if (c is Map) {
                    var bIds = c['bookIds'] ?? c['BOOK_IDS'];
                    if (bIds is List) {
                      for (var b in bIds) {
                        if (b != null && b.toString().replaceAll(' ', '').toUpperCase() == cleanUpper) {
                          isPendingIncoming = true;
                          break;
                        }
                      }
                    } else if (c['startBookNumber'] != null && c['endBookNumber'] != null) {
                      int s = (c['startBookNumber'] as num).toInt();
                      int e = (c['endBookNumber'] as num).toInt();
                      String ser = (c['seriesName'] ?? c['serialNumber'] ?? '').toString().trim().toUpperCase();
                      final m = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(cleanUpper);
                      if (m != null) {
                        String codeSer = m.group(1)!.toUpperCase();
                        int codeNum = int.tryParse(m.group(2)!) ?? -1;
                        if (codeSer == ser && codeNum >= s && codeNum <= e) {
                          isPendingIncoming = true;
                          break;
                        }
                      }
                    }
                  }
                  if (isPendingIncoming) break;
                }
              }
            }
            if (isPendingIncoming) break;
          }
        } catch (e) {
          debugPrint("Error checking pending ST: $e");
        }
      }

      // Check if already in an outgoing pending transfer
      final isPendingOut = (data['status'] == 'PENDING_TRANSFER') ||
          (data['pendingTransferId'] != null &&
              data['pendingTransferId'].toString().trim().isNotEmpty);
      if (isPendingOut) {
        onError("Book $cleanCode is already in a pending outgoing transfer!");
        return false;
      }

      if (isPendingIncoming) {
        onError("Book $cleanCode is in a pending transfer that you haven't accepted yet! Please accept it first in Pending Coupons.");
        return false;
      }

      final String seriesName = (data['seriesName'] ?? '').toString();
      final String couponName = (data['couponName'] ?? 'Coupon Book').toString();
      final String couponId = (data['couponId'] ?? '').toString();
      final int totalLeafCount = (data['totalLeafCount'] ?? 11) as int;
      final double couponBookPrice = (data['couponBookPrice'] ?? 0.0).toDouble();

      transferStagedBooks.insert(0, {
        'bookId': cleanCode,
        'seriesName': seriesName,
        'couponName': couponName,
        'couponId': couponId,
        'totalLeafCount': totalLeafCount,
        'couponBookPrice': couponBookPrice,
        'data': data,
      });

      transferBarcodeInputController.clear();
      onSuccess("Book $cleanCode verified & added!");
      notifyListeners();
      return true;
    } catch (e) {
      onError("Verification error: ${e.toString()}");
      return false;
    } finally {
      isTransferProcessingBarcode = false;
      notifyListeners();
    }
  }

  Future<bool> submitStaffCouponTransfer({
    required String senderId,
    required String senderName,
    required String senderRole,
    required Function(String error) onError,
    required VoidCallback onSuccess,
  }) async {
    if (transferSelectedRecipient == null) {
      onError("Please select a recipient staff member first.");
      return false;
    }

    if (transferStagedBooks.isEmpty) {
      onError("Please scan or enter at least one coupon book.");
      return false;
    }

    final recipient = transferSelectedRecipient!;
    final totalCount = transferStagedBooks.length;

    isTransferSubmitting = true;
    notifyListeners();

    try {
      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final now = DateTime.now().toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
      );
      final ts = Timestamp.fromMillisecondsSinceEpoch(uaeTime.millisecondsSinceEpoch);
      final uaeDate = ts.toDate();

      final String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      final Map<String, Map<String, dynamic>> summaryMap = {};
      final List<String> bookIds = [];

      for (var b in transferStagedBooks) {
        final bId = b['bookId'] as String;
        bookIds.add(bId);

        final cid = (b['couponId'] ?? '').toString();
        if (!summaryMap.containsKey(cid)) {
          final cData = b['data'] as Map<String, dynamic>? ?? {};
          summaryMap[cid] = {
            'couponId': cid,
            'couponName': b['couponName'] ?? 'Coupon Book',
            'quantity': 0,
            'serialNumber': b['seriesName'] ?? '',
            'couponImage': cData['couponImage'] ??
                cData['COUPON_IMAGE'] ??
                cData['image'] ??
                '',
            'leafCount': b['totalLeafCount'] ?? 0,
            'TYPE': 'LOADING',
            'bookIds': <String>[],
          };
        }
        summaryMap[cid]!['quantity'] =
            (summaryMap[cid]!['quantity'] as int) + 1;
        (summaryMap[cid]!['bookIds'] as List<String>).add(bId);
      }

      final couponsSummary = summaryMap.values.toList();
      final batch = FirebaseFirestore.instance.batch();

      final isReturnToCashier = recipient.staffJobRole.toLowerCase().contains('cashier');

      // Mark books as pending transfer out without prematurely changing currentHolderId to recipient
      for (var b in transferStagedBooks) {
        final bId = b['bookId'] as String;
        final bookRef =
            FirebaseFirestore.instance.collection('COUPONBOOKS').doc(bId);

        batch.update(bookRef, {
          'pendingTransferId': transferId,
          'pendingRecipientId': recipient.staffId,
          'pendingRecipientName': recipient.staffName,
          'pendingRecipientRole': recipient.staffJobRole,
          'status': 'WITH_STAFF',
          'lastTransferredAt': FieldValue.serverTimestamp(),
        });

        final historyRef = bookRef.collection('history').doc(transferId);
        batch.set(historyRef, {
          'id': transferId,
          'transferId': transferId,
          'fromHolderId': senderId,
          'fromHolderName': senderName,
          'fromHolderRole': senderRole,
          'toHolderId': recipient.staffId,
          'toHolderName': recipient.staffName,
          'toHolderRole': recipient.staffJobRole,
          'timestamp': FieldValue.serverTimestamp(),
          'transferType': isReturnToCashier ? 'STAFF_TO_CASHIER' : 'STAFF_TO_STAFF',
          'status': 'Pending',
        });
      }

      final cbtRef = FirebaseFirestore.instance
          .collection('COUPON_BOOK_TRANSFERS')
          .doc(transferId);
      batch.set(cbtRef, {
        'id': transferId,
        'fromHolderId': senderId,
        'fromHolderName': senderName,
        'fromHolderRole': senderRole,
        'toHolderId': recipient.staffId,
        'toHolderName': recipient.staffName,
        'toHolderRole': recipient.staffJobRole,
        'bookIds': bookIds,
        'totalBooks': totalCount,
        'transferDate': FieldValue.serverTimestamp(),
        'transferType': isReturnToCashier ? 'STAFF_TO_CASHIER' : 'STAFF_TO_STAFF',
        'status': 'Pending',
        'regionId': transferEffectiveRegionId ?? '',
        'regionName': transferEffectiveRegionName ?? '',
      });

      final stockTransferData = {
        'ID': transferId,
        'TRANSFER_TYPE': 'COUPON_TRANSFER',
        'TRANSFER_STATUS': 'Pending',
        'ADDED_BY': senderId,
        'ADDED_BY_NAME': senderName,
        'ADDED_BY_TYPE': senderRole,
        'ADDED_DATE': addedDate,
        'ADDED_DATE_MILLIS': ts.millisecondsSinceEpoch,
        'APPROVED_BY': '',
        'APPROVED_DATE': '',
        'REGION_ID': transferEffectiveRegionId ?? '',
        'REGION_NAME': transferEffectiveRegionName ?? '',
        'TRANSFER_TO_STAFF_ID': recipient.staffId,
        'TRANSFER_TO_STAFF_NAME': recipient.staffName,
        'TRANSFER_TO_STAFF_TYPE': recipient.staffJobRole,
        'TRANSFER_TO_STAFF_ROUTE': recipient.staffRoute,
        'TRANSFER_TO_STAFF_ROUTE_ID': recipient.staffRouteId,
        'COUPONS': couponsSummary,
        'BOOK_IDS': bookIds,
        'bookIds': bookIds,
        'TYPE': isReturnToCashier ? 'UNLOADING' : 'LOADING',
      };

      final stRef = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(stRef, stockTransferData);

      final senderStRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(senderId)
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(senderStRef, stockTransferData);

      final recipientStRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(recipient.staffId)
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(recipientStRef, stockTransferData);

      await batch.commit();

      transferBarcodeInputController.clear();
      transferRecipientSearchController.clear();
      transferStagedBooks.clear();
      transferSelectedRecipient = null;
      notifyListeners();

      onSuccess();
      return true;
    } catch (e) {
      debugPrint("Error committing transfer: $e");
      onError("Transfer failed: ${e.toString()}");
      return false;
    } finally {
      isTransferSubmitting = false;
      notifyListeners();
    }
  }
}
