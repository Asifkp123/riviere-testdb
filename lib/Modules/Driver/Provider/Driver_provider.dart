import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Salesman/models/buildingDataModel.dart';
import '../../Store Operator/modals/class.dart';
import '../Dialogs/model/modelClass.dart';
import 'authProviderForDriver.dart';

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
    // productsForShortageAndExcess();
    // getStockTransferPending();
    getStockTransferApproved();
    // fetchStockTransferData();
    getAllProductsNameForReport();
    reloadStockTransferDataLists();
    getDamageData();
    getSpecialOrders();
    // getExcessShortageData();

  }


  String get selectedForStock => _selected;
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
    QuerySnapshot routesSnapshot = await db.collection("ROUTES").get();
    routes = routesSnapshot.docs.map((doc) {
      return {
        'routeNumber': doc['ROUTE_NUMBER'],
        'routeId': doc.id
      };
    }).toList();
    notifyListeners();
  }
  String _selectedRoute = '';
  String _selectedRouteId = '';
  bool _isRouteSelected = false;

  String get selectedRoute => _selectedRoute;
  String get selectedRouteId => _selectedRouteId;
  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(String route) {
    _selectedRoute = route;
    var selectedRouteData = routes.firstWhere(
            (r) => r['routeNumber'] == route,
        orElse: () => {'routeId': ''}
    );
    _selectedRouteId = selectedRouteData['routeId'];

    _isRouteSelected = true;
    notifyListeners();
  }

  // select staff...
  // String _staffType = '';
  String _staffType = 'Sales Executive';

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

      return value.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      return [value];
    } else if (value is Iterable) {
      return List<String>.from(value);
    }
    return [];
  }


  Future<void> getAllDriverDetails() async {
    try {
      final operatorsSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
          .get();

      loginStoreDriverList = [];
      Set<String> regions = {};

      for (var doc in operatorsSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }
// In SalesManagerMainProvider
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
        StaffDetailsClass driver = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
          data['SECTION'] ??'',
          data['TRANSFER_TO_ROUTE_ID'] ??'',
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
          data["STAFF_LATITUDE"]?.toString() ?? '',
          data["STAFF_LONGITUDE"]?.toString() ?? '',
          getStringList(data['STAFF_ROUTE']),
          getStringList(data['STAFF_ROUTE_ID']),
          data['ACTIVE_CUSTOMER'] ?? 'NO',
            data['VACATION_STATUS'] ?? '',
            addedDate, vacationFrom,
          vacationTo,
          (data['CREDIT_LIMIT'] ?? 0).toDouble(),
        );
        loginStoreDriverList.add(driver);

        if (driver.staffRegion.isNotEmpty) {
          regions.add(driver.staffRegion);
        }
      }


      for (String region in regions) {
        final salesExecSnapshot = await FirebaseFirestore.instance
            .collection("STAFF_DETAILS")
            .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
            .where('STAFF_REGION', isEqualTo: region)
            .where("ACTIVE_CUSTOMER", isEqualTo: "YES")
            .get();

        print(
            "Found ${salesExecSnapshot.docs.length} executives for region $region");

        List<StaffDetailsClass> salesExecs = [];

        for (var doc in salesExecSnapshot.docs) {
          Map<String, dynamic> data = doc.data();
          String addedDate = '';
          if (data['ADDED_TIME'] != null) {
            if (data['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
            } else if (data['ADDED_TIME'] is String) {
              addedDate = data['ADDED_TIME'];
            }
          }
          String vacationFrom = '';
          String vacationTo = '';

          if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
          }

          if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
          }

// In SalesManagerMainProvider
          final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
          salesExecs.add(StaffDetailsClass(
            data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
            data['SECTION'] ??'',
            data['TRANSFER_TO_ROUTE_ID'] ??'',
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
              addedDate, vacationFrom,
            vacationTo,
            (data['CREDIT_LIMIT'] ?? 0).toDouble(),
          ));
        }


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


      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();

          Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);

          LoadedClass loadedProduct = LoadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            quantity: 0,
            regionalPrices: regionalPrices,
          );

          UnloadedClass unloadedProduct = UnloadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            quantity: 0,
            regionalPrices: regionalPrices,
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
  StaffDetailsClass? get selectedExecutiveDetails => _selectedExecutiveDetails;
  String _selectedExecutive = '';
  String get selectedExecutive => _selectedExecutive;


  Future<void> loadSalesExecutives(String region) async {
    if (region.isEmpty) {
      return;
    }

    try {

      final data = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION', isEqualTo: region)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();



      List<StaffDetailsClass> executives = [];
      for (var doc in data.docs) {
        Map<String, dynamic> staffData = doc.data();

        List<String> staffRoutes = [];
        if (staffData['STAFF_ROUTE'] != null) {
          if (staffData['STAFF_ROUTE'] is List) {
            staffRoutes = List<String>.from(staffData['STAFF_ROUTE']);
          } else if (staffData['STAFF_ROUTE'] is String) {
            try {
              staffRoutes = List<String>.from(jsonDecode(staffData['STAFF_ROUTE']));
            } catch (e) {
              print("Error parsing staffRoutes: $e");
            }
          }
        }


        List<String> staffRouteIds = [];
        if (staffData['STAFF_ROUTE_ID'] != null) {
          if (staffData['STAFF_ROUTE_ID'] is List) {
            staffRouteIds = List<String>.from(staffData['STAFF_ROUTE_ID']);
          } else if (staffData['STAFF_ROUTE_ID'] is String) {
            try {
              staffRouteIds = List<String>.from(jsonDecode(staffData['STAFF_ROUTE_ID']));
            } catch (e) {
              print("Error parsing staffRouteIds: $e");
            }
          }
        }

        String addedDate = '';
        if (staffData['ADDED_TIME'] != null) {
          if (staffData['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((staffData['ADDED_TIME'] as Timestamp).toDate());
          } else if (staffData['ADDED_TIME'] is String) {
            addedDate = staffData['ADDED_TIME'];
          }
        }
        String latitude = '';
        if (staffData['STAFF_LATITUDE'] != null) {
          latitude = staffData['STAFF_LATITUDE'].toString();
        }
        String longitude = '';
        if (staffData['STAFF_LONGITUDE'] != null) {
          longitude = staffData['STAFF_LONGITUDE'].toString();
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
        StaffDetailsClass staff = StaffDetailsClass(
          staffData['transferToRouteId'] ?? "",
          '',
          staffData['transferToRouteNumber'] ?? "",
          staffData['STAFF_JOB_ROLE'] ?? "",
          staffData['STAFF_ID'] ?? "",
          staffData['STAFF_REGION'] ?? "",
          staffData['STAFF_REGION_ID'] ?? "",
          staffData['STAFF_EMPLOYEE_ID'] ?? "",
          staffData['STAFF_EMIRATES_ID'] ?? "",
          staffData['STAFF_NAME'] ?? "",
          staffData['STAFF_IMAGE'] ?? "",
          staffData['STAFF_PHONE_NUMBER'] ?? "",
          staffData['STAFF_WHATSAPP_NUMBER'] ?? "",
          latitude,
          longitude,
          staffRoutes,
          staffRouteIds,
          staffData['ACTIVE_CUSTOMER'] ?? "",
          staffData['VACATION_STATUS'] ?? '',
          addedDate, vacationFrom,
          vacationTo,
          isDeactivated: staffData['isDeactivated'] ?? false,
          staffData['CREDIT_LIMIT'] ?? 0,
        );

        executives.add(staff);
        print("Added executive: ${staff.staffName}");
      }


      if (regionSalesExecutives == null) {
        regionSalesExecutives = {};
      }

      regionSalesExecutives[region] = executives;
      print("Region sales executives updated for $region with ${executives.length} executives");

    } catch (e) {
      print("Error loading sales executives: $e");
    }
  }


  void selectExecutive(String name) {
    print("Selecting executive: $name");
    _selectedExecutive = name;
    selectedExecutiveForStock = name;


    if (name.isEmpty) {
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }


    if (currentStaffDetails == null) {
      print("Cannot select executive: currentStaffDetails is null");
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }

    String region = currentStaffDetails!.staffRegion;
    print("Selecting executive from region: $region");


    if (!regionSalesExecutives.containsKey(region) || regionSalesExecutives[region]?.isEmpty == true) {
      print("No executives found for region: $region");
      _selectedExecutiveDetails = null;
      notifyListeners();
      return;
    }

    try {

      final matchingExecutives = regionSalesExecutives[region]!
          .where((exec) => exec.staffName == name);

      if (matchingExecutives.isNotEmpty) {
        _selectedExecutiveDetails = matchingExecutives.first;
        print("Selected executive: ${_selectedExecutiveDetails?.staffName}");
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



  // Add StockTransfer................
  bool isLoadingStock = false;

  Future<void> addStockTransfer() async {
    isLoadingStock = true;
    notifyListeners();
    String currentRoute = this.selectedRoute;

    // Generate all IDs at once at the beginning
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

    // Prepare batch write
    WriteBatch batch = db.batch();

    // Prepare cached variables for DB queries to avoid repeated lookups
    DocumentReference? productionUnitDocRef;
    DocumentReference? warehouseDocRef;
    DocumentReference? routeDocRef;
    DocumentReference? execDocRef;
    DocumentReference? inventoryDocRef;
    String? filledBottleProductId;

    List<Map<String, dynamic>> loadedProducts = [];
    List<Map<String, dynamic>> unloadedProducts = [];

    // Filter products with valid quantities - one single loop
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

    bool hasFiveGallonBottleOperations =
        (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) >
                0 ||
            (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
            (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) >
                0;

    // 1. Get Production Unit doc
    QuerySnapshot productionUnitSnapshot = await db
        .collection("STOCKS")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .get();

    if (productionUnitSnapshot.docs.isNotEmpty) {
      productionUnitDocRef =
          db.collection("STOCKS").doc(productionUnitSnapshot.docs.first.id);
    }

    // 2. Get Warehouse doc
    QuerySnapshot warehouseSnapshot = await db
        .collection("STOCKS")
        .where("TYPE", isEqualTo: "WAREHOUSE")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .get();

    if (warehouseSnapshot.docs.isNotEmpty) {
      warehouseDocRef =
          db.collection("STOCKS").doc(warehouseSnapshot.docs.first.id);
    }

    // 3. Get inventory doc
    QuerySnapshot inventorySnapshot = await db
        .collection("STOCK_TRANSFER")
        .where("UNIT_NAME", isEqualTo: "Production Unit DXB")
        .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
        .get();

    if (inventorySnapshot.docs.isNotEmpty) {
      inventoryDocRef =
          db.collection("STOCK_TRANSFER").doc(inventorySnapshot.docs.first.id);
    }

    // 4. Get recipient stock doc (Route or Sales Executive)
    if (staffType == 'Route') {
      QuerySnapshot routeSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("TYPE_NAME", isEqualTo: selectedRoute)
          .get();

      if (routeSnapshot.docs.isNotEmpty) {
        routeDocRef = db.collection("STOCKS").doc(routeSnapshot.docs.first.id);
      }
    } else if (staffType == 'Sales Executive') {
      QuerySnapshot execSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("TYPE_NAME", isEqualTo: selectedExecutive)
          .get();

      if (execSnapshot.docs.isNotEmpty) {
        execDocRef = db.collection("STOCKS").doc(execSnapshot.docs.first.id);
      }
    }

    // 5. Get filled bottle product ID if needed for bottle operations
    if (hasFiveGallonBottleOperations) {
      QuerySnapshot filledBottleQuery = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();

      String emptyBottleProductId = "1743759795190";

      for (var doc in filledBottleQuery.docs) {
        String id = doc.get("PRODUCT_ID");
        if (id != emptyBottleProductId) {
          filledBottleProductId = id;
          break;
        }
      }
    }

    print("Required documents fetched, preparing batch operations...");

    // Process loaded products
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

        // Update inventory products
        if (inventoryDocRef != null) {
          // Must get inventory product data first
          DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
          List<dynamic> otherProducts =
              inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts
              .indexWhere((item) => item['productId'] == product.productId);

          List<dynamic> updatedProducts = List.from(otherProducts);

          if (productIndex >= 0) {
            // Update existing product
            int currentQuantity =
                updatedProducts[productIndex]['quantity'] ?? 0;
            updatedProducts[productIndex] = {
              ...updatedProducts[productIndex],
              'quantity': currentQuantity - quantityToTransfer
            };
          }

          batch.update(inventoryDocRef, {"OTHER_PRODUCTS": updatedProducts});
        }

        // Update Production Unit stock
        if (productionUnitDocRef != null) {
          DocumentReference prodRef = productionUnitDocRef
              .collection("PRODUCTS")
              .doc(product.productId);
          // Note we can't use FieldValue.increment in batches, need to get value first
          DocumentSnapshot prodDoc = await prodRef.get();

          if (prodDoc.exists) {
            int currentStock = prodDoc.get("STOCK") ?? 0;
            batch.update(prodRef, {"STOCK": currentStock - quantityToTransfer});
          }
        }

        // Update Warehouse stock
        if (warehouseDocRef != null) {
          DocumentReference warehouseProdRef =
          warehouseDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot warehouseProdDoc = await warehouseProdRef.get();

          if (warehouseProdDoc.exists) {
            int currentStock = warehouseProdDoc.get("STOCK") ?? 0;
            batch.update(warehouseProdRef, {
              "STOCK": currentStock - quantityToTransfer,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }

        // Update recipient stock
        DocumentReference? recipientRef =
        (staffType == 'Route') ? routeDocRef : execDocRef;
        if (recipientRef != null) {
          DocumentReference recipientProdRef =
          recipientRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot recipientProdDoc = await recipientProdRef.get();

          if (recipientProdDoc.exists) {
            int currentStock = recipientProdDoc.get("STOCK") ?? 0;
            batch.update(
                recipientProdRef, {"STOCK": currentStock + quantityToTransfer});
          } else {
            batch.set(recipientProdRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": product.productName,
              "PRODUCT_CATEGORY": product.productCategory
            });
          }
        }
      }
    }

    // Process unloaded products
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

        // Decrease stock from source (Route or Sales Executive)
        DocumentReference? recipientRef =
        (staffType == 'Route') ? routeDocRef : execDocRef;
        if (recipientRef != null) {
          DocumentReference recipientProdRef =
          recipientRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot recipientProdDoc = await recipientProdRef.get();

          if (recipientProdDoc.exists) {
            int currentStock = recipientProdDoc.get("STOCK") ?? 0;
            batch.update(
                recipientProdRef, {"STOCK": currentStock - quantityToTransfer});
          }
        }

        // Update Production Unit stock
        if (productionUnitDocRef != null) {
          DocumentReference prodRef = productionUnitDocRef
              .collection("PRODUCTS")
              .doc(product.productId);
          DocumentSnapshot prodDoc = await prodRef.get();

          if (prodDoc.exists) {
            int currentStock = prodDoc.get("STOCK") ?? 0;
            batch.update(prodRef, {"STOCK": currentStock + quantityToTransfer});
          } else {
            QuerySnapshot productQuery = await db
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: product.productId)
                .get();
            String productName = "";
            String productCategory = "";

            if (productQuery.docs.isNotEmpty) {
              productName = productQuery.docs.first.get("PRODUCT_NAME") ?? "";
              productCategory =
                  productQuery.docs.first.get("PRODUCT_CATEGORY_NAME") ?? "";
            }

            batch.set(prodRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": productName,
              "PRODUCT_CATEGORY": productCategory
            });
          }
        }

        // Update inventory
        if (inventoryDocRef != null) {
          DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
          List<dynamic> otherProducts =
              inventoryDoc.get("OTHER_PRODUCTS") ?? [];
          int productIndex = otherProducts
              .indexWhere((item) => item['productId'] == product.productId);

          List<dynamic> updatedProducts = List.from(otherProducts);

          if (productIndex >= 0) {
            int currentQuantity =
                updatedProducts[productIndex]['quantity'] ?? 0;
            updatedProducts[productIndex] = {
              ...updatedProducts[productIndex],
              'quantity': currentQuantity + quantityToTransfer
            };
          } else {
            updatedProducts.add({
              'productName': product.productName,
              'productId': product.productId,
              'quantity': quantityToTransfer
            });
          }

          batch.update(inventoryDocRef, {"OTHER_PRODUCTS": updatedProducts});
        }

        // Update warehouse stock
        if (warehouseDocRef != null) {
          DocumentReference warehouseProdRef =
          warehouseDocRef.collection("PRODUCTS").doc(product.productId);
          DocumentSnapshot warehouseProdDoc = await warehouseProdRef.get();

          if (warehouseProdDoc.exists) {
            int currentStock = warehouseProdDoc.get("STOCK") ?? 0;
            batch.update(warehouseProdRef, {
              "STOCK": currentStock + quantityToTransfer,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          } else {
            QuerySnapshot productQuery = await db
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: product.productId)
                .get();
            String productName = "";
            String productCategory = "";

            if (productQuery.docs.isNotEmpty) {
              productName = productQuery.docs.first.get("PRODUCT_NAME") ?? "";
              productCategory =
                  productQuery.docs.first.get("PRODUCT_CATEGORY_NAME") ?? "";
            }

            batch.set(warehouseProdRef, {
              "STOCK": quantityToTransfer,
              "PRODUCT_NAME": productName,
              "PRODUCT_CATEGORY": productCategory,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }
      }
    }

    // Process Five Gallon Bottle operations
    if (hasFiveGallonBottleOperations) {
      int loadedFilledBottles =
          int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      int loadedEmptyBottles =
          int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;
      int unloadedFilledBottles =
          int.tryParse(unloadedFiveGallonBottleController.text) ?? 0;
      int unloadedEmptyBottles =
          int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

      String emptyBottleProductId = "1743759795190";

      // Handle inventory updates for bottles
      if (inventoryDocRef != null) {
        DocumentSnapshot inventoryDoc = await inventoryDocRef.get();
        int currentFilledBottles =
        (inventoryDoc.get("FILLED_FIVE_GALLON_BOTTLE") ?? 0).toInt();
        int currentEmptyBottles =
        (inventoryDoc.get("EMPTY_FIVE_GALLON_BOTTLE") ?? 0).toInt();

        // Calculate net changes
        int netFilledBottles =
            currentFilledBottles - loadedFilledBottles + unloadedFilledBottles;
        int netEmptyBottles =
            currentEmptyBottles - loadedEmptyBottles + unloadedEmptyBottles;

        batch.update(inventoryDocRef, {
          'FILLED_FIVE_GALLON_BOTTLE': netFilledBottles,
          'EMPTY_FIVE_GALLON_BOTTLE': netEmptyBottles,
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
        });
      }

      // Handle warehouse updates for bottles
      if (warehouseDocRef != null) {
        DocumentSnapshot warehouseDoc = await warehouseDocRef.get();
        int currentFilledBottles =
        (warehouseDoc.get("FILLED_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
        int currentEmptyBottles =
        (warehouseDoc.get("EMPTY_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();

        // Calculate net changes
        int netFilledBottles =
            currentFilledBottles - loadedFilledBottles + unloadedFilledBottles;
        int netEmptyBottles =
            currentEmptyBottles - loadedEmptyBottles + unloadedEmptyBottles;

        batch.update(warehouseDocRef, {
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': netFilledBottles,
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': netEmptyBottles,
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
        });

        // Update warehouse products collection for bottles
        if (filledBottleProductId != null &&
            (loadedFilledBottles > 0 || unloadedFilledBottles > 0)) {
          DocumentReference filledBottleDocRef =
          warehouseDocRef.collection("PRODUCTS").doc(filledBottleProductId);
          DocumentSnapshot filledBottleDoc = await filledBottleDocRef.get();

          if (filledBottleDoc.exists) {
            int currentStock = filledBottleDoc.get("STOCK") ?? 0;
            int newStock =
                currentStock - loadedFilledBottles + unloadedFilledBottles;

            batch.update(filledBottleDocRef, {
              "STOCK": newStock,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }

        if (loadedEmptyBottles > 0 || unloadedEmptyBottles > 0) {
          DocumentReference emptyBottleDocRef =
          warehouseDocRef.collection("PRODUCTS").doc(emptyBottleProductId);
          DocumentSnapshot emptyBottleDoc = await emptyBottleDocRef.get();

          if (emptyBottleDoc.exists) {
            int currentStock = emptyBottleDoc.get("STOCK") ?? 0;
            int newStock =
                currentStock - loadedEmptyBottles + unloadedEmptyBottles;

            batch.update(emptyBottleDocRef, {
              "STOCK": newStock,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });
          }
        }
      }

      // Handle recipient updates for bottles
      DocumentReference? recipientRef =
      (staffType == 'Route') ? routeDocRef : execDocRef;
      if (recipientRef != null &&
          (loadedFilledBottles > 0 || loadedEmptyBottles > 0)) {
        DocumentSnapshot recipientDoc = await recipientRef.get();
        int currentFilledBottles =
        (recipientDoc.get("FILLED_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();
        int currentEmptyBottles =
        (recipientDoc.get("EMPTY_FIVE_GALLON_BOTTLE_STOCK") ?? 0).toInt();

        // Calculate new values
        int newFilledBottles =
            currentFilledBottles + loadedFilledBottles - unloadedFilledBottles;
        int newEmptyBottles =
            currentEmptyBottles + loadedEmptyBottles - unloadedEmptyBottles;

        batch.update(recipientRef, {
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': newFilledBottles,
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': newEmptyBottles,
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
        });

        // Update recipient products collection for bottles
        if (filledBottleProductId != null && loadedFilledBottles > 0) {
          DocumentReference filledBottleDocRef =
          recipientRef.collection("PRODUCTS").doc(filledBottleProductId);
          DocumentSnapshot filledBottleDoc = await filledBottleDocRef.get();

          if (filledBottleDoc.exists) {
            int currentStock = filledBottleDoc.get("STOCK") ?? 0;
            batch.update(filledBottleDocRef,
                {"STOCK": currentStock + loadedFilledBottles});
          } else {
            batch.set(filledBottleDocRef, {
              "STOCK": loadedFilledBottles,
              "PRODUCT_NAME": "Filled Fivegallon Bottle",
              "PRODUCT_CATEGORY": "Five Gallon Bottle"
            });
          }
        }

        if (loadedEmptyBottles > 0) {
          DocumentReference emptyBottleDocRef =
          recipientRef.collection("PRODUCTS").doc(emptyBottleProductId);
          DocumentSnapshot emptyBottleDoc = await emptyBottleDocRef.get();

          if (emptyBottleDoc.exists) {
            int currentStock = emptyBottleDoc.get("STOCK") ?? 0;
            batch.update(emptyBottleDocRef,
                {"STOCK": currentStock + loadedEmptyBottles});
          } else {
            batch.set(emptyBottleDocRef, {
              "STOCK": loadedEmptyBottles,
              "PRODUCT_NAME": "Empty Fivegallon Bottle",
              "PRODUCT_CATEGORY": "Five Gallon Bottle"
            });
          }
        }
      }
    }

    // Create transfer documents
    if (loadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
      DocumentReference loadedDocRef = db.collection("STOCK_TRANSFER").doc(LdocumentId);

      batch.set(loadedDocRef, {
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "TRANSFER_TO_ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": (unloadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) >
                0 ||
            (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ??
                0) >
                0)
            ? commonId
            : loadedTransferId,
        "ID": LdocumentId,
        "FILLED_FIVE_GALLON_BOTTLE":
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
        int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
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
        if (staffType == 'Sales Executive')
          "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }

    if (unloadedProductsWithQuantity.isNotEmpty ||
        (int.tryParse(unloadedFiveGallonBottleController.text) ?? 0) > 0 ||
        (int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
      DocumentReference unloadedDocRef =
      db.collection("STOCK_TRANSFER").doc(UdocumentId);

      batch.set(unloadedDocRef, {
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "TRANSFER_TO_ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
        "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": (loadedProductsWithQuantity.isNotEmpty ||
            (int.tryParse(loadingFiveGallonBottleController.text) ?? 0) >
                0 ||
            (int.tryParse(loadedEmptyFiveGallonBottleController.text) ??
                0) >
                0)
            ? commonId
            : unloadedTransferId,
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
        "DAILY_CLOSING_STATUS": "Pending",
        "DAILY_CLOSING_UPDATED_BY_DATE": "",
        "DAILY_CLOSING_UPDATED_BY_TYPE": "",
        if (staffType == 'Sales Executive')
          "SALES_EXECUTIVE_NAME": selectedExecutive,
      });
    }

    // Execute the batch
    print("Executing batch write operations...");
    await batch.commit();
    print("Batch operations completed successfully!");

    _clearControllers();
    await verifyStockConsistency();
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
                  DateTime.now().millisecondsSinceEpoch.toString()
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
  Future<void> _updateProductionUnitStock(
      String docId, String productId, int quantityChange) async {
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
  Future<void> _updateWarehouseStock(
      String docId, String productId, int quantityChange) async {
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

        // IMPORTANT: Make sure warehouse stock exactly matches the inventory
        // Get the current inventory quantity to ensure warehouse matches it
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
            // Get the current inventory quantity
            int inventoryQuantity =
                otherProducts[productIndex]['quantity'] ?? 0;

            // Set warehouse stock to exactly match inventory after changes
            // This ensures synchronization between inventory and warehouse
            await db
                .collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": inventoryQuantity, // Use exact inventory quantity
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });

            print(
                "Warehouse stock synchronized with inventory: product $productId, new stock: $inventoryQuantity");
          } else {
            // If not found in inventory but we're adding stock, create with the change amount
            await db
                .collection("STOCKS")
                .doc(docId)
                .collection("PRODUCTS")
                .doc(productId)
                .update({
              "STOCK": newStock,
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
            });

            print(
                "Warehouse stock updated from $currentStock to $newStock for product $productId (not in inventory)");
          }
        } else {
          // Fallback if inventory document not found
          await db
              .collection("STOCKS")
              .doc(docId)
              .collection("PRODUCTS")
              .doc(productId)
              .update({
            "STOCK": newStock,
            "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
          });

          print(
              "Warehouse stock updated from $currentStock to $newStock for product $productId (no inventory doc)");
        }
      } else if (quantityChange > 0) {
        // Only create new document if adding stock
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

        // Get inventory quantity if exists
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
            // Use inventory quantity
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
          "STOCK": stockQuantity, // Use inventory quantity or the change amount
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
  Future<void> _updateInventoryDocuments(
      String productId, int quantityChange, String productName) async {
    try {
      // Update the inventory document directly with the quantity change
      // This ensures inventory is updated correctly regardless of warehouse values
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
          // Use a temporary list to avoid direct modification
          List<dynamic> updatedProducts = List.from(otherProducts);

          // Get current quantity and add the change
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
          // Only add new product if adding stock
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

// Helper function to update recipient stock (Route or Sales Executive)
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

// Generic function to update stock document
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
        // Only create new document if adding stock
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
            "DEBUGGING: Found ${routeQuery.docs.length} matching route documents");

        if (routeQuery.docs.isNotEmpty) {
          String docId = routeQuery.docs.first.id;
          print("DEBUGGING: Route stock document ID: $docId");

          // Update filled bottles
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

          // Update empty bottles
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
            "DEBUGGING: Found ${execQuery.docs.length} matching executive documents");

        if (execQuery.docs.isNotEmpty) {
          String docId = execQuery.docs.first.id;
          print("DEBUGGING: Executive stock document ID: $docId");

          // Update filled bottles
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

          // Update empty bottles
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
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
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
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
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
              "LAST_UPDATE": DateTime.now().millisecondsSinceEpoch.toString()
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
          'LAST_UPDATED': DateTime.now().millisecondsSinceEpoch.toString()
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
    notifyListeners();
  }

  //  function end .....

//.........................................................................................


  // For Pending stock data ...

  DateTime getFormattedDateTime(dynamic firestoreDate) {
    try {

      if (firestoreDate is DateTime) {
        return firestoreDate;
      }

      else if (firestoreDate is Timestamp) {
        return firestoreDate.toDate();
      }


      else if (firestoreDate is int) {
        return DateTime.fromMillisecondsSinceEpoch(firestoreDate);
      }


      else if (firestoreDate is String && firestoreDate.isNotEmpty) {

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
      'January': 1, 'February': 2, 'March': 3, 'April': 4,
      'May': 5, 'June': 6, 'July': 7, 'August': 8,
      'September': 9, 'October': 10, 'November': 11, 'December': 12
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
    if (value is Timestamp)
      return value.toDate().millisecondsSinceEpoch.toString();
    return value.toString();
  }

  // get penidng .......

  Future<void> getStockTransferPending() async {
    try {
      if (currentStaffDetails == null || currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      if (currentStaffDetails?.staffRoute == null || currentStaffDetails!.staffRoute.isEmpty) {
        print("No staff route found");
        return;
      }

      if (currentStaffDetails?.staffRegionId == null || currentStaffDetails!.staffRegionId.isEmpty) {
        print("No staff region ID found");
        return;
      }
      print("Staff Route array: ${currentStaffDetails?.staffRoute}");


      String routeNumber = "";
      try {
        routeNumber = currentStaffDetails!.staffRoute[0].toString().trim();
      } catch (e) {
        print("Error extracting route number: $e");
        return;
      }



      loadedOnlyList.clear();
      unloadedOnlyList.clear();
      loadedAndUnloadedList.clear();


      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));


      QuerySnapshot allPendingSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .where('ADDED_BY_TYPE', whereIn:["Driver","Store Operator","Store Manager"])
          .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
          .get();


      print("Total pending transfers: ${allPendingSnapshot.docs.length}");

      List<QueryDocumentSnapshot> filteredDocs = [];


      for (var doc in allPendingSnapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null) continue;

        dynamic docRouteNumber = data['ROUTE_NUMBER'];
        String transferTo = data['TRANSFER_TO'] ?? '';
        String transferType = data['TRANSFER_TYPE'] ?? '';
        String addedByType = data['ADDED_BY_TYPE'] ?? '';

        bool isMatch = false;


        if (addedByType == "Driver") {
          isMatch = true;
        }

        else if (docRouteNumber is String && docRouteNumber == routeNumber) {
          isMatch = true;
        }
        else if (docRouteNumber is List && docRouteNumber.contains(routeNumber)) {
          isMatch = true;
        }

        if (transferTo == "Sales Executive" && isMatch) {
          filteredDocs.add(doc);
        }

        else if (transferTo == "Route" && isMatch) {
          filteredDocs.add(doc);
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
            List<dynamic> productsList = List<dynamic>.from(data['OTHER_PRODUCTS']);
            for (int i = 0; i < productsList.length; i++) {
              otherProductsMap[i.toString()] = productsList[i];
            }
          } else if (data['OTHER_PRODUCTS'] is Map) {
            otherProductsMap = Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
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

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          transferToRouteNumber:data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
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
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
          addedDate: getStringValue(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? '',
          approvedDate: getStringValue(data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'] ?? '',
          approvedUserType: data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
        );

        // Add to grouped map
        if (!groupedByTransferId.containsKey(transferId)) {
          groupedByTransferId[transferId] = [];
        }
        groupedByTransferId[transferId]!.add(stockTransfer);
      }

      for (var transferId in groupedByTransferId.keys) {
        var transferItems = groupedByTransferId[transferId]!;

        bool hasLoaded = transferItems.any((item) => item.transferType == "LOADED");
        bool hasUnloaded = transferItems.any((item) => item.transferType == "UNLOADED");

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

      filteredLoadedOnlyList = List.from(loadedOnlyList);
      filteredUnloadedOnlyList = List.from(unloadedOnlyList);
      filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);

      print("Loaded only list: ${loadedOnlyList.length}");
      print("Unloaded only list: ${unloadedOnlyList.length}");
      print("Loaded and unloaded list: ${loadedAndUnloadedList.length}");

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error getting stock transfers for pending: $e");
      print(stackTrace);
    }
  }




  // Future<void> getStockTransferPending() async {
  //   try {
  //     if (currentStaffDetails == null || currentStaffDetails!.staffName == null) {
  //       await loadSavedData();
  //     }
  //
  //     if (currentStaffDetails?.staffRoute == null || currentStaffDetails!.staffRoute.isEmpty) {
  //       print("No staff route found");
  //       return;
  //     }
  //
  //     if (currentStaffDetails?.staffRegionId == null || currentStaffDetails!.staffRegionId.isEmpty) {
  //       print("No staff region ID found");
  //       return;
  //     }
  //     print("Staff Route array: ${currentStaffDetails?.staffRoute}");
  //
  //
  //     String routeNumber = "";
  //     try {
  //       routeNumber = currentStaffDetails!.staffRoute[0].toString().trim();
  //     } catch (e) {
  //       print("Error extracting route number: $e");
  //       return;
  //     }
  //
  //
  //
  //     loadedOnlyList.clear();
  //     unloadedOnlyList.clear();
  //     loadedAndUnloadedList.clear();
  //
  //
  //     DateTime day = DateTime.now();
  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
  //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //
  //
  //     QuerySnapshot allPendingSnapshot = await db
  //         .collection("STOCK_TRANSFER")
  //         .where('TRANSFER_STATUS', isEqualTo: "Pending")
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
  //         .where('ADDED_BY_TYPE', whereIn:["Driver","Store Operator","Store Manager"])
  //         .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
  //         .get();
  //
  //
  //     print("Total pending transfers: ${allPendingSnapshot.docs.length}");
  //
  //     List<QueryDocumentSnapshot> filteredDocs = [];
  //
  //
  //     for (var doc in allPendingSnapshot.docs) {
  //       Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;
  //
  //       if (data == null) continue;
  //
  //       String addedByType = data['ADDED_BY_TYPE'] ?? '';
  //       String transferTo = data['TRANSFER_TO'] ?? '';
  //
  //       // Only include transfers where the driver added them to a sales executive
  //       if (addedByType == "Driver" && transferTo == "Sales Executive") {
  //         filteredDocs.add(doc);
  //       }
  //     }
  //
  //     Map<String, List<StockTransferClass>> groupedByTransferId = {};
  //
  //     for (var doc in filteredDocs) {
  //       Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;
  //
  //       if (data == null || !data.containsKey('TRANSFER_ID')) {
  //         continue;
  //       }
  //
  //       String transferId = data['TRANSFER_ID'];
  //       String transferType = data['TRANSFER_TYPE'] ?? '';
  //
  //       Map<String, dynamic> otherProductsMap = {};
  //       if (data['OTHER_PRODUCTS'] != null) {
  //         if (data['OTHER_PRODUCTS'] is List) {
  //           List<dynamic> productsList = List<dynamic>.from(data['OTHER_PRODUCTS']);
  //           for (int i = 0; i < productsList.length; i++) {
  //             otherProductsMap[i.toString()] = productsList[i];
  //           }
  //         } else if (data['OTHER_PRODUCTS'] is Map) {
  //           otherProductsMap = Map<String, dynamic>.from(data['OTHER_PRODUCTS']);
  //         }
  //       }
  //
  //       dynamic routeNumberData = data['ROUTE_NUMBER'];
  //       String routeNumberValue;
  //
  //       if (routeNumberData is List && routeNumberData.isNotEmpty) {
  //         routeNumberValue = routeNumberData[0].toString();
  //       } else if (routeNumberData is String) {
  //         routeNumberValue = routeNumberData;
  //       } else {
  //         routeNumberValue = '';
  //       }
  //
  //       // Create StockTransferClass object
  //       StockTransferClass stockTransfer = StockTransferClass(
  //         transferToRouteNumber:data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
  //         routeNumber: routeNumberValue,
  //         regionName: data['REGION_NAME'] ?? '',
  //         regionId: data['REGION_ID'] ?? '',
  //         transferType: transferType,
  //         transferId: transferId,
  //         id: data['ID'] ?? '',
  //         fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
  //         emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
  //         otherProducts: otherProductsMap,
  //         addedBy: data['ADDED_BY'] ?? '',
  //         addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
  //         addedDate: getStringValue(data['ADDED_DATE']),
  //         transferTo: data['TRANSFER_TO'] ?? '',
  //         transferStatus: data['TRANSFER_STATUS'] ?? '',
  //         approvedDate: getStringValue(data['APPROVED_DATE']),
  //         approvedBy: data['APPROVED_BY'] ?? '',
  //         approvedUserType: data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',
  //         unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
  //         unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
  //         executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
  //       );
  //
  //       // Add to grouped map
  //       if (!groupedByTransferId.containsKey(transferId)) {
  //         groupedByTransferId[transferId] = [];
  //       }
  //       groupedByTransferId[transferId]!.add(stockTransfer);
  //     }
  //
  //     for (var transferId in groupedByTransferId.keys) {
  //       var transferItems = groupedByTransferId[transferId]!;
  //
  //       bool hasLoaded = transferItems.any((item) => item.transferType == "LOADED");
  //       bool hasUnloaded = transferItems.any((item) => item.transferType == "UNLOADED");
  //
  //       if (hasLoaded && hasUnloaded) {
  //         loadedAndUnloadedList.addAll(transferItems);
  //       } else if (hasLoaded) {
  //         var loadedItems = transferItems
  //             .where((item) => item.transferType == "LOADED")
  //             .toList();
  //         loadedOnlyList.addAll(loadedItems);
  //       } else if (hasUnloaded) {
  //         var unloadedItems = transferItems
  //             .where((item) => item.transferType == "UNLOADED")
  //             .toList();
  //         unloadedOnlyList.addAll(unloadedItems);
  //       }
  //     }
  //
  //     filteredLoadedOnlyList = List.from(loadedOnlyList);
  //     filteredUnloadedOnlyList = List.from(unloadedOnlyList);
  //     filteredLoadedAndUnloadedList = List.from(loadedAndUnloadedList);
  //
  //     print("Loaded only list: ${loadedOnlyList.length}");
  //     print("Unloaded only list: ${unloadedOnlyList.length}");
  //     print("Loaded and unloaded list: ${loadedAndUnloadedList.length}");
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     print("Error getting stock transfers for pending: $e");
  //     print(stackTrace);
  //   }
  // }

  //search  filtter pending and Approve data ....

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


    DateTime startOfDay = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
    DateTime endOfDay = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59);


    for (var item in approvedLoadedList) {
      DateTime? itemDate = getDateFromItem(item);
      // print("LOADED Item ${item.id}: approvedDate: ${item.approvedDate}, parsed date: $itemDate");
    }

    filteredApprovedLoadedList = approvedLoadedList.where((item) {
      DateTime? itemDate = getDateFromItem(item);


      if (itemDate != null) {
        bool isInRange = itemDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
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


    filteredApprovedLoadedAndUnloadedList = approvedLoadedAndUnloadedList.where((item) {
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
      }

      else if (item.addedDate is DateTime) {
        return item.addedDate as DateTime;
      }

      else if (item.addedDate is String && (item.addedDate as String).isNotEmpty) {
        return parseDate(item.addedDate as String);
      }
    }

    if (item.approvedDate != null) {

      if (item.approvedDate is Timestamp) {
        return (item.approvedDate as Timestamp).toDate();
      }

      else if (item.approvedDate is DateTime) {
        return item.approvedDate as DateTime;
      }

      else if (item.approvedDate is String && (item.approvedDate as String).isNotEmpty) {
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
          r"([A-Za-z]+)\s+(\d+),\s+(\d+)\s+at\s+(\d+):(\d+):(\d+)\s+([AP]M)\s+UTC([+-])(\d+):(\d+)"
      );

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

        DateTime parsedDate = DateTime(year, getMonthNumber(month), day, hour, minute, second);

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
      'January': 1, 'February': 2, 'March': 3, 'April': 4,
      'May': 5, 'June': 6, 'July': 7, 'August': 8,
      'September': 9, 'October': 10, 'November': 11, 'December': 12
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

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = false;
        if (transfer.routeNumber != null) {
          String routeNum = transfer.routeNumber!.toLowerCase();
          matchesRouteNumber = routeNum.contains(searchQuery);
        }


        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
      }).toList();

      filteredUnloadedOnlyList = unloadedOnlyList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);


        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
      }).toList();

      filteredLoadedAndUnloadedList = loadedAndUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
      }).toList();

    } else if (currentTabIndex == 1) {

      if (searchQuery.isEmpty) {
        filteredApprovedLoadedList = List.from(approvedLoadedList);
        filteredApprovedUnloadedList = List.from(approvedUnloadedList);
        filteredApprovedLoadedAndUnloadedList = List.from(approvedLoadedAndUnloadedList);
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

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = false;
        if (transfer.routeNumber != null) {
          String routeNum = transfer.routeNumber!.toLowerCase();
          matchesRouteNumber = routeNum.contains(searchQuery);
        }


        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
      }).toList();

      filteredApprovedUnloadedList = approvedUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);

        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
      }).toList();

      filteredApprovedLoadedAndUnloadedList = approvedLoadedAndUnloadedList.where((transfer) {
        if (isRouteSearch && transfer.transferTo != "Route") {
          return false;
        }

        bool matchesExecutiveName = (transfer.executiveName ?? "").toLowerCase().contains(searchQuery);
        bool matchesRouteNumber = (transfer.routeNumber ?? "").toLowerCase().contains(searchQuery);


        bool matchesTransferToRouteNumber = false;
        if (transfer.transferToRouteNumber != null) {
          String transferToRouteNum = transfer.transferToRouteNumber!.toLowerCase();
          matchesTransferToRouteNumber = transferToRouteNum.contains(searchQuery);
        }

        return matchesExecutiveName || matchesRouteNumber || matchesTransferToRouteNumber;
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
    filteredApprovedLoadedAndUnloadedList = List.from(approvedLoadedAndUnloadedList);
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
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredLoadedAndUnloadedList = filteredLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();
    }
    else if (filterType == 'Route or Executive') {

      filteredLoadedOnlyList = filteredLoadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredUnloadedOnlyList = filteredUnloadedOnlyList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredLoadedAndUnloadedList = filteredLoadedAndUnloadedList.where((transfer) {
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
    filteredApprovedLoadedAndUnloadedList = List.from(approvedLoadedAndUnloadedList);


    if (filterType == 'Warehouse') {

      filteredApprovedLoadedList = filteredApprovedLoadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredApprovedUnloadedList = filteredApprovedUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();

      filteredApprovedLoadedAndUnloadedList = filteredApprovedLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Store Operator" || transfer.addedByType == "Store Manager";
      }).toList();
    }
    else if (filterType == "Route or Executive") {

      filteredApprovedLoadedList = filteredApprovedLoadedList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredApprovedUnloadedList = filteredApprovedUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();

      filteredApprovedLoadedAndUnloadedList = filteredApprovedLoadedAndUnloadedList.where((transfer) {
        return transfer.addedByType == "Driver";
      }).toList();
    }


    if (currentSearchQuery.isNotEmpty) {
      searchStockTransfers(currentSearchQuery);
    }
    currentSourceFilterForApprove =filterType;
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




  List<StockTransferClass> approvedLoadedList = [];
  List<StockTransferClass> approvedUnloadedList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];

  Future<void> getStockTransferApproved({DateTime? filterDate}) async {
    try {
      if (currentStaffDetails == null || currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      if (currentStaffDetails?.staffRoute == null || currentStaffDetails!.staffRoute.isEmpty) {
        return;
      }

      String routeNumber = currentStaffDetails!.staffRoute[0].trim();

      DateTime selectedDay = filterDate ?? DateTime.now();
      DateTime firstDate = DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
      DateTime endDate = DateTime(selectedDay.year, selectedDay.month, selectedDay.day, 23, 59, 59);

      QuerySnapshot allApprovedSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where("DAILY_CLOSING_STATUS", isEqualTo: "Pending")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .where('APPROVED_USER_TYPE', isEqualTo: "Driver")
          .get();

      print("Approved stock transfers query returned ${allApprovedSnapshot.docs.length} documents");

      // Clear current approved lists
      approvedLoadedList.clear();
      approvedUnloadedList.clear();
      approvedLoadedAndUnloadedList.clear();

      // Filter the docs manually (similar to getStockTransferPending)
      List<QueryDocumentSnapshot> filteredDocs = [];

      for (var doc in allApprovedSnapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data == null) {
          continue;
        }

        dynamic docRouteNumber = data['ROUTE_NUMBER'];
        String transferTo = data['TRANSFER_TO'] ?? '';

        bool isMatch = false;

        // Check for exact string match
        if (docRouteNumber is String && docRouteNumber == routeNumber) {
          isMatch = true;
        }
        // Check for array containing the route number
        else if (docRouteNumber is List && docRouteNumber.contains(routeNumber)) {
          isMatch = true;
        }

        // Check for Sales Executive transfers
        if (transferTo == "Sales Executive") {
          isMatch = true;
        }

        if (isMatch) {
          filteredDocs.add(doc);
        }
      }

      Map<String, List<StockTransferClass>> groupedByTransferId = {};

      // First pass: Process all documents and group by TRANSFER_ID
      for (var doc in filteredDocs) {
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

        // Handle ROUTE_NUMBER properly
        dynamic routeNumberData = data['ROUTE_NUMBER'];
        String routeNumberValue;

        if (routeNumberData is List && routeNumberData.isNotEmpty) {
          routeNumberValue = routeNumberData[0].toString();
        } else if (routeNumberData is String) {
          routeNumberValue = routeNumberData;
        } else {
          routeNumberValue = '';
        }

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          transferToRouteNumber:data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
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
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
          addedDate: getStringValueForApprove(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'] ?? '',
          transferStatus: data['TRANSFER_STATUS'] ?? '',
          approvedDate: getStringValueForApprove(data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'] ?? '',
          approvedUserType: data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'] ?? 0,
          unloadedEmptyFiveGallonBottle: data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
          executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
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
        // only loaded items
        else if (hasLoaded) {
          var loadedItems = transferItems
              .where((item) => item.transferType == "LOADED")
              .toList();
          // print("Adding ${loadedItems.length} items to approvedLoadedList - ID: $transferId");
          approvedLoadedList.addAll(loadedItems);
        }
        // only unloaded items
        else if (hasUnloaded) {
          var unloadedItems = transferItems
              .where((item) => item.transferType == "UNLOADED")
              .toList();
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


  Map<String, bool> _itemLoadingStatus = {};
  bool isItemLoading(String itemId) {
    return _itemLoadingStatus[itemId] ?? false;
  }

  void setItemLoading(String itemId, bool isLoading) {
    _itemLoadingStatus[itemId] = isLoading;
    notifyListeners();
  }

  Future approveTransfer(StockTransferClass item) async {
    try {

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
          .where('ROUTE_NUMBER', isEqualTo: item.routeNumber)
          .get();

      if (querySnapshotString.docs.isEmpty) {
        var querySnapshotArray = await db
            .collection("STOCK_TRANSFER")
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .where('ROUTE_NUMBER', arrayContains: item.routeNumber)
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
            'TRANSFER_STATUS': "Approved"
          }, SetOptions(merge: true));
        }


        item.transferStatus = "Approved";

        loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
        unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
        loadedAndUnloadedList.removeWhere((e) => e.transferId == item.transferId);

        await getStockTransferPending();
        await getStockTransferApproved();
      }
    } catch (e) {
      print("Error in approveTransfer: $e");
    } finally {
      setItemLoading(item.id ?? '', false);
      approvingItems[item.transferId ?? ''] = false;
      notifyListeners();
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
        staffId??'',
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
        '','' ,'','','',// activeCustomer
        isDeactivated: false,0
      );
      await loadSalesExecutives(staffRegion ?? '');
     await getStockTransferPending();
     await getExcessShortageData();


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

// get the storeOperator added transfer data in driver................
  String dailyClosingStatus = "No Status";

  Future<Map<String, List<StockTransferClass>>> getStoreOperatorAddedStockTransfer() async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    String currentRoute = currentStaffDetails?.staffRoute.toString() ?? "";


    try {
      String routesString = currentStaffDetails?.staffRoute.toString() ?? "";

      routesString = routesString.replaceAll('[', '').replaceAll(']', '');
      List<String> routes = routesString.split(', ');

      routes = routes.map((route) => route.trim()).toList();

        print(routes.toString()+"ffffffff");

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot stockTransferSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", whereIn: routes)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("DAILY_CLOSING_STATUS", isEqualTo: "Pending")
          .get();

      print("Found ${stockTransferSnapshot.docs.length} documents for route $routes");

      if (stockTransferSnapshot.docs.isEmpty) {
        return {
          'loadedOnly': loadedOnlyList,
          'unloadedOnly': unloadedOnlyList,
          'loadedAndUnloaded': loadedAndUnloadedList,
        };
      }

      // Create maps to group loaded and unloaded transfers by their transferId
      Map<String, StockTransferClass> loadedTransfers = {};
      Map<String, StockTransferClass> unloadedTransfers = {};

      for (var doc in stockTransferSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Handle OTHER_PRODUCTS correctly
        dynamic otherProductsRaw = data["OTHER_PRODUCTS"];


        try {

          Map<String, List<Map<String, dynamic>>> processedOtherProducts = {
            "PET_BOTTLES": [],
            "ACCESSORIES": [],
          };


          if (otherProductsRaw is List) {
            for (var product in otherProductsRaw) {
              if (product is Map) {
                String category = product["productCategory"] ?? "";

                if (category.contains("Pet Bottles") || category.contains("Bottle")) {
                  processedOtherProducts["PET_BOTTLES"]!.add(Map<String, dynamic>.from(product));
                } else {
                  processedOtherProducts["ACCESSORIES"]!.add(Map<String, dynamic>.from(product));
                }
              }
            }
          }

          StockTransferClass transfer = StockTransferClass(
            executiveName: data["SALES_EXECUTIVE_NAME"],
            dailyClosingStatus: data["DAILY_CLOSING_STATUS"],
            routeNumber: data["ROUTE_NUMBER"],
            regionName: data["REGION_NAME"],
            regionId: data["REGION_ID"],
            transferType: data["TRANSFER_TYPE"],
            transferId: data["TRANSFER_ID"],
            id: data["ID"],
            fiveGallonBottle:  data["FILLED_FIVE_GALLON_BOTTLE"],
            emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"],
            otherProducts: processedOtherProducts,
            addedBy: data["ADDED_BY"],
            addedByType: data["ADDED_BY_TYPE"],
            addedDate: data["ADDED_DATE"]?.toDate()?.toString(),
            transferTo: data["TRANSFER_TO"],
            transferStatus: data["TRANSFER_STATUS"],
            approvedDate: data["APPROVED_DATE"] != null
                ? (data["APPROVED_DATE"] is Timestamp
                ? data["APPROVED_DATE"].toDate().toString()
                : data["APPROVED_DATE"].toString())
                : null,
            approvedBy: data["APPROVED_BY"],
            approvedUserType: data["APPROVED_USER_TYPE"],
          );
          dailyClosingStatus = data["DAILY_CLOSING_STATUS"] ?? "Pending";


          if (data["TRANSFER_TYPE"] == "LOADED") {
            loadedTransfers[data["TRANSFER_ID"]] = transfer;
          } else if (data["TRANSFER_TYPE"] == "UNLOADED") {
            unloadedTransfers[data["TRANSFER_ID"]] = transfer;
          }
        } catch (e) {
          print("Error processing document: $e");
          print("Document data: $data");
        }
      }

      Set<String> processedIds = {};

      for (var transferId in loadedTransfers.keys) {
        if (unloadedTransfers.containsKey(transferId)) {

          StockTransferClass loadedTransfer = loadedTransfers[transferId]!;
          StockTransferClass unloadedTransfer = unloadedTransfers[transferId]!;


          StockTransferClass combinedTransfer = StockTransferClass(
            executiveName: loadedTransfer.executiveName,
            routeNumber: loadedTransfer.routeNumber,
            regionName: loadedTransfer.regionName,
            regionId: loadedTransfer.regionId,
            transferType: "LOADED_AND_UNLOADED",
            transferId: transferId,
            id: loadedTransfer.id,
            fiveGallonBottle: loadedTransfer.fiveGallonBottle,
            emptyFiveGallonBottle: loadedTransfer.emptyFiveGallonBottle,
            unloadedFiveGallonBottle: unloadedTransfer.fiveGallonBottle,
            unloadedEmptyFiveGallonBottle: unloadedTransfer.emptyFiveGallonBottle,
            otherProducts: loadedTransfer.otherProducts,
            addedBy: loadedTransfer.addedBy,
            addedByType: loadedTransfer.addedByType,
            addedDate: loadedTransfer.addedDate,
            transferTo: loadedTransfer.transferTo,
            transferStatus: loadedTransfer.transferStatus,
            approvedDate: loadedTransfer.approvedDate,
            approvedBy: loadedTransfer.approvedBy,
            approvedUserType: loadedTransfer.approvedUserType,
          );

          loadedAndUnloadedList.add(combinedTransfer);
          processedIds.add(transferId);
        }
      }

      // Process remaining loaded transfers
      for (var transferId in loadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          loadedOnlyList.add(loadedTransfers[transferId]!);
        }
      }

      // Process remaining unloaded transfers
      for (var transferId in unloadedTransfers.keys) {
        if (!processedIds.contains(transferId)) {
          unloadedOnlyList.add(unloadedTransfers[transferId]!);
        }
      }

      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
    } catch (e) {
      print("Error fetching stock transfers: $e");
      return {
        'loadedOnly': loadedOnlyList,
        'unloadedOnly': unloadedOnlyList,
        'loadedAndUnloaded': loadedAndUnloadedList,
      };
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
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc('your_document_id')
          .get();

      if (snapshot.exists) {
        _status = snapshot["TRANSFER_STATUS"] ?? "Unknown";
      } else {
        _status = "Unknown";
      }
    } catch (e) {
      _status = "Error";
    }
    notifyListeners();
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
  TextEditingController unloadedFiveGallonBottleController = TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController = TextEditingController();



  bool isBuildingLoad = false;
  int sharedBuildingCustomersCount=0;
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

    sharedBuildingsData = await fetchAllSharedBuildings(startDate, endDate, region);
    filterSharedBuildingsData = sharedBuildingsData;

    sharedBuildingCustomersCount = sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;
      });
    }) ?? 0;

    isBuildingLoad = false;
    notifyListeners();
    debugPrint("fetchSharedToDriverAllBuildings : $sharedBuildingCustomersCount");
  }

  Future<BuildingsData> fetchAllSharedBuildings(
      DateTime startDate, DateTime endDate, String region) async {
    isBuildingLoad = true;
    notifyListeners();

    final driverSalesSnapshot = await db.collection("DRIVER_SALES")
        .where("REGION", isEqualTo: region)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();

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
    final customerSnapshot = await db.collection('CUSTOMERS')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> allCustomers = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    isBuildingLoad = false;
    notifyListeners();

    return BuildingsData.fromEnquiries(allCustomers, buildingIds);
  }

  Future<void> fetchSharedToDriverPendingBuilding (var startDate,var endDate,String routeNumber) async {
    sharedBuildingCustomersCount=0;
    isBuildingLoad = true;
    notifyListeners();
    sharedBuildingsData = await fetchSharedPendingBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
    isBuildingLoad = false;
    notifyListeners();
    debugPrint("fetchSharedToDriverPendingBuilding : $sharedBuildingCustomersCount");


  }


  Future<BuildingsData> fetchSharedPendingBuildings(DateTime startDate, DateTime endDate,String routeNumber) async {
    isBuildingLoad = true;
    notifyListeners();
    print("route number is : $routeNumber");
    // 1. Get all BUILDING_IDs from DRIVER_SALES (shared buildings)
    final driverSalesSnapshot = await db.collection("DRIVER_SALES")
        .where("ROUTE_NUMBER",isEqualTo: routeNumber)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .toSet()
        .toList();
    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }
    // 2. Get customers in those shared buildings from customers_test
    final customerSnapshot = await db.collection('CUSTOMERS')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> rawData = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    // 3. Get list of CUSTOMER_IDs who have made a sale
    final billSnapshot = await db.collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> billedCustomerIds = billSnapshot.docs
        .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();

    // 4. Filter customers who have not made a sale yet
    List<Map<String, dynamic>> pendingCustomers = rawData
        .where((data) => !billedCustomerIds.contains((data["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    isBuildingLoad = false;
    notifyListeners();

    return BuildingsData.fromEnquiries(pendingCustomers, buildingIds);
  }

  Future<void> fetchSharedToDriverCompletedBuilding (var startDate,var endDate,String routeNumber) async {
    sharedBuildingCustomersCount=0;
    isBuildingLoad = true;
    notifyListeners();
    sharedBuildingsData = await fetchSharedCompletedBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
    isBuildingLoad = false;
    notifyListeners();
    debugPrint("fetchSharedCompletedBuildings : $sharedBuildingCustomersCount");

  }
  Future<BuildingsData> fetchSharedCompletedBuildings(DateTime startDate, DateTime endDate,String routeNumber) async {
    isBuildingLoad = true;
    notifyListeners();
    debugPrint("route number completed is : $routeNumber");
    final driverSalesSnapshot = await db.collection("DRIVER_SALES")
        .where("ROUTE_NUMBER",isEqualTo: routeNumber)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .toSet()
        .toList();
    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }
    // 2. Get customers in those shared buildings from customers_test
    final customerSnapshot = await db.collection('CUSTOMERS')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> rawData = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    // 3. Get list of CUSTOMER_IDs who have made a sale
    final billSnapshot = await db.collection("BILLS")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> billedCustomerIds = billSnapshot.docs
        .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();
    // 4. Filter customers who have not made a sale yet
    List<Map<String, dynamic>> completedCustomers = rawData
        .where((data) => billedCustomerIds.contains((data["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    isBuildingLoad = false;
    notifyListeners();

    return BuildingsData.fromEnquiries(completedCustomers, buildingIds);
  }
  Future<void> fetchSharedToDriverCancelledBuilding (var startDate,var endDate,String routeNumber) async {
    sharedBuildingCustomersCount=0;
    isBuildingLoad = true;
    notifyListeners();
    sharedBuildingsData = await fetchSharedCancelledBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
    notifyListeners();
    isBuildingLoad = false;
    debugPrint("fetchSharedCompletedBuildings : $sharedBuildingCustomersCount");

  }
  Future<BuildingsData> fetchSharedCancelledBuildings(DateTime startDate, DateTime endDate,String routeNumber) async {
    isBuildingLoad = true;
    notifyListeners();
    debugPrint("route number completed is : $routeNumber");
    final driverSalesSnapshot = await db.collection("DRIVER_SALES")
        .where("ROUTE_NUMBER",isEqualTo: routeNumber)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> buildingIds = driverSalesSnapshot.docs
        .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
        .toSet()
        .toList();
    if (buildingIds.isEmpty) {
      isBuildingLoad = false;
      notifyListeners();
      return BuildingsData(buildings: {});
    }
    // 2. Get customers in those shared buildings from customers_test
    final customerSnapshot = await db.collection('CUSTOMERS')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> rawData = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    // 3. Get list of CUSTOMER_IDs who have made a sale
    final billSnapshot = await db.collection("BILLS")
        .where("STATUS",isEqualTo:"CANCELLED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
        .get();

    List<String> billedCustomerIds = billSnapshot.docs
        .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();
    // 4. Filter customers who have not made a sale yet
    List<Map<String, dynamic>> cancelledCustomers = rawData
        .where((data) => billedCustomerIds.contains((data["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    isBuildingLoad = false;
    notifyListeners();

    return BuildingsData.fromEnquiries(cancelledCustomers, buildingIds);
  }
  searchSharedCustomerOrBuildings(String searchQuery){
    filterSharedBuildingsData = sharedBuildingsData?.searchEnquiries(searchQuery);
    if(filterSharedBuildingsData!.buildings.isNotEmpty){
      if (filterSharedBuildingsData == null || filterSharedBuildingsData!.buildings.isEmpty) return;
      final updatedBuildings = filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
        });
        return MapEntry(key, building.copyWith(
            isExpanded: true,
            floors: updatedFloors
        ));
      });
      filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }else{
      final updatedBuildings = filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
        });
        return MapEntry(key, building.copyWith(
            isExpanded: false,
            floors: updatedFloors
        ));
      });
      filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }
    notifyListeners();
  }
  TextEditingController searchSharedDataCt = TextEditingController();
  clearSharedDataCt(){
    searchSharedDataCt.clear();
    notifyListeners();
  }
  bool isBuildingExpanded(String buildingName) {
    return filterSharedBuildingsData?.buildings[buildingName]?.isExpanded ?? false;
  }
  void toggleBuilding(String buildingName) {
    if (filterSharedBuildingsData == null) return;

    final building = filterSharedBuildingsData!.buildings[buildingName];
    if (building == null) return;

    // Use immutable update pattern with copy constructor for efficiency
    final updatedBuilding = building.copyWith(isExpanded: !building.isExpanded);

    // Create a new map only for the changed building
    final newBuildings = Map<String, Building>.from(filterSharedBuildingsData!.buildings);
    newBuildings[buildingName] = updatedBuilding;
    filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: newBuildings);

    // Only notify listeners once
    notifyListeners();
  }
  bool isFloorExpanded(String buildingName, String floorName) {
    return filterSharedBuildingsData?.buildings[buildingName]?.floors[floorName]?.floorExpanded ?? false;
  }
  void toggleFloor(String buildingName, String floorName) {
    if (filterSharedBuildingsData == null) return;

    final building = filterSharedBuildingsData!.buildings[buildingName];
    if (building == null) return;

    final floor = building.floors[floorName];
    if (floor == null) return;
    final updatedFloor = floor.copyWith(floorExpanded: !floor.floorExpanded);
    final updatedFloors = Map<String, Floor>.from(building.floors);
    updatedFloors[floorName] = updatedFloor;
    final updatedBuilding = building.copyWith(floors: updatedFloors);
    final updatedBuildings = Map<String, Building>.from(filterSharedBuildingsData!.buildings);
    updatedBuildings[buildingName] = updatedBuilding;
    filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }
  searchCustomerOrBuildingsFromShared(String searchQuery){
    filterSharedBuildingsData = sharedBuildingsData?.searchEnquiries(searchQuery);
    if(filterSharedBuildingsData!.buildings.isNotEmpty){
      if (filterSharedBuildingsData == null || filterSharedBuildingsData!.buildings.isEmpty) return;
      final updatedBuildings = filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
        });
        return MapEntry(key, building.copyWith(
            isExpanded: true,
            floors: updatedFloors
        ));
      });
      filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }else{
      final updatedBuildings = filterSharedBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
        });
        return MapEntry(key, building.copyWith(
            isExpanded: false,
            floors: updatedFloors
        ));
      });
      filterSharedBuildingsData = filterSharedBuildingsData!.copyWith(buildings: updatedBuildings);
    }
    notifyListeners();
  }




  /// Inventory Report ................

  // Future<List<StockTransferClass>> fetchStockTransferData() async {
  //   List<StockTransferClass> stockTransfers = [];
  //   try {
  //
  //     final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
  //         .collection('STOCK_TRANSFER')
  //         .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
  //         .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //         .where('ADDED_BY_TYPE', whereIn: ["Store Manager","Driver","Store Operator"])
  //         .get();
  //
  //     for (var doc in querySnapshot.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //
  //       StockTransferClass transfer = StockTransferClass(
  //         transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER'],
  //         executiveName: data['SALES_EXECUTIVE_NAME'],
  //         routeNumber: data['ROUTE_NUMBER'] != null ?
  //         (data['ROUTE_NUMBER'] is List ?
  //         (data['ROUTE_NUMBER'] as List).join(', ') :
  //         data['ROUTE_NUMBER'].toString()) : '',
  //         regionName: data['REGION_NAME'],
  //         regionId: data['REGION_ID'],
  //         transferType: data['TRANSFER_TYPE'],
  //         transferId: data['TRANSFER_ID'],
  //         id: data['ID'],
  //         fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'],
  //         emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
  //         otherProducts: data['OTHER_PRODUCTS'] is List
  //             ? {'OTHER_PRODUCTS': data['OTHER_PRODUCTS']}
  //             : data['OTHER_PRODUCTS'],
  //         addedBy: data['ADDED_BY'],
  //         addedByType: data['ADDED_BY_TYPE'],
  //         addedDate: data['ADDED_DATE'] is Timestamp
  //             ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
  //             : data['ADDED_DATE'],
  //         transferTo: data['TRANSFER_TO'],
  //         transferStatus: data['TRANSFER_STATUS'],
  //         approvedDate: data['APPROVED_DATE'] is Timestamp
  //             ? (data['APPROVED_DATE'] as Timestamp).toDate().toString()
  //             : data['APPROVED_DATE'],
  //         approvedBy: data['APPROVED_BY'],
  //         approvedUserType: data['APPROVED_USER_TYPE'],
  //       );
  //
  //       stockTransfers.add(transfer);
  //     }
  //   } catch (e) {
  //     print('eerror fetch inventory reports,..... $e');
  //   }
  //
  //   return stockTransfers;
  // }


  Future<List<StockTransferClass>> fetchStockTransferData() async {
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
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager","Driver","Store Operator"]);
      query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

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
              transfer.transferToRouteNumber == selectedRouteForReport)) {

      final date = transfer.addedDate != null ?
      DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!)) : '';
      final time = transfer.addedDate != null ?
      DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!)) : '';

      final routeName = transfer.transferToRouteNumber != null && transfer.transferToRouteNumber!.isNotEmpty
          ? " ${transfer.transferToRouteNumber}"
          : " ${transfer.routeNumber}";

      String loadedValue = "0";
      String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null && transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }


          if (transfer.emptyFiveGallonBottle != null && transfer.emptyFiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == emptyFiveGallonProductName) {
              loadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }

          if (transfer.otherProducts != null && transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty || selectedProduct == product['productName']) {
                loadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  routeName,
                  loadedValue,
                  unloadedValue,
                  "0",
                ]);
              }
            }
          }
        }
        else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null && transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == fiveGallonProductName) {
              unloadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null && transfer.emptyFiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == emptyFiveGallonProductName) {
              unloadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                routeName,
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }

          if (transfer.otherProducts != null && transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty || selectedProduct == product['productName']) {
                unloadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  routeName,
                  loadedValue,
                  unloadedValue,
                  "0",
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
      if (transfer.transferTo == "Sales Executive") {
        final date = transfer.addedDate != null ?
        DateFormat('dd/MM/yyyy').format(DateTime.parse(transfer.addedDate!)) : '';
        final time = transfer.addedDate != null ?
        DateFormat('hh:mm a').format(DateTime.parse(transfer.addedDate!)) : '';

        String loadedValue = "0";
        String unloadedValue = "0";

        if (transfer.transferType == "LOADED") {
          if (transfer.fiveGallonBottle != null && transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == fiveGallonProductName) {
              loadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }


          if (transfer.emptyFiveGallonBottle != null && transfer.emptyFiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == emptyFiveGallonProductName) {
              loadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }


          if (transfer.otherProducts != null && transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty || selectedProduct == product['productName']) {
                loadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  " ${transfer.executiveName}",
                  loadedValue,
                  unloadedValue,
                  "0",
                ]);
              }
            }
          }
        }
        else if (transfer.transferType == "UNLOADED") {
          if (transfer.fiveGallonBottle != null && transfer.fiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == fiveGallonProductName) {
              unloadedValue = "${transfer.fiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }

          if (transfer.emptyFiveGallonBottle != null && transfer.emptyFiveGallonBottle! > 0) {
            if (selectedProduct.isEmpty || selectedProduct == emptyFiveGallonProductName) {
              unloadedValue = "${transfer.emptyFiveGallonBottle}";
              rows.add([
                date,
                time,
                " ${transfer.executiveName}",
                loadedValue,
                unloadedValue,
                "0",
              ]);
            }
          }

          if (transfer.otherProducts != null && transfer.otherProducts?['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = transfer.otherProducts?['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (selectedProduct.isEmpty || selectedProduct == product['productName']) {
                unloadedValue = "${product['quantity']}";
                rows.add([
                  date,
                  time,
                  " ${transfer.executiveName}",
                  loadedValue,
                  unloadedValue,
                  "0",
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
    try {
      final productData = await FirebaseFirestore.instance.collection("PRODUCTS").get();
      Set<String> uniqueProductNames = {};

      for (var doc in productData.docs) {
        if (doc.data().containsKey('PRODUCT_NAME') && doc.data().containsKey('PRODUCT_CATEGORY_NAME')) {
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
    assignedRoutesForReport  = await getRouteNumbersByRegion(regionName);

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
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
  Future<void> selectDateForReport(
      BuildContext context,
      DateTime initialDate,
      Function(DateTime) onDateSelected,
      {required bool isToDate}
      ) async {
    print('Selecting date: isToDate=$isToDate, _fromDateForReport=$_fromDateForReport');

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

    print('Date picker config: firstDate=$firstDate, initialDate=$validInitialDate, lastDate=$lastDate');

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
      if (isToDate && _fromDateForReport != null && pickedDate.isBefore(_fromDateForReport!)) {
        print('Invalid to date selected: $pickedDate is before $_fromDateForReport');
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
    try {
      productList.clear();

      var productData = await db.collection("PRODUCTS").get();

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();
        Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);
        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          quantity: 0,
          regionalPrices: regionalPrices,
        );

        productList.add(loadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    }
  }

  // for excesss....


  Future<void> productsForShortageAndExcess() async {
    try {
      loadingList.clear();

      var productData = await db.collection("PRODUCTS").get();

      for (var doc in productData.docs) {
        Map<String, dynamic> productMap = doc.data();
        Map<String, RegionPrice> regionalPrices = _extractRegionalPrices(productMap);
        LoadedClass loadedProduct = LoadedClass(
          productId: productMap['PRODUCT_ID'] ?? '',
          productName: productMap['PRODUCT_NAME'] ?? '',
          productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
          quantity: 0,
          regionalPrices: regionalPrices,
        );

        loadingList.add(loadedProduct);
      }

      notifyListeners();
    } catch (error) {
      print("Stock Transfer error : $error");
    }
  }

  // add Special Order .......

  Future<void> addSpecialRequest() async {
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

    if (loadedProducts.isNotEmpty || int.tryParse(loadingFiveGallonBottleController.text)! > 0) {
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
        "ADDED_DATE": now,
        "VIEW_DATE": forOperator,
        "FILLED_FIVE_GALLON_BOTTLE":
        int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
      };


      db.collection("SPECIAL_ORDER_REQUEST").doc(id).set(orderDate);
      this.specialOrderItems = [];

      int fiveGallonQuantity = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
      if (fiveGallonQuantity > 0) {
        this.specialOrderItems.add({
          'label': 'Filled Five Gallon Bottle',
          'count': fiveGallonQuantity
        });
      }

      for (var product in loadedProducts) {
        this.specialOrderItems.add({
          'label': product['productName'],
          'count': product['quantity']
        });
      }

      //
      notifyListeners();


      loadingFiveGallonBottleController.clear();

      for (var product in loadingList) {
        product.controller.clear();
      }

      for (var product in productList) {
        product.controller.clear();
      }
    }
  }

  List<Map<String, dynamic>> specialOrderItems = [];
  List<SpecialOrderModelClass> specialOrderList = [];
  bool isLoadingSpecialOrders = false;

  Future<void> getSpecialOrders() async {
    try {
      isLoadingSpecialOrders = true;
      notifyListeners();

      specialOrderItems = [];
      specialOrderList = [];

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final db = FirebaseFirestore.instance;
      QuerySnapshot querySnapshot = await db
          .collection("SPECIAL_ORDER_REQUEST")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: currentStaffDetails?.staffRoute)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        SpecialOrderModelClass orderModel = SpecialOrderModelClass.fromFirestore(doc.id, data);
        specialOrderList.add(orderModel);


        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          specialOrderItems.add({
            'label': '5 Gallon Bottle',
            'count': filledBottles
          });
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          specialOrderItems.add({
            'label': product['productName'],
            'count': product['quantity']
          });
        }
      }

      isLoadingSpecialOrders = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching special orders: $error");
      isLoadingSpecialOrders = false;
      _clearControllers();
      notifyListeners();
    }
  }

// addDamage ........

  int _totalDamagedCount = 0;

  int get totalDamagedCount => _totalDamagedCount;

  Future<void> addDamage() async {
    String id = DateTime.now().millisecondsSinceEpoch.toString();

    int filledFiveGallonCount = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;
    int emptyFiveGallonCount = int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0;

    if (filledFiveGallonCount > 0 || emptyFiveGallonCount > 0) {
      DateTime now = DateTime.now();

      Map<String, dynamic> damageData = {
        "ID": id,
        "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
        "ROUTE_ID": currentStaffDetails?.staffRouteId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "ADDED_DATE": now,
        "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
        "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
      };

      await db.collection("MARK_DAMAGE").doc(id).set(damageData);
      // await getDamageData();
      print("Before fetch: $_totalDamagedCount");
      await getDamageData();
      print("After fetch: $_totalDamagedCount");

      loadingFiveGallonBottleController.clear();
      loadedEmptyFiveGallonBottleController.clear();

      notifyListeners();
    }
  }


  // add Shortege ....................


  Future<void> getDamageData() async {
    try {
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));


      QuerySnapshot querySnapshot = await db.collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          // .where("ROUTE_NUMBER", arrayContains: currentStaffDetails?.staffRoute)
          .where("ROUTE_NUMBER", isEqualTo: currentStaffDetails?.staffRoute)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
          totalFilledDamage += (data['FILLED_FIVE_GALLON_BOTTLE'] as num).toInt();
        }

        if (data['EMPTY_FIVE_GALLON_BOTTLE'] != null) {
          totalEmptyDamage += (data['EMPTY_FIVE_GALLON_BOTTLE'] as num).toInt();
        }
      }

      int totalDamagedBottles = totalFilledDamage + totalEmptyDamage;

      _totalDamagedCount = totalDamagedBottles;

      notifyListeners();
    } catch (e) {
      print("Error fetching damage data $e");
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



  Future<void> addExcessOrShortage() async {
    await getAllProducts();

    String id = DateTime.now().millisecondsSinceEpoch.toString();
    String transferId = DateTime.now().millisecondsSinceEpoch.toString();


    List<LoadedClass> petBottlesWithQuantity = loadingList
        .where((product) => product.productCategory == "Pet Bottles" &&
        product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    List<LoadedClass> accessoriesWithQuantity = loadingList
        .where((product) => product.productCategory == "Accessories" &&
        product.controller.text.isNotEmpty &&
        int.parse(product.controller.text) > 0)
        .toList();

    List<Map<String, dynamic>> loadedProducts = [];

    for (var product in petBottlesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      double productPrice = 0.0;

      final staffRegion = currentStaffDetails?.staffRegion;
      if (product.regionalPrices != null && staffRegion != null) {
        final regionPrice = product.regionalPrices?[staffRegion];
        productPrice = regionPrice?.price?.toDouble() ?? 0.0;
      }

      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
        'price': productPrice,
      });
    }

    for (var product in accessoriesWithQuantity) {
      int quantityToTransfer = int.parse(product.controller.text);
      double productPrice = 0.0;

      final staffRegion = currentStaffDetails?.staffRegion;
      if (product.regionalPrices != null && staffRegion != null) {
        final regionPrice = product.regionalPrices?[staffRegion];
        productPrice = regionPrice?.price?.toDouble() ?? 0.0;
      }

      loadedProducts.add({
        'productName': product.productName,
        'productCategory': product.productCategory,
        'productId': product.productId,
        'quantity': quantityToTransfer,
        'transferId': transferId,
        'price': productPrice,
      });
    }

    int fiveGallonQuantity = int.tryParse(loadingFiveGallonBottleController.text) ?? 0;

    if (fiveGallonQuantity > 0 && fiveGallonList.isNotEmpty) {
      ProductClass fiveGallonProduct = fiveGallonList.first;

      double productPrice = 0.0;

      final staffRegion = currentStaffDetails?.staffRegion;
      if (fiveGallonProduct.regionalPrices != null && staffRegion != null) {
        final regionPrice = fiveGallonProduct.regionalPrices[staffRegion];
        productPrice = regionPrice?.price?.toDouble() ?? 0.0;
      }

      loadedProducts.add({
        'productName': fiveGallonProduct.productName,
        'productCategory': fiveGallonProduct.productCategoryName,
        'productId': fiveGallonProduct.productId,
        'quantity': fiveGallonQuantity,
        'transferId': transferId,
        'price': productPrice,
      });
    }


    if (loadedProducts.isNotEmpty || fiveGallonQuantity > 0) {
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
        "TYPE": _selectedExcessShortageTab,
        "FILLED_FIVE_GALLON_BOTTLE": fiveGallonQuantity,
        "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
      };


      await db.collection("SHORTAGE_OR_EXCESS").doc(id).set(orderDate);
      await Future.delayed(Duration(milliseconds: 500));
      shortageItems.clear();

      if (fiveGallonQuantity > 0) {
        shortageItems.add({
          'name': '5 Gallon Bottle',
          'count': fiveGallonQuantity,
          'type': _selectedExcessShortageTab
        });
      }

      for (var product in loadedProducts) {
        shortageItems.add({
          'name': product['productName'],
          'count': product['quantity'],
          'type': _selectedExcessShortageTab
        });
      }
      clearShortageAndExcessValue();
      for(var product in loadingList) {
        print("Product: ${product.productName}, Category: ${product.productCategory}, Controller: ${product.controller.text}");
      }
      print("Loading list length: ${loadingList.length}");
      print("Pet bottles filtered: ${petBottlesWithQuantity.length}");
      print("Accessories filtered: ${accessoriesWithQuantity.length}");
      notifyListeners();
    }
  }


  Future<void> getExcessShortageData() async {
    try {
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, minutes: 59, seconds: 59));

      if (currentStaffDetails == null || currentStaffDetails!.staffRoute.isEmpty) {
        print("ERROR: currentStaffDetails is null or staffRoute is empty");
        isLoadingExcessShortage = false;
        notifyListeners();
        return;
      }

      String routeToQuery = currentStaffDetails!.staffRoute.first;
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", arrayContains: routeToQuery)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;


        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (filledBottles > 0) {
          Map<String, dynamic> item = {
            'name': '5 Gallon Bottle',
            'count': filledBottles,
            'type': data['TYPE'] ?? "EXCESS"
          };

          shortageItems.add(item);
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          Map<String, dynamic> item = {
            'name': product['productName'],
            'count': product['quantity'],
            'type': data['TYPE'] ?? "EXCESS"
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
  }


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
          .where("NOTIFICATION_JOB_ROLE", whereIn: ["Driver", "All"]);

      var querySnapshot = await notificationsQuery.get();

      for (var doc in querySnapshot.docs) {
        var data = doc.data();


        List<String> notificationRoutes = [];
        if (data["NOTIFICATION_ROUTES"] != null) {
          notificationRoutes = List<String>.from(data["NOTIFICATION_ROUTES"]);
        }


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

  void clearShortageAndExcessValue(){
    loadingFiveGallonBottleController.clear();
    loadedEmptyFiveGallonBottleController.clear();

  }
  }