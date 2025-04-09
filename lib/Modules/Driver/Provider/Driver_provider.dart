import 'dart:convert';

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
import '../../Salesman/models/buildingDataModel.dart';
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
      // notifyListeners();

    });
    getAllProducts();

    getStockTransferApproved();
    getStoreOperatorAddedStockTransfer();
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

    notifyListeners();
  }

  void selectCategory(String category) {
    currentTab = category;
    getStockTransferApproved();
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
            getStringList(data['STAFF_ROUTE']), // Fixed
            getStringList(data['STAFF_ROUTE_ID']), // Fixed
            data['ACTIVE_CUSTOMER'] ?? 'NO',
          ));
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


          if (staff.staffRoute != null && staff.staffRoute.isNotEmpty) {
            // prefs.setString('staffRoutes', jsonEncode(staff.staffRoute));
          }
          if (staff.staffRouteId != null && staff.staffRouteId.isNotEmpty) {
            // prefs.setString('staffRouteIds', jsonEncode(staff.staffRouteId));
          }
          // print("Found driver: ${staff.staffName}");
          // print("Driver routes: ${staff.staffRoute}"); // Debug routes
          break;
        }
      }

      if (isExists) {
        // print("Driver Found: ${currentStaffDetails?.staffName}");
        // print("Driver routes: ${currentStaffDetails?.staffRoute}"); // Debug routes
        getStockTransferPending();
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
      print(
          "Error: currentStaffDetails is null. Fetching from SharedPreferences...");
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
    List<LoadedClass> loadedProductsWithQuantity = loadingList
        .where((product) =>
            product.controller.text.isNotEmpty &&
            int.parse(product.controller.text) > 0)
        .toList();

    // Check unloaded products
    List<UnloadedClass> unloadedProductsWithQuantity = unloadedList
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
      db.collection("STOCK_TRANSFER").doc(loadedDocId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "LOADED",
        "TRANSFER_ID": commonId,
        "ID": loadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE":
            int.tryParse(loadingFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
            int.tryParse(loadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": loadedProducts,
        "ADDED_BY": currentStaffDetails?.staffJobRole,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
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
      db.collection("STOCK_TRANSFER").doc(unloadedDocId).set({
        "ROUTE_NUMBER": selectedRoute,
        "REGION_NAME": regionName,
        "REGION_ID": regionId,
        "TRANSFER_TYPE": "UNLOADED",
        "TRANSFER_ID": commonId, // Always use commonId
        "ID": unloadedDocId,
        "LOADED_FIVE_GALLON_BOTTLE":
            int.tryParse(unloadedFiveGallonBottleController.text) ?? 0,
        "EMPTY_FIVE_GALLON_BOTTLE":
            int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0,
        "OTHER_PRODUCTS": unloadedProducts,
        "ADDED_BY": currentStaffDetails?.staffJobRole,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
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

      // Default: Return current time if we can't parse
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
        print("Warning: staffRoute is null or empty");
        return;
      }

      String routeNumber = currentStaffDetails!.staffRoute[0].trim();


      QuerySnapshot allPendingSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .get();



      for (var doc in allPendingSnapshot.docs.take(5)) {

      }

      QuerySnapshot snapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: "Pending")
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('APPROVED_BY', isEqualTo: '')
          .get();


      if (snapshot.docs.isEmpty) {


        QuerySnapshot allPendingSnapshot = await db
            .collection("STOCK_TRANSFER")
            .where('TRANSFER_STATUS', isEqualTo: "Pending")
            .get();

        print("All pending transfers count: ${allPendingSnapshot.docs.length}");

        if (allPendingSnapshot.docs.isNotEmpty) {
          for (var doc in allPendingSnapshot.docs) {
            Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;
            print("Document ROUTE_NUMBER: '${data?['ROUTE_NUMBER']}', type: ${data?['ROUTE_NUMBER'].runtimeType}");
          }
        }
      }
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

        print(
            "Processing doc with TRANSFER_ID: $transferId, TRANSFER_TYPE: $transferType");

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

        // Create StockTransferClass object
        StockTransferClass stockTransfer = StockTransferClass(
          routeNumber: data['ROUTE_NUMBER'],
          regionName: data['REGION_NAME'],
          regionId: data['REGION_ID'],
          transferType: transferType,
          transferId: transferId,
          id: data['ID'],
          fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'],
          emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'],
          otherProducts: otherProductsMap,
          addedBy: data['ADDED_BY'],
          addedByType: data['ADDED_BY_TYPE'] ?? data['ADDED_BY TYPE'] ?? '',
          addedDate: getStringValue(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'],
          transferStatus: data['TRANSFER_STATUS'],
          approvedDate: getStringValue(data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'],
          approvedUserType:
              data['APPROVED_USER_TYPE'] ?? data['APPROVED_USER TYPE'] ?? '',
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'],
          unloadedEmptyFiveGallonBottle:
              data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'],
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
          print("Item type: ${item.transferType}");
        }

        bool hasLoaded =
            transferItems.any((item) => item.transferType == "LOADED");
        bool hasUnloaded =
            transferItems.any((item) => item.transferType == "UNLOADED");

        // print("TransferID: $transferId - hasLoaded: $hasLoaded, hasUnloaded: $hasUnloaded");

        if (hasLoaded && hasUnloaded) {
          print(
              "Adding ${transferItems.length} items to loadedAndUnloadedList - ID: $transferId");
          loadedAndUnloadedList.addAll(transferItems);
        } else if (hasLoaded) {
          var loadedItems = transferItems
              .where((item) => item.transferType == "LOADED")
              .toList();
          // print("Adding ${loadedItems.length} items to loadedOnlyList - ID: $transferId");
          loadedOnlyList.addAll(loadedItems);
        } else if (hasUnloaded) {
          var unloadedItems = transferItems
              .where((item) => item.transferType == "UNLOADED")
              .toList();
          // print("Adding ${unloadedItems.length} items to unloadedOnlyList - ID: $transferId");
          unloadedOnlyList.addAll(unloadedItems);
        }
      }

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error getting stock transfers for pending : $e");
      print(stackTrace);
    }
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
  Future<void> getStockTransferApproved() async {
    try {
      if (currentStaffDetails == null ||
          currentStaffDetails!.staffName == null) {
        await loadSavedData();
      }

      String routeNumber = currentStaffDetails!.staffRoute[0].trim();
      QuerySnapshot snapshot = await db
          .collection("STOCK_TRANSFER")
          .where('TRANSFER_STATUS', isEqualTo: 'Pending')
          .where('APPROVED_BY', isEqualTo: "Driver")
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get();

      print(
          "Approved stock transfers query returned ${snapshot.docs.length} documents");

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

        print(
            "Processing approved doc with TRANSFER_ID: $transferId, TRANSFER_TYPE: $transferType");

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
          addedByType: data['ADDED_BY_TYPE'] ??
              data['ADDED_BY TYPE'] ??
              '', // Handle both formats
          addedDate: getStringValueForApprove(data['ADDED_DATE']),
          transferTo: data['TRANSFER_TO'],
          transferStatus: data['TRANSFER_STATUS'],
          approvedDate: getStringValueForApprove(data['APPROVED_DATE']),
          approvedBy: data['APPROVED_BY'],
          approvedUserType: data['APPROVED_USER_TYPE'] ??
              data['APPROVED_USER TYPE'] ??
              '', // Handle both formats
          unloadedFiveGallonBottle: data['UNLOADED_FIVE_GALLON_BOTTLE'],
          unloadedEmptyFiveGallonBottle:
              data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE'],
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
        print(
            "Approved TransferID: $transferId - Items: ${transferItems.length}");
        for (var item in transferItems) {
          print("    Approved item type: ${item.transferType}");
        }

        bool hasLoaded =
            transferItems.any((item) => item.transferType == "LOADED");
        bool hasUnloaded =
            transferItems.any((item) => item.transferType == "UNLOADED");

        if (hasLoaded && hasUnloaded) {
          // print("Adding ${transferItems.length} items to approvedLoadedAndUnloadedList - ID: $transferId");
          approvedLoadedAndUnloadedList.addAll(transferItems);
        }
        //  only loaded items
        else if (hasLoaded) {
          var loadedItems = transferItems
              .where((item) => item.transferType == "LOADED")
              .toList();
          // print("Adding ${loadedItems.length} items to approvedLoadedList - ID: $transferId");
          approvedLoadedList.addAll(loadedItems);
        }
        // only  unloaded items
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

  List<StockTransferClass> approvedLoadedList = [];
  List<StockTransferClass> approvedUnloadedList = [];
  List<StockTransferClass> approvedLoadedAndUnloadedList = [];

    Future approveTransfer(StockTransferClass item) async {
      try {
        approvingItems[item.transferId ?? ''] = true;
        await loadSavedData();
        notifyListeners();
  
        String approvedBy = currentStaffDetails?.staffJobRole?.isNotEmpty == true
            ? currentStaffDetails!.staffJobRole
            : currentStaffDetails?.staffName ?? "Staff";
  
        var querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where('TRANSFER_ID', isEqualTo: item.transferId)
            .where('ROUTE_NUMBER', isEqualTo: item.routeNumber)
            .get();
  
        print(
            "Found ${querySnapshot.docs.length} documents with TRANSFER_ID: ${item.transferId}");
  
        if (querySnapshot.docs.isNotEmpty) {
  
          for (var doc in querySnapshot.docs) {
            await db.collection("STOCK_TRANSFER").doc(doc.id).set({
              'APPROVED_BY': approvedBy,
              'APPROVED_DATE': DateTime.now(),
            }, SetOptions(merge: true));
  
            print("Updated document ID: ${doc.id}");
          }
  
          item.transferStatus = "Approved";
          notifyListeners();
          await Future.delayed(Duration(seconds: 2));
  
  
          loadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
          unloadedOnlyList.removeWhere((e) => e.transferId == item.transferId);
          loadedAndUnloadedList
              .removeWhere((e) => e.transferId == item.transferId);
          notifyListeners();

          await getStockTransferPending();
          await getStockTransferApproved();
          notifyListeners();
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
    String? staffRegion = prefs.getString('staffRegion');
    String? staffRegionId = prefs.getString('staffRegionId');
    String? staffJobRole = prefs.getString('staffJobRole');

    print("Saved staffJobRole: ${prefs.getString('staffJobRole')}");
    // Get routes from SharedPreferences
    List<String> staffRoutes = [];
    List<String> staffRouteIds = [];

    String? routesString = prefs.getString('staffRoutes');
    if (routesString != null) {
      staffRoutes = List<String>.from(jsonDecode(routesString));
      print("Parsed staffRoutes: $staffRoutes");
      print("Set staffJobRole in StaffDetailsClass: ${currentStaffDetails?.staffJobRole}");
    }

    String? routeIdsString = prefs.getString('staffRouteIds');
    if (routeIdsString != null) {
      staffRouteIds = List<String>.from(jsonDecode(routeIdsString));
    }

    if (staffName != null && staffPhoneNumber != null) {
      currentStaffDetails = StaffDetailsClass(
        staffJobRole ?? 'Driver',
        '', // staffId
        staffRegion ?? '',
        staffRegionId ?? '',
        '', // staffEmployeeId
        '', // staffEmiratesId
        staffName, // staffName
        '', // staffImage
        staffPhoneNumber, // staffPhoneNumber
        '', // staffWhatsappNumber
        staffRoutes,
        staffRouteIds,
        '', // activeCustomer
        isDeactivated: false, // isDeactivated
      );
      getStockTransferPending();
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

    Map<String, dynamic> remainingInventory = calculateRemainingInventory(
        stockTransferData!,
        loadedPetBottles,
        unloadedPetBottles,
        loadedAccessories,
        unloadedAccessories);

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
        remainingInventory['remainingAccessories']
            as List<Map<String, dynamic>>;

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
  Future<Map<String, List<StockTransferClass>>>
      getStoreOperatorAddedStockTransfer() async {
    List<StockTransferClass> loadedOnlyList = [];
    List<StockTransferClass> unloadedOnlyList = [];
    List<StockTransferClass> loadedAndUnloadedList = [];

    String currentRoute = currentStaffDetails?.staffRoute.toString() ?? "";

    try {
      String routesString = currentStaffDetails?.staffRoute.toString() ?? "";

      routesString = routesString.replaceAll('[', '').replaceAll(']', '');
      List<String> routes = routesString.split(', ');

      routes = routes.map((route) => route.trim()).toList();

      print("Current route: $currentRoute");

      QuerySnapshot stockTransferSnapshot = await db
          .collection("STOCK_TRANSFER")
          .where("ROUTE_NUMBER", whereIn: routes)
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          // .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();
      print(
          "Found ${stockTransferSnapshot.docs.length} documents for route $currentRoute");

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

        StockTransferClass transfer = StockTransferClass(
          executiveName: data["SALES_EXECUTIVE_NAME"],
          routeNumber: data["ROUTE_NUMBER"],
          regionName: data["REGION_NAME"],
          regionId: data["REGION_ID"],
          transferType: data["TRANSFER_TYPE"],
          transferId: data["TRANSFER_ID"],
          id: data["ID"],
          fiveGallonBottle: data["LOADED_FIVE_GALLON_BOTTLE"],
          emptyFiveGallonBottle: data["EMPTY_FIVE_GALLON_BOTTLE"],
          otherProducts: data["OTHER_PRODUCTS"],
          addedBy: data["ADDED_BY"],
          addedByType: data["ADDED_BY_TYPE"],
          addedDate: data["ADDED_DATE"].toDate().toString(),
          transferTo: data["TRANSFER_TO"],
          transferStatus: data["TRANSFER_STATUS"],
          approvedDate: data["APPROVED_DATE"],
          approvedBy: data["APPROVED_BY"],
          approvedUserType: data["APPROVED_USER_TYPE"],
        );

        // Separate transfers by type (LOADED or UNLOADED)
        if (data["TRANSFER_TYPE"] == "LOADED") {
          loadedTransfers[data["TRANSFER_ID"]] = transfer;
        } else if (data["TRANSFER_TYPE"] == "UNLOADED") {
          unloadedTransfers[data["TRANSFER_ID"]] = transfer;
        }
      }

      // Process transfers and categorize them
      Set<String> processedIds = {};

      // First, find transfers that have both LOADED and UNLOADED
      for (var transferId in loadedTransfers.keys) {
        if (unloadedTransfers.containsKey(transferId)) {
          // This is a paired transfer (loaded and unloaded)
          StockTransferClass loadedTransfer = loadedTransfers[transferId]!;
          StockTransferClass unloadedTransfer = unloadedTransfers[transferId]!;

          // Create a combined transfer object with net quantities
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
            unloadedEmptyFiveGallonBottle:
                unloadedTransfer.emptyFiveGallonBottle,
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

  String _transferStatus = ""; // Default value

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

  List<Map<String, dynamic>> _shortageItems = [];

  List<Map<String, dynamic>> get shortageItems => _shortageItems;
  void addShortageItem(String name, int count) {
    final existingIndex =
        _shortageItems.indexWhere((item) => item['name'] == name);
    if (existingIndex != -1) {
      _shortageItems[existingIndex]['count'] += count;
    } else {
      _shortageItems.add({'name': name, 'count': count});
    }
    notifyListeners(); // UI Refresh
  }

  Future<void> submitShortageToFirebase() async {
    if (_shortageItems.isEmpty) return;

    final CollectionReference shortageRef =
        FirebaseFirestore.instance.collection('shortages');

    for (var item in _shortageItems) {
      QuerySnapshot query =
          await shortageRef.where('name', isEqualTo: item['name']).get();

      if (query.docs.isNotEmpty) {
        // If item exists, update the count
        await shortageRef
            .doc(query.docs.first.id)
            .update({'count': FieldValue.increment(item['count'])});
      } else {
        // If item does not exist, add new
        await shortageRef.add(item);
      }
    }

    _shortageItems.clear();
    notifyListeners(); // UI Refresh after clearing list
  }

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
  Future<void> fetchSharedToDriverPendingBuilding (var startDate,var endDate,String routeNumber) async {
    sharedBuildingCustomersCount=0;
    sharedBuildingsData = await fetchSharedPendingBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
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
    final customerSnapshot = await db.collection('customers_test')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> rawData = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    // 3. Get list of CUSTOMER_IDs who have made a sale
    final billSnapshot = await db.collection("BILLS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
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
    sharedBuildingsData = await fetchSharedCompletedBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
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
    final customerSnapshot = await db.collection('customers_test')
        .where("BUILDING_ID", whereIn: buildingIds)
        .get();

    List<Map<String, dynamic>> rawData = customerSnapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();

    // 3. Get list of CUSTOMER_IDs who have made a sale
    final billSnapshot = await db.collection("BILLS")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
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
    sharedBuildingsData = await fetchSharedCancelledBuildings(startDate,endDate,routeNumber);
    filterSharedBuildingsData=sharedBuildingsData;
    sharedBuildingCustomersCount=sharedBuildingsData?.buildings.values.fold<int>(0, (total, building) {
      return total + building.floors.values.fold<int>(0, (floorTotal, floor) {
        return floorTotal + floor.enquiries.length;});})?? 0;
    notifyListeners();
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
    final customerSnapshot = await db.collection('customers_test')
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
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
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

}
