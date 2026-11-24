// ignore_for_file: avoid_print, unused_local_variable, unused_catch_stack

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as excelLib;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';
import 'dart:math' as math;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;
import '../modal/coupon_inventory_batch_model.dart';
import '../modal/coupon_book_model.dart';

import '../../../Constants/myColors.dart';
import '../../../Models/allStoreDetailsModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Driver/Provider/Driver_provider.dart';
import '../../SalesManager/modalClass/deliveryOrdelModel.dart';
import '../../Store Operator/modals/class.dart';
import '../modal/couponModel.dart' hide CouponModel;
import '../modal/modalClass.dart';
import '../modal/vendorModel.dart';
import 'authProviderForStoreManager.dart';
import '../../../../utils/api_urls.dart';
class CouponBookRange {
  final TextEditingController startController;
  final TextEditingController endController;
  final FocusNode startFocusNode;
  final FocusNode endFocusNode;

  CouponBookRange({
    TextEditingController? startController,
    TextEditingController? endController,
    FocusNode? startFocusNode,
    FocusNode? endFocusNode,
  })  : startController = startController ?? TextEditingController(),
        endController = endController ?? TextEditingController(),
        startFocusNode = startFocusNode ?? FocusNode(),
        endFocusNode = endFocusNode ?? FocusNode();

  void dispose() {
    startController.dispose();
    endController.dispose();
    startFocusNode.dispose();
    endFocusNode.dispose();
  }
}

class SerializedBookRange {
  final TextEditingController startController;
  final TextEditingController endController;
  final FocusNode startFocusNode;
  final FocusNode endFocusNode;

  SerializedBookRange({
    TextEditingController? startController,
    TextEditingController? endController,
    FocusNode? startFocusNode,
    FocusNode? endFocusNode,
  })  : startController = startController ?? TextEditingController(),
        endController = endController ?? TextEditingController(),
        startFocusNode = startFocusNode ?? FocusNode(),
        endFocusNode = endFocusNode ?? FocusNode();

  void dispose() {
    startController.dispose();
    endController.dispose();
    startFocusNode.dispose();
    endFocusNode.dispose();
  }
}

class SerializedTransferEntry {
  CouponModel? coupon;
  final List<SerializedBookRange> ranges;

  SerializedTransferEntry({
    this.coupon,
    List<SerializedBookRange>? ranges,
    TextEditingController? startController,
    TextEditingController? endController,
    FocusNode? startFocusNode,
    FocusNode? endFocusNode,
  }) : ranges = ranges ?? [
          SerializedBookRange(
            startController: startController,
            endController: endController,
            startFocusNode: startFocusNode,
            endFocusNode: endFocusNode,
          ),
        ];

  TextEditingController get startController => ranges.first.startController;
  TextEditingController get endController => ranges.first.endController;
  FocusNode get startFocusNode => ranges.first.startFocusNode;
  FocusNode get endFocusNode => ranges.first.endFocusNode;

  SerializedBookRange addRange() {
    final newRange = SerializedBookRange();
    ranges.add(newRange);
    return newRange;
  }

  void removeRange(int index) {
    if (ranges.length > 1 && index >= 0 && index < ranges.length) {
      final removed = ranges.removeAt(index);
      removed.dispose();
    }
  }

  void dispose() {
    for (var r in ranges) {
      r.dispose();
    }
  }
}

class StoreManagerWebProvider with ChangeNotifier {
  StoreManagerWebProvider() {
    // fetchCurrentStockStatus();
    Future.wait([
      getAllProductsForCurrentReport(),
      getAllProducts(),
      getProductsForInventory(),
      getRegion(),
      // // getWarehouseApproved();
      //
      // getStoreManagerApprovalPendingRoute(),
      // getStoreManagerApprovalPendingExecutive(),
      fetchSalesExecutives(),
      // // getPendingTransfer();
      // getRouteTransferReports(),
      fetchProductionUnits(),
    ]);
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<QuerySnapshot>? _productsFuture;

  Future<QuerySnapshot> _fetchProductsOnce() {
    _productsFuture ??= db.collection("PRODUCTS").get();
    return _productsFuture!;
  }

  int _totalFilledDamage = 0;
  int _totalEmptyDamage = 0;
  int _totalDamagedCount = 0;
  int _stockTransferDamageSum = 0;
  int _finalDamagedCount = 0;

  int get totalFilledDamage => _totalFilledDamage;
  int get totalEmptyDamage => _totalEmptyDamage;
  int get totalDamagedCount => _totalDamagedCount;
  int get stockTransferDamageSum => _stockTransferDamageSum;
  int get finalDamagedCount => _finalDamagedCount;

  Future<void> fetchDamageData(String routeNumber) async {
    try {
      _totalDamagedCount = 0;
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      print("regionid for damage............. $regionId");
      print("route $routeNumber");

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();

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

      _totalFilledDamage = totalFilledDamage;
      _totalEmptyDamage = totalEmptyDamage;
      _totalDamagedCount = totalDamagedBottles;

      print("total damage $totalDamagedBottles");

      await getStockTransferDamageSum(routeNumber);

      notifyListeners();
    } catch (e) {
      print("Error fetching damage data for operator: $e");
    }
  }

  Future<void> getStockTransferDamageSum(String routeNumber) async {
    try {
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();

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
        _finalDamagedCount = _totalDamagedCount - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCount;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCount");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCount");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCount;
    }
  }

  Future<void> getStockTransferDamageSumExe(String exeId) async {
    try {
      _stockTransferDamageSum = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      QuerySnapshot querySnapshot = await db
          .collection("STOCK_TRANSFER")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: exeId)
          .get();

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
        _finalDamagedCount = _totalDamagedCount - _stockTransferDamageSum;
      } else {
        _finalDamagedCount = _totalDamagedCount;
        print(
            "No STOCK_TRANSFER data found. Using original damage count: $_totalDamagedCount");
      }

      print("Stock Transfer Damage Sum: $_stockTransferDamageSum");
      print("Original Damage Count: $_totalDamagedCount");
      print("Final Damage Count: $_finalDamagedCount");
    } catch (e) {
      print("Error fetching stock transfer damage data: $e");
      _finalDamagedCount = _totalDamagedCount;
    }
  }

  Future<void> fetchDamageDataExe(String exeId) async {
    try {
      print("Fetching damage data for operator: $exeId");
      int totalFilledDamage = 0;
      int totalEmptyDamage = 0;

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot querySnapshot = await db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY", isEqualTo: exeId)
          .get();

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

      _totalFilledDamage = totalFilledDamage;
      _totalEmptyDamage = totalEmptyDamage;
      _totalDamagedCount = totalDamagedBottles;
      await getStockTransferDamageSumExe(exeId);
      notifyListeners();
    } catch (e) {
      print("Error fetching damage data for operator: $e");
    }
  }

  final Map<String, String> _routeIdMap = {};

  /// get routes ...
  Future<void> getRoutes(String regionId) async {
    try {
      if (regionId.isEmpty) {
        await loadCurrentStaffDetails();
        regionId = currentStaffDetails?.staffRegionId ?? "";
      }

      if (regionId.isEmpty) {
        print(
            "Error: regionId is still empty after attempting to load staff details");
        return;
      }

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      // print("ROUTES QUERY DOCUMENTS COUNT: ${querySnapshot.docs.length}");

      assignedRoutes.clear();
      assignedRoutes.clear();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String routeName = data['ROUTE_NO']?.toString() ?? '';

        if (routeName.isNotEmpty) {
          assignedRoutes.add(routeName);
          _routeIdMap[routeName] = doc.id;
        }
      }
      //
      // print("Assigned Routes List: $assignedRoutes");

      notifyListeners();
    } catch (e) {
      print('Error fetching routes from Firebase: $e');
      assignedRoutes = ['Error loading routes'];
      notifyListeners();
    }
  }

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
          addedDate = DateFormat('dd-MM-yyyy')
              .format((staffData['ADDED_TIME'] as Timestamp).toDate());
        } else if (staffData['ADDED_TIME'] is String) {
          addedDate = staffData['ADDED_TIME'];
        }
      }
      String vacationFrom = '';
      String vacationTo = '';

      if (staffData['VACATION_FROM'] != null &&
          staffData['VACATION_FROM'] is Timestamp) {
        vacationFrom = DateFormat('dd-MM-yyyy')
            .format((staffData['VACATION_FROM'] as Timestamp).toDate());
      }

      if (staffData['VACATION_TO'] != null &&
          staffData['VACATION_TO'] is Timestamp) {
        vacationTo = DateFormat('dd-MM-yyyy')
            .format((staffData['VACATION_TO'] as Timestamp).toDate());
      }
// In SalesManagerMainProvider
      // final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
      // Update the currentStaffDetails object
      currentStaffDetails = StaffDetailsClass(
        staffData['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
        staffData['SECTION'] ?? '',
        staffData['TRANSFER_TO_ROUTE_ID'] ?? '',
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
        addedDate,
        vacationFrom,
        vacationTo,
        isDeactivated: staffData['isDeactivated'] ?? false,
        staffData['CREDIT_LIMIT'] ?? 0,
      );

      print(
          "Loaded staff details: ${staffData['STAFF_REGION']} (Region ID: ${staffData['STAFF_REGION_ID']})");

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

  // void _initControllers() {
  //   inventoryItems.forEach((unit, items) {
  //     for (var item in items) {
  //       if (item['controllerId'] != null) {
  //         _controllers[item['controllerId']] = TextEditingController();
  //       }
  //     }
  //   });

  //   outInventoryItems.forEach((unit, items) {
  //     for (var item in items) {
  //       if (item['controllerId'] != null) {
  //         _outControllers[item['controllerId']] = TextEditingController();
  //       }
  //     }
  //   });
  // }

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
    scrapStockSubscription?.cancel();
    warehousePendingSubscription?.cancel();
    stockTransferSubscriptionExe?.cancel();
    warehouseStockSubscription?.cancel();
    productsStockSubscription?.cancel();
    cancelDailyClosingListener();
    super.dispose();
  }

  /// filter chip for store manager
  String _selectedFilter = 'Inventory In';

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

  // void calculateAndUpdateRemainingStock() {
  //   if (stockTransferData == null) return;
  //
  //   // Extract loaded and unloaded products
  //   List<Map<String, dynamic>> loadedPetBottles = [];
  //   List<Map<String, dynamic>> loadedAccessories = [];
  //   List<Map<String, dynamic>> unloadedPetBottles = [];
  //   List<Map<String, dynamic>> unloadedAccessories = [];
  //
  //   if (stockTransferData?.otherProducts != null) {
  //     Map<String, dynamic> otherProducts =
  //     stockTransferData!.otherProducts as Map<String, dynamic>;
  //
  //     // Extract LOADED products
  //     if (otherProducts.containsKey('LOADED')) {
  //       List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;
  //       for (var product in loadedProducts) {
  //         if (product is Map) {
  //           String category = product['productCategory']?.toString() ?? '';
  //           if (category == 'Pet Bottles') {
  //             loadedPetBottles.add(Map<String, dynamic>.from(product));
  //           } else if (category == 'Accessories') {
  //             loadedAccessories.add(Map<String, dynamic>.from(product));
  //           }
  //         }
  //       }
  //     }
  //
  //     // Extract UNLOADED products
  //     if (otherProducts.containsKey('UNLOADED')) {
  //       List<dynamic> unloadedProducts = otherProducts['UNLOADED'] as List<
  //           dynamic>;
  //       for (var product in unloadedProducts) {
  //         if (product is Map) {
  //           String category = product['productCategory']?.toString() ?? '';
  //           if (category == 'Pet Bottles') {
  //             unloadedPetBottles.add(Map<String, dynamic>.from(product));
  //           } else if (category == 'Accessories') {
  //             unloadedAccessories.add(Map<String, dynamic>.from(product));
  //           }
  //         }
  //       }
  //     }
  //   }
  //
  //   // Retain the full lists but reset their quantities
  //   for (var item in loadingList) {
  //     item.controller.text = '0';
  //   }
  //
  //   for (var item in unloadedList) {
  //     item.controller.text = '0';
  //   }
  //
  //   // Update quantities for previously loaded products
  //   for (var bottle in loadedPetBottles) {
  //     var matchingItem = loadingList.firstWhere(
  //           (item) =>
  //       item.productName == bottle['productName'] &&
  //           item.productCategory == 'Pet Bottles',
  //       orElse: () => loadingList.first,
  //     );
  //     matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
  //   }
  //
  //   for (var accessory in loadedAccessories) {
  //     var matchingItem = loadingList.firstWhere(
  //           (item) =>
  //       item.productName == accessory['productName'] &&
  //           item.productCategory == 'Accessories',
  //       orElse: () => loadingList.first,
  //     );
  //     matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
  //   }
  //
  //   // Update quantities for previously unloaded products
  //   for (var bottle in unloadedPetBottles) {
  //     var matchingItem = unloadedList.firstWhere(
  //           (item) =>
  //       item.productName == bottle['productName'] &&
  //           item.productCategory == 'Pet Bottles',
  //       orElse: () => unloadedList.first,
  //     );
  //     matchingItem.controller.text = (bottle['quantity'] ?? 0).toString();
  //   }
  //
  //   for (var accessory in unloadedAccessories) {
  //     var matchingItem = unloadedList.firstWhere(
  //           (item) =>
  //       item.productName == accessory['productName'] &&
  //           item.productCategory == 'Accessories',
  //       orElse: () => unloadedList.first,
  //     );
  //     matchingItem.controller.text = (accessory['quantity'] ?? 0).toString();
  //   }
  //
  //   notifyListeners();
  // }
  void calculateAndUpdateRemainingStock() {
    if (stockTransferData == null) return;
    List<Map<String, dynamic>> loadedPetBottles = [];
    List<Map<String, dynamic>> loadedAccessories = [];
    List<Map<String, dynamic>> loadedOthers = [];
    List<Map<String, dynamic>> unloadedPetBottles = [];
    List<Map<String, dynamic>> unloadedAccessories = [];
    List<Map<String, dynamic>> unloadedOthers = [];

    if (stockTransferData.otherProducts != null) {
      Map<String, dynamic> otherProducts =
          stockTransferData.otherProducts as Map<String, dynamic>;

      if (otherProducts.containsKey('LOADED')) {
        List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;
        for (var product in loadedProducts) {
          if (product is Map) {
            String category = product['productCategory']?.toString() ?? '';
            if (category == 'Pet Bottles') {
              loadedPetBottles.add(Map<String, dynamic>.from(product));
            } else if (category == 'Accessories') {
              loadedAccessories.add(Map<String, dynamic>.from(product));
            } else if (category == 'Others') {
              loadedOthers.add(Map<String, dynamic>.from(product));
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
            } else if (category == 'Others') {
              unloadedOthers.add(Map<String, dynamic>.from(product));
            }
          }
        }
      }
    }

    for (var item in loadingList) {
      item.controller.text = '0';
    }

    for (var item in unloadedList) {
      item.controller.text = '0';
    }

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

    for (var other in loadedOthers) {
      var matchingItem = loadingList.firstWhere(
        (item) =>
            item.productName == other['productName'] &&
            item.productCategory == 'Others',
        orElse: () => loadingList.first,
      );
      matchingItem.controller.text = (other['quantity'] ?? 0).toString();
    }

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

    for (var other in unloadedOthers) {
      var matchingItem = unloadedList.firstWhere(
        (item) =>
            item.productName == other['productName'] &&
            item.productCategory == 'Others',
        orElse: () => unloadedList.first,
      );
      matchingItem.controller.text = (other['quantity'] ?? 0).toString();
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
    if (regionName.isEmpty || regionName == "All") {
      return [];
    }
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = (doc.data() as Map<String, dynamic>)['ROUTE_NO']?.toString() ?? "";
        if (routeNo.isNotEmpty) {
          routes.add(routeNo);
        }
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  Future<List<String>> getRouteNumbersByRegionId(String regionId) async {
    if (regionId.isEmpty || regionId == "All") {
      return [];
    }
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = (doc.data() as Map<String, dynamic>)['ROUTE_NO']?.toString() ?? "";
        if (routeNo.isNotEmpty) {
          routes.add(routeNo);
        }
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

  Future<void> loadRoutesForRegion(String regionName, {String? regionId}) async {
    if ((regionId == null || regionId.isEmpty || regionId == 'All') &&
        (regionName.isEmpty || regionName == 'All')) {
      assignedRoutes = [];
      notifyListeners();
      return;
    }

    List<String> routes = [];
    if (regionId != null && regionId.isNotEmpty && regionId != "All") {
      routes = await getRouteNumbersByRegionId(regionId);
    }
    if (routes.isEmpty && regionName.isNotEmpty && regionName != "All") {
      routes = await getRouteNumbersByRegion(regionName);
    }

    Set<String> uniqueRoutes = routes.where((r) => r.trim().isNotEmpty).toSet();
    assignedRoutes = uniqueRoutes.toList()..sort();

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No assigned routes'];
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
  // Future<void> loadRoutes(String regionId) async {
  //   try {
  //     print("Loading routes for region: $regionId");
  //     QuerySnapshot snapshot = await FirebaseFirestore.instance
  //         .collection('SERVICE_AGREEMENTS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .get();
  //     QuerySnapshot snapshot2 = await FirebaseFirestore.instance
  //         .collection('STOCK_TRANSFER')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .get();
  //
  //     Set<String> uniqueRoutes = {};
  //     for (var doc in snapshot.docs) {
  //       String route =
  //           (doc.data() as Map<String, dynamic>)['ROUTE_NUMBER']?.toString() ??
  //               '';
  //       if (route.isNotEmpty) uniqueRoutes.add(route);
  //     }
  //     for (var doc in snapshot2.docs) {
  //       String route =
  //           (doc.data() as Map<String, dynamic>)['ROUTE_NUMBER']?.toString() ??
  //               '';
  //       if (route.isNotEmpty) uniqueRoutes.add(route);
  //     }
  //
  //     assignedRoutes.clear();
  //     assignedRoutes.addAll(uniqueRoutes.toList());
  //     print("Loaded routes: $assignedRoutes");
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error loading routes: $e");
  //   }
  // }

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

  void clearRouteFilters() {
    _selected = '';
    selectedRouteForCurrentReport = '';
    _isRouteSelected = false;
    _selectedRoute = '';
    routeController.clear();
    final today = DateTime.now();
    final startDate = DateTime(today.year, today.month, today.day);

    fromDateDelivery = startDate;
    toDateDelivery = startDate;

    lastRouteDocument = null;
    hasMoreRoutes = true;

    routeDataList.clear();
    totalRowData = null;
    selectedSalesExecutiveIds = [];
    notifyListeners();

    getDeliveryOrder(startDate, startDate);
  }

  void clearProductsFilters() {
    _selected = '';
    selectedRouteForCurrentReport = '';
    _isRouteSelected = false;
    _selectedRoute = '';
    routeController.clear();

    final today = DateTime.now();
    final startDate = DateTime(today.year, today.month, today.day);

    fromDateProducts = startDate;
    toDateProducts = startDate;

    lastRouteDocument = null;
    hasMoreRoutes = true;

    productDataList.clear();
    productTotalRow = null;
    selectedProductFilters = [];
    selectedSalesExecutiveIds = [];
    notifyListeners();

    // 🔥 Fetch fresh data (today)
    getProductsReport(startDate, startDate);
  }

  void clearRouteSelectionTable() {
    _selected = '';
    selectedRouteForCurrentReport = '';
    _isRouteSelected = false;
    _selectedRoute = '';
    routeController.clear();

    notifyListeners();
  }
  //  dropdown visibility handling.........

  String _selectedRoute = '';
  bool _isRouteSelected = false;

  String get selectedRouteIdFirst {
    if (selectedRoute.isNotEmpty && _routeIdMap.containsKey(selectedRoute)) {
      String routeId = _routeIdMap[selectedRoute] ?? '';
      print("Selected Route: $selectedRoute, Route ID: $routeId");
      return routeId;
    }
    print("Route ID not found for: $selectedRoute");
    return '';
  }

  String get selectedRoute => _selectedRoute;

  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(
    String route,
  ) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  String _selectedRouteId = '';
  String get selectedRouteIdSecond => _selectedRouteId;
  void setSelectedRouteId(String routeId) {
    _selectedRouteId = routeId;
    notifyListeners();
  }

  void clearSelection() {
    _selected = '';
    for (var product in unloadedList) {
      product.additionalController?.clear();
    }
    loadedFiveGallonBottleWareHouseController.clear();
    loadedEmptyFiveGallonBottleWareHouseController.clear();
    unloadedFiveGallonBottleWareHouseController.clear();
    unloadedEmptyFiveGallonBottleWareHouseController.clear();
    loadedEmptyFiveGallonBottleController.clear();
    loadingFiveGallonBottleController.clear();
    loadingFiveGallonBottleController.clear();
    unloadedEmptyFiveGallonBottleController.clear();
    unloadedFiveGallonBottleController.clear();

    for (var product in warehouseLoadedList) {
      product.controller.clear();
    }

    for (var product in warehouseUnloadedList) {
      product.controller.clear();
    }
    for (var product in loadingList) {
      product.controller.clear();
    }

    for (var product in unloadedList) {
      product.controller.clear();
    }
    for (var controller in couponQuantityControllers.values) {
      controller.clear();
    }
    clearWarehouseSerializedTransferEntries();
    clearRouteSelectionStock();
    notifyListeners();
  }

  void clearStockTransferData() {
    _stockTransferData = StockTransferClassForStoreManager(
      fiveGallonBottle: 0,
      emptyFiveGallonBottle: 0,
      unloadedFiveGallonBottle: 0,
      unloadedEmptyFiveGallonBottle: 0,
      otherProducts: {
        'LOADED': [],
        'UNLOADED': [],
      },
    );
    notifyListeners();
  }

  void clearExe() {
    selectedExecutive = '';
    selectedExecutiveId = '';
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
      final snapshot = await _fetchProductsOnce();

      final allProducts = snapshot.docs.map((doc) {
        return ProductClass.fromFirestore(doc.data() as Map<String, dynamic>);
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
  List<ProductClass> fiveGallonDamageList = [];
  List<ProductClass> sparePartsList = [];

  List<LoadedClassStoreManager> warehouseLoadedList = [];
  List<UnloadedClassStoreManager> warehouseUnloadedList = [];

  Future<void> getAllProducts() async {
    try {
      accessoriesList.clear();
      petBottlesList.clear();
      fiveGallonList.clear();
      loadingList.clear();
      unloadedList.clear();
      warehouseAccessoriesList.clear();
      warehousePetBottlesList.clear();
      warehouseFiveGallonList.clear();
      fiveGallonDamageList.clear();
      warehouseLoadedList.clear();
      warehouseUnloadedList.clear();
      sparePartsList.clear();

      var productData = await _fetchProductsOnce();

      // Check if there are any documents
      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          // Convert document to map....
          Map<String, dynamic> productMap = doc.data() as Map<String, dynamic>;

          if (productMap['PRODUCT_ID'] == '1774249286458' ||
              (productMap['PRODUCT_NAME'] ?? '')
                      .toString()
                      .toLowerCase()
                      .trim() ==
                  'coupon cooler') {
            continue;
          }

          LoadedClassStoreManager loadedProduct = LoadedClassStoreManager(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            itemCode: productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
          );

          UnloadedClassStoreManager unloadedProduct = UnloadedClassStoreManager(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            itemCode: productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
          );
          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);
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
                  productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '');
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
                  productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '');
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
                  productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '');
              fiveGallonList.add(fiveGallonProduct);
              loadingList.add(loadedProduct);
              unloadedList.add(unloadedProduct);

              warehouseFiveGallonList.add(fiveGallonProduct);
              warehouseUnloadedList.add(unloadedProduct);
              warehouseLoadedList.add(loadedProduct);
              break;
            case 'Five Gallon Filled Damage Bottle':
            case "Empty Gallon Damage Bottle":
              ProductClass damageProduct = ProductClass(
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
                productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
              );
              fiveGallonDamageList.add(damageProduct);
              unloadedList.add(unloadedProduct);
              break;
            case 'Spare Parts':
              ProductClass spareProduct = ProductClass(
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
                  productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '');
              sparePartsList.add(spareProduct);
              break;
            case 'Service':
              ProductClass serviceProduct = ProductClass(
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
                  productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '');
              unloadedList.add(unloadedProduct);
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

  // end add functions...................................

  List<StockTransferClass> storeManagerAprovePendingListRoute = [];
  StreamSubscription<QuerySnapshot>? stockTransferSubscription;
  int _pendingCount = 0;
  int _closedCount = 0;
  bool _isLoadingRoutes = false;

  Map<String, int> _routePendingCount = {};
  Map<String, int> _routeClosedCount = {};

  Map<String, int> _executivePendingCount = {};
  Map<String, int> _executiveClosedCount = {};

  /// 🔹 Getters
  int get pendingCount => _pendingCount;
  int get closedCount => _closedCount;
  bool get isLoadingRoutes => _isLoadingRoutes;
  bool get isLoadingExecutives => _isLoadingExecutives;

  Map<String, int> get routePendingCount => _routePendingCount;
  Map<String, int> get routeClosedCount => _routeClosedCount;

  Map<String, int> get executivePendingCount => _executivePendingCount;
  Map<String, int> get executiveClosedCount => _executiveClosedCount;
  StreamSubscription? _dailyClosingSubscription;
  Future<void> fetchDailyClosingCounts() async {
    _dailyClosingSubscription?.cancel();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('staffRegionId');
    if (regionId == null || regionId.isEmpty) {
      print("⚠️ regionId missing — skip fetch daily closing counts");
      showToast('Region ID missing — daily closing data not loaded');
      return;
    }

    print("🚀 Fetching daily closing counts for region: $regionId");
    final now = DateTime.now();
    final startTimestamp =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final endTimestamp =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    _dailyClosingSubscription = FirebaseFirestore.instance
        .collection('DAILY_CLOSING')
        .where('ADDED_BY_REGION_ID', isEqualTo: regionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
        .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
        .snapshots()
        .listen((snapshot) {
      _pendingCount = 0;
      _closedCount = 0;
      _routePendingCount.clear();
      _routeClosedCount.clear();
      _executivePendingCount.clear();
      _executiveClosedCount.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data();
        print("---- DOC ${doc.id} ALL FIELDS ----");
        String status = (data['STATUS'] ?? "").toString().trim();
        String routeId = (data['ADDED_ROUTE_NUMBER'] ?? "UNKNOWN").toString();
        String? executiveId = data['ADDED_EXECUTIVE_ID'];

        print("---- DOC ${doc.id} ----");
        print("STATUS => $status");
        print("ROUTE => $routeId");
        print("EXECUTIVE => $executiveId");

        String normalizedStatus = status.toLowerCase();
        bool isPending = normalizedStatus.contains("pending");
        bool isClosed = normalizedStatus.contains("clos");

        if (isPending) {
          _pendingCount++;
        } else if (isClosed) {
          _closedCount++;
        }

        if (isPending) {
          _routePendingCount[routeId] = (_routePendingCount[routeId] ?? 0) + 1;
        } else if (isClosed) {
          _routeClosedCount[routeId] = (_routeClosedCount[routeId] ?? 0) + 1;
        }

        if (executiveId != null && executiveId.toString().isNotEmpty) {
          if (isPending) {
            _executivePendingCount[executiveId] =
                (_executivePendingCount[executiveId] ?? 0) + 1;
          } else if (isClosed) {
            _executiveClosedCount[executiveId] =
                (_executiveClosedCount[executiveId] ?? 0) + 1;
          }
        } else {
          print("⚠️ Missing EXECUTIVE ID in doc: ${doc.id}");
        }
      }

      print("✅ Total Pending: $_pendingCount");
      print("✅ Total Closed: $_closedCount");
      print("✅ Route Pending: $_routePendingCount");
      print("✅ Route Closed: $_routeClosedCount");
      print("✅ Executive Pending: $_executivePendingCount");
      print("✅ Executive Closed: $_executiveClosedCount");

      notifyListeners();
    }, onError: (e) {
      print("❌ Error fetching daily closing counts: $e");
    });
  }

  void cancelDailyClosingListener() {
    _dailyClosingSubscription?.cancel();
    _dailyClosingSubscription = null;
  }
  // Future<void> fetchDailyClosingCounts({
  //   required String regionId,
  // })
  // async {
  //   try {
  //
  //     print("🚀 Fetching daily closing counts for region: $regionId");
  //     final now = DateTime.now();
  //     final startTimestamp =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endTimestamp =
  //         "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //
  //     /// 🔥 Fetch all today's data
  //     final snapshot = await FirebaseFirestore.instance
  //         .collection('DAILY_CLOSING')
  //         .where('ADDED_BY_REGION_ID', isEqualTo: regionId)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
  //         .get();
  //
  //     /// 🔄 Reset values
  //     _pendingCount = 0;
  //     _closedCount = 0;
  //
  //     _routePendingCount.clear();
  //     _routeClosedCount.clear();
  //     _executivePendingCount.clear();
  //     _executiveClosedCount.clear();
  //
  //     /// 🔁 Loop documents
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       print("---- DOC ${doc.id} ALL FIELDS ----");
  //       String status = (data['STATUS'] ?? "").toString().trim();
  //
  //       /// ✅ Route ID (safe)
  //       String routeId = (data['ADDED_ROUTE_NUMBER'] ?? "UNKNOWN").toString();
  //
  //       /// ✅ Executive ID (nullable)
  //       String? executiveId = data['ADDED_EXECUTIVE_ID'];
  //
  //       /// 🔍 Debug logs
  //       print("---- DOC ${doc.id} ----");
  //       print("STATUS => $status");
  //       print("ROUTE => $routeId");
  //       print("EXECUTIVE => $executiveId");
  //
  //       /// ✅ Normalize status (important)
  //       String normalizedStatus = status.toLowerCase();
  //
  //       bool isPending = normalizedStatus.contains("pending");
  //       bool isClosed = normalizedStatus.contains("clos");
  //
  //       /// ✅ TOTAL COUNT
  //       if (isPending) {
  //         _pendingCount++;
  //       } else if (isClosed) {
  //         _closedCount++;
  //       }
  //
  //       /// ✅ ROUTE COUNT
  //       if (isPending) {
  //         _routePendingCount[routeId] = (_routePendingCount[routeId] ?? 0) + 1;
  //       } else if (isClosed) {
  //         _routeClosedCount[routeId] = (_routeClosedCount[routeId] ?? 0) + 1;
  //       }
  //
  //       /// ✅ EXECUTIVE COUNT (skip null)
  //       if (executiveId != null && executiveId.toString().isNotEmpty) {
  //         if (isPending) {
  //           _executivePendingCount[executiveId] =
  //               (_executivePendingCount[executiveId] ?? 0) + 1;
  //         } else if (isClosed) {
  //           _executiveClosedCount[executiveId] =
  //               (_executiveClosedCount[executiveId] ?? 0) + 1;
  //         }
  //       } else {
  //         print("⚠️ Missing EXECUTIVE ID in doc: ${doc.id}");
  //       }
  //     }
  //
  //     /// ✅ FINAL LOGS
  //     print("✅ Total Pending: $_pendingCount");
  //     print("✅ Total Closed: $_closedCount");
  //
  //     print("✅ Route Pending: $_routePendingCount");
  //     print("✅ Route Closed: $_routeClosedCount");
  //
  //     print("✅ Executive Pending: $_executivePendingCount");
  //     print("✅ Executive Closed: $_executiveClosedCount");
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ Error fetching daily closing counts: $e");
  //   }
  // }

  Future<void> getStoreManagerApprovalPendingRoute({String? regionId}) async {
    try {
      await stockTransferSubscription?.cancel();
      final String effectiveRegionId =
          regionId ?? currentStaffDetails?.staffRegionId ?? '';

      print(
          "🚀 getStoreManagerApprovalPendingRoute started with regionId: $effectiveRegionId");

      if (effectiveRegionId.isEmpty) {
        print("❌ Error: Region ID is empty");
        return;
      }

      // Set loading state
      _isLoadingRoutes = true;
      notifyListeners();

      // Fetch initial data
      try {
        print("🔍 Starting Firestore query for ROUTES collection...");
        print(
            "🔍 Query: collection('ROUTES').where('REGION_ID', isEqualTo: '$effectiveRegionId')");

        QuerySnapshot initialSnapshot = await db
            .collection('ROUTES')
            .where('REGION_ID', isEqualTo: effectiveRegionId)
            // .timeout(const Duration(seconds: 10))
            .get();

        print(
            "📊 Initial routes snapshot fetched: ${initialSnapshot.docs.length} documents");

        print(
            "🔍 Debug: Processing ${initialSnapshot.docs.length} route documents...");

        storeManagerAprovePendingListRoute = initialSnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;

          // Debug log all available fields
          print("🔍 Route document ${doc.id} fields: ${data.keys.toList()}");
          print("🔍 ROUTE_NO: ${data['ROUTE_NO']}");
          print("🔍 REGION_ID: ${data['REGION_ID']}");
          print("🔍 DAILY_CLOSING: ${data['DAILY_CLOSING']}");

          return StockTransferClass(
            id: doc.id,
            routeId: data['ROUTE_ID'] ?? doc.id,
            routeNumber: data['ROUTE_NO']?.toString() ?? "",
            dailyClosingStatus: data['DAILY_CLOSING'] ?? "",
            regionName: data['REGION_NAME'] ?? "",
            regionId: data['REGION_ID'] ?? "",
            transferType: "",
            transferId: "",
            transferToExecutiveId: "",
            fiveGallonBottle: 0,
            emptyFiveGallonBottle: 0,
            otherProducts: {},
            addedBy: data['ADDED_BY'] ?? "",
            addedByType: "",
            addedDate: (data['ADDED_DATE'] is Timestamp)
                ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
                : data['ADDED_DATE']?.toString() ?? "",
            transferTo: "",
            transferStatus: data['DAILY_CLOSING'] ?? "",
            approvedDate: "",
            approvedBy: "",
            approvedUserType: "",
          );
        }).toList();

        print(
            "✅ Initial routes data processed: ${storeManagerAprovePendingListRoute.length} routes");

        // Set loading state to false
        _isLoadingRoutes = false;
        notifyListeners();
      } on TimeoutException {
        print(
            "❌ Timeout: Firestore query took too long. Trying alternative approach...");
        // Try without timeout and check if collection exists
        try {
          QuerySnapshot testSnapshot =
              await db.collection('ROUTES').limit(1).get();
          print(
              "🔍 ROUTES collection exists and has ${testSnapshot.docs.length} documents");

          if (testSnapshot.docs.isEmpty) {
            print("❌ ROUTES collection is empty");
            return;
          }

          // Try the original query without timeout
          QuerySnapshot retrySnapshot = await db
              .collection('ROUTES')
              .where('REGION_ID', isEqualTo: effectiveRegionId)
              .get();

          print(
              "📊 Retry snapshot fetched: ${retrySnapshot.docs.length} documents");

          storeManagerAprovePendingListRoute = retrySnapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return StockTransferClass(
              id: doc.id,
              routeId: data['ROUTE_ID'] ?? doc.id,
              routeNumber: data['ROUTE_NO']?.toString() ?? "",
              dailyClosingStatus: data['DAILY_CLOSING'] ?? "",
              regionName: data['REGION_NAME'] ?? "",
              regionId: data['REGION_ID'] ?? "",
              transferType: "",
              transferId: "",
              transferToExecutiveId: "",
              fiveGallonBottle: 0,
              emptyFiveGallonBottle: 0,
              otherProducts: {},
              addedBy: data['ADDED_BY'] ?? "",
              addedByType: "",
              addedDate: (data['ADDED_DATE'] is Timestamp)
                  ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
                  : data['ADDED_DATE']?.toString() ?? "",
              transferTo: "",
              transferStatus: data['DAILY_CLOSING'] ?? "",
              approvedDate: "",
              approvedBy: "",
              approvedUserType: "",
            );
          }).toList();

          print(
              "✅ Retry processed: ${storeManagerAprovePendingListRoute.length} routes");

          // Set loading state to false
          _isLoadingRoutes = false;
          notifyListeners();
        } catch (retryError) {
          print("❌ Retry also failed: $retryError");
          _isLoadingRoutes = false;
          notifyListeners();
        }
      } catch (e) {
        print("❌ Error fetching initial routes data: $e");
        print("❌ Error type: ${e.runtimeType}");

        // Set loading state to false on error
        _isLoadingRoutes = false;
        notifyListeners();
      }

      // Then set up real-time listener for updates
      stockTransferSubscription = db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: effectiveRegionId)
          .snapshots()
          .listen((QuerySnapshot snapshot) {
        log("🔄 Routes real-time listener triggered: ${snapshot.docs.length} documents");
        try {
          print(
              "🔍 Debug: Real-time processing ${snapshot.docs.length} route documents...");

          storeManagerAprovePendingListRoute = snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;

            // Debug log all available fields
            print(
                "🔍 Real-time Route document ${doc.id} fields: ${data.keys.toList()}");
            print("🔍 Real-time ROUTE_NO: ${data['ROUTE_NO']}");
            print("🔍 Real-time REGION_ID: ${data['REGION_ID']}");
            print("🔍 Real-time DAILY_CLOSING: ${data['DAILY_CLOSING']}");

            return StockTransferClass(
              id: doc.id,
              routeId: data['ROUTE_ID'] ?? doc.id,
              routeNumber: data['ROUTE_NO']?.toString() ?? "",
              dailyClosingStatus: data['DAILY_CLOSING'] ?? "",
              regionName: data['REGION_NAME'] ?? "",
              regionId: data['REGION_ID'] ?? "",
              transferType: "",
              transferId: "",
              transferToExecutiveId: "",
              fiveGallonBottle: 0,
              emptyFiveGallonBottle: 0,
              otherProducts: {},
              addedBy: data['ADDED_BY'] ?? "",
              addedByType: "",
              addedDate: (data['ADDED_DATE'] is Timestamp)
                  ? (data['ADDED_DATE'] as Timestamp).toDate().toString()
                  : data['ADDED_DATE']?.toString() ?? "",
              transferTo: "",
              transferStatus: data['DAILY_CLOSING'] ?? "",
              approvedDate: "",
              approvedBy: "",
              approvedUserType: "",
            );
          }).toList();

          log("✅ Real-time routes data updated: ${storeManagerAprovePendingListRoute.length} routes");
          notifyListeners();
        } catch (e) {
          print("❌ Error processing real-time routes: $e");
        }
      });
    } catch (e) {
      print("❌ Error in getStoreManagerApprovalPendingRoute: $e");
    }
  }

  List<StockTransferClass> storeManagerAprovePendingListExecutive = [];
  StreamSubscription<QuerySnapshot>? stockTransferSubscriptionExe;
  bool _isLoadingExecutives = false;

  Future<void> getStoreManagerApprovalPendingExecutive(
      {String? regionId}) async {
    try {
      await stockTransferSubscriptionExe?.cancel();
      final effectiveRegionId =
          regionId ?? currentStaffDetails?.staffRegionId ?? '';

      // Set loading state
      _isLoadingExecutives = true;
      notifyListeners();

      stockTransferSubscriptionExe = FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: effectiveRegionId)
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .orderBy('ADDED_TIME', descending: true)
          .where('STATUS', isEqualTo: "ACTIVE")
          .snapshots()
          .listen((QuerySnapshot snapshot) {
        try {
          storeManagerAprovePendingListExecutive = snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return StockTransferClass(
              id: data['id'],
              routeNumber: data['routeNumber'],
              dailyClosingStatus: data['DAILY_CLOSING'] ?? "",
              regionName: data['STAFF_REGION'] ?? "",
              regionId: data['STAFF_REGION_ID'] ?? "",
              transferType: "",
              transferId: "",
              transferToExecutiveId: data['STAFF_ID'] ?? "",
              fiveGallonBottle: 0,
              emptyFiveGallonBottle: 0,
              otherProducts: {},
              addedBy: data['ADDED_BY'] ?? "",
              addedByType: "",
              addedDate: (data['ADDED_TIME'] is Timestamp)
                  ? (data['ADDED_TIME'] as Timestamp).toDate().toString()
                  : data['ADDED_TIME']?.toString() ?? "",
              transferTo: "",
              transferStatus: data['STATUS'] ?? "",
              approvedDate: "",
              approvedBy: "",
              approvedUserType: data['STAFF_JOB_ROLE'] ?? "",
              executiveName: (data['FIRST_NAME'] != null &&
                      data['FIRST_NAME'].toString().trim().isNotEmpty)
                  ? data['FIRST_NAME'].toString().trim()
                  : (data['STAFF_NAME'] ?? ""),
            );
          }).toList();

          // Set loading state to false after first data load
          if (_isLoadingExecutives) {
            _isLoadingExecutives = false;
            notifyListeners();
          }

          notifyListeners();
        } catch (e) {
          print("Error processing executives: $e");
        }
      });
    } catch (e) {
      print("Error fetching executives: $e");
      _isLoadingExecutives = false;
      notifyListeners();
    }
  }

  int routePaginationLimit = 6;
  int routeCurrentPage = 0;
  bool isLoadingMoreRoutes = false;

  int executivePaginationLimit = 6;
  int executiveCurrentPage = 0;
  bool isLoadingMoreExecutives = false;

  void loadMoreRoutes() {
    if (!isLoadingMoreRoutes) {
      isLoadingMoreRoutes = true;
      routeCurrentPage++;
      notifyListeners();

      Future.delayed(const Duration(seconds: 2), () {
        isLoadingMoreRoutes = false;
        notifyListeners();
      });
    }
  }

  void loadMoreExecutives() {
    if (!isLoadingMoreExecutives) {
      isLoadingMoreExecutives = true;
      executiveCurrentPage++;
      notifyListeners();

      Future.delayed(const Duration(seconds: 2), () {
        isLoadingMoreExecutives = false;
        notifyListeners();
      });
    }
  }

  void resetRoutePagination() {
    routeCurrentPage = 0;
    notifyListeners();
  }

  void resetExecutivePagination() {
    executiveCurrentPage = 0;
    notifyListeners();
  }

  List<dynamic> processProducts(List<dynamic> products, bool isUnload) {
    List<dynamic> processedProducts = [];

    for (var product in products) {
      if (product is Map<String, dynamic>) {
        Map<String, dynamic> processedProduct =
            Map<String, dynamic>.from(product);

        int quantity = product['quantity'] ?? 0;

        if (isUnload) {
          quantity = -quantity;
        }

        processedProduct['quantity'] = quantity;

        if (product['productId'] != null) {
          if (product['productId'] is List) {
            var productIdList = product['productId'] as List;
            processedProduct['productId'] =
                productIdList.isNotEmpty ? productIdList[0].toString() : '';
          } else {
            processedProduct['productId'] = product['productId'].toString();
          }
        }

        if (product['productId'] != null) {
          if (product['productId'] is List) {
            var productIdList = product['productId'] as List;
            processedProduct['PRODUCT_ID'] =
                productIdList.isNotEmpty ? productIdList[0].toString() : '';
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

  List<TransferModel> loadedOnlyApprovedList = [];
  List<TransferModel> unloadedOnlyApprovedList = [];
  List<TransferModel> loadedAndUnloadedApprovedList = [];
  bool isLoadingForPending = false;
  bool isLoadingForApproved = false;

  void setPendingLoading(bool value) {
    isLoadingForPending = value;
    notifyListeners();
  }

  void setApprovedLoading(bool value) {
    isLoadingForApproved = value;
    notifyListeners();
  }

  List<TransferModel> couponTransferPendingList = [];
  List<TransferModel> couponTransferApprovedList = [];
  List<TransferModel> couponTransferRejectedList = [];
  // Stock Transfer Search & Filter
  String stockTransferSearchQuery = '';
  TextEditingController stockTransferSearchController = TextEditingController();

  void searchStockTransfer(String query) {
    stockTransferSearchQuery = query.trim().toLowerCase();
    notifyListeners();
  }

  void clearStockTransferSearch() {
    stockTransferSearchQuery = '';
    stockTransferSearchController.clear();
    notifyListeners();
  }

  bool matchesStockTransferSearch(TransferModel transfer) {
    if (stockTransferSearchQuery.isEmpty) return true;
    final query = stockTransferSearchQuery;

    // Route: ROUTE_NUMBER (and transferToRoute)
    final routeNo = transfer.routeNumber?.toLowerCase() ?? '';
    final transferRoute = transfer.transferToRoute?.toLowerCase() ?? '';

    // Executive Name: ADDED_BY_NAME (and executiveName, staffName, addedBy)
    final addedByName = transfer.addedByName?.toLowerCase() ?? '';
    final execName = transfer.executiveName?.toLowerCase() ?? '';
    final staffName = transfer.transferToStaffName?.toLowerCase() ?? '';
    final cashierName = transfer.transferToCashierName?.toLowerCase() ?? '';
    final addedBy = transfer.addedBy?.toLowerCase() ?? '';

    // Executive Type: ADDED_TYPE (and addedByType, type)
    final addedType = transfer.addedType?.toLowerCase() ?? '';
    final addedByType = transfer.addedByType?.toLowerCase() ?? '';
    final type = transfer.type?.toLowerCase() ?? '';

    return routeNo.contains(query) ||
        transferRoute.contains(query) ||
        addedByName.contains(query) ||
        execName.contains(query) ||
        staffName.contains(query) ||
        cashierName.contains(query) ||
        addedBy.contains(query) ||
        addedType.contains(query) ||
        addedByType.contains(query) ||
        type.contains(query);
  }

  List<TransferModel> get filteredLoadedOnlyPendingList =>
      loadedOnlyPendingList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyPendingList =>
      unloadedOnlyPendingList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedList {
    if (stockTransferSearchQuery.isEmpty) return loadedAndUnloadedList;
    final matchingTransferIds = loadedAndUnloadedList
        .where(matchesStockTransferSearch)
        .map((t) => t.transferId)
        .where((id) => id != null && id.isNotEmpty)
        .toSet();
    return loadedAndUnloadedList
        .where((t) => matchingTransferIds.contains(t.transferId))
        .toList();
  }
  List<TransferModel> get filteredCouponTransferPendingList =>
      couponTransferPendingList.where(matchesStockTransferSearch).toList();

  List<TransferModel> get filteredLoadedOnlyApprovedList =>
      loadedOnlyApprovedList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyApprovedList =>
      unloadedOnlyApprovedList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedApprovedList {
    if (stockTransferSearchQuery.isEmpty) return loadedAndUnloadedApprovedList;
    final matchingTransferIds = loadedAndUnloadedApprovedList
        .where(matchesStockTransferSearch)
        .map((t) => t.transferId)
        .where((id) => id != null && id.isNotEmpty)
        .toSet();
    return loadedAndUnloadedApprovedList
        .where((t) => matchingTransferIds.contains(t.transferId))
        .toList();
  }
  List<TransferModel> get filteredCouponTransferApprovedList =>
      couponTransferApprovedList.where(matchesStockTransferSearch).toList();

  List<TransferModel> get filteredLoadedOnlyRejectedList =>
      loadedOnlyRejectedList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredUnloadedOnlyRejectedList =>
      unloadedOnlyRejectedList.where(matchesStockTransferSearch).toList();
  List<TransferModel> get filteredLoadedAndUnloadedRejectedList {
    if (stockTransferSearchQuery.isEmpty) return loadedAndUnloadedRejectedList;
    final matchingTransferIds = loadedAndUnloadedRejectedList
        .where(matchesStockTransferSearch)
        .map((t) => t.transferId)
        .where((id) => id != null && id.isNotEmpty)
        .toSet();
    return loadedAndUnloadedRejectedList
        .where((t) => matchingTransferIds.contains(t.transferId))
        .toList();
  }
  List<TransferModel> get filteredCouponTransferRejectedList =>
      couponTransferRejectedList.where(matchesStockTransferSearch).toList();

  Future<void> getPendingTransfer() async {
    if (isLoadingForPending) return;

    setPendingLoading(true);

    try {
      final regionId = currentStaffDetails?.staffRegionId;

      loadedOnlyPendingList.clear();
      unloadedOnlyPendingList.clear();
      loadedAndUnloadedList.clear();
      couponTransferPendingList.clear();

      final Map<String, TransferModel> loadedItems = {};
      final Map<String, TransferModel> unloadedItems = {};

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final transferQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ADDED_BY_TYPE", whereIn: ["Store Manager", "Store Operator"])
          .orderBy('ADDED_DATE', descending: true)
          .get();

      final couponQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      final results = await Future.wait([transferQuery, couponQuery]);

      final QuerySnapshot transferSnapshot = results[0] as QuerySnapshot;
      final QuerySnapshot couponSnapshot = results[1] as QuerySnapshot;

      for (var doc in transferSnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final transfer = TransferModel.fromJson(data);
          final transferId = transfer.transferId;

          if (transfer.transferType == "LOADED") {
            if (unloadedItems.containsKey(transferId)) {
              loadedAndUnloadedList.add(transfer);
              loadedAndUnloadedList.add(unloadedItems[transferId]!);
              unloadedItems.remove(transferId);
            } else {
              loadedItems[transferId!] = transfer;
            }
          } else if (transfer.transferType == "UNLOADED") {
            if (loadedItems.containsKey(transferId)) {
              loadedAndUnloadedList.add(loadedItems[transferId]!);
              loadedAndUnloadedList.add(transfer);
              loadedItems.remove(transferId);
            } else {
              unloadedItems[transferId!] = transfer;
            }
          }
        } catch (_) {}
      }

      for (var doc in couponSnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final transfer = TransferModel.fromJson(data);
          couponTransferPendingList.add(transfer);
        } catch (_) {}
      }

      loadedOnlyPendingList.addAll(loadedItems.values);
      unloadedOnlyPendingList.addAll(unloadedItems.values);

      notifyListeners();
    } catch (e) {
      print("Error in getPendingTransfer: $e");
    } finally {
      setPendingLoading(false);
    }
  }

  Future<void> getApprovedTransfer() async {
    if (isLoadingForApproved) return;
    setApprovedLoading(true);
    try {
      print("Fetching transfer data...");

      try {
        loadedOnlyApprovedList.clear();
        unloadedOnlyApprovedList.clear();
        loadedAndUnloadedApprovedList.clear();
      } catch (e) {
        print("Error clearing previous data: $e");
        loadedOnlyApprovedList = [];
        unloadedOnlyApprovedList = [];
        loadedAndUnloadedApprovedList = [];
      }

      // Temporary maps to help identify pairs
      Map<String, TransferModel> loadedItems = {};
      Map<String, TransferModel> unloadedItems = {};

      // Get all transfer documents
      try {
        final now = DateTime.now();
        final firstDate =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
        final endDate =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_STATUS", isEqualTo: "Approved")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .where("ADDED_BY_TYPE",
                whereIn: ["Store Manager", "Store Operator"]).get();

        print("Fetched ${snapshot.docs.length} documents from Firebase");

        for (var doc in snapshot.docs) {
          try {
            print("Processing document ID: ${doc.id}");
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

            TransferModel transfer = TransferModel.fromJson(data);

            if (transfer.transferType == "LOADED") {
              if (unloadedItems.containsKey(transfer.transferId)) {
                print(
                    "Found matching UNLOADED item for ${transfer.transferId}");
                loadedAndUnloadedApprovedList.add(transfer);
                loadedAndUnloadedApprovedList
                    .add(unloadedItems[transfer.transferId]!);
                unloadedItems.remove(transfer.transferId);
              } else {
                print("Adding to loadedItems: ${transfer.transferId}");
                loadedItems[transfer.transferId!] = transfer;
              }
            } else if (transfer.transferType == "UNLOADED") {
              if (loadedItems.containsKey(transfer.transferId)) {
                print("Found matching LOADED item for ${transfer.transferId}");
                loadedAndUnloadedApprovedList
                    .add(loadedItems[transfer.transferId]!);
                loadedAndUnloadedApprovedList.add(transfer);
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

        QuerySnapshot couponSnapshotApproved = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Approved")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get();

        couponTransferApprovedList.clear();
        for (var doc in couponSnapshotApproved.docs) {
          try {
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            TransferModel transfer = TransferModel.fromJson(data);
            couponTransferApprovedList.add(transfer);
          } catch (e) {
            print("Error processing coupon transfer: $e");
          }
        }
      } catch (e, stackTrace) {
        print("Error fetching documents from Firebase: $e");
        print("Stack trace: $stackTrace");
        rethrow; // Re-throw to be caught by outer try-catch
      }

      try {
        loadedOnlyApprovedList.addAll(loadedItems.values);
        print("loadedOnlyApprovedList count: ${loadedOnlyApprovedList.length}");

        unloadedOnlyApprovedList.addAll(unloadedItems.values);
        print(
            "unloadedOnlyApprovedList count: ${unloadedOnlyApprovedList.length}");

        print(
            "loadedAndUnloadedApprovedList count: ${loadedAndUnloadedApprovedList.length}");
      } catch (e, stackTrace) {
        print("Error adding items to lists: $e");
        print("Stack trace: $stackTrace");
        rethrow;
      }

      try {
        notifyListeners();
        print("Notified listeners");
      } catch (e, stackTrace) {
        print("Error notifying listeners: $e");
        print("Stack trace: $stackTrace");
        rethrow;
      }
    } catch (e, stackTrace) {
      print("Overall error in fetchTransferData: $e");
      print("Stack trace: $stackTrace");
      // Consider showing an error message to the user
    } finally {
      setApprovedLoading(false);
      print("fetchTransferData function completed");
    }
  }

  List<TransferModel> loadedOnlyRejectedList = [];
  List<TransferModel> unloadedOnlyRejectedList = [];
  List<TransferModel> loadedAndUnloadedRejectedList = [];
  bool isLoadingForRejected = false;

  void setRejectedLoading(bool value) {
    isLoadingForRejected = value;
    notifyListeners();
  }

  Future<void> getRejectedTransfer() async {
    if (isLoadingForRejected) return;
    setRejectedLoading(true);
    try {
      print(
          "Fetching rejected transfer data...${currentStaffDetails?.staffRegionId}");

      try {
        loadedOnlyRejectedList.clear();
        unloadedOnlyRejectedList.clear();
        loadedAndUnloadedRejectedList.clear();
      } catch (e) {
        print("Error clearing previous data: $e");
        loadedOnlyRejectedList = [];
        unloadedOnlyRejectedList = [];
        loadedAndUnloadedRejectedList = [];
      }

      // Temporary maps to help identify LOADED/UNLOADED pairs
      Map<String, TransferModel> loadedItems = {};
      Map<String, TransferModel> unloadedItems = {};

      try {
        final now = DateTime.now();
        final firstDate =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
        final endDate =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_STATUS", isEqualTo: "Rejected")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .where("ADDED_BY_TYPE",
                whereIn: ["Store Manager", "Store Operator"]).get();

        print(
            "Fetched ${snapshot.docs.length} rejected documents from Firebase");

        for (var doc in snapshot.docs) {
          try {
            print("Processing rejected document ID: ${doc.id}");
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            TransferModel transfer = TransferModel.fromJson(data);

            if (transfer.transferType == "LOADED") {
              if (unloadedItems.containsKey(transfer.transferId)) {
                print(
                    "Found matching UNLOADED item for ${transfer.transferId}");
                loadedAndUnloadedRejectedList.add(transfer);
                loadedAndUnloadedRejectedList
                    .add(unloadedItems[transfer.transferId]!);
                unloadedItems.remove(transfer.transferId);
              } else {
                print("Adding to loadedItems: ${transfer.transferId}");
                loadedItems[transfer.transferId!] = transfer;
              }
            } else if (transfer.transferType == "UNLOADED") {
              if (loadedItems.containsKey(transfer.transferId)) {
                print("Found matching LOADED item for ${transfer.transferId}");
                loadedAndUnloadedRejectedList
                    .add(loadedItems[transfer.transferId]!);
                loadedAndUnloadedRejectedList.add(transfer);
                loadedItems.remove(transfer.transferId);
              } else {
                print("Adding to unloadedItems: ${transfer.transferId}");
                unloadedItems[transfer.transferId!] = transfer;
              }
            }
          } catch (e, stackTrace) {
            print("Error processing rejected document ${doc.id}: $e");
            print("Stack trace: $stackTrace");
          }
        }
        QuerySnapshot couponSnapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Rejected")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get();

        couponTransferRejectedList.clear();
        for (var doc in couponSnapshot.docs) {
          try {
            Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
            TransferModel transfer = TransferModel.fromJson(data);
            couponTransferRejectedList.add(transfer);
          } catch (e) {
            print("Error processing coupon transfer: $e");
          }
        }
      } catch (e, stackTrace) {
        print("Error fetching rejected documents from Firebase: $e");
        print("Stack trace: $stackTrace");
        rethrow;
      }

      try {
        loadedOnlyRejectedList.addAll(loadedItems.values);
        print("loadedOnlyRejectedList count: ${loadedOnlyRejectedList.length}");

        unloadedOnlyRejectedList.addAll(unloadedItems.values);
        print(
            "unloadedOnlyRejectedList count: ${unloadedOnlyRejectedList.length}");

        print(
            "loadedAndUnloadedRejectedList count: ${loadedAndUnloadedRejectedList.length}");
      } catch (e, stackTrace) {
        print("Error adding rejected items to lists: $e");
        print("Stack trace: $stackTrace");
        rethrow;
      }

      try {
        notifyListeners();
        print("Rejected transfer listeners notified");
      } catch (e, stackTrace) {
        print("Error notifying listeners for rejected transfers: $e");
        print("Stack trace: $stackTrace");
        rethrow;
      }
    } catch (e, stackTrace) {
      print("Overall error in getRejectedTransfer: $e");
      print("Stack trace: $stackTrace");
    } finally {
      setRejectedLoading(false);
      print("getRejectedTransfer function completed");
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

  void clearSelectedDateTable(String from) {
    if (from == "route") {
      _selectedDate = null;
      DateTime today = DateTime.now();
      getDeliveryOrder(today, today);
    } else if (from == "product") {
      _selectedDate = null;
      DateTime today = DateTime.now();
      getProductsReport(today, today);
    }

    notifyListeners();
  }

  void clearSelectedDateTablePro() {
    _selectedDate = null;
    notifyListeners();
  }

  void applyDateReportFilters() {
    print(
        "Applying filters: selectedDate=$selectedDate, selectedForStock=$selectedForStock");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock (date is already filtered by getDeliveryOrder)
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute =
          selectedForStock.isEmpty || order.route == selectedForStock;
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
      int cancelAgreementsSum = 0,
          lostAgreementsSum = 0,
          missingSum = 0,
          excessSum = 0;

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
    print(
        "Applying route filters: selectedForStock=$selectedForStock, selectedDate=$selectedDate");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock and selectedDate
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute =
          selectedForStock.isEmpty || order.route == selectedForStock;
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
      int cancelAgreementsSum = 0,
          lostAgreementsSum = 0,
          missingSum = 0,
          excessSum = 0;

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

  /// delivery report funtions.........

  List<Map<String, dynamic>> routeDataList = [];
  List<Map<String, dynamic>> productDataList = [];
  List<String> productNames = [];
  Map<String, dynamic>? totalRowData;
  Map<String, dynamic>? productTotalRow;
  DocumentSnapshot? lastRouteDocument;
  bool isLoadingTable = false;
  bool hasMoreRoutes = true;
  bool isLoadingMore = false;
  DateTime? fromDateDelivery;
  DateTime? toDateDelivery;
  DateTime? fromDateProducts;
  DateTime? toDateProducts;

  int currentDeliveryReportPage = 1;
  int totalDeliveryReportRoutesCount = 0;
  int deliveryReportLimit = 10;

  int currentProductsReportPage = 1;
  int totalProductsReportRoutesCount = 0;
  int productsReportLimit = 10;

  Future<void> getDeliveryOrder(DateTime fromDate, DateTime toDate, {int page = 1, int? limit}) async {
    isLoadingTable = true;
    lastRouteDocument = null;
    currentDeliveryReportPage = page;
    if (limit != null) {
      deliveryReportLimit = limit;
    }
    final int effectiveLimit = limit ?? deliveryReportLimit;
    hasMoreRoutes = true;
    fromDateDelivery = fromDate;
    toDateDelivery = toDate;
    notifyListeners();

    try {
      routeDataList.clear();
      totalRowData = null;

      if (currentStaffDetails?.staffRegionId == null) {
        debugPrint("No staff region found. Aborting fetch.");
        isLoadingTable = false;
        notifyListeners();
        return;
      }

      final regionId = currentStaffDetails!.staffRegionId;
      final fromStr =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      final toStr =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";

      // Uses backendUrl from lib/utils/api_urls.dart (defaults to local or cloud based on configuration)
      const String nodeBackendBaseUrl = backendUrl;

      String queryParams = "regionId=$regionId&fromDate=$fromStr&toDate=$toStr&page=$page&limit=$effectiveLimit";
      if (selectedForStock.isNotEmpty) {
        queryParams += "&selectedRoute=${Uri.encodeComponent(selectedForStock)}";
      }
      if (selectedSalesExecutiveIds.isNotEmpty) {
        queryParams += "&executiveIds=${selectedSalesExecutiveIds.join(',')}";
      }

      final url = Uri.parse("$nodeBackendBaseUrl/api/delivery-order-report/data?$queryParams");
      debugPrint("🚀 Fetching Delivery Order Report Page $page with limit $effectiveLimit from backend: $url");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded['success'] == true || decoded['routeDataList'] != null) {
          routeDataList = List<Map<String, dynamic>>.from(decoded['routeDataList'] ?? []);
          totalRowData = Map<String, dynamic>.from(decoded['totalRowData'] ?? {});
          hasMoreRoutes = decoded['hasMore'] ?? false;

          int totalFromBackend = 0;
          if (decoded['totalRoutes'] != null) {
            totalFromBackend = (decoded['totalRoutes'] as num).toInt();
          } else if (decoded['totalCount'] != null) {
            totalFromBackend = (decoded['totalCount'] as num).toInt();
          } else if (decoded['totalDocCount'] != null) {
            totalFromBackend = (decoded['totalDocCount'] as num).toInt();
          } else if (decoded['total'] != null) {
            totalFromBackend = (decoded['total'] as num).toInt();
          }

          if (totalFromBackend > 0) {
            totalDeliveryReportRoutesCount = totalFromBackend;
          } else {
            if (hasMoreRoutes) {
              totalDeliveryReportRoutesCount = (page * effectiveLimit) + 1;
            } else {
              totalDeliveryReportRoutesCount = (page - 1) * effectiveLimit + routeDataList.length;
            }
          }
          debugPrint("✅ Report page $page loaded. Loaded routes: ${routeDataList.length}, totalCount: $totalDeliveryReportRoutesCount, hasMore: $hasMoreRoutes");
        }
      } else {
        debugPrint("❌ Backend API Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      debugPrint("❌ Error fetching delivery order report from backend: $e");
    } finally {
      isLoadingTable = false;
      notifyListeners();
    }
  }

  Future<void> fetchDeliveryOrderAtPage(int page, {int? limit}) async {
    final fromDate = fromDateDelivery ?? DateTime.now();
    final toDate = toDateDelivery ?? DateTime.now();
    await getDeliveryOrder(fromDate, toDate, page: page, limit: limit ?? deliveryReportLimit);
  }

  Future<void> fetchProductsReportAtPage(int page, {int? limit}) async {
    final fromDate = fromDateProducts ?? DateTime.now();
    final toDate = toDateProducts ?? DateTime.now();
    await getProductsReport(fromDate, toDate, page: page, limit: limit ?? productsReportLimit);
  }

  Map<String, dynamic>? exportTotalRowData;
  List<Map<String, dynamic>> exportRouteDataList = [];
  bool isLoadingExport = false;
  Future<void> getDeliveryOrderForExport(
      DateTime fromDate, DateTime toDate) async {
    isLoadingExport = true;

    notifyListeners();

    try {
      debugPrint(
          "Fetching data for region: ${currentStaffDetails!.staffRegionId}, date: $selectedDate");
      exportRouteDataList.clear();
      exportTotalRowData = null;

      if (currentStaffDetails?.staffRegionId == null) {
        debugPrint("No staff region found. Aborting fetch.");
        isLoadingExport = false;
        notifyListeners();
        return;
      }

      final regionId = currentStaffDetails!.staffRegionId;
      final firstDate =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
      Query routesQuery = FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId);

      if (selectedForStock.isNotEmpty) {
        routesQuery =
            routesQuery.where('ROUTE_NO', isEqualTo: selectedForStock);
      }

      // Fetch all data in parallel
      final futures = await Future.wait([
        // [0] Routes
        routesQuery.get(),

        // [1] Balance from STOCKS (actually STOCK_TRANSFER UNLOADED)
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [2] Load & Empty from STOCK_TRANSFER (LOADED)
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [3] Damage
        FirebaseFirestore.instance
            .collection('MARK_DAMAGE')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [4] Sales (BILLS)
        FirebaseFirestore.instance
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('STATUS', isEqualTo: 'COMPLETED')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [5] Shortage
        FirebaseFirestore.instance
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TYPE', isEqualTo: 'Shortage')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [6] Excess
        FirebaseFirestore.instance
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TYPE', isEqualTo: 'Excess')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [7] Agreements
        FirebaseFirestore.instance
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [8] Empty Unloaded from STOCK_TRANSFER
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ]);

      // Cast snapshots once
      final routesSnapshot = futures[0];
      final stocksSnapshot = futures[1];
      final loadedSnapshot = futures[2];
      final damageSnapshot = futures[3];
      final billsSnapshot = futures[4];
      final shortageSnapshot = futures[5];
      final excessSnapshot = futures[6];
      final agreementsSnapshot = futures[7];
      final unloadedSnapshot = futures[8];

      // Initialize route data map
      final routeDataMap = <String, Map<String, dynamic>>{};
      final routeIdToNumber = <String, String>{};

      for (final doc in routesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['ROUTE_NO']?.toString() ?? '';

        if (routeNumber.isEmpty) continue;

        final routeId = doc.id;
        routeIdToNumber[routeId] = routeNumber;

        routeDataMap[routeNumber] = {
          'routeId': routeId,
          'routeName': routeNumber,
          'totalLoad': 0,
          'balance': 0,
          'damage': 0,
          'totalSales': 0,
          'totalSalesAmount': 0.0,
          'depositCount': 0.0,
          'depositAmount': 0.0,
          'depositReturnCount': 0,
          'depositReturnAmount': 0.0,
          'empty': 0,
          'emptyUnloaded': 0,
          'newAgreements': 0,
          'extraAgreements': 0,
          'returnAgreements': 0,
          'cancelAgreements': 0,
          'lostAgreements': 0,
          'missing': 0,
          'excess': 0,
        };
      }

      // Initialize totals
      var totalBalance = 0;
      var totalLoadSum = 0;
      var totalEmpty = 0;
      var damageSum = 0;
      var totalSalesSum = 0;
      var totalSalesAmountSum = 0.0;
      var totalDepositCountSum = 0.0;
      var totalDepositAmountSum = 0.0;
      var depositReturnCountSum = 0;
      var depositReturnAmountSum = 0.0;
      var missingSum = 0;
      var excessSum = 0;
      var newAgreementsSum = 0;
      var extraAgreementsSum = 0;
      var returnAgreementsSum = 0;
      var cancelAgreementsSum = 0;
      var lostAgreementsSum = 0;
      var emptyUnloadedSum = 0;

      // Process STOCKS - Balance
      for (final doc in stocksSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ?? '';
        final balance =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;

        totalBalance += balance;

        if (routeNumber.isNotEmpty && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['balance'] =
              (routeDataMap[routeNumber]!['balance'] as int) + balance;
        }
      }

      // Process STOCK_TRANSFER - Loaded (with filtering)
      final List<Map<String, dynamic>> loadedDocsList = [];
      for (final doc in loadedSnapshot.docs) {
        final data =
            Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
        data['_docId'] = doc.id;
        data['_filledBottles'] =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        data['_emptyBottles'] =
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        loadedDocsList.add(data);
      }

      // Apply deductions based on ROUTE_ID array and Sales Executive transfers
      for (final docA in loadedDocsList) {
        if ((docA['TRANSFER_STATUS']?.toString().trim() ?? '') != 'Approved') {
          continue;
        }
        final deductQty =
            (docA['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        if (deductQty <= 0) continue;

        // 1. Route case: if fetched document has value in the array ROUTE_ID
        final routeIdRaw = docA['ROUTE_ID'];
        if (routeIdRaw is List && routeIdRaw.isNotEmpty) {
          final routeIds = routeIdRaw
              .map((id) => id?.toString().trim() ?? '')
              .where((id) => id.isNotEmpty)
              .toList();
          if (routeIds.isNotEmpty) {
            for (final docB in loadedDocsList) {
              if (docB['_docId'] == docA['_docId']) continue;
              if ((docB['TRANSFER_STATUS']?.toString().trim() ?? '') !=
                  'Approved') {
                continue;
              }
              final transferToRouteId =
                  docB['TRANSFER_TO_ROUTE_ID']?.toString().trim() ?? '';
              if (transferToRouteId.isNotEmpty &&
                  routeIds.contains(transferToRouteId)) {
                docB['_filledBottles'] =
                    (docB['_filledBottles'] as int) - deductQty;
                break;
              }
            }
          }
        }

        // 2. Executive case: if ADDED_BY_TYPE equal to "Sales Executive"
        if ((docA['ADDED_BY_TYPE']?.toString().trim() ?? '') ==
            'Sales Executive') {
          final addedBy = docA['ADDED_BY']?.toString().trim() ?? '';
          if (addedBy.isNotEmpty) {
            for (final docB in loadedDocsList) {
              if (docB['_docId'] == docA['_docId']) continue;
              if ((docB['TRANSFER_STATUS']?.toString().trim() ?? '') !=
                  'Approved') {
                continue;
              }
              final transferToExecId =
                  docB['TRANSFER_TO_EXECUTIVE_ID']?.toString().trim() ?? '';
              if (transferToExecId.isNotEmpty && transferToExecId == addedBy) {
                docB['_filledBottles'] =
                    (docB['_filledBottles'] as int) - deductQty;
                break;
              }
            }
          }
        }
      }

      for (final data in loadedDocsList) {
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final loadCount = (data['_filledBottles'] as num?)?.toInt() ?? 0;
        final emptyCount = (data['_emptyBottles'] as num?)?.toInt() ?? 0;

        totalLoadSum += loadCount;
        totalEmpty += emptyCount;

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString();
        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['totalLoad'] += loadCount;
          routeDataMap[routeNumber]!['empty'] += emptyCount;
        }
      }

      // Process MARK_DAMAGE (with filtering)
      for (final doc in damageSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final damage =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        final damageEmpty =
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        final totalDamage = damage + damageEmpty;
        damageSum += totalDamage;

        String? routeNumber;
        final routeNumberField = data['ROUTE_NUMBER'];
        if (routeNumberField is List && routeNumberField.isNotEmpty) {
          routeNumber = routeNumberField[0].toString();
        }

        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['damage'] += totalDamage;
        }
      }

      // Process BILLS - Sales (with filtering)
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final int filled =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        final int couponCount = (data["COUPON_COUNT"] as num?)?.toInt() ?? 0;
        final int foc = (data['FOC_BOTTLES'] as num?)?.toInt() ?? 0;
        final int mfoc = (data['M_FOC_BOTTLES'] as num?)?.toInt() ?? 0;
        final double waterPrice =
            (data["CUSTOMER_PRICE"] as num?)?.toDouble() ?? 0.0;
        final int netFilled = filled - couponCount;

        double waterAmount = netFilled * waterPrice;

        int totalQty = netFilled + foc + mfoc;

        double couponAmount = 0.0;
        int couponRedeemedQty = 0;

        if (data["PAYMENT_TYPE"] != null &&
            (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
          final List<dynamic> couponDetailsList =
              (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is Map<String, dynamic>) {
              final int redeemedCount =
                  (couponEntry["redeemed_count"] ?? 0) as int;
              final double entryAmount =
                  (couponEntry["total_amount"] ?? 0).toDouble();

              couponRedeemedQty += redeemedCount;
              couponAmount += entryAmount;
            }
          }
        }

        // Add coupon qty into total
        totalQty += couponRedeemedQty;

        // Add coupon amount into total amount
        double totalWaterAmount = waterAmount + couponAmount;

        totalSalesSum += totalQty;
        totalSalesAmountSum += totalWaterAmount;

        final routeNumber = data['ROUTE_NUMBER']?.toString();

        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['totalSales'] += totalQty;
          routeDataMap[routeNumber]!['totalSalesAmount'] += totalWaterAmount;
        }

        // Process deposits
        final bottleData = data["FIVE_GALLON_BOTTLE"];
        if (bottleData is Map) {
          final agreementType = data["AGREEMENT_TYPE"]?.toString() ?? "";

          if (agreementType == "NEW" || agreementType == "EXTRA") {
            final deposit = (bottleData["DEPOSIT"] as num?)?.toDouble() ?? 0.0;
            final depositPrice =
                (bottleData["DEPOSIT_PRICE"] as num?)?.toDouble() ?? 0.0;
            final depositAmount = deposit * depositPrice;

            totalDepositCountSum += deposit;
            totalDepositAmountSum += depositAmount;

            if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
              routeDataMap[routeNumber]!['depositCount'] += deposit;
              routeDataMap[routeNumber]!['depositAmount'] += depositAmount;
            }
          }
        }
      }

      // Process SHORTAGE_OR_EXCESS - Shortage (with filtering)
      for (final doc in shortageSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final missing =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        missingSum += missing;

        String? routeNumber;
        final routeNumberField = data['ROUTE_NUMBER'];
        if (routeNumberField is List && routeNumberField.isNotEmpty) {
          routeNumber = routeNumberField[0].toString();
        }

        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['missing'] += missing;
        }
      }

      // Process SHORTAGE_OR_EXCESS - Excess (with filtering)
      for (final doc in excessSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final excess =
            (data['FILLED_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        excessSum += excess;

        String? routeNumber;
        final routeNumberField = data['ROUTE_NUMBER'];
        if (routeNumberField is List && routeNumberField.isNotEmpty) {
          routeNumber = routeNumberField[0].toString();
        }

        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['excess'] += excess;
        }
      }

      // Process SERVICE_AGREEMENTS (with filtering)
      for (final doc in agreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber = data['ROUTE_NUMBER']?.toString() ?? '';
        final agreementType = data['AGREEMENT_TYPE']?.toString() ?? '';

        var bottles = 0;
        final bottleData = data['FIVE_GALLON_BOTTLE'];
        if (bottleData is Map) {
          bottles = (bottleData['TOTAL_COUNT'] as num?)?.toInt() ?? 0;
        }

        final returnAmount =
            -((data['TOTAL_PRICE'] as num?)?.toDouble() ?? 0.0);

        // Update totals
        switch (agreementType) {
          case 'NEW':
            newAgreementsSum += bottles;
            break;
          case 'EXTRA':
            extraAgreementsSum += bottles;
            break;
          case 'RETURN':
            var facilityBottles = 0;
            var depositReturnCount = 0;
            var depositReturnAmount = 0.0;

            if (bottleData is Map) {
              facilityBottles = (bottleData['FACILITY'] as num?)?.toInt() ?? 0;

              final deposit =
                  (bottleData['DEPOSIT'] as num?)?.toDouble() ?? 0.0;
              final depositPrice =
                  (bottleData['DEPOSIT_PRICE'] as num?)?.toDouble() ?? 0.0;

              depositReturnCount = deposit.toInt();
              depositReturnAmount = deposit * depositPrice;
            }

            returnAgreementsSum += facilityBottles;
            depositReturnCountSum += depositReturnCount;
            depositReturnAmountSum += depositReturnAmount;
            break;
          case 'CANCEL':
            cancelAgreementsSum += bottles;
            depositReturnCountSum += bottles;
            depositReturnAmountSum += returnAmount;
            break;
          case 'LOST':
            lostAgreementsSum += bottles;
            break;
        }

        // Update route-specific data
        if (routeNumber.isNotEmpty && routeDataMap.containsKey(routeNumber)) {
          switch (agreementType) {
            case 'NEW':
              routeDataMap[routeNumber]!['newAgreements'] += bottles;
              break;
            case 'EXTRA':
              routeDataMap[routeNumber]!['extraAgreements'] += bottles;
              break;
            case 'RETURN':
              var facilityBottles = 0;
              var depositReturnCount = 0;
              var depositReturnAmount = 0.0;

              if (bottleData is Map) {
                facilityBottles =
                    (bottleData['FACILITY'] as num?)?.toInt() ?? 0;

                final deposit =
                    (bottleData['DEPOSIT'] as num?)?.toDouble() ?? 0.0;
                final depositPrice =
                    (bottleData['DEPOSIT_PRICE'] as num?)?.toDouble() ?? 0.0;

                depositReturnCount = deposit.toInt();
                depositReturnAmount = deposit * depositPrice;
              }

              routeDataMap[routeNumber]!['returnAgreements'] += facilityBottles;
              routeDataMap[routeNumber]!['depositReturnCount'] +=
                  depositReturnCount;
              routeDataMap[routeNumber]!['depositReturnAmount'] +=
                  depositReturnAmount;
              break;
            case 'CANCEL':
              routeDataMap[routeNumber]!['cancelAgreements'] += bottles;
              routeDataMap[routeNumber]!['depositReturnCount'] += bottles;
              routeDataMap[routeNumber]!['depositReturnAmount'] += returnAmount;
              break;
            case 'LOST':
              routeDataMap[routeNumber]!['lostAgreements'] += bottles;
              break;
          }
        }
      }

      // Process STOCK_TRANSFER - Unloaded (with filtering)
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }
        // Filter by admin type
        final adminType = data['ADDED_ADMIN_TYPE']?.toString();
        if (adminType == 'SALESMAN') continue;

        final emptyCount =
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as num?)?.toInt() ?? 0;
        emptyUnloadedSum += emptyCount;

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString();
        if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
          routeDataMap[routeNumber]!['emptyUnloaded'] += emptyCount;
        }
      }

      // Convert to list and set totals
      exportRouteDataList = routeDataMap.values.toList();

      exportTotalRowData = {
        'routeName': 'Total',
        'totalLoad': totalLoadSum,
        'balance': totalBalance,
        'damage': damageSum,
        'totalSales': totalSalesSum,
        'totalSalesAmount': totalSalesAmountSum,
        'depositCount': totalDepositCountSum,
        'depositAmount': totalDepositAmountSum,
        'depositReturnCount': depositReturnCountSum,
        'depositReturnAmount': depositReturnAmountSum,
        'empty': totalEmpty,
        'emptyUnloaded': emptyUnloadedSum,
        'newAgreements': newAgreementsSum,
        'extraAgreements': extraAgreementsSum,
        'returnAgreements': returnAgreementsSum,
        'cancelAgreements': cancelAgreementsSum,
        'lostAgreements': lostAgreementsSum,
        'missing': missingSum,
        'excess': excessSum,
      };

      debugPrint(
          "Processing complete. Export Routes: ${exportRouteDataList.length}");

      isLoadingExport = false;
      notifyListeners();
    } catch (e) {
      print("Error in getDeliveryOrderForExport: $e");
      isLoadingExport = false;
      notifyListeners();
    }
  }

  List<String> selectedProductFilters = [];

  void updateSelectedProductFilters(List<String> selected) {
    selectedProductFilters = selected;
    notifyListeners();
  }

  void clearProductFilters() {
    selectedProductFilters = [];
    notifyListeners();
  }

  Future<void> getProductsReport(
    DateTime fromDate,
    DateTime toDate, {
    int page = 1,
    int? limit,
  }) async {
    isLoadingTable = true;
    lastRouteDocument = null;
    currentProductsReportPage = page;
    if (limit != null) {
      productsReportLimit = limit;
    }
    final int effectiveLimit = limit ?? productsReportLimit;
    hasMoreRoutes = true;
    fromDateProducts = fromDate;
    toDateProducts = toDate;
    notifyListeners();

    try {
      print(
          "Fetching products report for region: ${currentStaffDetails!.staffRegionId}, date: $selectedDate, page: $page");
      productDataList.clear();
      productTotalRow = null;
      productNames.clear();

      if (currentStaffDetails?.staffRegionId == null) {
        print("No staff region found. Aborting fetch.");
        isLoadingTable = false;
        notifyListeners();
        return;
      }

      final regionId = currentStaffDetails!.staffRegionId;
      final startOfDay =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";

      Query routesQuery = FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .orderBy('ROUTE_NO');

      List<QueryDocumentSnapshot> pageRouteDocs = [];

      if (selectedForStock.isNotEmpty) {
        // IF FILTERED → NO PAGINATION
        final filteredRoutesSnap =
            await routesQuery.where('ROUTE_NO', isEqualTo: selectedForStock).get();
        pageRouteDocs = filteredRoutesSnap.docs;
        totalProductsReportRoutesCount = pageRouteDocs.length;
        hasMoreRoutes = false;
      } else {
        final allRoutesSnap = await routesQuery.get();
        totalProductsReportRoutesCount = allRoutesSnap.docs.length;
        int startIndex = (page - 1) * effectiveLimit;
        if (startIndex < allRoutesSnap.docs.length) {
          int endIndex = startIndex + effectiveLimit;
          if (endIndex > allRoutesSnap.docs.length) {
            endIndex = allRoutesSnap.docs.length;
          }
          pageRouteDocs = allRoutesSnap.docs.sublist(startIndex, endIndex);
        }
        hasMoreRoutes = (startIndex + effectiveLimit) < allRoutesSnap.docs.length;
      }

      if (pageRouteDocs.isNotEmpty) {
        lastRouteDocument = pageRouteDocs.last;
      }

      // Fetch all data in parallel
      final futures = await Future.wait([
        // [0] STOCK_TRANSFER - Loaded
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [1] SERVICE_AGREEMENTS (RETURN)
        FirebaseFirestore.instance
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('AGREEMENT_TYPE', isEqualTo: 'RETURN')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [2] BILLS
        FirebaseFirestore.instance
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [3] STOCK_TRANSFER - Unloaded (Pet Bottles Return)
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),
      ]);

      // Cast snapshots once
      final loadedSnapshot = futures[0];
      final returnAgreementsSnapshot = futures[1];
      final billsSnapshot = futures[2];
      final unloadedSnapshot = futures[3];

      // Collect unique product names
      final uniqueProducts = <String>{};

      // From loaded transfers (with filtering)
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }
        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (final product in otherProducts) {
            final category = product['productCategory']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others' ||
                category == 'Pet Bottles') {
              final productName = product['productName']?.toString() ?? '';
              if (productName.isNotEmpty) {
                uniqueProducts.add(productName);
              }
            }
          }
        }
      }

      // From unloaded transfers (Pet Bottles)
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ??
              data['TRANSFER_TO_EXECUTIVE_ID']?.toString() ??
              data['ADDED_BY']?.toString() ??
              '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        void extractPetBottles(dynamic list) {
          if (list is List) {
            for (final product in list) {
              if (product is Map) {
                final category = product['productCategory']?.toString() ?? '';
                if (category == 'Pet Bottles') {
                  final productName = product['productName']?.toString() ?? '';
                  if (productName.isNotEmpty) {
                    uniqueProducts.add(productName);
                  }
                }
              }
            }
          }
        }

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          extractPetBottles(otherProducts);
        } else if (otherProducts is Map && otherProducts.containsKey('UNLOADED')) {
          extractPetBottles(otherProducts['UNLOADED']);
        }
      }

      // From SERVICE_AGREEMENTS returns — PRODUCTS is a Map
      for (final doc in returnAgreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final agreementType =
                productEntry['AGREEMENT_TYPE']?.toString() ?? '';
            if (agreementType != 'RETURN') continue;

            final category = productEntry['CATEGORY']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others') {
              final productName = productEntry['NAME']?.toString() ?? '';
              if (productName.isNotEmpty) {
                uniqueProducts.add(productName);
              }
            }
          }
        }
      }

      // From bills (with filtering)
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }
        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final name = productEntry['NAME']?.toString() ?? '';
            if (name.isNotEmpty) {
              uniqueProducts.add(name);
            }
          }
        }
      }

      // Sort product names
      productNames = uniqueProducts.toList()..sort();

      // Initialize route data map
      final routeDataMap = <String, Map<String, dynamic>>{};

      for (final doc in pageRouteDocs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['ROUTE_NO']?.toString() ?? '';

        if (routeNumber.isEmpty) continue;

        routeDataMap[routeNumber] = {
          'routeName': routeNumber,
          ...{for (var p in productNames) 'issued_$p': 0},
          ...{for (var p in productNames) 'return_$p': 0},
          ...Map.fromIterable(
            productNames,
            key: (p) => 'sales_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'facility_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'amount_$p',
            value: (p) => 0.0,
          ),
        };
      }

      // Process loaded transfers (with filtering)
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }
        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString();
        if (routeNumber == null || !routeDataMap.containsKey(routeNumber))
          continue;

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (final product in otherProducts) {
            final category = product['productCategory']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others' ||
                category == 'Pet Bottles') {
              final productName = product['productName']?.toString() ?? '';
              final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

              if (productName.isNotEmpty) {
                final key = 'issued_$productName';
                routeDataMap[routeNumber]![key] =
                    (routeDataMap[routeNumber]![key] as int? ?? 0) + quantity;
              }
            }
          }
        }
      }

      // Process unloaded transfers for Pet Bottles returns (with filtering)
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ??
              data['TRANSFER_TO_EXECUTIVE_ID']?.toString() ??
              data['ADDED_BY']?.toString() ??
              '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ??
            (data['ROUTE_NUMBER'] is List && (data['ROUTE_NUMBER'] as List).isNotEmpty
                ? (data['ROUTE_NUMBER'] as List).first.toString()
                : data['ROUTE_NUMBER']?.toString());
        if (routeNumber == null || !routeDataMap.containsKey(routeNumber)) {
          continue;
        }

        void addPetBottleReturns(dynamic list) {
          if (list is List) {
            for (final product in list) {
              if (product is Map) {
                final category = product['productCategory']?.toString() ?? '';
                if (category == 'Pet Bottles') {
                  final productName = product['productName']?.toString() ?? '';
                  final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

                  if (productName.isNotEmpty &&
                      productNames.contains(productName)) {
                    final key = 'return_$productName';
                    routeDataMap[routeNumber]![key] =
                        (routeDataMap[routeNumber]![key] as int? ?? 0) + quantity;
                  }
                }
              }
            }
          }
        }

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          addPetBottleReturns(otherProducts);
        } else if (otherProducts is Map && otherProducts.containsKey('UNLOADED')) {
          addPetBottleReturns(otherProducts['UNLOADED']);
        }
      }

      // Process SERVICE_AGREEMENTS returns — PRODUCTS is a Map, ROUTE_NUMBER at root
      for (final doc in returnAgreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber =
            data['ROUTE_NUMBER']?.toString(); // root-level field
        if (routeNumber == null || !routeDataMap.containsKey(routeNumber))
          continue;

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final agreementType =
                productEntry['AGREEMENT_TYPE']?.toString() ?? '';
            if (agreementType != 'RETURN') continue;

            final category = productEntry['CATEGORY']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others') {
              final productName = productEntry['NAME']?.toString() ?? '';
              final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;

              if (productName.isNotEmpty &&
                  productNames.contains(productName)) {
                final key = 'return_$productName';
                routeDataMap[routeNumber]![key] =
                    (routeDataMap[routeNumber]![key] as int? ?? 0) + quantity;
              }
            }
          }
        }
      }

      // Process bills (with filtering)
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }
        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final routeNumber = data['ROUTE_NUMBER']?.toString();
        if (routeNumber == null || !routeDataMap.containsKey(routeNumber))
          continue;

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final plan = productEntry['PLAN']?.toString() ?? '';
            final name = productEntry['NAME']?.toString() ?? '';
            final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;
            final amount = (productEntry['PRODUCT_VAT_AMOUNT_TOTAL'] as num?)
                    ?.toDouble() ??
                0.0;
            final int foc = (productEntry['FOC_QUANTITY'] ?? 0).toInt();
            if (name.isEmpty || !productNames.contains(name)) continue;

            if (plan == "Sale") {
              routeDataMap[routeNumber]!['sales_$name'] =
                  (routeDataMap[routeNumber]!['sales_$name'] as int? ?? 0) +
                      quantity;
              routeDataMap[routeNumber]!['amount_$name'] =
                  (routeDataMap[routeNumber]!['amount_$name'] as double? ??
                          0.0) +
                      amount;
              routeDataMap[routeNumber]!['facility_$name'] =
                  (routeDataMap[routeNumber]!['facility_$name'] as int? ?? 0) +
                      foc;
            } else if (plan == "Facility") {
              routeDataMap[routeNumber]!['facility_$name'] =
                  (routeDataMap[routeNumber]!['facility_$name'] as int? ?? 0) +
                      (quantity + foc);
            }

            ///
            else {
              //  Any other plan → treat like normal + FOC to facility
              routeDataMap[routeNumber]!['sales_$name'] =
                  (routeDataMap[routeNumber]!['sales_$name'] as int? ?? 0) +
                      quantity;

              routeDataMap[routeNumber]!['facility_$name'] =
                  (routeDataMap[routeNumber]!['facility_$name'] as int? ?? 0) +
                      foc;

              routeDataMap[routeNumber]!['amount_$name'] =
                  (routeDataMap[routeNumber]!['amount_$name'] as double? ??
                          0.0) +
                      amount;
            }
          }
        }
      }

      // Calculate totals
      final totals = <String, dynamic>{'routeName': 'Total'};

      for (final product in productNames) {
        var issuedTotal = 0;
        var returnTotal = 0;
        var salesTotal = 0;
        var facilityTotal = 0;
        var amountTotal = 0.0;

        for (final routeData in routeDataMap.values) {
          issuedTotal += routeData['issued_$product'] as int? ?? 0;
          returnTotal += routeData['return_$product'] as int? ?? 0;
          salesTotal += routeData['sales_$product'] as int? ?? 0;
          facilityTotal += routeData['facility_$product'] as int? ?? 0;
          amountTotal +=
              (routeData['amount_$product'] as num?)?.toDouble() ?? 0.0;
        }

        totals['issued_$product'] = issuedTotal;
        totals['return_$product'] = returnTotal;
        totals['sales_$product'] = salesTotal;
        totals['facility_$product'] = facilityTotal;
        totals['amount_$product'] = amountTotal;
      }

      productDataList = routeDataMap.values.toList();
      productTotalRow = totals;

      print(
          "Products report fetched. Routes: ${productDataList.length}, Products: ${productNames.length}");

      isLoadingTable = false;
      notifyListeners();
    } catch (e) {
      print("Error in getProductsReport: $e");
      isLoadingTable = false;
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> exportProductDataList = [];
  List<Map<String, dynamic>> exportExecutiveProductDataList = [];
  Map<String, dynamic>? exportProductTotalRow;
  bool isLoadingExcel = false;
  Future<void> getProductsReportForExport(
    DateTime fromDate,
    DateTime toDate,
  ) async {
    isLoadingExcel = true;

    notifyListeners();

    try {
      print(
          "Fetching products report for region: ${currentStaffDetails!.staffRegionId}, date: $selectedDate");
      exportProductDataList.clear();
      exportExecutiveProductDataList.clear();
      exportProductTotalRow = null;

      if (currentStaffDetails?.staffRegionId == null) {
        print("No staff region found. Aborting fetch.");
        isLoadingExcel = false;
        notifyListeners();
        return;
      }

      if (salesExecutiveIds.isEmpty) {
        await fetchSalesExecutives();
      }

      final regionId = currentStaffDetails!.staffRegionId;
      final startOfDay =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
      Query routesQuery = FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .orderBy('ROUTE_NO');

      // Fetch all data in parallel
      final futures = await Future.wait([
        // [0] Routes
        routesQuery.get(),

        // [1] STOCK_TRANSFER - Loaded
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [2] SERVICE_AGREEMENTS - RETURN
        FirebaseFirestore.instance
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('AGREEMENT_TYPE', isEqualTo: 'RETURN')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [3] BILLS
        FirebaseFirestore.instance
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),

        // [4] STOCK_TRANSFER - Unloaded (Pet Bottles Return)
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),
      ]);

      // Cast snapshots once
      final routesSnapshot = futures[0];
      final loadedSnapshot = futures[1];
      final returnAgreementsSnapshot = futures[2];
      final billsSnapshot = futures[3];
      final unloadedSnapshot = futures[4];

      // Collect unique product names
      final uniqueProducts = <String>{};

      // From loaded transfers
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (final product in otherProducts) {
            final category = product['productCategory']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others' ||
                category == 'Pet Bottles') {
              final productName = product['productName']?.toString() ?? '';
              if (productName.isNotEmpty) {
                uniqueProducts.add(productName);
              }
            }
          }
        }
      }

      // From unloaded transfers (Pet Bottles)
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        void extractPetBottles(dynamic list) {
          if (list is List) {
            for (final product in list) {
              if (product is Map) {
                final category = product['productCategory']?.toString() ?? '';
                if (category == 'Pet Bottles') {
                  final productName = product['productName']?.toString() ?? '';
                  if (productName.isNotEmpty) {
                    uniqueProducts.add(productName);
                  }
                }
              }
            }
          }
        }

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          extractPetBottles(otherProducts);
        } else if (otherProducts is Map && otherProducts.containsKey('UNLOADED')) {
          extractPetBottles(otherProducts['UNLOADED']);
        }
      }

      // From SERVICE_AGREEMENTS returns
      for (final doc in returnAgreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final agreementType =
                productEntry['AGREEMENT_TYPE']?.toString() ?? '';
            if (agreementType != 'RETURN') continue;

            final category = productEntry['CATEGORY']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others') {
              final productName = productEntry['NAME']?.toString() ?? '';
              if (productName.isNotEmpty) {
                uniqueProducts.add(productName);
              }
            }
          }
        }
      }

      // From bills
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final name = productEntry['NAME']?.toString() ?? '';
            if (name.isNotEmpty) {
              uniqueProducts.add(name);
            }
          }
        }
      }

      // Sort product names
      productNames = uniqueProducts.toList()..sort();

      // Initialize route data map
      final routeDataMap = <String, Map<String, dynamic>>{};
      for (final doc in routesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['ROUTE_NO']?.toString() ?? '';

        if (routeNumber.isEmpty) continue;

        routeDataMap[routeNumber] = {
          'rowType': 'route',
          'routeName': routeNumber,
          ...{for (var p in productNames) 'issued_$p': 0},
          ...{for (var p in productNames) 'return_$p': 0},
          ...Map.fromIterable(
            productNames,
            key: (p) => 'sales_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'facility_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'amount_$p',
            value: (p) => 0.0,
          ),
        };
      }

      // Initialize executive data map
      final executiveDataMap = <String, Map<String, dynamic>>{};
      for (int i = 0; i < salesExecutiveIds.length; i++) {
        final id = salesExecutiveIds[i];
        final name = i < salesExecutiveNames.length ? salesExecutiveNames[i] : id;
        executiveDataMap[id] = {
          'rowType': 'executive',
          'executiveId': id,
          'routeName': name,
          ...{for (var p in productNames) 'issued_$p': 0},
          ...{for (var p in productNames) 'return_$p': 0},
          ...Map.fromIterable(
            productNames,
            key: (p) => 'sales_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'facility_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'amount_$p',
            value: (p) => 0.0,
          ),
        };
      }

      // Process loaded transfers
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString();
        final execId = data['TRANSFER_TO_EXECUTIVE_ID']?.toString();

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (final product in otherProducts) {
            final category = product['productCategory']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others' ||
                category == 'Pet Bottles') {
              final productName = product['productName']?.toString() ?? '';
              final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

              if (productName.isNotEmpty) {
                final key = 'issued_$productName';
                if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
                  routeDataMap[routeNumber]![key] =
                      (routeDataMap[routeNumber]![key] as int? ?? 0) + quantity;
                }
                if (execId != null && executiveDataMap.containsKey(execId)) {
                  executiveDataMap[execId]![key] =
                      (executiveDataMap[execId]![key] as int? ?? 0) + quantity;
                }
              }
            }
          }
        }
      }

      // Process STOCK_TRANSFER - Unloaded for Pet Bottles returns
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ??
            (data['ROUTE_NUMBER'] is List && (data['ROUTE_NUMBER'] as List).isNotEmpty
                ? (data['ROUTE_NUMBER'] as List).first.toString()
                : data['ROUTE_NUMBER']?.toString());
        final isSalesExec = data['ADDED_BY_DESIGNATION']?.toString().toUpperCase() == 'SALES EXECUTIVE' ||
            data['ADDED_BY_TYPE']?.toString() == 'Sales Executive';
        final execId = data['TRANSFER_TO_EXECUTIVE_ID']?.toString() ??
            (isSalesExec ? (data['ADDED_BY_ID']?.toString() ?? data['ADDED_BY']?.toString() ?? '') : '');

        void addPetBottleReturns(dynamic list) {
          if (list is List) {
            for (final product in list) {
              if (product is Map) {
                final category = product['productCategory']?.toString() ?? '';
                if (category == 'Pet Bottles') {
                  final productName = product['productName']?.toString() ?? '';
                  final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

                  if (productName.isNotEmpty && productNames.contains(productName)) {
                    final key = 'return_$productName';
                    if (routeNumber != null && routeDataMap.containsKey(routeNumber)) {
                      routeDataMap[routeNumber]![key] =
                          (routeDataMap[routeNumber]![key] as int? ?? 0) + quantity;
                    }
                    if (execId.isNotEmpty && executiveDataMap.containsKey(execId)) {
                      executiveDataMap[execId]![key] =
                          (executiveDataMap[execId]![key] as int? ?? 0) + quantity;
                    }
                  }
                }
              }
            }
          }
        }

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          addPetBottleReturns(otherProducts);
        } else if (otherProducts is Map && otherProducts.containsKey('UNLOADED')) {
          addPetBottleReturns(otherProducts['UNLOADED']);
        }
      }

      // Process SERVICE_AGREEMENTS returns
      for (final doc in returnAgreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final isSalesExec = data['ADDED_BY_DESIGNATION']?.toString().toUpperCase() == 'SALES EXECUTIVE' ||
            data['ADDED_BY_TYPE']?.toString() == 'Sales Executive';
        final execId = data['ADDED_BY_ID']?.toString() ?? data['ADDED_BY']?.toString() ?? '';
        final routeNumber = data['ROUTE_NUMBER']?.toString();

        final Map<String, dynamic>? target = (isSalesExec && execId.isNotEmpty && executiveDataMap.containsKey(execId))
            ? executiveDataMap[execId]
            : (routeNumber != null && routeDataMap.containsKey(routeNumber) ? routeDataMap[routeNumber] : null);

        if (target != null) {
          final products = data['PRODUCTS'];
          if (products is Map) {
            for (final productEntry in products.values) {
              final agreementType =
                  productEntry['AGREEMENT_TYPE']?.toString() ?? '';
              if (agreementType != 'RETURN') continue;

              final category = productEntry['CATEGORY']?.toString() ?? '';
              if (category == 'Accessories' ||
                  category == 'Others') {
                final productName = productEntry['NAME']?.toString() ?? '';
                final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;

                if (productName.isNotEmpty &&
                    productNames.contains(productName)) {
                  final key = 'return_$productName';
                  target[key] =
                      (target[key] as int? ?? 0) + quantity;
                }
              }
            }
          }
        }
      }

      // Process bills
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final isSalesExec = data['ADDED_BY_DESIGNATION']?.toString().toUpperCase() == 'SALES EXECUTIVE' ||
            data['ADDED_BY_TYPE']?.toString() == 'Sales Executive';
        final execId = data['ADDED_BY_ID']?.toString() ?? data['ADDED_BY']?.toString() ?? '';
        final routeNumber = data['ROUTE_NUMBER']?.toString();

        final Map<String, dynamic>? target = (isSalesExec && execId.isNotEmpty && executiveDataMap.containsKey(execId))
            ? executiveDataMap[execId]
            : (routeNumber != null && routeDataMap.containsKey(routeNumber) ? routeDataMap[routeNumber] : null);

        if (target != null) {
          final products = data['PRODUCTS'];
          if (products is Map) {
            for (final productEntry in products.values) {
              final plan = productEntry['PLAN']?.toString() ?? '';
              final name = productEntry['NAME']?.toString() ?? '';
              final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;
              final amount = (productEntry['PRODUCT_VAT_AMOUNT_TOTAL'] as num?)
                      ?.toDouble() ??
                  0.0;
              final int foc = (productEntry['FOC_QUANTITY'] ?? 0).toInt();

              if (name.isEmpty || !productNames.contains(name)) continue;

              if (plan == "Sale") {
                target['sales_$name'] =
                    (target['sales_$name'] as int? ?? 0) +
                        quantity;
                target['amount_$name'] =
                    (target['amount_$name'] as double? ??
                            0.0) +
                        amount;
                target['facility_$name'] =
                    (target['facility_$name'] as int? ?? 0) +
                        foc;
              } else if (plan == "Facility") {
                target['facility_$name'] =
                    (target['facility_$name'] as int? ?? 0) +
                        (quantity + foc);
              } else {
                target['sales_$name'] =
                    (target['sales_$name'] as int? ?? 0) +
                        quantity;
                target['facility_$name'] =
                    (target['facility_$name'] as int? ?? 0) +
                        foc;
                target['amount_$name'] =
                    (target['amount_$name'] as double? ??
                            0.0) +
                        amount;
              }
            }
          }
        }
      }

      // Calculate totals
      final totals = <String, dynamic>{'routeName': 'Total'};

      for (final product in productNames) {
        var issuedTotal = 0;
        var returnTotal = 0;
        var salesTotal = 0;
        var facilityTotal = 0;
        var amountTotal = 0.0;

        for (final routeData in routeDataMap.values) {
          issuedTotal += routeData['issued_$product'] as int? ?? 0;
          returnTotal += routeData['return_$product'] as int? ?? 0;
          salesTotal += routeData['sales_$product'] as int? ?? 0;
          facilityTotal += routeData['facility_$product'] as int? ?? 0;
          amountTotal +=
              (routeData['amount_$product'] as num?)?.toDouble() ?? 0.0;
        }

        totals['issued_$product'] = issuedTotal;
        totals['return_$product'] = returnTotal;
        totals['sales_$product'] = salesTotal;
        totals['facility_$product'] = facilityTotal;
        totals['amount_$product'] = amountTotal;
      }

      exportProductDataList = routeDataMap.values.toList();
      exportExecutiveProductDataList = executiveDataMap.values.toList();
      exportProductTotalRow = totals;
      print(
          "Products report fetched. Routes: ${productDataList.length}, Products: ${productNames.length}");

      isLoadingExcel = false;
      notifyListeners();
    } catch (e) {
      print("Error in getProductsReport: $e");
      isLoadingExcel = false;
      notifyListeners();
    }
  }

  ///pdf and excel
  Future<void> generateProductsReportPdf() async {
    final pdf = pw.Document();

    // ✅ Filter products (hide if Issued & Return both 0 in ALL routes)
    List<String> filteredProducts = productNames.where((product) {
      for (final route in exportProductDataList) {
        int issued = route['issued_$product'] ?? 0;
        int returned = route['return_$product'] ?? 0;

        if (issued != 0 || returned != 0) {
          return true;
        }
      }
      return false;
    }).toList();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          List<pw.TableRow> rows = [];

          // 🔥 HEADER ROW
          rows.add(
            pw.TableRow(
              decoration: pw.BoxDecoration(color: PdfColors.grey300),
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(
                    "Product / Route",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                ...exportProductDataList.map((route) {
                  return pw.Padding(
                    padding: const pw.EdgeInsets.all(6),
                    child: pw.Text(
                      route['routeName'] ?? '',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 9,
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          );

          // 🔥 LOOP PRODUCTS
          for (final product in filteredProducts) {
            pw.TableRow buildRow(String label, String keyPrefix,
                {bool isAmount = false}) {
              return pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(6),
                    child: pw.Text(
                      "$product - $label", // ONE LINE
                      maxLines: 2, // Wrap if too long
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 8,
                      ),
                    ),
                  ),
                  ...exportProductDataList.map((route) {
                    var value = route['${keyPrefix}_$product'] ?? 0;

                    String displayValue = isAmount
                        ? (value as double).toStringAsFixed(2)
                        : value.toString();

                    return pw.Padding(
                      padding: const pw.EdgeInsets.all(6),
                      child: pw.Text(
                        displayValue,
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(fontSize: 8),
                      ),
                    );
                  }).toList(),
                ],
              );
            }

            rows.add(buildRow('Issued', 'issued'));
            rows.add(buildRow('Return', 'return'));
            rows.add(buildRow('Sales', 'sales'));
            rows.add(buildRow('Facility', 'facility'));
            rows.add(buildRow('Amount', 'amount', isAmount: true));
          }

          return [
            pw.Center(
              child: pw.Text(
                'PRODUCTS DELIVERY REPORT',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Table(
              border: pw.TableBorder.all(width: 0.5),

              //  FIXED WIDTH FOR PRODUCT COLUMN
              columnWidths: {
                0: const pw.FixedColumnWidth(
                    150), // FIXED SIZE (adjust if needed)
                for (int i = 1; i <= exportProductDataList.length; i++)
                  i: const pw.FlexColumnWidth(),
              },

              children: rows,
            ),
          ];
        },
      ),
    );

    final bytes = await pdf.save();
    final String fileName =
        "Product_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        bytes,
        name: fileName,
        mimeType: 'application/pdf',
      );
      await Share.shareXFiles([xFile]);
    }
  }

  Future<void> generateProductsReportExcel() async {
    var excel = excelLib.Excel.createExcel();
    excelLib.Sheet sheet = excel['Sheet1'];

    final String activeRoute = (selectedRouteForCurrentReport != null &&
            selectedRouteForCurrentReport!.isNotEmpty &&
            selectedRouteForCurrentReport != 'No assigned routes')
        ? selectedRouteForCurrentReport!
        : (selectedForStock.isNotEmpty && selectedForStock != 'No assigned routes'
            ? selectedForStock
            : '');
    final bool isRouteActive = activeRoute.isNotEmpty;
    final bool isExecActive = selectedSalesExecutiveIds.isNotEmpty;

    // Filter routes
    List<Map<String, dynamic>> routeRows = exportProductDataList;
    if (isRouteActive) {
      routeRows = routeRows.where((route) {
        String routeName = route['routeName']?.toString() ?? '';
        return routeName == activeRoute;
      }).toList();
    }

    // Filter executives
    List<Map<String, dynamic>> execRows = exportExecutiveProductDataList;
    if (isExecActive) {
      execRows = execRows.where((exec) {
        String id = exec['executiveId']?.toString() ?? '';
        return selectedSalesExecutiveIds.contains(id);
      }).toList();
    }

    // Determine row visibility matching DeliveryOrderReportScreen:
    // When route filter is active and executive filter is not: show ONLY routes, hide executive data.
    // When executive filter is active and route filter is not: show ONLY executives.
    // When both are active: show filtered routes AND selected executives.
    // When neither is active: show all routes AND all executives.
    final bool showRoutes = isRouteActive || !isExecActive;
    final bool showExecutives = isExecActive || !isRouteActive;

    List<Map<String, dynamic>> combinedRows = [];
    if (showRoutes) {
      combinedRows.addAll(routeRows);
    }
    if (showExecutives) {
      combinedRows.addAll(execRows);
    }

    // Determine the header for the column (mirroring DeliveryOrderReportScreen's logic)
    String firstColumnHeader = 'Route';
    if (isRouteActive && isExecActive) {
      firstColumnHeader = 'Route/Executive';
    } else if (isExecActive) {
      firstColumnHeader = 'Executive';
    } else if (!isRouteActive && !isExecActive) {
      firstColumnHeader = 'Route/Executive';
    } else {
      firstColumnHeader = 'Route';
    }

    // 2. Filter display products based on UI filters
    final selectedFilters = selectedProductFilters;
    final List<String> displayProducts = selectedFilters.isEmpty
        ? productNames
        : productNames.where((p) => selectedFilters.contains(p)).toList();

    // If nothing to show
    if (displayProducts.isEmpty) {
      print("No data available");
      return;
    }

    // 3. Define headers matching DeliveryOrderReportScreen layout
    List<String> headers = [
      'SL',
      firstColumnHeader,
    ];

    for (final product in displayProducts) {
      if (product == 'Service Cooler') {
        headers.addAll([
          'Issued ($product)',
          'Return ($product)',
        ]);
      } else {
        headers.addAll([
          'Issued ($product)',
          'Return ($product)',
          'Sales ($product)',
          'Facility ($product)',
          'Amount ($product)',
        ]);
      }
    }

    sheet.appendRow(headers);

    // Header styling
    for (int i = 0; i < headers.length; i++) {
      var cell = sheet.cell(
        excelLib.CellIndex.indexByColumnRow(
          columnIndex: i,
          rowIndex: 0,
        ),
      );

      cell.cellStyle = excelLib.CellStyle(
        bold: true,
        horizontalAlign: excelLib.HorizontalAlign.Center,
      );
    }

    // 4. Populate rows matching DeliveryOrderReportScreen row content
    for (int index = 0; index < combinedRows.length; index++) {
      var rowData = combinedRows[index];
      String name = rowData['routeName']?.toString() ?? '';

      List<dynamic> row = [
        index + 1, // SL
        name,      // Route or Executive name
      ];

      for (final product in displayProducts) {
        if (product == 'Service Cooler') {
          row.addAll([
            rowData['issued_$product'] ?? 0,
            rowData['return_$product'] ?? 0,
          ]);
        } else {
          row.addAll([
            rowData['issued_$product'] ?? 0,
            rowData['return_$product'] ?? 0,
            rowData['sales_$product'] ?? 0,
            rowData['facility_$product'] ?? 0,
            rowData['amount_$product'] ?? 0.0,
          ]);
        }
      }

      sheet.appendRow(row);
    }

    // 5. Populate total row
    if (combinedRows.isNotEmpty) {
      int totalRowIndex = sheet.maxRows;

      Map<String, dynamic> calculatedTotalRow = {'routeName': 'Total'};

      for (String product in displayProducts) {
        int issuedTotal = 0;
        int returnTotal = 0;
        int sales = 0;
        int facility = 0;
        double amount = 0.0;

        for (var rowData in combinedRows) {
          issuedTotal += rowData['issued_$product'] as int? ?? 0;
          returnTotal += rowData['return_$product'] as int? ?? 0;
          sales += rowData['sales_$product'] as int? ?? 0;
          facility += rowData['facility_$product'] as int? ?? 0;
          amount += (rowData['amount_$product'] as num? ?? 0.0).toDouble();
        }

        calculatedTotalRow['issued_$product'] = issuedTotal;
        calculatedTotalRow['return_$product'] = returnTotal;
        calculatedTotalRow['sales_$product'] = sales;
        calculatedTotalRow['facility_$product'] = facility;
        calculatedTotalRow['amount_$product'] = amount;
      }

      List<dynamic> totalRow = [
        '', // SL column empty for total row
        'Total', // Column shows 'Total'
      ];

      for (final product in displayProducts) {
        if (product == 'Service Cooler') {
          totalRow.addAll([
            calculatedTotalRow['issued_$product'] ?? 0,
            calculatedTotalRow['return_$product'] ?? 0,
          ]);
        } else {
          totalRow.addAll([
            calculatedTotalRow['issued_$product'] ?? 0,
            calculatedTotalRow['return_$product'] ?? 0,
            calculatedTotalRow['sales_$product'] ?? 0,
            calculatedTotalRow['facility_$product'] ?? 0,
            calculatedTotalRow['amount_$product'] ?? 0.0,
          ]);
        }
      }

      sheet.appendRow(totalRow);

      for (int i = 0; i < headers.length; i++) {
        var cell = sheet.cell(
          excelLib.CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: totalRowIndex,
          ),
        );

        cell.cellStyle = excelLib.CellStyle(
          bold: true,
          horizontalAlign: excelLib.HorizontalAlign.Center,
        );
      }
    }

    // Column width
    for (int i = 0; i < headers.length; i++) {
      sheet.setColWidth(i, 18);
    }

    final bytes = excel.encode();
    if (bytes != null) {
      final String fileName =
          "Product_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";
      final String mimeType =
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

      if (kIsWeb) {
        final blob = html.Blob([bytes], mimeType);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          Uint8List.fromList(bytes),
          name: fileName,
          mimeType: mimeType,
        );
        await Share.shareXFiles([xFile]);
      }
    }
  }

  Future<void> loadMoreRoutesTable() async {
    if (isLoadingMore || !hasMoreRoutes) return;
    await fetchDeliveryOrderAtPage(currentDeliveryReportPage + 1);
  }


  Future<void> loadMoreProductsRoutes() async {
    if (isLoadingMore || !hasMoreRoutes || lastRouteDocument == null) return;
    if (selectedForStock.isNotEmpty) {
      print("Load more disabled because route filter is active");
      return;
    }
    isLoadingMore = true;
    notifyListeners();

    try {
      // final firstDate = DateTime(fromDateProducts!.year,
      //     fromDateProducts!.month, fromDateProducts!.day, 0, 0, 0);
      //
      // final endDate = DateTime(toDateProducts!.year, toDateProducts!.month,
      //     toDateProducts!.day, 23, 59, 59);
      final String firstDate =
          "${fromDateProducts!.year}-${fromDateProducts!.month.toString().padLeft(2, '0')}-${fromDateProducts!.day.toString().padLeft(2, '0')} 00:00:00";

      final String endDate =
          "${toDateProducts!.year}-${toDateProducts!.month.toString().padLeft(2, '0')}-${toDateProducts!.day.toString().padLeft(2, '0')} 23:59:59";
      final regionId = currentStaffDetails!.staffRegionId;

      Query moreRoutesQuery = FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .orderBy('ROUTE_NO');

      if (selectedForStock.isNotEmpty) {
        moreRoutesQuery =
            moreRoutesQuery.where('ROUTE_NO', isEqualTo: selectedForStock);
      }

      moreRoutesQuery =
          moreRoutesQuery.startAfterDocument(lastRouteDocument!).limit(10);

      final moreRoutesSnapshot = await moreRoutesQuery.get();

      if (moreRoutesSnapshot.docs.isEmpty) {
        hasMoreRoutes = false;
        isLoadingMore = false;
        notifyListeners();
        return;
      }

      // Update pagination state
      lastRouteDocument = moreRoutesSnapshot.docs.last;
      hasMoreRoutes = true;

      // Initialize new route data map
      final newRouteDataMap = <String, Map<String, dynamic>>{};

      for (final doc in moreRoutesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNumber = data['ROUTE_NO']?.toString() ?? '';

        if (routeNumber.isEmpty) continue;

        newRouteDataMap[routeNumber] = {
          'routeName': routeNumber,
          ...Map.fromIterable(
            productNames,
            key: (p) => 'issued_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'return_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'sales_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'facility_$p',
            value: (p) => 0,
          ),
          ...Map.fromIterable(
            productNames,
            key: (p) => 'amount_$p',
            value: (p) => 0.0,
          ),
        };
      }

      // Fetch all related data in parallel
      final futures = await Future.wait([
        // [0] STOCK_TRANSFER - Loaded
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [1] SERVICE_AGREEMENTS - RETURN
        FirebaseFirestore.instance
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('AGREEMENT_TYPE', isEqualTo: 'RETURN')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [2] BILLS
        FirebaseFirestore.instance
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .get(),

        // [3] STOCK_TRANSFER - Unloaded (Pet Bottles Return)
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("REGION_ID", isEqualTo: regionId)
            .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ]);

      // Cast snapshots once
      final loadedSnapshot = futures[0] as QuerySnapshot;
      final returnAgreementsSnapshot = futures[1] as QuerySnapshot;
      final billsSnapshot = futures[2] as QuerySnapshot;
      final unloadedSnapshot = futures[3] as QuerySnapshot;

      // Process loaded transfers (with filtering)
      for (final doc in loadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString();
        if (routeNumber == null || !newRouteDataMap.containsKey(routeNumber))
          continue;

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (final product in otherProducts) {
            final category = product['productCategory']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others' ||
                category == 'Pet Bottles') {
              final productName = product['productName']?.toString() ?? '';
              final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

              if (productName.isNotEmpty) {
                final key = 'issued_$productName';
                newRouteDataMap[routeNumber]![key] =
                    (newRouteDataMap[routeNumber]![key] as int? ?? 0) +
                        quantity;
              }
            }
          }
        }
      }

      // Process unloaded transfers for Pet Bottles returns (with filtering)
      for (final doc in unloadedSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ??
              data['TRANSFER_TO_EXECUTIVE_ID']?.toString() ??
              data['ADDED_BY']?.toString() ??
              '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber = data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ??
            (data['ROUTE_NUMBER'] is List && (data['ROUTE_NUMBER'] as List).isNotEmpty
                ? (data['ROUTE_NUMBER'] as List).first.toString()
                : data['ROUTE_NUMBER']?.toString());
        if (routeNumber == null || !newRouteDataMap.containsKey(routeNumber)) {
          continue;
        }

        void addPetBottleReturns(dynamic list) {
          if (list is List) {
            for (final product in list) {
              if (product is Map) {
                final category = product['productCategory']?.toString() ?? '';
                if (category == 'Pet Bottles') {
                  final productName = product['productName']?.toString() ?? '';
                  final quantity = (product['quantity'] as num?)?.toInt() ?? 0;

                  if (productName.isNotEmpty &&
                      productNames.contains(productName)) {
                    final key = 'return_$productName';
                    newRouteDataMap[routeNumber]![key] =
                        (newRouteDataMap[routeNumber]![key] as int? ?? 0) +
                            quantity;
                  }
                }
              }
            }
          }
        }

        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          addPetBottleReturns(otherProducts);
        } else if (otherProducts is Map && otherProducts.containsKey('UNLOADED')) {
          addPetBottleReturns(otherProducts['UNLOADED']);
        }
      }

      // Process SERVICE_AGREEMENTS returns
      for (final doc in returnAgreementsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        final routeNumber = data['ROUTE_NUMBER']?.toString();
        if (routeNumber == null || !newRouteDataMap.containsKey(routeNumber))
          continue;

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final agreementType =
                productEntry['AGREEMENT_TYPE']?.toString() ?? '';
            if (agreementType != 'RETURN') continue;

            final category = productEntry['CATEGORY']?.toString() ?? '';
            if (category == 'Accessories' ||
                category == 'Others') {
              final productName = productEntry['NAME']?.toString() ?? '';
              final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;

              if (productName.isNotEmpty &&
                  productNames.contains(productName)) {
                final key = 'return_$productName';
                newRouteDataMap[routeNumber]![key] =
                    (newRouteDataMap[routeNumber]![key] as int? ?? 0) +
                        quantity;
              }
            }
          }
        }
      }

      // Process bills (with filtering)
      for (final doc in billsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        if (selectedSalesExecutiveIds.isNotEmpty) {
          final addedById = data['ADDED_BY_ID']?.toString() ?? '';
          if (!selectedSalesExecutiveIds.contains(addedById)) continue;
        }

        // Filter by designation
        // final designation = data['ADDED_BY_DESIGNATION']?.toString();
        // if (designation == 'SALES EXECUTIVE') continue;

        final routeNumber = data['ROUTE_NUMBER']?.toString();
        if (routeNumber == null || !newRouteDataMap.containsKey(routeNumber))
          continue;

        final products = data['PRODUCTS'];
        if (products is Map) {
          for (final productEntry in products.values) {
            final plan = productEntry['PLAN']?.toString() ?? '';
            final name = productEntry['NAME']?.toString() ?? '';
            final quantity = (productEntry['QUANTITY'] as num?)?.toInt() ?? 0;
            final amount = (productEntry['PRODUCT_VAT_AMOUNT_TOTAL'] as num?)
                    ?.toDouble() ??
                0.0;

            if (name.isEmpty || !productNames.contains(name)) continue;

            if (plan == "Sale") {
              newRouteDataMap[routeNumber]!['sales_$name'] =
                  (newRouteDataMap[routeNumber]!['sales_$name'] as int? ?? 0) +
                      quantity;
              newRouteDataMap[routeNumber]!['amount_$name'] =
                  (newRouteDataMap[routeNumber]!['amount_$name'] as double? ??
                          0.0) +
                      amount;
            }

            if (plan == "Facility") {
              newRouteDataMap[routeNumber]!['facility_$name'] =
                  (newRouteDataMap[routeNumber]!['facility_$name'] as int? ??
                          0) +
                      quantity;
            }
          }
        }
      }

      // Add new routes to the main list
      final newRoutes = newRouteDataMap.values.toList();
      productDataList.addAll(newRoutes);

      // Recalculate totals for all routes
      final totals = <String, dynamic>{'routeName': 'Total'};

      for (final product in productNames) {
        var issuedTotal = 0;
        var returnTotal = 0;
        var salesTotal = 0;
        var facilityTotal = 0;
        var amountTotal = 0.0;

        for (final routeData in productDataList) {
          issuedTotal += routeData['issued_$product'] as int? ?? 0;
          returnTotal += routeData['return_$product'] as int? ?? 0;
          salesTotal += routeData['sales_$product'] as int? ?? 0;
          facilityTotal += routeData['facility_$product'] as int? ?? 0;
          amountTotal +=
              (routeData['amount_$product'] as num?)?.toDouble() ?? 0.0;
        }

        totals['issued_$product'] = issuedTotal;
        totals['return_$product'] = returnTotal;
        totals['sales_$product'] = salesTotal;
        totals['facility_$product'] = facilityTotal;
        totals['amount_$product'] = amountTotal;
      }

      productTotalRow = totals;

      isLoadingMore = false;
      notifyListeners();
    } catch (e) {
      print("Error loading more product routes: $e");
      isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> generateDeliveryReportExcel() async {
    var excel = excelLib.Excel.createExcel();
    excelLib.Sheet sheet = excel['Sheet1'];

    // 1. Filter exportRouteDataList based on UI filters
    List<Map<String, dynamic>> filteredRouteData = exportRouteDataList;
    if (selectedRouteForCurrentReport != null &&
        selectedRouteForCurrentReport!.isNotEmpty &&
        selectedRouteForCurrentReport != 'No assigned routes') {
      filteredRouteData = exportRouteDataList.where((route) {
        String routeName = route['routeName']?.toString() ?? '';
        return routeName == selectedRouteForCurrentReport;
      }).toList();
    }

    bool isExecutiveFilterActive = selectedSalesExecutiveIds.isNotEmpty;
    if (isExecutiveFilterActive) {
      filteredRouteData = filteredRouteData.where((route) {
        String routeName = route['routeName']?.toString() ?? '';
        return selectedSalesExecutiveIds
            .any((id) => executiveRoutesMap[id]?.contains(routeName) ?? false);
      }).toList();
    }

    // 2. Define headers matching UI columns exactly
    List<String> headers = [
      'SL',
      'Route',
      if (isExecutiveFilterActive) 'Executive',
      'Total Load',
      'Balance',
      'Damage',
      'Total Sales',
      'Empty Return',
      'New Agreements',
      'Extra Agreements',
      'Deposit',
      'Deposit Amount',
      'Return Agreements',
      'Deposit Return',
      'Deposit Return Amount',
      'Cancel Agreements',
      'Lost Agreements',
      'Missing',
      'Excess',
    ];

    sheet.appendRow(headers);

    for (int i = 0; i < headers.length; i++) {
      var cell = sheet.cell(
          excelLib.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0));
      cell.cellStyle = excelLib.CellStyle(
        bold: true,
        horizontalAlign: excelLib.HorizontalAlign.Center,
      );
    }

    // 3. Populate rows matching UI row content
    for (int index = 0; index < filteredRouteData.length; index++) {
      var route = filteredRouteData[index];
      String routeName = route['routeName']?.toString() ?? '';

      List<dynamic> row = [
        index + 1, // SL
        routeName, // Route
      ];

      if (isExecutiveFilterActive) {
        List<String> matchedNames = [];
        for (String id in selectedSalesExecutiveIds) {
          if (executiveRoutesMap[id]?.contains(routeName) ?? false) {
            int idx = salesExecutiveIds.indexOf(id);
            if (idx != -1 && idx < salesExecutiveNames.length) {
              matchedNames.add(salesExecutiveNames[idx]);
            }
          }
        }
        row.add(matchedNames.join(', '));
      }

      row.addAll([
        route['totalLoad'] ?? 0,
        route['balance'] ?? 0,
        route['damage'] ?? 0,
        route['totalSales'] ?? 0,
        route['emptyUnloaded'] ?? 0,
        route['newAgreements'] ?? 0,
        route['extraAgreements'] ?? 0,
        route['depositCount'] ?? 0.0,
        route['depositAmount'] ?? 0.0,
        route['returnAgreements'] ?? 0,
        route['depositReturnCount'] ?? 0,
        route['depositReturnAmount'] ?? 0.0,
        route['cancelAgreements'] ?? 0,
        route['lostAgreements'] ?? 0,
        route['missing'] ?? 0,
        route['excess'] ?? 0,
      ]);

      sheet.appendRow(row);
    }

    // 4. Populate total row matching UI total row layout
    if (filteredRouteData.isNotEmpty) {
      final calculatedTotal = {
        'totalLoad': filteredRouteData.fold(
            0, (sum, route) => sum + (route['totalLoad'] as int? ?? 0)),
        'balance': filteredRouteData.fold(
            0, (sum, route) => sum + (route['balance'] as int? ?? 0)),
        'damage': filteredRouteData.fold(
            0, (sum, route) => sum + (route['damage'] as int? ?? 0)),
        'totalSales': filteredRouteData.fold(
            0, (sum, route) => sum + (route['totalSales'] as int? ?? 0)),
        'emptyUnloaded': filteredRouteData.fold(
            0, (sum, route) => sum + (route['emptyUnloaded'] as int? ?? 0)),
        'newAgreements': filteredRouteData.fold(
            0, (sum, route) => sum + (route['newAgreements'] as int? ?? 0)),
        'extraAgreements': filteredRouteData.fold(
            0, (sum, route) => sum + (route['extraAgreements'] as int? ?? 0)),
        'depositCount': filteredRouteData.fold(0.0,
            (sum, route) => sum + (route['depositCount'] as double? ?? 0.0)),
        'depositAmount': filteredRouteData.fold(0.0,
            (sum, route) => sum + (route['depositAmount'] as double? ?? 0.0)),
        'returnAgreements': filteredRouteData.fold(
            0, (sum, route) => sum + (route['returnAgreements'] as int? ?? 0)),
        'depositReturnCount': filteredRouteData.fold(0,
            (sum, route) => sum + (route['depositReturnCount'] as int? ?? 0)),
        'depositReturnAmount': filteredRouteData.fold(
            0.0,
            (sum, route) =>
                sum + (route['depositReturnAmount'] as double? ?? 0.0)),
        'cancelAgreements': filteredRouteData.fold(
            0, (sum, route) => sum + (route['cancelAgreements'] as int? ?? 0)),
        'lostAgreements': filteredRouteData.fold(
            0, (sum, route) => sum + (route['lostAgreements'] as int? ?? 0)),
        'missing': filteredRouteData.fold(
            0, (sum, route) => sum + (route['missing'] as int? ?? 0)),
        'excess': filteredRouteData.fold(
            0, (sum, route) => sum + (route['excess'] as int? ?? 0)),
      };
      int totalRowIndex = sheet.maxRows;

      List<dynamic> totalRow = [
        '', // SL is empty
        'Total',
      ];

      if (isExecutiveFilterActive) {
        totalRow.add(''); // Executive is empty
      }

      totalRow.addAll([
        calculatedTotal['totalLoad'],
        calculatedTotal['balance'],
        calculatedTotal['damage'],
        calculatedTotal['totalSales'],
        calculatedTotal['emptyUnloaded'],
        calculatedTotal['newAgreements'],
        calculatedTotal['extraAgreements'],
        calculatedTotal['depositCount'],
        calculatedTotal['depositAmount'],
        calculatedTotal['returnAgreements'],
        calculatedTotal['depositReturnCount'],
        calculatedTotal['depositReturnAmount'],
        calculatedTotal['cancelAgreements'],
        calculatedTotal['lostAgreements'],
        calculatedTotal['missing'],
        calculatedTotal['excess'],
      ]);

      sheet.appendRow(totalRow);

      for (int i = 0; i < headers.length; i++) {
        var cell = sheet.cell(
          excelLib.CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: totalRowIndex,
          ),
        );

        cell.cellStyle = excelLib.CellStyle(
          bold: true,
          horizontalAlign: excelLib.HorizontalAlign.Center,
        );
      }
    }

    for (int i = 0; i < headers.length; i++) {
      sheet.setColWidth(i, 18);
    }

    final bytes = excel.encode();
    if (bytes != null) {
      final String fileName =
          "Delivery_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";
      final String mimeType =
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

      if (kIsWeb) {
        final blob = html.Blob([bytes], mimeType);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          Uint8List.fromList(bytes),
          name: fileName,
          mimeType: mimeType,
        );
        await Share.shareXFiles([xFile]);
      }
    }
  }

  Future<void> generateDeliveryReportPdf() async {
    final pdf = pw.Document();

    List<String> headers = [
      'Route',
      'Total Load',
      'Balance',
      'Damage',
      'Total Sales',
      'Total Sales Amt',
      'Empty',
      'Empty Return',
      'New Agreements',
      'Extra Agreements',
      'Deposit',
      'Deposit Amt',
      'Return Agreements',
      'Deposit Return',
      'Deposit Return Amt',
      'Cancel Agreements',
      'Lost Agreements',
      'Missing',
      'Excess',
    ];

    List<List<String>> data = [];

    for (var route in exportRouteDataList) {
      data.add([
        route['routeName']?.toString() ?? '',
        (route['totalLoad'] as int? ?? 0).toString(),
        (route['balance'] as int? ?? 0).toString(),
        (route['damage'] as int? ?? 0).toString(),
        (route['totalSales'] as int? ?? 0).toString(),
        (route['totalSalesAmount'] as double? ?? 0.0).toStringAsFixed(2),
        (route['empty'] as int? ?? 0).toString(),
        (route['emptyUnloaded'] as int? ?? 0).toString(),
        (route['newAgreements'] as int? ?? 0).toString(),
        (route['extraAgreements'] as int? ?? 0).toString(),
        (route['depositCount'] as double? ?? 0.0).toString(),
        (route['depositAmount'] as double? ?? 0.0).toStringAsFixed(2),
        (route['returnAgreements'] as int? ?? 0).toString(),
        (route['depositReturnCount'] as int? ?? 0).toString(),
        (route['depositReturnAmount'] as double? ?? 0.0).toStringAsFixed(2),
        (route['cancelAgreements'] as int? ?? 0).toString(),
        (route['lostAgreements'] as int? ?? 0).toString(),
        (route['missing'] as int? ?? 0).toString(),
        (route['excess'] as int? ?? 0).toString(),
      ]);
    }

    if (exportRouteDataList.isNotEmpty) {
      final calculatedTotal = {
        'totalLoad': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['totalLoad'] as int? ?? 0)),
        'balance': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['balance'] as int? ?? 0)),
        'damage': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['damage'] as int? ?? 0)),
        'totalSales': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['totalSales'] as int? ?? 0)),
        'totalSalesAmount': exportRouteDataList.fold(
            0.0,
            (sum, route) =>
                sum + (route['totalSalesAmount'] as double? ?? 0.0)),
        'empty': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['empty'] as int? ?? 0)),
        'emptyUnloaded': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['emptyUnloaded'] as int? ?? 0)),
        'newAgreements': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['newAgreements'] as int? ?? 0)),
        'extraAgreements': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['extraAgreements'] as int? ?? 0)),
        'depositCount': exportRouteDataList.fold(0.0,
            (sum, route) => sum + (route['depositCount'] as double? ?? 0.0)),
        'depositAmount': exportRouteDataList.fold(0.0,
            (sum, route) => sum + (route['depositAmount'] as double? ?? 0.0)),
        'returnAgreements': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['returnAgreements'] as int? ?? 0)),
        'depositReturnCount': exportRouteDataList.fold(0,
            (sum, route) => sum + (route['depositReturnCount'] as int? ?? 0)),
        'depositReturnAmount': exportRouteDataList.fold(
            0.0,
            (sum, route) =>
                sum + (route['depositReturnAmount'] as double? ?? 0.0)),
        'cancelAgreements': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['cancelAgreements'] as int? ?? 0)),
        'lostAgreements': routeDataList.fold(
            0, (sum, route) => sum + (route['lostAgreements'] as int? ?? 0)),
        'missing': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['missing'] as int? ?? 0)),
        'excess': exportRouteDataList.fold(
            0, (sum, route) => sum + (route['excess'] as int? ?? 0)),
      };

      data.add([
        'Total',
        calculatedTotal['totalLoad'].toString(),
        calculatedTotal['balance'].toString(),
        calculatedTotal['damage'].toString(),
        calculatedTotal['totalSales'].toString(),
        (calculatedTotal['totalSalesAmount'] as double).toStringAsFixed(2),
        calculatedTotal['empty'].toString(),
        calculatedTotal['emptyUnloaded'].toString(),
        calculatedTotal['newAgreements'].toString(),
        calculatedTotal['extraAgreements'].toString(),
        calculatedTotal['depositCount'].toString(),
        (calculatedTotal['depositAmount'] as double).toStringAsFixed(2),
        calculatedTotal['returnAgreements'].toString(),
        calculatedTotal['depositReturnCount'].toString(),
        (calculatedTotal['depositReturnAmount'] as double).toStringAsFixed(2),
        calculatedTotal['cancelAgreements'].toString(),
        calculatedTotal['lostAgreements'].toString(),
        calculatedTotal['missing'].toString(),
        calculatedTotal['excess'].toString(),
      ]);
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a3.landscape,
        margin: const pw.EdgeInsets.all(20),
        build: (context) => [
          pw.Text(
            'DELIVERY REPORT',
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 15),
          pw.Table(
            border: pw.TableBorder.all(width: 0.5),
            columnWidths: {
              0: const pw.FlexColumnWidth(2),
              for (int i = 1; i < headers.length; i++)
                i: const pw.FlexColumnWidth(1),
            },
            children: [
              pw.TableRow(
                decoration: pw.BoxDecoration(color: PdfColors.grey300),
                children: headers.map((header) {
                  return pw.Padding(
                    padding: const pw.EdgeInsets.all(6),
                    child: pw.Text(
                      header,
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 9,
                      ),
                    ),
                  );
                }).toList(),
              ),
              ...List.generate(data.length, (index) {
                final row = data[index];
                final isTotalRow = row[0] == 'Total';

                return pw.TableRow(
                  decoration: isTotalRow
                      ? pw.BoxDecoration(color: PdfColors.grey400)
                      : pw.BoxDecoration(
                          color: index % 2 == 0
                              ? PdfColors.white
                              : PdfColors.grey100,
                        ),
                  children: row.map((cell) {
                    return pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        cell,
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          fontSize: 8,
                          fontWeight: isTotalRow
                              ? pw.FontWeight.bold
                              : pw.FontWeight.normal,
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
            ],
          ),
        ],
      ),
    );
    //
    final bytes = await pdf.save();
    final String fileName =
        "Delivery_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        bytes,
        name: fileName,
        mimeType: 'application/pdf',
      );
      await Share.shareXFiles([xFile]);
    }
  }

  // String formatDate(dynamic timestamp) {
  //   if (timestamp is Timestamp) {
  //     DateTime date = timestamp.toDate();
  //     return DateFormat('dd/MM/yy').format(date);
  //   }
  //   return 'No Date';
  // }
  //
  // String formatTime(dynamic timestamp) {
  //   if (timestamp is Timestamp) {
  //     DateTime date = timestamp.toDate();
  //     return DateFormat('hh:mm a').format(date);
  //   }
  //   return 'No Time';
  // }

  String formatDate(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    } else if (timestamp is int) {
      DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
      return DateFormat('dd/MM/yy').format(date);
    } else if (timestamp is String) {
      try {
        int? millis = int.tryParse(timestamp);
        if (millis != null && timestamp.length >= 12) {
          DateTime date = DateTime.fromMillisecondsSinceEpoch(millis);
          return DateFormat('dd/MM/yy').format(date);
        }
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ').trim();
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('dd/MM/yy').format(date);
      } catch (e) {
        return timestamp.split(' ').first;
      }
    }
    return 'No Date';
  }

  String formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    } else if (timestamp is int) {
      DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
      return DateFormat('hh:mm a').format(date);
    } else if (timestamp is String) {
      try {
        int? millis = int.tryParse(timestamp);
        if (millis != null && timestamp.length >= 12) {
          DateTime date = DateTime.fromMillisecondsSinceEpoch(millis);
          return DateFormat('hh:mm a').format(date);
        }
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ').trim();
        DateTime date = DateTime.parse(cleanString);
        return DateFormat('hh:mm a').format(date);
      } catch (e) {
        List<String> parts = timestamp.trim().split(' ');
        if (parts.length > 1) return parts.last;
        return timestamp;
      }
    }
    return 'No Time';
  }

  String formatDateTimeCombined(dynamic timestamp) {
    if (timestamp == null || timestamp == '' || timestamp == 'null' || timestamp == 'No Date' || timestamp == 'No Time') {
      return '-';
    }
    if (timestamp is Timestamp) {
      DateTime dt = timestamp.toDate();
      return DateFormat('dd/MM/yy, hh:mm a').format(dt);
    }
    if (timestamp is int) {
      DateTime dt = DateTime.fromMillisecondsSinceEpoch(timestamp);
      return DateFormat('dd/MM/yy, hh:mm a').format(dt);
    }
    if (timestamp is String) {
      try {
        int? millis = int.tryParse(timestamp);
        if (millis != null && timestamp.length >= 12) {
          DateTime dt = DateTime.fromMillisecondsSinceEpoch(millis);
          return DateFormat('dd/MM/yy, hh:mm a').format(dt);
        }
        String cleanString =
            timestamp.replaceAll(' - ', '-').replaceAll('  ', ' ').trim();
        if (cleanString.isEmpty) return '-';
        DateTime dt = DateTime.parse(cleanString);
        return DateFormat('dd/MM/yy, hh:mm a').format(dt);
      } catch (_) {
        String d = formatDate(timestamp);
        String t = formatTime(timestamp);
        if ((d == 'No Date' || d.isEmpty) && (t == 'No Time' || t.isEmpty)) {
          return '-';
        }
        if (d == 'No Date' || d.isEmpty) return t;
        if (t == 'No Time' || t.isEmpty) return d;
        return '$d, $t';
      }
    }
    return '-';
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

    for (var product in unloadedProducts) {
      String productName = product['productName'] ?? 'Unknown';
      int unloadedQty = product['quantity'] ?? 0;

      if (productMap.containsKey(productName)) {
        int currentQty = productMap[productName]!['quantity'] ?? 0;
        productMap[productName]!['quantity'] = currentQty - unloadedQty;
      } else {
        productMap[productName] = {
          'productName': productName,
          'quantity': -unloadedQty,
          'productCategory': product['productCategory'] ?? '',
        };
      }
    }

    productMap.removeWhere((key, value) => (value['quantity'] ?? 0) <= 0);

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
      List<Map<String, dynamic>> unloadedAccessories,
      List<Map<String, dynamic>> loadedOthers,
      List<Map<String, dynamic>> unloadedOthers,
      [List<Map<String, dynamic>>? unloadedDamage]) {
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
    List<Map<String, dynamic>> remainingDamage = unloadedDamage ?? [];
    // Return all calculated values in a structured format
    return {
      'filledBottlesRemaining': filledBottlesRemaining,
      'emptyBottlesRemaining': emptyBottlesRemaining,
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories,
      'remainingOthers': remainingOthers,
      'remainingDamage': remainingDamage,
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

  TextEditingController loadingFiveGallonBottleController =
      TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleController =
      TextEditingController();

// Unloaded Controllers
  TextEditingController unloadedFiveGallonBottleController =
      TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleController =
      TextEditingController();
  TextEditingController unloadedEmptyFiveGallon2BottleController =
      TextEditingController();

  TextEditingController remarckController = TextEditingController();
  TextEditingController filledFiveGallonBottle = TextEditingController();
  TextEditingController emptyFiveGallonBottle = TextEditingController();
  TextEditingController noonElectronics = TextEditingController();

  /// inventory tranfer functions....................
  ///focus
  void initializeCombinedFocus(int accessoryCount, int couponCount) {
    final total = accessoryCount + couponCount;

    if (focusNodes.length >= total) return;

    // 🔥 Only ADD missing nodes
    final additional = total - focusNodes.length;

    focusNodes.addAll(
      List.generate(additional, (_) => FocusNode()),
    );
  }

  ///
  List<ProductClass> inventoryProducts = [];
  Map<String, TextEditingController> quantityControllers = {};

  Future<void> getProductsForInventory() async {
    try {
      inventoryProducts.clear();
      quantityControllers.clear();

      var productData = await _fetchProductsOnce();

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data() as Map<String, dynamic>;
          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);

          ProductClass product = ProductClass(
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
            productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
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
    Map<String, dynamic> regionsMap =
        data["REGIONAL_PRICES"] ?? data["PRODUCT_PRICE"] ?? {};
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
        regionsList = querySnapshot.docs
            .map((doc) {
              Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
              return {
                "REGION_ID": data["REGION_ID"]?.toString() ?? '',
                "REGION_NAME": data["REGION_NAME"] ?? ''
              };
            })
            .where((region) => region["REGION_NAME"]!.isNotEmpty)
            .toList();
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
    if (regionName.isEmpty || regionName == 'All') {
      selectedRegion = '';
      selectedRegionId = '';
      assignedRoutes = [];
    } else {
      selectedRegion = regionName;
      // Find the index of the selected region name
      int index = regionNames.indexOf(regionName);
      if (index != -1 && index < regionIds.length) {
        // Get the corresponding ID
        selectedRegionId = regionIds[index];
      } else {
        selectedRegionId = '';
      }
      loadRoutesForRegion(regionName, regionId: selectedRegionId);
    }

    selectedRouteForCurrentReport = '';
    _selectedRoute = '';
    _selected = '';
    routeController.clear();
    fetchSalesExecutives(regionId: selectedRegionId);

    notifyListeners();
  }

  // get warehouse pending ..........

  List<TransferModel2> loadedOnlyPendingListForInventory = [];
  List<TransferModel2> unloadedOnlyPendingListForInventory = [];
  List<TransferModel2> loadedAndUnloadedListForInventory = [];

  late StreamSubscription<QuerySnapshot> warehousePendingSubscription;

  // Top-level function for processing data in background isolate
  Map<String, List<Map<String, dynamic>>> processWarehousePendingData(
      List<Map<String, dynamic>> docsData) {
    Map<String, TransferModel2> loadedItemsForInventory = {};
    Map<String, TransferModel2> unloadedItemsForInventory = {};
    List<TransferModel2> loadedAndUnloadedListForInventory = [];

    for (var docData in docsData) {
      try {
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

        if (transferForInventory.transferType == "LOADED") {
          if (unloadedItemsForInventory
              .containsKey(transferForInventory.transferId)) {
            loadedAndUnloadedListForInventory.add(transferForInventory);
            loadedAndUnloadedListForInventory.add(
                unloadedItemsForInventory[transferForInventory.transferId]!);
            unloadedItemsForInventory.remove(transferForInventory.transferId);
          } else {
            loadedItemsForInventory[transferForInventory.transferId!] =
                transferForInventory;
          }
        } else if (transferForInventory.transferType == "UNLOADED") {
          if (loadedItemsForInventory
              .containsKey(transferForInventory.transferId)) {
            loadedAndUnloadedListForInventory
                .add(loadedItemsForInventory[transferForInventory.transferId]!);
            loadedAndUnloadedListForInventory.add(transferForInventory);
            loadedItemsForInventory.remove(transferForInventory.transferId);
          } else {
            unloadedItemsForInventory[transferForInventory.transferId!] =
                transferForInventory;
          }
        }
      } catch (e, stackTrace) {
        print("Error processing document in isolate: $e");
        print("Stack trace: $stackTrace");
      }
    }

    return {
      'loadedOnly':
          loadedItemsForInventory.values.map((e) => e.toJson()).toList(),
      'unloadedOnly':
          unloadedItemsForInventory.values.map((e) => e.toJson()).toList(),
      'loadedAndUnloaded':
          loadedAndUnloadedListForInventory.map((e) => e.toJson()).toList(),
    };
  }

  Future<void> getWarehousePending() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
      print("DEBUG: Current staffRegionId = '$staffRegionId'");

      warehousePendingSubscription = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("TYPE", isEqualTo: "wareHouse")
          .where("PARTICIPANTS", arrayContains: staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .snapshots()
          .listen((QuerySnapshot snapshot) {
        try {
          // Clear lists before processing
          loadedOnlyPendingListForInventory.clear();
          unloadedOnlyPendingListForInventory.clear();
          loadedAndUnloadedListForInventory.clear();

          // Convert snapshot documents to serializable data
          List<Map<String, dynamic>> docsData = snapshot.docs
              .map((doc) => doc.data() as Map<String, dynamic>)
              .toList();

          // Process data in background isolate
          compute(processWarehousePendingData, docsData).then((result) {
            loadedOnlyPendingListForInventory = result['loadedOnly']!
                .map((e) => TransferModel2.fromJson(e))
                .toList();
            unloadedOnlyPendingListForInventory = result['unloadedOnly']!
                .map((e) => TransferModel2.fromJson(e))
                .toList();
            loadedAndUnloadedListForInventory = result['loadedAndUnloaded']!
                .map((e) => TransferModel2.fromJson(e))
                .toList();

            // Notify listeners after processing
            notifyListeners();
          }).catchError((e, stackTrace) {
            print("Error in compute processing: $e");
            print("Stack trace: $stackTrace");
          });
        } catch (e, stackTrace) {
          print("Error in snapshot processing: $e");
          print("Stack trace: $stackTrace");
        }
      });
    } catch (e, stackTrace) {
      print("Error in getWarehousePending: $e");
      print("Stack trace: $stackTrace");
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

      final regionId = currentStaffDetails?.staffRegionId;

      if (regionId == null) {
        print('ERROR: Staff Region ID is NULL');
        return;
      }

      loadedOnlyApprovedListForInventory.clear();
      unloadedOnlyApprovedListForInventory.clear();
      loadedAndUnloadedApprovedListForInventory.clear();

      final Map<String, TransferModel2> loadedItemsForInventory = {};
      final Map<String, TransferModel2> unloadedItemsForInventory = {};

      final snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("TYPE", isEqualTo: "wareHouse")
          .where("PARTICIPANTS", arrayContains: regionId)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      for (final doc in snapshot.docs) {
        try {
          final Map<String, dynamic> data = doc.data();

          if (data.isEmpty) continue;

          final convertedData = _convertTimestampFields(data);

          final transfer = TransferModel2.fromJson(convertedData);
          final transferId = transfer.transferId;

          if (transfer.transferType == "LOADED") {
            if (unloadedItemsForInventory.containsKey(transferId)) {
              loadedAndUnloadedApprovedListForInventory.add(transfer);
              loadedAndUnloadedApprovedListForInventory
                  .add(unloadedItemsForInventory[transferId]!);

              unloadedItemsForInventory.remove(transferId);
            } else {
              loadedItemsForInventory[transferId!] = transfer;
            }
          } else if (transfer.transferType == "UNLOADED") {
            if (loadedItemsForInventory.containsKey(transferId)) {
              loadedAndUnloadedApprovedListForInventory
                  .add(loadedItemsForInventory[transferId]!);
              loadedAndUnloadedApprovedListForInventory.add(transfer);

              loadedItemsForInventory.remove(transferId);
            } else {
              unloadedItemsForInventory[transferId!] = transfer;
            }
          }
        } catch (_) {
          // Handle individual document processing errors if necessary
        }
      }

      loadedOnlyApprovedListForInventory.addAll(loadedItemsForInventory.values);
      unloadedOnlyApprovedListForInventory
          .addAll(unloadedItemsForInventory.values);
    } catch (e) {
      print('Error in getWarehouseApproved: $e');
    } finally {
      notifyListeners();
    }
  }

  List<TransferModel2> loadedOnlyRejectedListForInventory = [];
  List<TransferModel2> unloadedOnlyRejectedListForInventory = [];
  List<TransferModel2> loadedAndUnloadedRejectedListForInventory = [];

  Future<void> getWarehouseRejected() async {
    try {
      await loadCurrentStaffDetails();

      // Validate staff details
      if (currentStaffDetails?.staffRegionId == null) {
        print('❌ ERROR: Staff Region ID is NULL');
        return;
      }

      // Prepare region ID variations for querying
      final regionIds = [
        currentStaffDetails?.staffRegionId,
        "R${currentStaffDetails?.staffRegionId}"
      ];

      // Clear previous data
      loadedOnlyRejectedListForInventory.clear();
      unloadedOnlyRejectedListForInventory.clear();
      loadedAndUnloadedRejectedListForInventory.clear();

      Map<String, TransferModel2> loadedItemsForInventory = {};
      Map<String, TransferModel2> unloadedItemsForInventory = {};

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_STATUS", isEqualTo: "Rejected")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("TYPE", isEqualTo: "wareHouse")
          .where("PARTICIPANTS",
              arrayContains: currentStaffDetails?.staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      // Process each document
      for (var doc in snapshot.docs) {
        try {
          Map<String, dynamic> docData = doc.data() as Map<String, dynamic>;

          // Validate document data
          if (docData.isEmpty) {
            print('⚠️ Empty document data');
            continue;
          }

          // Convert Timestamp fields to String or DateTime
          docData = _convertTimestampFields(docData);

          // Create transfer model from document
          TransferModel2 transferForInventory =
              TransferModel2.fromJson(docData);

          // Process based on transfer type
          if (transferForInventory.transferType == "LOADED") {
            if (unloadedItemsForInventory
                .containsKey(transferForInventory.transferId)) {
              // Found matching unloaded transfer
              loadedAndUnloadedRejectedListForInventory
                  .add(transferForInventory);
              loadedAndUnloadedRejectedListForInventory.add(
                  unloadedItemsForInventory[transferForInventory.transferId]!);
              unloadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              // Store loaded transfer for later matching
              loadedItemsForInventory[transferForInventory.transferId!] =
                  transferForInventory;
            }
          } else if (transferForInventory.transferType == "UNLOADED") {
            if (loadedItemsForInventory
                .containsKey(transferForInventory.transferId)) {
              // Found matching loaded transfer
              loadedAndUnloadedRejectedListForInventory.add(
                  loadedItemsForInventory[transferForInventory.transferId]!);
              loadedAndUnloadedRejectedListForInventory
                  .add(transferForInventory);
              loadedItemsForInventory.remove(transferForInventory.transferId);
            } else {
              // Store unloaded transfer for later matching
              unloadedItemsForInventory[transferForInventory.transferId!] =
                  transferForInventory;
            }
          } else {
            print(
                '⚠️ Unknown Transfer Type: ${transferForInventory.transferType}');
          }
        } catch (e, stackTrace) {
          print('Error processing individual rejected document: $e');
          print('Detailed Trace: ${stackTrace.toString()}');
        }
      }

      // Add remaining single items to their respective lists
      loadedOnlyRejectedListForInventory.addAll(loadedItemsForInventory.values);
      unloadedOnlyRejectedListForInventory
          .addAll(unloadedItemsForInventory.values);
    } catch (e, stackTrace) {
      print('🔥 Critical Error in getWarehouseRejected:');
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

  void setSelectedRouteee(StockTransferClass route) async {
    isLoadingRoute = true;
    selectedRoutee = route;
    originalLoadedData = null;
    originalUnloadedData = null;
    notifyListeners();

    if (route.transferId != null) {
      try {
        await fetchStockDataFromStocksCollectionFixed(route);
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

  Future<void> fetchStockDataFromStocksCollectionFixed(
      StockTransferClass selectedObject) async {
    try {
      // print("=== DEBUGGING fetchStockDataFromStocksCollectionFixed ===");

      String regionId = selectedObject.regionId ?? '';
      String routeNumber = selectedObject.routeNumber ?? '';
      String transferId = selectedObject.transferId ?? '';

      // print("Search Parameters:");
      // print("- regionId: '$regionId'");
      // print("- routeNumber: '$routeNumber'");
      // print("- transferId: '$transferId'");

      if (regionId.isEmpty || routeNumber.isEmpty) {
        print(" Error: Region ID or Route Number is empty");
        print("regionId isEmpty: ${regionId.isEmpty}");
        print("routeNumber isEmpty: ${routeNumber.isEmpty}");
        return;
      }

      // print(" Searching in STOCKS collection...");
      QuerySnapshot stocksSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE", arrayContains: routeNumber)
          .get();

      // print(" STOCKS query results: ${stocksSnapshot.docs.length} documents found");

      if (stocksSnapshot.docs.isEmpty) {
        // print(" No stocks found for Region: $regionId, Route: $routeNumber");

        QuerySnapshot allStocks =
            await FirebaseFirestore.instance.collection("STOCKS").get();
        for (var doc in allStocks.docs) {
          var data = doc.data() as Map<String, dynamic>;
          // print("  - Doc ID: ${doc.id}");
          // print("    REGION_ID: '${data['REGION_ID'] ?? 'null'}'");
          // print("    ROUTE: ${data['ROUTE'] ?? 'null'}");
          // print("    REGION_NAME: '${data['REGION_NAME'] ?? 'null'}'");
        }
        return;
      }

      DocumentSnapshot stockDoc = stocksSnapshot.docs.first;
      Map<String, dynamic> stockData = stockDoc.data() as Map<String, dynamic>;

      // print(" Found matching STOCKS document:");
      // print("  - Document ID: ${stockDoc.id}");
      // print("  - REGION_NAME: '${stockData['REGION_NAME']}'");
      // print("  - FILLED_FIVE_GALLON_BOTTLE_STOCK: ${stockData['FILLED_FIVE_GALLON_BOTTLE_STOCK']}");
      // print("  - EMPTY_FIVE_GALLON_BOTTLE_STOCK: ${stockData['EMPTY_FIVE_GALLON_BOTTLE_STOCK']}");

      // print(" Fetching PRODUCTS subcollection...");

      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockDoc.id)
          .collection("PRODUCTS")
          .get();

      // print(" PRODUCTS query results: ${productsSnapshot.docs.length} products found");

      List<Map<String, dynamic>> productsList = [];

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;

        print(
            "  Product: ${productData['NAME']} - Stock: ${productData['STOCK']}");

        productsList.add({
          "productId": productData["PRODUCT_ID"] ?? '',
          "productName": productData["NAME"] ?? '',
          "productCategory": productData["PRODUCT_CATEGORY_NAME"] ?? '',
          "productCategoryId": productData["PRODUCT_CATEGORY_ID"] ?? '',
          "quantity": productData["STOCK"] ?? 0,
          "lastUpdated": productData["LAST_UPDATE"] != null
              ? (productData["LAST_UPDATE"] as Timestamp).toDate().toString()
              : '',
          "transferId": transferId,
          "transferType": "loaded",
        });
      }

      StockTransferClass stockTransferData = StockTransferClass(
        routeNumber: routeNumber,
        regionName: stockData["REGION_NAME"] ?? '',
        regionId: regionId,
        transferType: "loaded",
        transferId: transferId,
        id: stockDoc.id,
        fiveGallonBottle: stockData["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0,
        emptyFiveGallonBottle: stockData["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0,
        otherProducts: {"items": productsList},
        addedBy: stockData["TYPE_NAME"] ?? selectedObject.addedBy ?? '',
        addedByType: stockData["TYPE"] ?? selectedObject.addedByType ?? '',
        addedDate: stockData["LAST_UPDATED"] != null
            ? (stockData["LAST_UPDATED"] as Timestamp).toDate().toString()
            : selectedObject.addedDate ?? '',
        transferTo: selectedObject.transferTo ?? '',
        transferStatus: selectedObject.transferStatus ?? 'Active',
        approvedDate: selectedObject.approvedDate ?? '',
        approvedBy: selectedObject.approvedBy ?? '',
        approvedUserType: selectedObject.approvedUserType ?? '',
      );

      // Update the selected data
      selectedRoutee = stockTransferData;
      selectedExecutiveName = stockTransferData;
      originalLoadedData = stockTransferData;
      //
      // print(" Successfully created StockTransferClass object:");
      // print("  - Total products: ${productsList.length}");
      // print("  - Five Gallon Bottle: ${stockTransferData.fiveGallonBottle}");
      // print("  - Empty Five Gallon Bottle: ${stockTransferData.emptyFiveGallonBottle}");
      // print("  - Route Number: ${stockTransferData.routeNumber}");
      // print("  - Region Name: ${stockTransferData.regionName}");

      Map<String, int> categoryCount = {};
      for (var product in productsList) {
        String category = product['productCategory'] ?? 'Unknown';
        categoryCount[category] = (categoryCount[category] ?? 0) + 1;
      }
      // print(" Products by category:");
      categoryCount.forEach((category, count) {
        print("  - $category: $count products");
      });
    } catch (e) {
      print(" Error in fetchStockDataFromStocksCollectionFixed: $e");
      print("Error Type: ${e.runtimeType}");
      if (e is FirebaseException) {
        print("Firebase Error Code: ${e.code}");
        print("Firebase Error Message: ${e.message}");
      }
    }
  }

  Future<void> fetchLoadedAndUnloadedData(String transferId) async {
    try {
      // print("=== DEBUGGING fetchLoadedAndUnloadedData ===");
      // print("TransferId: $transferId");

      // First check if data exists in cached lists
      StockTransferClass? existingRoute =
          storeManagerAprovePendingListRoute.firstWhere(
        (route) => route.transferId == transferId,
        orElse: () => StockTransferClass(otherProducts: {}),
      );

      if (existingRoute.transferId != null) {
        // print(" Found in storeManagerAprovePendingListRoute cache");
        selectedRoutee = existingRoute;
        originalLoadedData = existingRoute;
        selectedExecutiveName = existingRoute;
        notifyListeners();
        return;
      }

      existingRoute = storeManagerAprovePendingListExecutive.firstWhere(
        (exec) => exec.transferId == transferId,
        orElse: () => StockTransferClass(otherProducts: {}),
      );

      if (existingRoute.transferId != null) {
        // print("Found in storeManagerAprovePendingListExecutive cache");
        selectedRoutee = existingRoute;
        selectedExecutiveName = existingRoute;
        originalLoadedData = existingRoute;
        notifyListeners();
        return;
      }

      // print(" Not found in cache, need to fetch from STOCKS collection");
      // print("Cannot fetch without REGION_ID and ROUTE_NUMBER");
      // print(" Make sure selectedRoutee/selectedExecutiveName has proper regionId and routeNumber");

      notifyListeners();
    } catch (e) {
      print(" Error fetching loaded and unloaded data: $e");
    }
  }

  void calculateAndUpdateInventory(
      StockTransferClass loaded, StockTransferClass unloaded) {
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
        calculateRemainingInventoryy(loadedPetBottles, unloadedPetBottles,
            loadedAccessories, unloadedAccessories);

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
      List<Map<String, dynamic>> unloadedAccessories) {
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
    List<Map<String, dynamic>> remainingPetBottles = petBottlesMap.values
        .where((item) => (item['quantity'] as int) > 0)
        .toList();

    List<Map<String, dynamic>> remainingAccessories = accessoriesMap.values
        .where((item) => (item['quantity'] as int) > 0)
        .toList();

    return {
      'remainingPetBottles': remainingPetBottles,
      'remainingAccessories': remainingAccessories
    };
  }

  // update Closed Status ..........

  Future<void> closedStockTranferRoute(
    String routeNumber,
  ) async {
    try {
      await loadSavedStaffDetails();

      WriteBatch batch = FirebaseFirestore.instance.batch();
      int documentsFound = 0;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
      print("Starting update for route: $routeNumber, region: $staffRegionId");
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_TO_ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("REGION_ID", isEqualTo: staffRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      // print("Found ${querySnapshot.docs.length} documents for route: $routeNumber, region: $regionId");

      if (querySnapshot.docs.isNotEmpty) {
        for (DocumentSnapshot doc in querySnapshot.docs) {
          // print("Updating document with TRANSFER_ID: ${doc['TRANSFER_ID']}");
          batch.update(
            doc.reference,
            {
              "DAILY_CLOSING_STATUS": "Closed",
              "DAILY_CLOSING_UPDATED_BY_DATE": Timestamp.now(),
              "DAILY_CLOSING_UPDATED_BY_TYPE":
                  currentStaffDetails?.staffJobRole ?? '',
            },
          );
          documentsFound++;
        }
      } else {
        print(
            "No documents found for route: $routeNumber, region: $staffRegionId");
      }

      if (documentsFound > 0) {
        await batch.commit();
        // print("Batch update completed successfully for $documentsFound documents");
      } else {
        print("ℹNo documents to update, skipping batch commit");
      }

      notifyListeners();
    } catch (e) {
      print("Error updating executive status: $e");
      rethrow;
    }
  }

  // executive closing function ...
  Future<void> closedStockTranferExecutive(
    String executiveId,
  ) async {
    print('clikedddddddddddddddddddddddddddddddddddddd');
    try {
      await loadSavedStaffDetails();
      // print("Starting update for executive: $executiveId);
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int documentsFound = 0;
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: executiveId)
          .where("REGION_ID", isEqualTo: staffRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      // print("Found ${querySnapshot.docs.length} documents for route: $routeNumber, region: $regionId");

      if (querySnapshot.docs.isNotEmpty) {
        for (DocumentSnapshot doc in querySnapshot.docs) {
          // print("Updating document with TRANSFER_ID: ${doc['TRANSFER_ID']}");
          batch.update(
            doc.reference,
            {
              "DAILY_CLOSING_STATUS": "Closed",
              "DAILY_CLOSING_UPDATED_BY_DATE": Timestamp.now(),
              "DAILY_CLOSING_UPDATED_BY_TYPE":
                  currentStaffDetails?.staffJobRole ?? '',
            },
          );
          documentsFound++;
        }
      } else {
        print(
            "No documents found for executive: $executiveId, region: $staffRegionId");
      }

      if (documentsFound > 0) {
        await batch.commit();
        // print("Batch update completed successfully for $documentsFound documents");
      } else {
        print("ℹNo documents to update, skipping batch commit");
      }

      notifyListeners();
    } catch (e) {
      print("Error updating executive status: $e");
      rethrow;
    }
  }

// salesExecutive names for stocktransfer,,,,,,,,
  List<String> selectedSalesExecutiveIds = [];
  String? selectedSalesExecutiveId;

  void updateSelectedSalesExecutives(List<String> ids, String from) {
    selectedSalesExecutiveIds = ids;
    notifyListeners();
    from == "products"
        ? getProductsReport(fromDateProducts!, toDateProducts!)
        : getDeliveryOrder(fromDateDelivery!, toDateDelivery!);
  }

  void clearSalesExecutiveFilter(String from) {
    selectedSalesExecutiveIds = [];
    notifyListeners();
    from == "products"
        ? getProductsReport(fromDateProducts!, toDateProducts!)
        : getDeliveryOrder(fromDateDelivery!, toDateDelivery!);
  }

  List<String> salesExecutiveNames = [];
  String selectedExecutiveId = '';
  List<String> salesExecutiveIds = [];
  List<String> staffRoutes = [];
  Map<String, List<String>> executiveRoutesMap = {};
  bool _isLoading = false;
  bool _isFetchingSalesExecutives = false;

  bool get isLoading => _isLoading;

  Future<void> fetchSalesExecutives({String? regionId}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? rId;
      if (regionId != null) {
        rId = (regionId.isNotEmpty && regionId != 'All' && regionId != 'all') ? regionId : '';
      } else {
        rId = (selectedRegionId.isNotEmpty && selectedRegionId != 'All' && selectedRegionId != 'all')
            ? selectedRegionId
            : (currentStaffDetails?.staffRegionId ?? prefs.getString('staffRegionId') ?? prefs.getString('regionId') ?? '');
      }

      _isLoading = true;
      salesExecutiveNames.clear();
      salesExecutiveIds.clear();
      staffRoutes.clear();
      executiveRoutesMap.clear();
      notifyListeners();

      Query query = FirebaseFirestore.instance.collection("STAFF_DETAILS");
      if (rId != null && rId.isNotEmpty) {
        query = query.where("STAFF_REGION_ID", isEqualTo: rId);
      } else {
        query = query.where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive");
      }

      var snapshot = await query.get();

      print("Query returned ${snapshot.docs.length} documents for sales executives (region: $rId)");

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          if (data["STAFF_JOB_ROLE"]?.toString() == "Sales Executive") {
            String staffName = data["STAFF_NAME"]?.toString() ?? '';
            String staffId = doc.id;
            if (staffName.isNotEmpty && !salesExecutiveIds.contains(staffId)) {
              salesExecutiveNames.add(staffName);
              salesExecutiveIds.add(staffId);
            }
            if (data["STAFF_ROUTE"] is List) {
              List<String> routes = List<String>.from(
                (data["STAFF_ROUTE"] as List).map((e) => e.toString()),
              );
              staffRoutes.addAll(routes);
              executiveRoutesMap[staffId] = routes;
            }
          }
        }
        // salesExecutiveNames.sort();
      }
    } catch (e) {
      print("Error fetching sales executives: $e");
    } finally {
      _isLoading = false;
      _isFetchingSalesExecutives = false;
      notifyListeners();
    }
  }

  String selectedExecutive = '';

  // void selectExecutive(String executive) {
  //   selectedExecutive = executive;
  //   notifyListeners();
  // }
  void selectExecutive(String executive) {
    selectedExecutive = executive;
    int index = salesExecutiveNames.indexOf(executive);
    if (index != -1 && index < salesExecutiveIds.length) {
      selectedExecutiveId = salesExecutiveIds[index];
    } else {
      selectedExecutiveId = '';
    }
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
      final authProvider =
          Provider.of<AuthProviderForStoreManager>(context, listen: false);

      final String mobileNumber = authProvider.mobileController.text.trim();
      if (mobileNumber.isEmpty) return false;

      final QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: mobileNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: "Store Manager")
          .limit(1) // 🔥 Important optimization
          .get();

      if (snapshot.docs.isEmpty) return false;

      final doc = snapshot.docs.first;
      final staffData = doc.data();

      if (staffData['STATUS'] == 'INACTIVE' ||
          staffData['ACTIVE_CUSTOMER'] == 'NO' ||
          staffData['IS_DEACTIVATED'] == true ||
          staffData['isDeactivated'] == true) return false;

      String formatDate(dynamic value) {
        if (value == null) return '';
        if (value is Timestamp) {
          return DateFormat('dd-MM-yyyy').format(value.toDate());
        }
        return value.toString();
      }

      final String staffId = (staffData['STAFF_ID'] != null && staffData['STAFF_ID'].toString().isNotEmpty)
          ? staffData['STAFF_ID'].toString()
          : doc.id;

      final StaffDetailsClass staffDetails = StaffDetailsClass(
        staffData['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
        staffData['SECTION'] ?? '',
        staffData['TRANSFER_TO_ROUTE_ID'] ?? '',
        staffData['STAFF_JOB_ROLE'] ?? '',
        doc.id,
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
        formatDate(staffData['ADDED_TIME']),
        formatDate(staffData['VACATION_FROM']),
        formatDate(staffData['VACATION_TO']),
        isDeactivated: staffData['isDeactivated'] ?? false,
        staffData['CREDIT_LIMIT'] ?? 0,
      );

      currentStaffDetails = staffDetails;

      final prefs = await SharedPreferences.getInstance();

      await Future.wait([
        prefs.setString('userId', staffId),
        prefs.setString('staffId', staffId),
        prefs.setString('staffPhoneNumber', mobileNumber),
        prefs.setString('staffRegionId', staffDetails.staffRegionId),
      ]);

      // Load warehouse data asynchronously to prevent blocking
      Future.microtask(() => getWarehousePending());

      authProvider.notifyListeners();
      notifyListeners();

      return true;
    } catch (e) {
      debugPrint('Error logging in store manager: $e');
      return false;
    }
  }

  bool _isStaffLoaded = false;

  // lode previus current user.......
  Future<void> loadSavedStaffDetails() async {
    if (_isStaffLoaded || currentStaffDetails != null) {
      print('⚡ loadSavedStaffDetails() — already loaded or loading, skipping.');
      return;
    }
    _isStaffLoaded = true;
    print("=== loadSavedStaffDetails() STARTED ===");

    try {
      print("Step 1: Getting SharedPreferences instance...");
      final prefs = await SharedPreferences.getInstance();
      print("Step 1: SharedPreferences loaded successfully");

      final savedPhone = prefs.getString('staffPhoneNumber');
      final savedRegionId =
          (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId')); // just for logging

      print("Step 2: Saved Phone from prefs: ${savedPhone ?? 'NULL'}");
      print("Step 2: Saved RegionId from prefs: ${savedRegionId ?? 'NULL'}");

      if (savedPhone == null || savedPhone.isEmpty) {
        print(
            "ERROR: Phone number is null or empty → User not logged in. Exiting function.");
        return;
      }

      print(
          "Step 3: Querying Firestore for STAFF_DETAILS with phone: $savedPhone and role: Store Manager");

      final staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: savedPhone)
          .where('STAFF_JOB_ROLE', isEqualTo: "Store Manager")
          .limit(1)
          .get();

      print(
          "Step 3: Firestore query completed. Docs found: ${staffSnapshot.docs.length}");

      if (staffSnapshot.docs.isEmpty) {
        print(
            "WARNING: No staff document found for this phone + Store Manager role.");
        return;
      }

      final doc = staffSnapshot.docs.first;
      final staffData = doc.data();

      print("Step 4: Document fetched successfully. Document ID: ${doc.id}");
      print("Step 4: Raw staffData keys: ${staffData.keys.toList()}");

      // Deactivated check (uncommented + improved)
      final bool isDeactivated = staffData['isDeactivated'] == true;
      if (isDeactivated) {
        print(
            "ERROR: Store manager account is deactivated! (isDeactivated = true)");
        // TODO: Call logout if needed
        // await logout(context);
        return;
      }

      // Safe date formatter
      String formatDate(dynamic value) {
        print("Formatting date field: ${value.runtimeType} → $value");
        if (value == null) return '';
        if (value is Timestamp) {
          try {
            final formatted = DateFormat('dd-MM-yyyy').format(value.toDate());
            print("Timestamp formatted to: $formatted");
            return formatted;
          } catch (e) {
            print("ERROR formatting Timestamp: $e");
            return '';
          }
        }
        if (value is String) {
          print("String date returned as-is: $value");
          return value;
        }
        print("Unknown date type, returning empty");
        return '';
      }

      final addedDate = formatDate(staffData['ADDED_TIME']);
      final vacationFrom = formatDate(staffData['VACATION_FROM']);
      final vacationTo = formatDate(staffData['VACATION_TO']);

      print(
          "Step 5: Dates formatted → Added: $addedDate, VacationFrom: $vacationFrom, VacationTo: $vacationTo");

      // Safe list conversion (this is a very common crash point)
      List<String> safeStringList(dynamic value, String fieldName) {
        print(
            "Converting list for field: $fieldName → Type: ${value?.runtimeType}");
        if (value == null) {
          print("$fieldName was null → returning empty list");
          return [];
        }
        if (value is List) {
          try {
            final list = value.map((e) => e.toString()).toList();
            print("$fieldName converted successfully. Length: ${list.length}");
            return list;
          } catch (e) {
            print("ERROR converting $fieldName to List<String>: $e");
            return [];
          }
        }
        print("$fieldName is not a List → returning empty");
        return [];
      }

      final staffDetails = StaffDetailsClass(
        staffData['TRANSFER_TO_ROUTE_NUMBER']?.toString() ?? '',
        staffData['SECTION']?.toString() ?? '',
        staffData['TRANSFER_TO_ROUTE_ID']?.toString() ?? '',
        staffData['STAFF_JOB_ROLE']?.toString() ?? '',
        doc.id,
        staffData['STAFF_REGION']?.toString() ?? '',
        staffData['STAFF_REGION_ID']?.toString() ?? '',
        staffData['STAFF_EMPLOYEE_ID']?.toString() ?? '',
        staffData['STAFF_EMIRATES_ID']?.toString() ?? '',
        staffData['STAFF_NAME']?.toString() ?? '',
        staffData['STAFF_IMAGE']?.toString() ?? '',
        staffData['STAFF_PHONE_NUMBER']?.toString() ?? '',
        staffData['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
        staffData['STAFF_LATITUDE']?.toString() ?? '',
        staffData['STAFF_LONGITUDE']?.toString() ?? '',
        safeStringList(staffData['STAFF_ROUTE'], 'STAFF_ROUTE'),
        safeStringList(staffData['STAFF_ROUTE_ID'], 'STAFF_ROUTE_ID'),
        staffData['ACTIVE_CUSTOMER']?.toString() ?? '',
        staffData['VACATION_STATUS']?.toString() ?? '',
        addedDate,
        vacationFrom,
        vacationTo,
        staffData['CREDIT_LIMIT'] ?? 0,
        isDeactivated: isDeactivated,
      );

      print("Step 6: StaffDetailsClass object created successfully");
      print("Staff Name: ${staffDetails.staffName}");
      print("Staff Phone: ${staffDetails.staffPhoneNumber}");
      print("Staff Role: ${staffDetails.staffJobRole}");
      print("Staff Region ID: ${staffDetails.staffRegionId}");
      print("Routes count: ${staffDetails.staffRoute.length}");

      currentStaffDetails = staffDetails;

      print("Step 7: Saving essential data to SharedPreferences...");

      // Only save essential data during login - load other data asynchronously
      await prefs.setString('staffPhoneNumber', staffDetails.staffPhoneNumber);
      await prefs.setString('staffRegionId', staffDetails.staffRegionId);
      await prefs.setString('staffRegionName', staffDetails.staffRegion ?? '');
      await prefs.setString('staffName', staffDetails.staffName ?? '');
      await prefs.setString('staffImage', staffDetails.staffImage ?? '');
      await prefs.setString('staffId', staffDetails.staffId);
      await prefs.setString('userId', staffDetails.staffId);
      await prefs.setStringList('staffRoute', staffDetails.staffRoute);
      await prefs.setStringList('staffRouteId', staffDetails.staffRouteId);

      print("Step 8: SharedPreferences updated successfully");

      // Load non-critical data asynchronously after login to prevent blocking
      _loadNonCriticalDataAsync();

      print("Step 9: Calling notifyListeners()...");
      notifyListeners();
      print("=== loadSavedStaffDetails() COMPLETED SUCCESSFULLY ===");
    } catch (e, stackTrace) {
      print("=== CRASH DETECTED in loadSavedStaffDetails() ===");
      print("Error: $e");
      print("Stack Trace:\n$stackTrace");
      // Optionally send to Crashlytics here
    }
  }

  void resetStaffState() {
    _isStaffLoaded = false;
    currentStaffDetails = null;
    print("🔄 Staff state reset done");
  }

  // Load non-critical data asynchronously to prevent login blocking
  void _loadNonCriticalDataAsync() {
    print("🔄 Starting async loading of non-critical data...");

    // Use Future.microtask to run after current event loop
    Future.microtask(() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
      try {
        print(
            "📊 Loading sales executives, routes, executives, warehouse & vendors in parallel...");
        await Future.wait([
          fetchSalesExecutives(),
          getStoreManagerApprovalPendingRoute(regionId: staffRegionId),
          getStoreManagerApprovalPendingExecutive(regionId: staffRegionId),
          fetchDailyClosingCounts(),
          getWarehousePending(),
          fetchVendors(),
        ]);

        print("✅ All non-critical data loaded successfully");
        notifyListeners();
      } catch (e) {
        print("❌ Error loading non-critical data: $e");
      }
    });
  }

// all inventory reports ...........

  List<List<String>> inventoryInRows = [];
  List<List<String>> inventoryOutRows = [];
  List<List<String>> routeRows = [];
  List<List<String>> executiveRow = [];
  List<List<String>> wareHouseRow = [];

  List<List<String>> allInventoryRowsMaster = [];
  List<List<String>> allRouteRowsMaster = [];
  List<List<String>> allExecutiveRowsMaster = [];
  List<List<String>> allWareHouseRowsMaster = [];

  // Inventory ...........

  DocumentSnapshot? lastInventoryReportDoc;
  bool hasMoreInventoryReports = true;
  bool isLoadingInventoryReports = false;
  List<DocumentSnapshot> inventoryInPageSnapshots = [];
  List<DocumentSnapshot> inventoryOutPageSnapshots = [];
  bool _isLoadincgStockTab = false;
  bool get isLoadingStockTab => _isLoadincgStockTab;

  void setLoading(bool value) {
    _isLoadincgStockTab = value;
    notifyListeners();
  }

  // Future<List<List<String>>> getInventoryInOutReports(
  //   String status, {
  //   String? productId,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   bool isNextPage = false,
  //   bool isJump = false,
  // }) async {
  //   try {
  //     isLoadingInventoryReports = true;
  //     inventoryInRows.clear();
  //     inventoryOutRows.clear();
  //
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //
  //     DateTime day = DateTime.now();
  //     String queryFromDate;
  //     String queryToDate;
  //     if (fromDate != null) {
  //       queryFromDate = "${fromDate.year}-${fromDate.month.toString().padLeft(2,'0')}-${fromDate.day.toString().padLeft(2,'0')} 00:00:00";
  //     } else {
  //       queryFromDate = "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')} 00:00:00";
  //     }
  //
  //     if (toDate != null) {
  //       queryToDate = "${toDate.year}-${toDate.month.toString().padLeft(2,'0')}-${toDate.day.toString().padLeft(2,'0')} 23:59:59";
  //     } else if (fromDate == null) {
  //       queryToDate = "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')} 23:59:59";
  //     } else {
  //       return [];
  //     }
  //     Query query = db
  //         .collection('STOCK_TRANSFER')
  //         .where('INVENTORY_STATUS', isEqualTo: status)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
  //         .where('REGION_ID', isEqualTo: staffRegionId)
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(perPageLimit);
  //
  //     List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
  //         ? inventoryInPageSnapshots
  //         : inventoryOutPageSnapshots;
  //
  //     if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
  //       query = query.startAfterDocument(lastInventoryReportDoc!);
  //     } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
  //       final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
  //       query = query.startAtDocument(prevDoc);
  //     }
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //     final docs = querySnapshot.docs;
  //
  //     if (docs.isEmpty) {
  //       return [];
  //     }
  //
  //     if (docs.isNotEmpty) {
  //       lastInventoryReportDoc = docs.last;
  //       if (isNextPage || (!isNextPage && !isJump)) {
  //         pageSnapshotList.add(docs.first);
  //       } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
  //         pageSnapshotList.removeLast();
  //       }
  //     } else {
  //       hasMoreInventoryReports = false;
  //     }
  //     if (status == 'Inventory In') {
  //       inventoryInRows.clear();
  //     } else {
  //       inventoryOutRows.clear();
  //     }
  //
  //     List<List<String>> rows = [];
  //     int docIndex = 0;
  //
  //     String? selectedProductName;
  //     String? selectedProductType;
  //     bool hasAddedRowForDoc = false;
  //     if (productId != null) {
  //       try {
  //         final product = allProducts.firstWhere(
  //           (product) => product.productId == productId,
  //         );
  //         selectedProductName = product.productName;
  //
  //         if (selectedProductName != null) {
  //           if (selectedProductName.toLowerCase().contains('empty') &&
  //               selectedProductName.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'EMPTY_BOTTLE';
  //           } else if (selectedProductName.toLowerCase().contains('filled') &&
  //               selectedProductName.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'FILLED_BOTTLE';
  //           }
  //         }
  //       } catch (e) {
  //         selectedProductName = null;
  //       }
  //     }
  //
  //     for (var doc in docs) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //       // DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();
  //       DateTime documentDate;
  //
  //       final addedDate = data['ADDED_DATE'];
  //
  //       if (addedDate is Timestamp) {
  //         documentDate = addedDate.toDate();
  //       } else if (addedDate is String) {
  //         documentDate = DateTime.parse(addedDate);
  //       } else {
  //         // fallback (optional)
  //         documentDate = DateTime.now();
  //       }
  //
  //       bool passesDateFilter = true;
  //       if (fromDate != null) {
  //         DateTime fromDateStart =
  //             DateTime(fromDate.year, fromDate.month, fromDate.day);
  //         if (documentDate.isBefore(fromDateStart)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //       if (toDate != null && passesDateFilter) {
  //         DateTime toDateEnd =
  //             DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //         if (documentDate.isAfter(toDateEnd)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //
  //       if (!passesDateFilter) {
  //         continue;
  //       }
  //
  //       docIndex++;
  //       final timeFormatter = DateFormat('hh:mm a');
  //       String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
  //       String timeStr = timeFormatter.format(documentDate);
  //       String unitName = data['UNIT_NAME'] ?? '';
  //       String purchaseFrom = data['PURCHASE_FROM'] ?? '';
  //       int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //       int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //       String particulars = unitName;
  //       if (unitName == 'Purchase' && purchaseFrom.isNotEmpty) {
  //         particulars = 'Purchase - ($purchaseFrom)';
  //       }
  //
  //       String? originalProductId = productId;
  //       int rowsAddedForThisDoc = 0;
  //       if (emptyBottles > 0) {
  //         if (selectedProductName == null ||
  //             selectedProductType == 'EMPTY_BOTTLE') {
  //           rows.add([
  //             dateStr,
  //             timeStr,
  //             particulars,
  //             'Empty 5 Gallon Bottle',
  //             emptyBottles.toString(),
  //             '0',
  //             docIndex.toString()
  //           ]);
  //           hasAddedRowForDoc = true;
  //         } else {
  //           print('Skipped Empty Bottle - Filter Type: $selectedProductType');
  //         }
  //       }
  //
  //       if (filledBottles > 0) {
  //         if (selectedProductName == null ||
  //             selectedProductType == 'FILLED_BOTTLE') {
  //           rows.add([
  //             dateStr,
  //             timeStr,
  //             particulars,
  //             'Filled 5 Gallon Bottle',
  //             filledBottles.toString(),
  //             '0',
  //             docIndex.toString()
  //           ]);
  //           hasAddedRowForDoc = true;
  //         } else {
  //           print('Skipped Filled Bottle - Filter Type: $selectedProductType');
  //         }
  //       }
  //       if (data['OTHER_PRODUCTS'] != null) {
  //         List<dynamic> products = data['OTHER_PRODUCTS'];
  //         for (var product in products) {
  //           String currentProductId = product['productId'] ?? '';
  //           if (originalProductId == null ||
  //               originalProductId == currentProductId) {
  //             String productName = product['productName'] ?? 'Unknown Product';
  //             rows.add([
  //               dateStr,
  //               timeStr,
  //               particulars,
  //               productName,
  //               (product['quantity'] ?? 0).toString(),
  //               '0',
  //               docIndex.toString()
  //             ]);
  //             rowsAddedForThisDoc++;
  //           } else {}
  //         }
  //       }
  //     }
  //     if (status == 'Inventory In') {
  //       inventoryInRows.addAll(rows);
  //     } else if (status == 'Inventory Out' || status == 'OUT') {
  //       inventoryOutRows.addAll(rows);
  //     }
  //     notifyListeners();
  //     return rows;
  //   } catch (e) {
  //     print('ERROR in getInventoryInOutReports: $e');
  //     print('Stack trace: ${StackTrace.current}');
  //     return [];
  //   } finally {
  //     isLoadingInventoryReports = false;
  //     print("Set isLoadingInventoryReports = false");
  //   }
  // }
  /// ===============================
  /// PAGINATION VARIABLES
  /// ===============================

  /// page -> rows cache
  Map<int, List<List<String>>> inventoryPageCache = {};

  /// firestore last docs
  List<DocumentSnapshot> inventoryLastDocs = [];

  static String formatCouponRangeString(dynamic coupon, [Map<String, dynamic>? docData]) {
    docData ??= const {};
    List<String> ranges = [];

    if (coupon is Map) {
      String defaultSeries = (coupon['SERIES_NAME'] ??
              coupon['seriesName'] ??
              coupon['serialNumber'] ??
              coupon['SERIAL_NUMBER'] ??
              docData['SERIES_NAME'] ??
              docData['seriesName'] ??
              '')
          .toString()
          .trim();

      // 1. Multiple book ranges if present
      if (coupon['BOOK_RANGES'] is List && (coupon['BOOK_RANGES'] as List).isNotEmpty) {
        for (var r in (coupon['BOOK_RANGES'] as List)) {
          if (r is Map) {
            var sSerial = r['START_SERIAL'] ?? r['startSerial'];
            var eSerial = r['END_SERIAL'] ?? r['endSerial'];
            if (sSerial != null && eSerial != null && sSerial.toString().trim().isNotEmpty && eSerial.toString().trim().isNotEmpty) {
              ranges.add("Serial: $sSerial - $eSerial");
            } else {
              var sb = r['START_BOOK'] ?? r['startBook'];
              var eb = r['END_BOOK'] ?? r['endBook'];
              var ser = (r['SERIES_NAME'] ?? r['seriesName'] ?? defaultSeries).toString().trim();
              if (sb != null && eb != null) {
                String sStr = sb.toString().trim();
                String eStr = eb.toString().trim();
                bool sHasSer = RegExp(r'^[A-Za-z]').hasMatch(sStr);
                String serPrefix = (!sHasSer && ser.isNotEmpty) ? "$ser " : "";
                ranges.add("Book: $serPrefix$sStr - $serPrefix$eStr");
              }
            }
          }
        }
      }

      // 2. Single start/end book
      if (ranges.isEmpty) {
        var startBook = coupon['START_BOOK'] ??
            coupon['startBook'] ??
            coupon['startBookNumber'] ??
            coupon['START_BOOK_NUMBER'] ??
            docData['START_BOOK_NUMBER'] ??
            docData['START_BOOK'];
        var endBook = coupon['END_BOOK'] ??
            coupon['endBook'] ??
            coupon['endBookNumber'] ??
            coupon['END_BOOK_NUMBER'] ??
            docData['END_BOOK_NUMBER'] ??
            docData['END_BOOK'];

        if (startBook != null && endBook != null && startBook.toString().trim().isNotEmpty && endBook.toString().trim().isNotEmpty) {
          String sStr = startBook.toString().trim();
          String eStr = endBook.toString().trim();
          bool sHasSer = RegExp(r'^[A-Za-z]').hasMatch(sStr);
          String serPrefix = (!sHasSer && defaultSeries.isNotEmpty) ? "$defaultSeries " : "";
          ranges.add("Book: $serPrefix$sStr - $serPrefix$eStr");
        }
      }

      // 3. Serial start / end numbers
      if (ranges.isEmpty) {
        var startSerial = coupon['START_SERIAL'] ?? coupon['startSerial'];
        var endSerial = coupon['END_SERIAL'] ?? coupon['endSerial'];
        if (startSerial != null && endSerial != null && startSerial.toString().trim().isNotEmpty && endSerial.toString().trim().isNotEmpty) {
          ranges.add("Serial: $startSerial - $endSerial");
        }
      }

      // 4. Book IDs
      if (ranges.isEmpty) {
        var bookIds = coupon['bookIds'] ?? docData['bookIds'];
        if (bookIds is List && bookIds.isNotEmpty) {
          if (bookIds.length == 1) {
            ranges.add("Book: ${bookIds.first}");
          } else {
            ranges.add("Book: ${bookIds.first} - ${bookIds.last}");
          }
        }
      }

      // 5. Leaf range if available
      var firstLeaf = coupon['FIRST_LEAF'] ?? coupon['firstLeaf'] ?? docData['FIRST_LEAF'];
      var lastLeaf = coupon['LAST_LEAF'] ?? coupon['lastLeaf'] ?? docData['LAST_LEAF'];
      if (firstLeaf != null && lastLeaf != null && firstLeaf.toString().trim().isNotEmpty && lastLeaf.toString().trim().isNotEmpty) {
        ranges.add("Leaf: $firstLeaf - $lastLeaf");
      }
    }

    return ranges.join(';;;');
  }

  /// ===============================
  /// MAIN FUNCTION
  /// ===============================

  Future<List<List<String>>> getInventoryInOutReports(
    String status, {
    int? page,
    int? limit,
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
  }) async {
    try {
      isLoadingInventoryReports = true;
      notifyListeners();

      if (limit != null) {
        perPageLimit = limit;
      }
      final int effectiveLimit = limit ?? perPageLimit;
      final int targetPage = page ?? 1;

      if (isInitial || allInventoryRowsMaster.isEmpty || targetPage == 1) {
        currentPage = 1;
        inventoryInRows.clear();
        inventoryOutRows.clear();
        allInventoryRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
        DateTime now = DateTime.now();

        DateTime queryFrom = fromDate ?? now;
        DateTime queryTo = toDate ?? now;

        DateTime queryFromDay = DateTime(queryFrom.year, queryFrom.month, queryFrom.day);
        DateTime queryToDay = DateTime(queryTo.year, queryTo.month, queryTo.day, 23, 59, 59);

        Query baseQuery = db
            .collection('STOCK_TRANSFER')
            .where('INVENTORY_STATUS', isEqualTo: status)
            .where('REGION_ID', isEqualTo: staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(queryFromDay))
            .where('ADDED_DATE', isLessThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(queryToDay))
            .orderBy('ADDED_DATE', descending: true);

        String? selectedProductType;
        if (productId != null && productId != 'All') {
          try {
            final product = allProducts.firstWhere((e) => e.productId == productId);
            String productName = product.productName.toLowerCase();
            if (productName.contains('empty') && productName.contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (productName.contains('filled') && productName.contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          } catch (_) {}
        }

        QuerySnapshot querySnapshot = await baseQuery.get();
        final docs = querySnapshot.docs;

        List<List<String>> allRows = [];
        int docIndex = 0;

        for (var doc in docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          DateTime documentDate;
          final addedDate = data['ADDED_DATE'];

          if (addedDate is Timestamp) {
            documentDate = addedDate.toDate();
          } else if (addedDate is String) {
            documentDate = DateTime.tryParse(addedDate) ?? DateTime.now();
          } else {
            continue;
          }

          String dateStr = DateFormat('dd/MM/yyyy').format(documentDate);
          String timeStr = DateFormat('hh:mm a').format(documentDate);
          String unitName = data['UNIT_NAME'] ?? '';
          String purchaseFrom = data['PURCHASE_FROM'] ?? '';
          String particulars = unitName == 'Purchase' && purchaseFrom.isNotEmpty
              ? 'Purchase - ($purchaseFrom)'
              : unitName;

          String regionName = (data['REGION_NAME'] ?? data['REGION'] ?? data['STAFF_REGION'] ?? data['TRANSFER_TO_REGION_NAME'] ?? data['REGION_ID'] ?? '').toString().trim();

          int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

          List<List<String>> tempRows = [];

          if (emptyBottles > 0 && (productId == null || productId == 'All' || selectedProductType == 'EMPTY_BOTTLE')) {
            String itemCode = data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['emptyFiveGallonBottleItemCode']?.toString() ?? '';
            tempRows.add([dateStr, timeStr, regionName, particulars, itemCode, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', '']);
          }

          if (filledBottles > 0 && (productId == null || productId == 'All' || selectedProductType == 'FILLED_BOTTLE')) {
            String itemCode = data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['filledFiveGallonBottleItemCode']?.toString() ?? '';
            tempRows.add([dateStr, timeStr, regionName, particulars, itemCode, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', '']);
          }

          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = data['OTHER_PRODUCTS'];
            for (var product in products) {
              String currentProductId = product['productId'] ?? '';
              if (productId == null || productId == 'All' || productId == currentProductId) {
                int qty = product['quantity'] ?? 0;
                if (qty > 0) {
                  String itemCode = product['ITEM_CODE'] ?? product['itemCode'] ?? '';
                  tempRows.add([
                    dateStr,
                    timeStr,
                    regionName,
                    particulars,
                    itemCode,
                    product['productName'] ?? 'Unknown Product',
                    qty.toString(),
                    '0',
                    '',
                  ]);
                }
              }
            }
          }

          // Coupons for Inventory In / OUT and when no product/All is selected (or specific coupon selected)
          if ((status == 'Inventory In' || status == 'OUT') && data['COUPONS'] != null) {
            List<dynamic> coupons = data['COUPONS'];
            for (var coupon in coupons) {
              String currentCouponId = (coupon['couponId'] ?? coupon['COUPON_ID'] ?? coupon['docId'] ?? '').toString();
              String currentCouponName = (coupon['couponName'] ?? coupon['name'] ?? '').toString();
              if (productId == null ||
                  productId == 'All' ||
                  productId == currentCouponId ||
                  productId == currentCouponName) {
                int qty = coupon['quantity'] ?? 0;
                if (qty > 0) {
                  String itemCode = coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
                  String couponName = currentCouponName.isNotEmpty ? currentCouponName : 'Unknown Coupon';
                  String rangeStr = formatCouponRangeString(coupon, data);
                  String displayProduct = rangeStr.isNotEmpty ? "$couponName|||$rangeStr" : couponName;
                  tempRows.add([
                    dateStr,
                    timeStr,
                    regionName,
                    particulars,
                    itemCode,
                    displayProduct,
                    qty.toString(),
                    '0',
                    '',
                  ]);
                }
              }
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allInventoryRowsMaster = List.from(allRows);
        totalPageStoremanager = (allRows.length / effectiveLimit).ceil();
        if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      }

      currentPage = targetPage.clamp(1, totalPageStoremanager > 0 ? totalPageStoremanager : 1);
      final startIndex = (currentPage - 1) * effectiveLimit;
      final pagedRows = allInventoryRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      if (status == 'Inventory In') {
        inventoryInRows = List.from(pagedRows);
      } else {
        inventoryOutRows = List.from(pagedRows);
      }

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print("ERROR : $e");
      return [];
    } finally {
      isLoadingInventoryReports = false;
      notifyListeners();
    }
  }
  // Future<List<List<String>>> getInventoryInOutReports(
  //     String status, {String? productId, DateTime? fromDate, DateTime? toDate, bool isNextPage = false, bool isJump = false,}) async {
  //   try {
  //     isLoadingInventoryReports = true;
  //
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //
  //     DateTime day = DateTime.now();
  //     DateTime queryFromDate;
  //     DateTime queryToDate;
  //
  //     if (fromDate != null) {
  //       queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day);
  //     } else {
  //       queryFromDate = DateTime(day.year, day.month, day.day);
  //     }
  //
  //     if (toDate != null) {
  //       queryToDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //     } else if (fromDate == null) {
  //       queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
  //     } else {
  //       return [];
  //     }
  //
  //     Query query = db
  //         .collection('STOCK_TRANSFER')
  //         .where('INVENTORY_STATUS', isEqualTo: status)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
  //         .where('REGION_ID', isEqualTo: staffRegionId)
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(perPageLimit);
  //
  //     List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
  //         ? inventoryInPageSnapshots
  //         : inventoryOutPageSnapshots;
  //
  //     if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
  //       query = query.startAfterDocument(lastInventoryReportDoc!);
  //     } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
  //       final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
  //       query = query.startAtDocument(prevDoc);
  //     }
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //     final docs = querySnapshot.docs;
  //
  //     if (docs.isEmpty) {
  //       return [];
  //     }
  //
  //     // Update pagination
  //     if (docs.isNotEmpty) {
  //       lastInventoryReportDoc = docs.last;
  //       if (isNextPage || (!isNextPage && !isJump)) {
  //         pageSnapshotList.add(docs.first);
  //       } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
  //         pageSnapshotList.removeLast();
  //       }
  //     } else {
  //       hasMoreInventoryReports = false;
  //     }
  //
  //     if (status == 'Inventory In') {
  //       inventoryInRows.clear();
  //     } else {
  //       inventoryOutRows.clear();
  //     }
  //
  //     List<List<String>> rows = [];
  //     int docIndex = 0;
  //
  //     // Get selected product name instead of productId
  //     String? selectedProductName;
  //     String? selectedProductType; // New: to identify bottle types
  //
  //     if (productId != null) {
  //       // For other products, get name from allProducts first
  //       try {
  //         final product = allProducts.firstWhere(
  //               (product) => product.productId == productId,
  //         );
  //         selectedProductName = product.productName;
  //
  //         // Check if it's a bottle type based on the actual product name
  //         if (selectedProductName != null) {
  //           if (selectedProductName!.toLowerCase().contains('empty') &&
  //               selectedProductName!.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'EMPTY_BOTTLE';
  //           } else if (selectedProductName!.toLowerCase().contains('filled') &&
  //               selectedProductName!.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'FILLED_BOTTLE';
  //           }
  //         }
  //       } catch (e) {
  //         selectedProductName = null;
  //       }
  //     }
  //
  //     print('Selected Product Name: $selectedProductName');
  //     print('Selected Product Type: $selectedProductType');
  //     print('Selected Product ID: $productId');
  //
  //     for (var doc in docs) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //       DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();
  //
  //       bool passesDateFilter = true;
  //       if (fromDate != null) {
  //         DateTime fromDateStart = DateTime(fromDate.year, fromDate.month, fromDate.day);
  //         if (documentDate.isBefore(fromDateStart)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //       if (toDate != null && passesDateFilter) {
  //         DateTime toDateEnd = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //         if (documentDate.isAfter(toDateEnd)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //
  //       if (!passesDateFilter) {
  //         continue;
  //       }
  //
  //       docIndex++;
  //       final timeFormatter = DateFormat('hh:mm a');
  //       String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
  //       String timeStr = timeFormatter.format(documentDate);
  //       String unitName = data['UNIT_NAME'] ?? '';
  //       int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //       int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //
  //       bool hasAddedRowForDoc = false;
  //
  //       // Handle Empty Bottles - TYPE BASED FILTERING
  //       if (emptyBottles > 0) {
  //         // If no filter OR filter is for empty bottle type
  //         if (selectedProductName == null || selectedProductType == 'EMPTY_BOTTLE') {
  //           rows.add([dateStr, timeStr, unitName, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', docIndex.toString()]);
  //           hasAddedRowForDoc = true;
  //           print('✅ Added Empty Bottle Row: $emptyBottles');
  //         } else {
  //           print('❌ Skipped Empty Bottle - Filter Type: $selectedProductType');
  //         }
  //       }
  //
  //       // Handle Filled Bottles - TYPE BASED FILTERING
  //       if (filledBottles > 0) {
  //         // If no filter OR filter is for filled bottle type
  //         if (selectedProductName == null || selectedProductType == 'FILLED_BOTTLE') {
  //           rows.add([dateStr, timeStr, unitName, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', docIndex.toString()]);
  //           hasAddedRowForDoc = true;
  //           print('✅ Added Filled Bottle Row: $filledBottles');
  //         } else {
  //           print('❌ Skipped Filled Bottle - Filter Type: $selectedProductType');
  //         }
  //       }
  //
  //       // Handle Other Products - NAME BASED FILTERING
  //       if (data['OTHER_PRODUCTS'] != null) {
  //         List<dynamic> products = data['OTHER_PRODUCTS'];
  //         for (var product in products) {
  //           String productName = product['productName'] ?? 'Unknown Product';
  //           // If no filter OR filter matches this product name OR it's not a bottle type
  //           if (selectedProductName == null ||
  //               (selectedProductType == null && selectedProductName == productName)) {
  //             rows.add([
  //               dateStr,
  //               timeStr,
  //               unitName,
  //               productName,
  //               (product['quantity'] ?? 0).toString(),
  //               '0',
  //               docIndex.toString()
  //             ]);
  //             hasAddedRowForDoc = true;
  //             print('✅ Added Other Product Row: $productName');
  //           } else {
  //             print('❌ Skipped Other Product: $productName - Filter: $selectedProductName');
  //           }
  //         }
  //       }
  //
  //       if (!hasAddedRowForDoc && selectedProductName != null) {
  //         print('⚠️ Document $docIndex does not contain product: $selectedProductName (Type: $selectedProductType)');
  //       }
  //     }
  //
  //     print('🔥 Total rows fetched: ${rows.length}');
  //
  //     if (status == 'Inventory In') {
  //       inventoryInRows.addAll(rows);
  //     } else if (status == 'Inventory Out' || status == 'OUT') {
  //       inventoryOutRows.addAll(rows);
  //     }
  //
  //     notifyListeners();
  //     return rows;
  //
  //   } catch (e) {
  //     print('ERROR in getInventoryInOutReports: $e');
  //     print('Stack trace: ${StackTrace.current}');
  //     return [];
  //   } finally {
  //     isLoadingInventoryReports = false;
  //     print("Set isLoadingInventoryReports = false");
  //   }
  // }

  Future<void> calculateTotalPages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      final countSnapshot = await db
          .collection('STOCK_TRANSFER')
          // .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .count()
          .get();

      int? totalDocs = countSnapshot.count;
      totalPageStoremanager = (totalDocs! / perPageLimit).ceil();

      // print('Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('Error getting document count: $e');
    }
  }

  // Routes.....

  List<List<String>> filteredRouteRows = [];
  bool isLoadingRouteReports = false;
  bool hasMoreRouteDocs = true;
  DocumentSnapshot? lastRouteDoc;
  List<DocumentSnapshot> routePageSnapshots = [];

  int pageSizeRoute = 10;

  // Future<List<List<String>>> getRouteTransferReports({
  //   String? productId,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   bool isNextPage = false,
  //   bool isJump = false,
  //   bool isPreviousPage = false,
  // }) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //     final firstDate =
  //         "${fromDate?.year}-${fromDate?.month.toString().padLeft(2,'0')}-${fromDate?.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endDate =
  //         "${toDate?.year}-${toDate?.month.toString().padLeft(2,'0')}-${toDate?.day.toString().padLeft(2,'0')} 23:59:59";
  //     Query query = FirebaseFirestore.instance
  //         .collection('STOCK_TRANSFER')
  //         .where('TRANSFER_TO', isEqualTo: "Route")
  //         .where('TRANSFER_STATUS', isEqualTo: "Approved")
  //         .where('REGION_ID', isEqualTo: staffRegionId);
  //     if (fromDate != null) {
  //       query = query.where(
  //         'ADDED_DATE',
  //         isGreaterThanOrEqualTo: firstDate,
  //       );
  //     }
  //
  //     if (toDate != null) {
  //       query = query.where(
  //         'ADDED_DATE',
  //         isLessThanOrEqualTo: endDate,
  //       );
  //     }
  //
  //     query = query
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(pageSizeRoute);
  //     QuerySnapshot snapshot = await query.get();
  //
  //     // Convert snapshot to simple maps
  //     final docs = snapshot.docs.map((d) => d.data()).toList();
  //
  //     final params = {
  //       "docs": docs,
  //       "productId": productId,
  //       "allProducts": allProducts
  //           .map((p) => {"id": p.productId, "name": p.productName})
  //           .toList()
  //     };
  //
  //     final rows = await compute(_processRouteReports, params);
  //
  //     routeRows
  //       ..clear()
  //       ..addAll(rows);
  //
  //     filteredRouteRows
  //       ..clear()
  //       ..addAll(rows);
  //
  //     notifyListeners();
  //
  //     return rows;
  //   } catch (e) {
  //     print('Error fetching route reports3333: $e');
  //     return [];
  //   }
  // }
  Map<int, List<List<String>>> routePageCache = {};

  /// stores last document of each page
  Map<int, DocumentSnapshot> routeLastDocs = {};
  DocumentSnapshot? routeLastDoc;

  Future<List<List<String>>> getRouteTransferReports({
    int? page,
    int? limit,
    String? productId,
    String? route,
    DateTime? fromDate,
    DateTime? toDate,
    bool isRefresh = false,
  }) async {
    try {
      isLoadingRouteReports = true;
      notifyListeners();

      if (limit != null) {
        pageSizeRoute = limit;
      }
      final int effectiveLimit = limit ?? pageSizeRoute;
      final int targetPage = page ?? 1;

      if (isRefresh || allRouteRowsMaster.isEmpty || targetPage == 1) {
        currentPageRoute = 1;
        routeRows.clear();
        filteredRouteRows.clear();
        allRouteRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

        final firstDate = fromDate != null 
            ? "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00"
            : "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')} 00:00:00";

        final endDate = toDate != null
            ? "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59"
            : "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')} 23:59:59";

        Query query = FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO', isEqualTo: "Route")
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('REGION_ID', isEqualTo: staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

        if (route != null && route.isNotEmpty) {
          query = query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: route);
        }

        query = query.orderBy('ADDED_DATE', descending: true);

        String? selectedProductType;
        if (productId != null && productId != 'All') {
          try {
            final product = allProducts.firstWhere((e) => e.productId == productId);
            String productName = product.productName.toLowerCase();
            if (productName.contains('empty') && productName.contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (productName.contains('filled') && productName.contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          } catch (_) {}
        }

        QuerySnapshot snapshot = await query.get();
        List docs = [];
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          bool matched = false;

          if (productId == null || productId == 'All') {
            matched = true;
          } else if (selectedProductType == 'EMPTY_BOTTLE') {
            int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
            if (empty > 0) matched = true;
          } else if (selectedProductType == 'FILLED_BOTTLE') {
            int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
            if (filled > 0) matched = true;
          } else {
            List<dynamic> products = data['OTHER_PRODUCTS'] ?? [];
            for (var product in products) {
              if (product['productId'] == productId) {
                matched = true;
                break;
              }
            }
            if (!matched && data['COUPONS'] != null) {
              List<dynamic> coupons = data['COUPONS'];
              for (var coupon in coupons) {
                if (coupon['couponId'] == productId ||
                    coupon['COUPON_ID'] == productId ||
                    coupon['couponName'] == productId) {
                  matched = true;
                  break;
                }
              }
            }
          }

          if (matched) {
            docs.add(data);
          }
        }

        final params = {
          "docs": docs,
          "page": 1,
          "pageSize": 1,
          "productId": productId,
          "allProducts": allProducts.map((p) => {"id": p.productId, "name": p.productName, "itemCode": p.itemCode}).toList(),
        };

        List<List<String>> allRows = _processRouteReports(params);
        for (int i = 0; i < allRows.length; i++) {
          allRows[i][allRows[i].length - 1] = (i + 1).toString();
        }

        allRouteRowsMaster = List.from(allRows);
        totalPageRoute = (allRows.length / effectiveLimit).ceil();
        if (totalPageRoute < 1) totalPageRoute = 1;
      }

      currentPageRoute = targetPage.clamp(1, totalPageRoute > 0 ? totalPageRoute : 1);
      final startIndex = (currentPageRoute - 1) * effectiveLimit;
      final pagedRows = allRouteRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      routeRows = List.from(pagedRows);
      filteredRouteRows = List.from(pagedRows);

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print('Error fetching route reports: $e');
      return [];
    } finally {
      isLoadingRouteReports = false;
      notifyListeners();
    }
  }

  List<List<String>> _processRouteReports(Map<String, dynamic> params) {
    final List docs = params["docs"];
    final String? productId = params["productId"];
    final List allProducts = params["allProducts"];

    final int page = params["page"];
    final int pageSize = params["pageSize"];

    List<List<String>> rows = [];

    /// GLOBAL SERIAL START
    int docIndex = ((page - 1) * pageSize);

    /// find selected product name
    String? selectedProductName;

    if (productId != null && productId.isNotEmpty) {
      Map<String, dynamic> matchedProduct = {};

      try {
        matchedProduct = allProducts.firstWhere(
          (p) => p["id"] == productId,
        );
      } catch (e) {
        matchedProduct = {};
      }

      if (matchedProduct.isNotEmpty) {
        selectedProductName = matchedProduct["name"];
      }
    }

    for (var data in docs) {
      DateTime addedDate;
      final rawDate = data['ADDED_DATE'];
      if (rawDate is String) {
        addedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
      } else if (rawDate is Timestamp) {
        addedDate = rawDate.toDate();
      } else {
        addedDate = DateTime.now();
      }

      DateTime? approvedDate;
      final rawApproved = data['APPROVED_DATE'];
      if (rawApproved != null && rawApproved != '') {
        if (rawApproved is String) {
          approvedDate = DateTime.tryParse(rawApproved);
        } else if (rawApproved is Timestamp) {
          approvedDate = rawApproved.toDate();
        }
      }

      docIndex++;

      String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
      String formattedTime = DateFormat('hh:mm a').format(addedDate);
      String approvedDateTimeStr = approvedDate != null 
          ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate) 
          : '';
      String requestedStaffType = (data['ADDED_BY_TYPE'] != null && data['ADDED_BY_TYPE'].toString().trim().isNotEmpty)
          ? data['ADDED_BY_TYPE'].toString().trim()
          : '-';
      String requestedStaffName = (data['ADDED_BY_NAME'] != null && data['ADDED_BY_NAME'].toString().trim().isNotEmpty)
          ? data['ADDED_BY_NAME'].toString().trim()
          : '-';
      String approvedStaffName = (data['APPROVED_BY_NAME'] != null && data['APPROVED_BY_NAME'].toString().trim().isNotEmpty)
          ? data['APPROVED_BY_NAME'].toString().trim()
          : '-';
      String regionName = (data['REGION_NAME'] ?? data['REGION'] ?? data['STAFF_REGION'] ?? data['TRANSFER_TO_REGION_NAME'] ?? data['REGION_ID'] ?? '').toString().trim();

      String routeNumber = '';

      if (data['TRANSFER_TO_ROUTE_NUMBER'] != null) {
        if (data['TRANSFER_TO_ROUTE_NUMBER'] is List) {
          List routeList = data['TRANSFER_TO_ROUTE_NUMBER'];

          if (routeList.isNotEmpty) {
            routeNumber = routeList[0].toString();
          }
        } else {
          routeNumber = data['TRANSFER_TO_ROUTE_NUMBER'].toString();
        }
      }

      int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

      int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';

      /// =========================
      /// FILLED BOTTLE FILTER
      /// =========================
      if ((selectedProductName == null ||
              selectedProductName == "Filled 5 Gallon Bottle" ||
              selectedProductName == "Filled Five Gallon Bottle") &&
          filled > 0) {
        String itemCode = data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['filledFiveGallonBottleItemCode']?.toString() ?? '';
        rows.add([
          formattedDate,
          formattedTime,
          requestedStaffType,
          requestedStaffName,
          approvedStaffName,
          approvedDateTimeStr,
          regionName,
          routeNumber,
          itemCode,
          "Filled 5 Gallon Bottle",
          transferType == 'LOADED' ? filled.toString() : '0',
          transferType == 'UNLOADED' ? filled.toString() : '0',
          "0",
          docIndex.toString()
        ]);
      }

      /// =========================
      /// EMPTY BOTTLE FILTER
      /// =========================
      if ((selectedProductName == null ||
              selectedProductName == "Empty 5 Gallon Bottle" ||
              selectedProductName == "Empty Five Gallon Bottle") &&
          empty > 0) {
        String itemCode = data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['emptyFiveGallonBottleItemCode']?.toString() ?? '';
        rows.add([
          formattedDate,
          formattedTime,
          requestedStaffType,
          requestedStaffName,
          approvedStaffName,
          approvedDateTimeStr,
          regionName,
          routeNumber,
          itemCode,
          "Empty 5 Gallon Bottle",
          transferType == 'LOADED' ? empty.toString() : '0',
          transferType == 'UNLOADED' ? empty.toString() : '0',
          "0",
          docIndex.toString()
        ]);
      }

      /// =========================
      /// OTHER PRODUCTS
      /// =========================
      List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];

      for (var product in otherProducts) {
        int quantity = product['quantity'] ?? 0;

        if (quantity > 0) {
          String productName = product['productName'] ?? 'Unknown Product';

          /// PRODUCT FILTER
          if (selectedProductName != null &&
              selectedProductName != productName) {
            continue;
          }

          String productTransferType = product['transferType'] ?? transferType;
          String itemCode = product['ITEM_CODE'] ?? product['itemCode'] ?? '';

          rows.add([
            formattedDate,
            formattedTime,
            requestedStaffType,
            requestedStaffName,
            approvedStaffName,
            approvedDateTimeStr,
            regionName,
            routeNumber,
            itemCode,
            productName,
            productTransferType == 'LOADED' ? quantity.toString() : '0',
            productTransferType == 'UNLOADED' ? quantity.toString() : '0',
            "0",
            docIndex.toString()
          ]);
        }
      }

      /// =========================
      /// COUPONS
      /// =========================
      if (data['COUPONS'] != null) {
        List<dynamic> coupons = data['COUPONS'];
        for (var coupon in coupons) {
          int quantity = coupon['quantity'] ?? 0;
          if (quantity > 0) {
            String couponName = coupon['couponName'] ?? coupon['name'] ?? 'Unknown Coupon';
            String couponId = (coupon['couponId'] ?? '').toString();
            if (selectedProductName != null &&
                selectedProductName != couponName &&
                selectedProductName != couponId) {
              continue;
            }
            String couponTransferType = coupon['transferType'] ?? transferType;
            String itemCode = coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
            String rangeStr = formatCouponRangeString(coupon, data);
            String displayProduct = rangeStr.isNotEmpty ? "$couponName|||$rangeStr" : couponName;
            rows.add([
              formattedDate,
              formattedTime,
              requestedStaffType,
              requestedStaffName,
              approvedStaffName,
              approvedDateTimeStr,
              regionName,
              routeNumber,
              itemCode,
              displayProduct,
              couponTransferType == 'LOADED' ? quantity.toString() : '0',
              couponTransferType == 'UNLOADED' ? quantity.toString() : '0',
              "0",
              docIndex.toString()
            ]);
          }
        }
      }
    }

    return rows;
  }

  // List<List<String>> _processRouteReports(Map<String, dynamic> params) {
  //   final List docs = params["docs"];
  //   final String? productId = params["productId"];
  //   final List allProducts = params["allProducts"];
  //   final int page = params["page"];
  //   final int pageSize = params["pageSize"];
  //
  //   List<List<String>> rows = [];
  //   /// GLOBAL SERIAL START
  //   int docIndex = ((page - 1) * pageSize);
  //
  //   for (var data in docs) {
  //     // DateTime addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
  //     DateTime addedDate;
  //
  //     final rawDate = data['ADDED_DATE'];
  //
  //     if (rawDate is String) {
  //       addedDate = DateTime.parse(rawDate);
  //     } else if (rawDate is Timestamp) {
  //       addedDate = rawDate.toDate();
  //     } else {
  //       addedDate = DateTime.now(); // fallback
  //     }
  //     docIndex++;
  //
  //     String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
  //     String formattedTime = DateFormat('hh:mm a').format(addedDate);
  //
  //     String routeNumber = '';
  //
  //     if (data['TRANSFER_TO_ROUTE_NUMBER'] != null) {
  //       if (data['TRANSFER_TO_ROUTE_NUMBER'] is List) {
  //         List routeList = data['TRANSFER_TO_ROUTE_NUMBER'];
  //         if (routeList.isNotEmpty) {
  //           routeNumber = routeList[0].toString();
  //         }
  //       } else {
  //         routeNumber = data['TRANSFER_TO_ROUTE_NUMBER'].toString();
  //       }
  //     }
  //
  //     int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //     int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //     String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';
  //
  //     if (filled > 0) {
  //       rows.add([
  //         formattedDate,
  //         formattedTime,
  //         routeNumber,
  //         "Filled 5 Gallon Bottle",
  //         transferType == 'LOADED' ? filled.toString() : '0',
  //         transferType == 'UNLOADED' ? filled.toString() : '0',
  //         "0",
  //         docIndex.toString()
  //       ]);
  //     }
  //
  //     if (empty > 0) {
  //       rows.add([
  //         formattedDate,
  //         formattedTime,
  //         routeNumber,
  //         "Empty 5 Gallon Bottle",
  //         transferType == 'LOADED' ? empty.toString() : '0',
  //         transferType == 'UNLOADED' ? empty.toString() : '0',
  //         "0",
  //         docIndex.toString()
  //       ]);
  //     }
  //
  //     List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
  //
  //     for (var product in otherProducts) {
  //       int quantity = product['quantity'] ?? 0;
  //
  //       if (quantity > 0) {
  //         String productTransferType = product['transferType'] ?? transferType;
  //
  //         rows.add([
  //           formattedDate,
  //           formattedTime,
  //           routeNumber,
  //           product['productName'] ?? 'Unknown Product',
  //           productTransferType == 'LOADED' ? quantity.toString() : '0',
  //           productTransferType == 'UNLOADED' ? quantity.toString() : '0',
  //           "0",
  //           docIndex.toString()
  //         ]);
  //       }
  //     }
  //   }
  //
  //   return rows;
  // }

  void applyRouteReportFilters() async {
    print("Starting route report filtering process...");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

    List<List<String>> filteredRows = List.from(routeRows);
    int originalCount = filteredRows.length;
    if (selectedRouteForCurrentReport != null &&
        selectedRouteForCurrentReport!.isNotEmpty) {
      for (int i = 0; i < filteredRows.length && i < 3; i++) {
        // print("Row $i: ${filteredRows[i]}");
      }

      filteredRows = filteredRows.where((row) {
        if (row.length > 5) {
          String routeInRow = row[5].toString().toLowerCase();
          String selectedRoute = selectedRouteForCurrentReport!.toLowerCase();

          bool matches = routeInRow.contains(selectedRoute);
          return matches;
        }
        return false;
      }).toList();

      // print("DEBUG: After route filtering: ${filteredRows.length} rows");
    }

    if (fromDateCurrentReportRoute != null &&
        toDateCurrentReportRoute != null) {}

    if (selectedRouteProduct != null && selectedRouteProduct!.isNotEmpty) {
      String productId = selectedRouteProduct!;

      print("DEBUG: Applying product filter for ID: $productId");
      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        // print("DEBUG: Product name found: $productName");

        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");

        // print("DEBUG: isFiveGallon: $isFiveGallonBottleProduct, isFilledBottle: $isFilledBottle, isEmptyBottle: $isEmptyBottle");

        if (isFiveGallonBottleProduct) {
          // Five gallon bottle filtering
          filteredRows = filteredRows.where((row) {
            if (row.length > 7) {
              String productNameInRow = row[7].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 7) {
              String productNameInRow = row[7];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }

        // print("DEBUG: After product filtering: ${filteredRows.length} rows");
      }
    }

    this.filteredRouteRows = filteredRows;
    notifyListeners();
  }

  // Add these variables to your provider class
  bool isLoadingExecutiveReports = false;
  bool hasMoreExecutiveDocs = true;
  DocumentSnapshot? lastExecutiveDoc;
  List<DocumentSnapshot> executivePageSnapshots = [];
  int pageSizeExecutive = 10; // You can adjust this as needed
  int currentPageExecutive = 1;
  int totalPageExecutive = 1;
  bool isExecutivePaginationReady = false;

  // Executive.....
  // Future<List<List<String>>> getExecutiveTransferReports({
  //   String? productId,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   bool isNextPage = false,
  //   bool isJump = false,
  //   bool isPreviousPage = false,
  // }) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //   print("regionId: $staffRegionId");
  //
  //   isLoadingExecutiveReports = true;
  //
  //   try {
  //     executiveRow.clear();
  //     filteredExecutiveRows.clear();
  //     DateTime day = DateTime.now();
  //     String queryFromDate;
  //     String queryToDate;
  //
  //     if (fromDate != null) {
  //       queryFromDate = "${fromDate.year}-${fromDate.month.toString().padLeft(2,'0')}-${fromDate.day.toString().padLeft(2,'0')} 00:00:00";
  //     } else {
  //       queryFromDate = "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')} 00:00:00";
  //     }
  //
  //     if (toDate != null) {
  //       queryToDate = "${toDate.year}-${toDate.month.toString().padLeft(2,'0')}-${toDate.day.toString().padLeft(2,'0')} 23:59:59";
  //     } else if (fromDate == null) {
  //       queryToDate = "${day.year}-${day.month.toString().padLeft(2,'0')}-${day.day.toString().padLeft(2,'0')} 23:59:59";
  //     } else {
  //       return [];
  //     }
  //
  //     Query query = FirebaseFirestore.instance
  //         .collection('STOCK_TRANSFER')
  //         .where('TRANSFER_TO', isEqualTo: "Sales Executive")
  //         .where('TRANSFER_STATUS', isEqualTo: "Approved")
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
  //         .where('REGION_ID', isEqualTo: staffRegionId)
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(pageSizeExecutive);
  //
  //     List<DocumentSnapshot> pageSnapshots = executivePageSnapshots;
  //
  //     if (isNextPage && lastExecutiveDoc != null) {
  //       query = query.startAfterDocument(lastExecutiveDoc!);
  //     } else if (isPreviousPage && pageSnapshots.length >= 2) {
  //       final prevPageStartDoc = pageSnapshots[pageSnapshots.length - 2];
  //       query = query.startAtDocument(prevPageStartDoc);
  //     }
  //
  //     QuerySnapshot snapshot = await query.get();
  //     final docs = snapshot.docs;
  //
  //     if (docs.isNotEmpty) {
  //       lastExecutiveDoc = docs.last;
  //
  //       if (isNextPage || (!isNextPage && !isPreviousPage && !isJump)) {
  //         executivePageSnapshots.add(docs.first);
  //       } else if (isPreviousPage && pageSnapshots.length > 1) {
  //         executivePageSnapshots.removeLast();
  //       }
  //     } else {
  //       hasMoreExecutiveDocs = false;
  //     }
  //
  //     List<List<String>> rows = [];
  //     int docIndex = 0;
  //
  //     for (var doc in docs) {
  //       docIndex++;
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //       DateTime addedDate = DateTime.now();
  //       if (data['ADDED_DATE'] != null) {
  //         if (data['ADDED_DATE'] is String) {
  //           addedDate = DateTime.tryParse(data['ADDED_DATE']) ?? DateTime.now();
  //         } else if (data['ADDED_DATE'] is Timestamp) {
  //           addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
  //         }
  //       }
  //       String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
  //       String formattedTime = DateFormat('hh:mm a').format(addedDate);
  //       String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
  //       int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //       int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //       String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';
  //
  //       // Handle 5-gallon bottles
  //       if (filled > 0) {
  //         rows.add([
  //           formattedDate,
  //           formattedTime,
  //           executiveName,
  //           "Filled 5 Gallon Bottle",
  //           transferType == 'LOADED' ? filled.toString() : '0',
  //           transferType == 'UNLOADED' ? filled.toString() : '0',
  //           "0",
  //           docIndex.toString()
  //         ]);
  //       }
  //       if (empty > 0) {
  //         rows.add([
  //           formattedDate,
  //           formattedTime,
  //           executiveName,
  //           "Empty 5 Gallon Bottle",
  //           transferType == 'LOADED' ? empty.toString() : '0',
  //           transferType == 'UNLOADED' ? empty.toString() : '0',
  //           "0",
  //           docIndex.toString()
  //         ]);
  //       }
  //
  //       // Handle other products
  //       List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
  //       for (var product in otherProducts) {
  //         int quantity = product['quantity'] ?? 0;
  //         String productTransferType = product['transferType'] ?? transferType;
  //         if (quantity > 0) {
  //           rows.add([
  //             formattedDate,
  //             formattedTime,
  //             executiveName,
  //             product['productName'] ?? 'Unknown Product',
  //             productTransferType == 'LOADED' ? quantity.toString() : '0',
  //             productTransferType == 'UNLOADED' ? quantity.toString() : '0',
  //             "0",
  //             docIndex.toString()
  //           ]);
  //         }
  //       }
  //     }
  //
  //     executiveRow.addAll(rows);
  //     filteredExecutiveRows = List.from(rows);
  //     notifyListeners();
  //     return rows;
  //   } catch (e) {
  //     print('Error in getExecutiveTransferReports: $e');
  //     return [];
  //   } finally {
  //     isLoadingExecutiveReports = false;
  //   }
  // }
  /// =======================================
  /// PAGINATION VARIABLES
  /// =======================================

  Map<int, List<List<String>>> executivePageCache = {};
  List<DocumentSnapshot> executiveLastDocs = [];
  DocumentSnapshot? executiveLastDoc;

  /// =======================================
  /// MAIN FUNCTION
  /// =======================================

  Future<List<List<String>>> getExecutiveTransferReports({
    int? page,
    int? limit,
    String? productId,
    String? executive,
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
  }) async {
    try {
      isLoadingExecutiveReports = true;
      notifyListeners();

      if (limit != null) {
        pageSizeExecutive = limit;
      }
      final int effectiveLimit = limit ?? pageSizeExecutive;
      final int targetPage = page ?? 1;

      if (isInitial || allExecutiveRowsMaster.isEmpty || targetPage == 1) {
        currentPageExecutive = 1;
        executiveRow.clear();
        filteredExecutiveRows.clear();
        allExecutiveRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
        DateTime now = DateTime.now();

        DateTime queryFrom = fromDate ?? now;
        DateTime queryTo = toDate ?? now;

        DateTime queryFromDay = DateTime(queryFrom.year, queryFrom.month, queryFrom.day);
        DateTime queryToDay = DateTime(queryTo.year, queryTo.month, queryTo.day, 23, 59, 59);

        Query query = FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO', isEqualTo: "Sales Executive")
            .where('TRANSFER_STATUS', isEqualTo: "Approved");

        if (staffRegionId != null && staffRegionId.isNotEmpty && staffRegionId != "All") {
          query = query.where('REGION_ID', isEqualTo: staffRegionId);
        }

        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(queryFromDay))
            .where('ADDED_DATE', isLessThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(queryToDay));

        if (executive != null && executive.isNotEmpty) {
          query = query.where('APPROVED_BY_NAME', isEqualTo: executive);
        }

        query = query.orderBy('ADDED_DATE', descending: true);

        String? selectedProductType;
        if (productId != null && productId != 'All') {
          try {
            final product = allProducts.firstWhere((e) => e.productId == productId);
            String productName = product.productName.toLowerCase();
            if (productName.contains('empty') && productName.contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (productName.contains('filled') && productName.contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          } catch (_) {}
        }

        QuerySnapshot snapshot = await query.get();
        List<List<String>> allRows = [];
        int docIndex = 0;

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          DateTime addedDate = data['ADDED_DATE'] is Timestamp
              ? (data['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString()) ?? DateTime.now();

          DateTime? approvedDate;
          final rawApproved = data['APPROVED_DATE'];
          if (rawApproved != null && rawApproved != '') {
            if (rawApproved is String) {
              approvedDate = DateTime.tryParse(rawApproved);
            } else if (rawApproved is Timestamp) {
              approvedDate = rawApproved.toDate();
            }
          }

          final timeFormatter = DateFormat('hh:mm a');
          String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
          String formattedTime = timeFormatter.format(addedDate);
          String approvedDateTimeStr = approvedDate != null 
              ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate) 
              : '';
          String requestedStaffType = (data['ADDED_BY_TYPE'] != null && data['ADDED_BY_TYPE'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_TYPE'].toString().trim()
              : '-';
          String requestedStaffName = (data['ADDED_BY_NAME'] != null && data['ADDED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_NAME'].toString().trim()
              : '-';
          String approvedStaffName = (data['APPROVED_BY_NAME'] != null && data['APPROVED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['APPROVED_BY_NAME'].toString().trim()
              : '-';
          String regionName = (data['REGION_NAME'] ?? data['REGION'] ?? data['STAFF_REGION'] ?? data['TRANSFER_TO_REGION_NAME'] ?? data['REGION_ID'] ?? '').toString().trim();
          String executiveName = data['TRANSFER_TO_STAFF_NAME'] ?? data['EXECUTIVE_NAME'] ?? data['APPROVED_BY_NAME'] ?? data['STAFF_NAME'] ?? '';
          String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';

          int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

          List<List<String>> tempRows = [];

          if (productId == null || productId == 'All' || selectedProductType == 'FILLED_BOTTLE') {
            if (loadedFiveGallonBottle > 0) {
              String itemCode = data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['filledFiveGallonBottleItemCode']?.toString() ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                requestedStaffType,
                requestedStaffName,
                approvedStaffName,
                approvedDateTimeStr,
                regionName,
                executiveName,
                itemCode,
                "Filled 5 Gallon Bottle",
                transferType.toUpperCase() == 'LOADED' ? loadedFiveGallonBottle.toString() : '0',
                transferType.toUpperCase() == 'UNLOADED' ? loadedFiveGallonBottle.toString() : '0',
                ''
              ]);
            }
          }

          if (productId == null || productId == 'All' || selectedProductType == 'EMPTY_BOTTLE') {
            if (emptyFiveGallonBottle > 0) {
              String itemCode = data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['emptyFiveGallonBottleItemCode']?.toString() ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                requestedStaffType,
                requestedStaffName,
                approvedStaffName,
                approvedDateTimeStr,
                regionName,
                executiveName,
                itemCode,
                "Empty 5 Gallon Bottle",
                transferType.toUpperCase() == 'LOADED' ? emptyFiveGallonBottle.toString() : '0',
                transferType.toUpperCase() == 'UNLOADED' ? emptyFiveGallonBottle.toString() : '0',
                ''
              ]);
            }
          }

          List otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String productID = product['productId'] ?? '';
            if (productId != null && productId != 'All' && productId != productID) {
              continue;
            }
            int quantity = product['quantity'] ?? 0;
            String pTransferType = product['transferType'] ?? transferType;
            String productName = product['productName'] ?? '';

            if (quantity > 0) {
              String itemCode = product['ITEM_CODE'] ?? product['itemCode'] ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                requestedStaffType,
                requestedStaffName,
                approvedStaffName,
                approvedDateTimeStr,
                regionName,
                executiveName,
                itemCode,
                productName,
                pTransferType.toUpperCase() == 'LOADED' ? quantity.toString() : '0',
                pTransferType.toUpperCase() == 'UNLOADED' ? quantity.toString() : '0',
                ''
              ]);
            }
          }

          List coupons = data['COUPONS'] ?? [];
          for (var coupon in coupons) {
            String couponId = (coupon['couponId'] ?? coupon['COUPON_ID'] ?? '').toString();
            String couponName = (coupon['couponName'] ?? coupon['name'] ?? '').toString();
            if (productId != null && productId != 'All' && productId != couponId && productId != couponName) {
              continue;
            }
            int quantity = coupon['quantity'] ?? 0;
            String pTransferType = coupon['transferType'] ?? transferType;

            String rangeStr = formatCouponRangeString(coupon, data);
            String displayProduct = rangeStr.isNotEmpty ? "$couponName|||$rangeStr" : (couponName.isNotEmpty ? couponName : 'Unknown Coupon');

            if (quantity > 0) {
              String itemCode = coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                requestedStaffType,
                requestedStaffName,
                approvedStaffName,
                approvedDateTimeStr,
                regionName,
                executiveName,
                itemCode,
                displayProduct,
                pTransferType.toUpperCase() == 'LOADED' ? quantity.toString() : '0',
                pTransferType.toUpperCase() == 'UNLOADED' ? quantity.toString() : '0',
                ''
              ]);
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allExecutiveRowsMaster = List.from(allRows);
        totalPageExecutive = (allRows.length / effectiveLimit).ceil();
        if (totalPageExecutive < 1) totalPageExecutive = 1;
      }

      currentPageExecutive = targetPage.clamp(1, totalPageExecutive > 0 ? totalPageExecutive : 1);
      final startIndex = (currentPageExecutive - 1) * effectiveLimit;
      final pagedRows = allExecutiveRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      executiveRow = List.from(pagedRows);
      filteredExecutiveRows = List.from(pagedRows);

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print(
        'Error in getExecutiveTransferReports: $e',
      );

      return [];
    } finally {
      isLoadingExecutiveReports = false;

      notifyListeners();
    }
  }

  void applyExecutiveReportFilters() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

    List<List<String>> filteredRows = List.from(executiveRow);
    int originalCount = filteredRows.length;

    if (selectedExecutiveForCurrentReport != null &&
        selectedExecutiveForCurrentReport!.isNotEmpty) {
      filteredRows = filteredRows.where((row) {
        if (row.length > 5) {
          String executiveInRow = row[5].toString().toLowerCase();
          String selectedExecutive =
              selectedExecutiveForCurrentReport!.toLowerCase();
          bool matches = executiveInRow.contains(selectedExecutive);
          return matches;
        }
        return false;
      }).toList();
    }
    if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
      final fromDate = DateTime(fromDateExecutiveReport!.year,
          fromDateExecutiveReport!.month, fromDateExecutiveReport!.day);

      final toDate = DateTime(toDateExecutiveReport!.year,
          toDateExecutiveReport!.month, toDateExecutiveReport!.day, 23, 59, 59);

      filteredRows = filteredRows.where((row) {
        if (row.isEmpty || row[0].isEmpty) return false;

        try {
          final dateParts = row[0].split('/');
          if (dateParts.length == 3) {
            final year = int.tryParse(dateParts[0]);
            final month = int.tryParse(dateParts[1]);
            final day = int.tryParse(dateParts[2]);

            if (year != null && month != null && day != null) {
              final rowDate = DateTime(year, month, day);

              bool isInRange = (rowDate.isAtSameMomentAs(fromDate) ||
                      rowDate.isAfter(fromDate)) &&
                  (rowDate.isAtSameMomentAs(toDate) ||
                      rowDate.isBefore(toDate));
              return isInRange;
            }
          }
        } catch (e) {
          print("Error parsing date: $e for row: ${row[0]}");
        }
        return false;
      }).toList();
    }
    if (selectedSalesExecutiveProduct != null &&
        selectedSalesExecutiveProduct!.isNotEmpty) {
      String productId = selectedSalesExecutiveProduct!;

      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon") ||
                productName.toLowerCase().contains("5-gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");
        if (isFiveGallonBottleProduct) {
          filteredRows = filteredRows.where((row) {
            if (row.length > 7) {
              String productNameInRow = row[7].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 7) {
              String productNameInRow = row[7];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }
      }
    }
    print("called this functuons");

    this.filteredExecutiveRows = filteredRows;
    notifyListeners();
  }

// ware house.........
  bool isLoadingWareHouseReports = false;
  bool hasMoreWareHouseReports = true;
  DocumentSnapshot? wareHouseLastDoc;

  Future<List<List<String>>> getWareHouseTransferReports({
    int? page,
    int? limit,
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
  }) async {
    try {
      isLoadingWareHouseReports = true;
      notifyListeners();

      if (limit != null) {
        pageSize = limit;
      }
      final int effectiveLimit = limit ?? pageSize;
      final int targetPage = page ?? 1;

      if (isInitial || allWareHouseRowsMaster.isEmpty || targetPage == 1) {
        currentPageWareHouse = 1;
        wareHouseRow.clear();
        allWareHouseRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
        bool isFiveGallonBottleProduct = false;
        bool isFilledBottle = false;
        bool isEmptyBottle = false;

        if (productId != null && productId != 'All') {
          String productName = '';
          try {
            final selectedProduct = allProducts.firstWhere(
              (product) => product.productId == productId,
            );
            productName = selectedProduct.productName.toLowerCase();
          } catch (e) {
            productName = '';
          }

          isFiveGallonBottleProduct = productName.contains("five gallon") ||
              productName.contains("5 gallon") ||
              productName.contains("5-gallon");

          isFilledBottle = productName.contains("filled");
          isEmptyBottle = productName.contains("empty");
        }

        DateTime day = DateTime.now();
        String queryFromDate = fromDate != null
            ? "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00"
            : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";

        String queryToDate = toDate != null
            ? "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59"
            : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

        Query query = FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
            .where("TYPE", isEqualTo: 'wareHouse');

        if (staffRegionId != null && staffRegionId.isNotEmpty) {
          query = query.where('PARTICIPANTS', arrayContains: staffRegionId);
        }

        query = query.orderBy('ADDED_DATE', descending: true);

        QuerySnapshot stockTransferSnapshot = await query.get();
        List combinedDocs = stockTransferSnapshot.docs;
        List<List<String>> allRows = [];
        int docIndex = 0;

        for (var doc in combinedDocs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          DateTime addedDate = data['ADDED_DATE'] is Timestamp
              ? (data['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString()) ?? DateTime.now();

          DateTime? approvedDate;
          final rawApproved = data['APPROVED_DATE'];
          if (rawApproved != null && rawApproved != '') {
            if (rawApproved is String) {
              approvedDate = DateTime.tryParse(rawApproved);
            } else if (rawApproved is Timestamp) {
              approvedDate = rawApproved.toDate();
            }
          }

          String transferTo = data['TRANSFER_TO'] ?? '';
          final timeFormatter = DateFormat('hh:mm a');
          String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
          String formattedTime = timeFormatter.format(addedDate);
          String approvedDateTimeStr = approvedDate != null 
              ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate) 
              : '';

          String regionName = (data['REGION_NAME'] ?? data['REGION'] ?? data['STAFF_REGION'] ?? data['TRANSFER_TO_REGION_NAME'] ?? data['REGION_ID'] ?? '').toString().trim();

          int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

          List<List<String>> tempRows = [];

          if (productId == null || productId == 'All' || isFiveGallonBottleProduct) {
            if (loadedFiveGallonBottle > 0 && ((!isFilledBottle && !isEmptyBottle) || isFilledBottle)) {
              String itemCode = data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['filledFiveGallonBottleItemCode']?.toString() ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                regionName,
                transferTo,
                itemCode,
                "Filled 5 Gallon Bottle",
                loadedFiveGallonBottle.toString(),
                '0',
                '0',
                ''
              ]);
            }

            if (emptyFiveGallonBottle > 0 && ((!isFilledBottle && !isEmptyBottle) || isEmptyBottle)) {
              String itemCode = data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ?? data['emptyFiveGallonBottleItemCode']?.toString() ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                regionName,
                transferTo,
                itemCode,
                "Empty 5 Gallon Bottle",
                emptyFiveGallonBottle.toString(),
                '0',
                '0',
                ''
              ]);
            }
          }

          if (!isFiveGallonBottleProduct || productId == null || productId == 'All') {
            List otherProducts = data['OTHER_PRODUCTS'] ?? [];
            for (var product in otherProducts) {
              String productID = product['productId'] ?? '';
              if (productId != null && productId != 'All' && productId != productID) {
                continue;
              }

              int quantity = product['quantity'] ?? 0;
              String transferType = product['transferType'] ?? '';
              String productName = product['productName'] ?? '';

              if (quantity > 0) {
                String itemCode = product['ITEM_CODE'] ?? product['itemCode'] ?? '';
                tempRows.add([
                  formattedDate,
                  formattedTime,
                  approvedDateTimeStr,
                  regionName,
                  transferTo,
                  itemCode,
                  productName,
                  transferType == 'LOADED' ? quantity.toString() : '0',
                  transferType == 'UNLOADED' ? quantity.toString() : '0',
                  "0",
                  ''
                ]);
              }
            }
          }

          // Show coupons in Warehouse report
          if (data['COUPONS'] != null) {
            List coupons = data['COUPONS'] is List ? data['COUPONS'] : [];
            String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';
            for (var coupon in coupons) {
              if (coupon is! Map) continue;
              String couponName = coupon['couponName'] ?? coupon['COUPON_NAME'] ?? coupon['name'] ?? 'Unknown Coupon';
              String couponId = coupon['couponId'] ?? coupon['COUPON_ID'] ?? '';
              String itemCode = coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
              int quantity = coupon['quantity'] ?? coupon['QUANTITY'] ?? 0;
              if (quantity <= 0) {
                final bookCount = coupon['bookCount'] ?? coupon['BOOK_COUNT'] ?? 0;
                if (bookCount is num) quantity = bookCount.toInt();
              }
              if (productId != null && productId != 'All' && productId != couponName && productId != couponId) {
                continue;
              }
              String rangeStr = formatCouponRangeString(coupon, data);
              String displayProduct = rangeStr.isNotEmpty ? "$couponName|||$rangeStr" : couponName;
              if (quantity > 0) {
                tempRows.add([
                  formattedDate,
                  formattedTime,
                  approvedDateTimeStr,
                  regionName,
                  transferTo,
                  itemCode,
                  displayProduct,
                  transferType == 'LOADED' ? quantity.toString() : '0',
                  transferType == 'UNLOADED' ? quantity.toString() : '0',
                  "0",
                  ''
                ]);
              }
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allWareHouseRowsMaster = List.from(allRows);
        totalPageWareHouse = (allRows.length / effectiveLimit).ceil();
        if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      }

      currentPageWareHouse = targetPage.clamp(1, totalPageWareHouse > 0 ? totalPageWareHouse : 1);
      final startIndex = (currentPageWareHouse - 1) * effectiveLimit;
      final pagedRows = allWareHouseRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      wareHouseRow = List.from(pagedRows);

      notifyListeners();
      return wareHouseRow;
    } catch (e) {
      print("ERROR in getWareHouseTransferReports: $e");
      return [];
    } finally {
      isLoadingWareHouseReports = false;
      notifyListeners();
    }
  }

  /// ======================================
  /// PAGINATION VARIABLES
  /// ======================================

  void applyAllFilters() {
    String currentFilter = selectedFilter;
    DateTime? fromDateFilter = fromDate;
    DateTime? toDateFilter = toDate;

    if (currentFilter == 'Inventory In') {
      String? productIdFilter = selectedProductInventoryIn;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryIn;
      DateTime? toDateFilter = toDateCurrentReportInventoryIn;
      getInventoryInOutReports('Inventory In',
          page: 1,
          isInitial: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Inventory Out') {
      String? productIdFilter = selectedProductInventoryOut;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryOut;
      DateTime? toDateFilter = toDateCurrentReportInventoryOut;

      getInventoryInOutReports('OUT',
          page: 1,
          isInitial: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Route') {
      String? productIdFilter = selectedRouteProduct;
      getRouteTransferReports(
          page: 1,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'SalesExecutive') {
      String? productIdFilter = selectedSalesExecutiveProduct;
      getExecutiveTransferReports(
          page: 1,
          isInitial: true,
          executive: selectedExecutiveForCurrentReport,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Warehouse') {
      String? productIdFilter = selectedWarehouseProduct;
      DateTime? fromDateFilter = fromDateCurrentReportWareHouse;
      DateTime? toDateFilter = toDateCurrentReportWareHouse;
      getWareHouseTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'All') {
      getInventoryInOutReports('Inventory In',
          page: 1,
          isInitial: true,
          productId: selectedProductInventoryIn,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
      getInventoryInOutReports('OUT',
          page: 1,
          isInitial: true,
          productId: selectedProductInventoryOut,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
  }

// filltter ...............

  // drop down Route ....
  String? selectedRouteForCurrentReport;

  void setSelectedRouteForCurrentReport(String route) {
    selectedRouteForCurrentReport = route;
    applyRouteReportFilters();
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

  String? selectedProductAllTransfer;

  void setSelectedAllTransfer(String productId) {
    selectedProductAllTransfer = productId;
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
  DateTime? transferAlReporFromDate;
  DateTime? transferAlReporToDate;

  // route....
  void setFromDateCurrentReportRoute(DateTime date) {
    fromDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setToDateCurrentReportRoute(DateTime date) {
    toDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setAllTransferFromDate(DateTime date) {
    transferAlReporFromDate = date;
    notifyListeners();
  }

  void setAllTransferToDate(DateTime date) {
    transferAlReporToDate = date;
    if (transferAlReporFromDate != null && transferAlReporToDate != null) {
      print(' printsssss here ');
      allStoretransferWithDateFilter();
    }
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

  void clearAllTransferDateFilters() {
    transferAlReporFromDate = null;
    transferAlReporToDate = null;
    notifyListeners();
  }

  void clearDateFiltersExecutiveReport() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    notifyListeners();
  }

  void clearDate() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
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
    selectedProductAllTransfer = null;
    selectedExecutiveForCurrentReport = null;
    notifyListeners();
  }

  bool isDownloadingTransferReportExcel = false;

  Future<void> downloadTransferReportExcel({
    bool isFromGm = false,
    BuildContext? context,
  }) async {
    if (isDownloadingTransferReportExcel) return;
    isDownloadingTransferReportExcel = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = selectedRegionId.isNotEmpty
          ? selectedRegionId
          : (prefs.getString('staffRegionId') ??
              (currentStaffDetails?.staffRegionId ?? ''));

      final filter = selectedFilter;
      DateTime fromDate;
      DateTime toDate;
      String? productId;
      String? route;
      String? executive;

      if (filter == 'Inventory In') {
        fromDate = fromDateCurrentReportInventoryIn ?? DateTime.now();
        toDate = toDateCurrentReportInventoryIn ?? DateTime.now();
        productId = selectedProductInventoryIn;
      } else if (filter == 'Inventory Out') {
        fromDate = fromDateCurrentReportInventoryOut ?? DateTime.now();
        toDate = toDateCurrentReportInventoryOut ?? DateTime.now();
        productId = selectedProductInventoryOut;
      } else if (filter == 'Route') {
        fromDate = fromDateCurrentReportRoute ?? DateTime.now();
        toDate = toDateCurrentReportRoute ?? DateTime.now();
        productId = selectedRouteProduct;
        route = selectedRoute.isNotEmpty
            ? selectedRoute
            : ((selectedRouteForCurrentReport != null &&
                    selectedRouteForCurrentReport!.isNotEmpty)
                ? selectedRouteForCurrentReport
                : null);
      } else if (filter == 'SalesExecutive' || filter == 'Executive') {
        fromDate = fromDateExecutiveReport ?? DateTime.now();
        toDate = toDateExecutiveReport ?? DateTime.now();
        productId = selectedSalesExecutiveProduct;
        executive = selectedExecutiveForCurrentReport;
      } else if (filter == 'Warehouse') {
        fromDate = fromDateCurrentReportWareHouse ?? DateTime.now();
        toDate = toDateCurrentReportWareHouse ?? DateTime.now();
        productId = selectedWarehouseProduct;
      } else {
        fromDate = transferAlReporFromDate ?? DateTime.now();
        toDate = transferAlReporToDate ?? DateTime.now();
        productId = selectedProductAllTransfer;
      }

      String productName = '';
      if (productId != null && productId.isNotEmpty && productId != 'All') {
        try {
          final matched =
              allProducts.firstWhere((p) => p.productId == productId);
          productName = matched.productName;
        } catch (_) {}
      }

      final fromStr =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      final toStr =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";

      final baseUri =
          Uri.parse('$backendUrl/api/store-manager/transfer-report/excel-direct');

      final Map<String, String> queryParams = {
        'filterType': filter,
        'fromDate': fromStr,
        'toDate': toStr,
      };

      if (staffRegionId.isNotEmpty) {
        queryParams['regionId'] = staffRegionId;
      }
      if (productId != null && productId.isNotEmpty && productId != 'All') {
        queryParams['productId'] = productId;
      }
      if (productName.isNotEmpty) {
        queryParams['productName'] = productName;
      }
      if (route != null && route.isNotEmpty && route != 'No assigned routes') {
        queryParams['route'] = route;
      }
      if (executive != null && executive.isNotEmpty) {
        queryParams['executive'] = executive;
      }

      final uri = baseUri.replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode != 200) {
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Backend server not found"),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      final Uint8List bytes = response.bodyBytes;
      final safeFilterName = filter.toLowerCase().replaceAll(' ', '_');
      final fileName =
          "transfer_report_${safeFilterName}_${fromStr}_to_${toStr}.xlsx";

      if (kIsWeb) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      }

    } catch (e, st) {
      print("❌ Store Manager Transfer Report Excel error: $e\n$st");
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Backend server not found"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isDownloadingTransferReportExcel = false;
      notifyListeners();
    }
  }

  Future<void> getAllProductsForCurrentReport() async {
    try {
      allProducts.clear();
      var productData = await _fetchProductsOnce();

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data() as Map<String, dynamic>;
          Map<String, RegionPrice> regionalPrices =
              _extractRegionalPrices(productMap);

          ProductClass product = ProductClass(
            productMap['PRODUCT_ID'] ?? '',
            productMap["DOC_ID"] ?? doc.id,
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
            productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
          );

          allProducts.add(product);
        }
      }

      // Fetch coupons and add them to the product list
      var couponData = await FirebaseFirestore.instance.collection("COUPONS").get();
      if (couponData.docs.isNotEmpty) {
        for (var doc in couponData.docs) {
          Map<String, dynamic> couponMap = doc.data() as Map<String, dynamic>;
          String couponName = (couponMap['COUPON_NAME'] ??
                  couponMap['NAME'] ??
                  couponMap['DESCRIPTION'] ??
                  '')
              .toString()
              .trim();
          String couponId =
              (couponMap['COUPON_ID'] ?? doc.id).toString().trim();
          String couponRegion = (couponMap['REGION'] ?? couponMap['REGION_NAME'] ?? '').toString().trim();
          String couponRegionId = (couponMap['REGION_ID'] ?? '').toString().trim();

          if (couponName.isNotEmpty) {
            bool exists = allProducts.any((p) => p.productId == couponId);
            if (!exists) {
              Map<String, RegionPrice> couponRegionalPrices = {};
              if (couponRegion.isNotEmpty) {
                couponRegionalPrices[couponRegion] = RegionPrice(
                  price: (couponMap['COUPON_PRICE'] ?? 0).toDouble(),
                  offerPrice: 0,
                  offPrice: 0,
                );
              }
              ProductClass couponProduct = ProductClass(
                couponId.isNotEmpty ? couponId : couponName,
                doc.id,
                couponName,
                'Coupons',
                'Coupons',
                couponMap['COUPON_IMAGE'] ?? '',
                couponMap['DESCRIPTION'] ?? '',
                couponRegionId,
                couponRegion,
                DateTime.now(),
                couponRegionalPrices,
                couponMap['ITEM_CODE'] ?? couponMap['itemCode'] ?? '',
              );
              allProducts.add(couponProduct);
            }
          }
        }
      }

      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    }
  }

  TextEditingController loadedFiveGallonBottleWareHouseController =
      TextEditingController();
  TextEditingController unloadedFiveGallonBottleWareHouseController =
      TextEditingController();
  TextEditingController unloadedEmptyFiveGallonBottleWareHouseController =
      TextEditingController();
  TextEditingController loadedEmptyFiveGallonBottleWareHouseController =
      TextEditingController();

  void clearFormFields() {
    _isStaffLoaded = false;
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

  Future<void> addInventory(
    BuildContext context,
  )
  async {
    setLoadingForStock(true);
    print("starting...........................");
    try {
      loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      List<Map<String, dynamic>> productList = [];
      List<Map<String, dynamic>> couponList = [];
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
                "productCategory": product.productCategoryName,
                "ITEM_CODE": product.itemCode,
              });
              print(
                  " Added to productList: ${product.productName} - $quantityToAdd");
            }
          } catch (e) {
            print(" Error parsing quantity for ${product.productName}: $e");
          }
        }
      }

      if (selectedUnit != null && selectedUnit!.isNotEmpty) {
        print("Processing coupons for selectedUnit: $selectedUnit, regionCoupons count: ${regionCoupons.length}");
        for (var coupon in regionCoupons) {
          final ranges = getCouponRanges(coupon.couponId);
          final String sName = (coupon.serialNumber.isNotEmpty
                  ? coupon.serialNumber
                  : 'DEFAULT')
              .toUpperCase()
              .trim();
          final int lCount = coupon.leafCount > 0 ? coupon.leafCount : 11;

          List<Map<String, dynamic>> validRangesData = [];
          int totalCalculatedQty = 0;

          // Pre-check for overlapping ranges entered in the same form for this coupon
          for (int r1 = 0; r1 < ranges.length; r1++) {
            final s1 = int.tryParse(ranges[r1].startController.text.trim());
            final e1 = int.tryParse(ranges[r1].endController.text.trim());
            if (s1 == null || e1 == null || e1 < s1) continue;
            for (int r2 = r1 + 1; r2 < ranges.length; r2++) {
              final s2 = int.tryParse(ranges[r2].startController.text.trim());
              final e2 = int.tryParse(ranges[r2].endController.text.trim());
              if (s2 == null || e2 == null || e2 < s2) continue;
              if (s1 <= e2 && s2 <= e1) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          "Overlapping ranges entered for ${coupon.name} (Books $s1-$e1 and $s2-$e2)"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
                return;
              }
            }
          }

          for (var r in ranges) {
            final s = int.tryParse(r.startController.text.trim());
            final e = int.tryParse(r.endController.text.trim());
            if (s != null && e != null && e >= s) {
              final rangeQty = (e - s) + 1;
              totalCalculatedQty += rangeQty;
              validRangesData.add({
                "START_BOOK": s,
                "END_BOOK": e,
                "QUANTITY": rangeQty,
                "START_SERIAL": "$sName$s",
                "END_SERIAL": "$sName$e",
              });

              print("Creating coupon inventory batch: Series $sName, Books $s-$e ($lCount leafs)");
              // Create serialized inventory batch in COUPON_INVENTORY_BATCHES
              final batchSuccess = await addCouponInventoryBatch(
                seriesName: sName,
                couponId: coupon.couponId,
                couponName: coupon.name,
                startBook: s,
                endBook: e,
                leafCount: lCount,
                regionId: currentStaffDetails?.staffRegionId ?? coupon.regionId,
                regionName: currentStaffDetails?.staffRegion ?? coupon.region,
                context: context,
              );

              if (!batchSuccess) {
                print("Blocking inventory flow: Overlap detected or batch creation failed for ${coupon.name}.");
                return;
              }
            }
          }

          String manualQtyText =
              couponQuantityControllers[coupon.couponId]?.text.trim() ?? "";
          int quantityToAdd = 0;
          if (validRangesData.isNotEmpty) {
            quantityToAdd = totalCalculatedQty;
          } else if (manualQtyText.isNotEmpty) {
            quantityToAdd = int.tryParse(manualQtyText) ?? 0;
          }

          if (quantityToAdd > 0) {
            try {
              Map<String, dynamic> couponItemData = {
                "couponId": coupon.couponId,
                "couponName": coupon.name,
                "quantity": quantityToAdd,
                "ITEM_CODE": coupon.itemCode,
              };

              if (validRangesData.isNotEmpty) {
                couponItemData["START_BOOK"] = validRangesData.first["START_BOOK"];
                couponItemData["END_BOOK"] = validRangesData.last["END_BOOK"];
                couponItemData["START_SERIAL"] = validRangesData.first["START_SERIAL"];
                couponItemData["END_SERIAL"] = validRangesData.last["END_SERIAL"];
                couponItemData["BOOK_RANGES"] = validRangesData;
              }

              couponList.add(couponItemData);
              print("Added coupon: ${coupon.name} - $quantityToAdd (Ranges: ${validRangesData.length})");
            } catch (e) {
              print("Error parsing coupon quantity: $e");
            }
          }
        }
      }
      // print("Final productList count: ${productList.length}");

      int filledFiveGallonCount =
          int.tryParse(filledFiveGallonBottle.text) ?? 0;
      int emptyFiveGallonCount =
          int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;

      // print("Filled bottles: $filledFiveGallonCount");
      // print("Empty bottles: $emptyFiveGallonCount");

      if (productList.isNotEmpty ||
          couponList.isNotEmpty ||
          filledFiveGallonCount > 0 ||
          emptyFiveGallonCount > 0) {
        await FirebaseFirestore.instance
            .collection("STOCK_TRANSFER")
            .doc(documentId)
            .set({
          "ID": documentId,
          "ADDED_DATE": addedDate,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "OTHER_PRODUCTS": productList,
          "COUPONS": couponList,
          "UNIT_NAME": selectedUnit,
          "UNIT_ID": selectedUnitId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "INVENTORY_STATUS": selectedCategory,
          "REMARKS": remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          if (couponList.isNotEmpty) "TRANSFER_TYPE": "COUPON",
          ...((selectedUnit == "Purchase")
              ? {
                  "PURCHASE_FROM": noonElectronics.text,
                }
              : {}),
        });
        //
        // print("Stock transfer record created successfully");
        // print("Staff region ID: ${currentStaffDetails?.staffRegionId}");

        ///  Warehouse fetch
        QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "WAREHOUSE")
            .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
            .get();

        if (warehouseQuery.docs.isEmpty) {
          print(
              "No matching WAREHOUSE found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
          throw Exception(
              "Warehouse not found for your region. Please contact admin.");
        }

        String warehouseId = warehouseQuery.docs.first.id;
        await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .collection("STOCK_TRANSFER")
            .doc(documentId)
            .set({
          "ID": documentId,
          "ADDED_DATE": addedDate,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "OTHER_PRODUCTS": productList,
          "COUPONS": couponList,
          "UNIT_NAME": selectedUnit,
          "UNIT_ID": selectedUnitId,
          "REGION_NAME": currentStaffDetails?.staffRegion,
          "REGION_ID": currentStaffDetails?.staffRegionId,
          "INVENTORY_STATUS": selectedCategory,
          "REMARKS": remarckController.text,
          "FILLED_FIVE_GALLON_BOTTLE": filledFiveGallonCount,
          "EMPTY_FIVE_GALLON_BOTTLE": emptyFiveGallonCount,
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          if (couponList.isNotEmpty) "TRANSFER_TYPE": "COUPON",
          ...((selectedUnit == "Purchase")
              ? {
                  "PURCHASE_FROM": noonElectronics.text,
                }
              : {}),
        });
        // print("Processing warehouse: $warehouseId for region: ${currentStaffDetails?.staffRegionId}");

        List<Future> productUpdateFutures = [];

        for (var product in productList) {
          String productId = product["productId"];
          int quantityToAdd = product["quantity"];
          String productName = product["productName"];

          // print("Updating product: $productId with quantity: $quantityToAdd");
          productUpdateFutures.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: productId)
              .get()
              .then((productQuery) async {
            if (productQuery.docs.isNotEmpty) {
              String existingDocId = productQuery.docs.first.id;
              // print("Found existing product document: $existingDocId");
              await db
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .doc(existingDocId)
                  .update({
                "STOCK": FieldValue.increment(quantityToAdd),
                "TOTAL_STOCK": FieldValue.increment(quantityToAdd),
                "LAST_UPDATE": Timestamp.now()
              });

              // print("Product $productId stock updated successfully. Added quantity: $quantityToAdd");
            } else {
              print(
                  "ERROR: Product $productId not found in STOCKS subcollection!");
              print(
                  "This product should have been added during region creation.");
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Warning: Product $productName not found in warehouse. Please contact admin."),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            }
          }).catchError((e) {
            print("Error updating product $productId in STOCKS: $e");
            throw e;
          }));
        }

        for (var coupon in couponList) {
          String couponId = coupon["couponId"];
          int quantityToAdd = coupon["quantity"];
          String couponName = coupon["couponName"];

          productUpdateFutures.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("COUPON_ID", isEqualTo: couponId)
              .get()
              .then((couponQuery) async {
            if (couponQuery.docs.isNotEmpty) {
              String existingDocId = couponQuery.docs.first.id;
              await db
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .doc(existingDocId)
                  .update({
                "STOCK": FieldValue.increment(quantityToAdd),
                "LAST_UPDATE": Timestamp.now()
              });
              print(
                  "Coupon $couponName stock updated successfully. Added: $quantityToAdd");
            } else {
              print(
                  "ERROR: Coupon $couponId not found in PRODUCTS subcollection!");
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Warning: Coupon $couponName not found in warehouse."),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            }
          }).catchError((e) {
            print("Error updating coupon $couponId: $e");
            throw e;
          }));
        }

        await Future.wait(productUpdateFutures);
        if (couponList.isNotEmpty) {
          await _updateRegionCouponStocks(
            warehouseId: warehouseId,
            couponList: couponList,
            addedDate: addedDate,
          );
        }
        if (filledFiveGallonCount > 0) {
          await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledFiveGallonCount),
            "TOTAL_FILLED_STOCK": FieldValue.increment(filledFiveGallonCount),
            "LAST_UPDATED": Timestamp.now()
          });
          String? filledBottleProductId =
              findProductIdByName(fiveGallonList, "filled");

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
                "TOTAL_STOCK": FieldValue.increment(filledFiveGallonCount),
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
          await db.collection("STOCKS").doc(warehouseId).update({
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyFiveGallonCount),
            "LAST_UPDATED": Timestamp.now()
          });

          String? emptyBottleProductId =
              findProductIdByName(emptyFiveGallonList, "empty");

          if (emptyBottleProductId != null) {
            print("Found empty bottle product ID: $emptyBottleProductId");

            QuerySnapshot emptyBottleQuery = await db
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where("PRODUCT_ID", isEqualTo: emptyBottleProductId)
                .get();

            if (emptyBottleQuery.docs.isNotEmpty) {
              String existingDocId = emptyBottleQuery.docs.first.id;
              await db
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
          }
        }

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Inventory added successfully!"),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        print("No items to add to inventory");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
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
  Future<void> _updateRegionCouponStocks({
    required String warehouseId,
    required List<Map<String, dynamic>> couponList,
    required String addedDate,
  })
  async {
    final db = FirebaseFirestore.instance;

    // "yyyy-MM-dd HH:mm:ss" -> "yyyy-MM-dd"
    final String today = addedDate.substring(0, 10);
    // String today = '2026-10-12';
    // one doc per region warehouse per day: COUPON_STOCKS/{warehouseId}_{date}
    final String todayDocId = '${warehouseId}_$today';
    final todayRef = db.collection('COUPON_STOCKS').doc(todayDocId);

    // Firestore number -> int (null safe)
    int n(dynamic v) => (v as num?)?.toInt() ?? 0;

    // INVENTORY_STATUS == "OUT" -> qty goes to unloaded, else inventory_in
    final bool isOut =
        selectedCategory.toString().trim().toUpperCase() == 'OUT';

    // same coupon twice in one submit -> sum quantity
    final Map<String, Map<String, dynamic>> agg = {};
    for (final c in couponList) {
      final e = agg.putIfAbsent(
        c['couponId'] as String,
            () => {
          'couponId': c['couponId'],
          'couponName': c['couponName'],
          'ITEM_CODE': c['ITEM_CODE'],
          'qty': 0,
        },
      );
      e['qty'] = (e['qty'] as int) + (c['quantity'] as int);
    }

    // ---- latest previous day doc of this warehouse (yesterday) ----
    final prevSnap = await db
        .collection('COUPON_STOCKS')
        .where(FieldPath.documentId, isGreaterThan: '${warehouseId}_')
        .where(FieldPath.documentId, isLessThan: todayDocId)
        .orderBy(FieldPath.documentId, descending: true)
        .limit(1)
        .get();

    final Map prevCoupons = (prevSnap.docs.isNotEmpty &&
        prevSnap.docs.first.data()['COUPONS'] is Map)
        ? prevSnap.docs.first.data()['COUPONS'] as Map
        : {};
    print('REGION COUPON_STOCKS warehouse=$warehouseId today=$today '
        'status=$selectedCategory isOut=$isOut '
        'yesterdayDoc=${prevSnap.docs.isNotEmpty ? prevSnap.docs.first.id : "NONE"}');

    await db.runTransaction((tx) async {
      final snap = await tx.get(todayRef);
      final Map todayCoupons = (snap.exists && snap.data()?['COUPONS'] is Map)
          ? snap.data()!['COUPONS'] as Map
          : {};
      print('  todayDoc=$todayDocId exists=${snap.exists}');

      final Map<String, dynamic> couponsMap = agg.map((id, e) {
        final int qty = e['qty'] as int;

        // this submit counts
        final int i = isOut ? 0 : qty; // inventory in
        final int u = isOut ? qty : 0; // unloaded (OUT)
        final int l = 0; // loaded = 0 here (cashier give time update later)

        final dynamic t = todayCoupons[id];
        final dynamic y = prevCoupons[id];
        final bool inToday = t is Map;

        final Map ym = y is Map ? y : const {};
        final int yC = n(ym['current']); // yesterday closing current

        // base: today's running current, else yesterday closing current
        final Map tm = inToday ? t : const {};
        final int base = inToday ? n(tm['current']) : yC;

        // TODAY counts only
        final int tI = n(tm['inventory_in']) + i;
        final int tU = n(tm['unloaded']) + u;
        final int tL = n(tm['loaded']) + l; // stays 0 / keep old

        // inventory_in - unloaded - loaded (on top of base)
        final int current = base + i - u - l;

        // set only when newly created in today's doc, else keep old
        final int todayCurrent =
        (inToday && tm.containsKey('today_current'))
            ? n(tm['today_current'])
            : current;
        final int yesterdayCurrent =
        (inToday && tm.containsKey('yesterday_current'))
            ? n(tm['yesterday_current'])
            : yC;

        print('  [REGION] coupon=$id inTodayDoc=$inToday inventory_in=$tI '
            'unloaded=$tU loaded=$tL current = $base + $i - $u - $l = $current '
            'today_current=$todayCurrent yesterday_current=$yesterdayCurrent');

        return MapEntry(id, {
          'couponId': e['couponId'],
          'couponName': e['couponName'],
          'ITEM_CODE': e['ITEM_CODE'],
          'inventory_in': tI,
          'loaded': tL,
          'unloaded': tU,
          'current': current,
          'today_current': todayCurrent,
          'yesterday_current': yesterdayCurrent,
        });
      });

      final Map<String, dynamic> data = {
        'COUPONS': couponsMap,
        'STOCK_DATE': today,
        "UNIT_NAME": selectedUnit,
        "UNIT_ID": selectedUnitId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "INVENTORY_STATUS": selectedCategory,
      };

      // merge: creates today's doc if missing, keeps other coupons if exists
      tx.set(todayRef, data, SetOptions(merge: true));
    });

    print('REGION COUPON_STOCKS updated doc=$todayDocId');
  }
  /// for filled and empty gallon fetching is eny position and eny id .....

  String? findProductIdByName(
      List<ProductClass> productList, String searchPattern) {
    for (ProductClass product in productList) {
      if (product.productName
          .toLowerCase()
          .contains(searchPattern.toLowerCase())) {
        print(
            "Found product: ${product.productName} with ID: ${product.productId}");
        return product.productId;
      }
    }
    print("Product not found for pattern: $searchPattern");
    return null;
  }

  Future<Set<String>> _alreadyApprovedCouponIds(String cashierId) async {
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection('COUPON_STOCKS')
        .where(FieldPath.documentId, isGreaterThan: '${cashierId}_')
        .where(FieldPath.documentId, isLessThan: '${cashierId}_\uf8ff')
        .orderBy(FieldPath.documentId, descending: true)
        .limit(1)
        .get();

    final Set<String> blocked = {};
    if (snap.docs.isEmpty) return blocked;

    final data = snap.docs.first.data();
    final Map pending =
    data['PENDING_COUPONS'] is Map ? data['PENDING_COUPONS'] as Map : {};

    pending.forEach((id, p) {
      if (p is Map) {
        final int stock = (p['stock'] as num?)?.toInt() ?? 0;
        if (stock != 0) blocked.add(id.toString());
      }
    });
    return blocked;
  }
  /// Out Inventory ...............

  Future<void> inventoryOut(BuildContext context) async {
    setLoadingForStock(true);

    try {
      loadCurrentStaffDetails();
      String documentId = DateTime.now().millisecondsSinceEpoch.toString();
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      List<Map<String, dynamic>> productList = [];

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
                "productCategory": product.productCategoryName,
                "ITEM_CODE": product.itemCode,
              });
              print(
                  "Added to productList for OUT: ${product.productName} - $quantityToReduce");
            }
          } catch (e) {
            print("Error parsing quantity for ${product.productName}: $e");
          }
        }
      }

      int filledFiveGallonCount =
          int.tryParse(filledFiveGallonBottle.text) ?? 0;
      int emptyFiveGallonCount =
          int.tryParse(unloadedEmptyFiveGallonBottleController.text) ?? 0;
      int scrapDamageCount = int.tryParse(scrapDamageController.text) ?? 0;
      if (productList.isEmpty &&
          filledFiveGallonCount == 0 &&
          scrapDamageCount == 0 &&
          emptyFiveGallonCount == 0) {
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

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        print(
            "No matching WAREHOUSE found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
        throw Exception(
            "Warehouse not found for your region. Please contact admin.");
      }

      String warehouseId = warehouseQuery.docs.first.id;
      print(
          "Processing warehouse: $warehouseId for region: ${currentStaffDetails?.staffRegionId}");

      bool isUnitValid = false;
      List<String> validUnits = [
        "Production Unit AUH",
        "Production Unit DXB",
        'Purchase',
        'Scrap',
        "Bottle Manufacturing Unit"
      ];

      if (validUnits.contains(selectedUnit)) {
        isUnitValid = true;
      }

      if (!isUnitValid) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  "The selected unit is not available in your region. Please select the correct unit."),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // OPTIMIZED: Parallel stock validation check
      List<Future<Map<String, dynamic>>> stockValidationFutures = [];

      for (var product in productList) {
        String productId = product["productId"];
        int quantityToReduce = product["quantity"];
        String productName = product["productName"];

        stockValidationFutures.add(FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get()
            .then((productQuery) {
          if (productQuery.docs.isEmpty) {
            throw Exception("Product $productName not found in warehouse.");
          }

          Map<String, dynamic> productData = productQuery.docs.first.data();
          int currentStock = productData["STOCK"] ?? 0;

          if (currentStock < quantityToReduce) {
            throw Exception(
                "$productName current stock ($currentStock) is insufficient for the requirement ($quantityToReduce).");
          }

          return {
            "productId": productId,
            "productName": productName,
            "quantityToReduce": quantityToReduce,
            "currentStock": currentStock,
            "docId": productQuery.docs.first.id
          };
        }));
      }

      // Execute all stock validations in parallel
      List<Map<String, dynamic>> validatedProducts = [];
      try {
        validatedProducts = await Future.wait(stockValidationFutures);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString()),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // Step 6: Check filled bottle stock
      if (filledFiveGallonCount > 0) {
        DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .get();

        Map<String, dynamic>? warehouseData =
            warehouseDoc.data() as Map<String, dynamic>?;
        int currentFilledStock =
            warehouseData?["FILLED_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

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

        Map<String, dynamic>? warehouseData =
            warehouseDoc.data() as Map<String, dynamic>?;
        int currentEmptyStock =
            warehouseData?["EMPTY_FIVE_GALLON_BOTTLE_STOCK"] ?? 0;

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
      await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .doc(documentId)
          .set({
        "ID": documentId,
        "ADDED_DATE": addedDate,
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
        "FILLED_FIVE_GALLON_BOTTLE_ID":
            fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
            ? emptyFiveGallonList.first.productId
            : '',
        "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
            fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
        "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
            ? emptyFiveGallonList.first.itemCode
            : '',
        "TRANSFER_TYPE": "INVENTORY_OUT",
        ...((selectedUnit == "Purchase")
            ? {
                "PURCHASE_FROM": noonElectronics.text,
              }
            : {}),
      });

      print("Stock transfer OUT record created successfully");

      // Step 9: OPTIMIZED Parallel stock updates (DECREMENT instead of INCREMENT)
      List<Future> stockUpdateFutures = [];

      for (var validatedProduct in validatedProducts) {
        String productId = validatedProduct["productId"];
        int quantityToReduce = validatedProduct["quantityToReduce"];
        String docId = validatedProduct["docId"];

        stockUpdateFutures.add(FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .collection("PRODUCTS")
            .doc(docId)
            .update({
          "STOCK": FieldValue.increment(-quantityToReduce),
          "TOTAL_STOCK": FieldValue.increment(-quantityToReduce),
          "LAST_UPDATE": Timestamp.now()
        }).then((_) {
          print(
              "Product $productId stock DECREMENTED successfully. Reduced quantity: $quantityToReduce");
        }).catchError((e) {
          print("Error updating product $productId in STOCKS: $e");
          throw e;
        }));
      }

      // Execute all stock updates in parallel
      await Future.wait(stockUpdateFutures);

      // Step 10: Update filled five gallon bottles (DECREMENT)
      if (filledFiveGallonCount > 0) {
        await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .update({
          "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(-filledFiveGallonCount),
          "TOTAL_FILLED_STOCK": FieldValue.increment(-filledFiveGallonCount),
          "LAST_UPDATED": Timestamp.now()
        });

        String? filledBottleProductId =
            findProductIdByName(fiveGallonList, "filled");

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
              "STOCK": FieldValue.increment(-filledFiveGallonCount),
              "TOTAL_STOCK": FieldValue.increment(-filledFiveGallonCount),
              "LAST_UPDATE": Timestamp.now()
            });
            print("Filled Five Gallon bottle stocks DECREMENTED successfully");
          }
        }
      }

      if (emptyFiveGallonCount > 0) {
        await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseId)
            .update({
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(-emptyFiveGallonCount),
          "LAST_UPDATED": Timestamp.now()
        });

        String? emptyBottleProductId =
            findProductIdByName(emptyFiveGallonList, "empty");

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
        Map<String, dynamic> productData =
            productQuery.docs.first.data() as Map<String, dynamic>;
        int currentStock = productData["STOCK"] ?? 0;

        if (currentStock < requestedQuantity) {
          hasShownStockWarning[warningKey] = true;
          Timer(const Duration(seconds: 5), () {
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
                  style: const TextStyle(fontSize: 14),
                ),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 4),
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
  Future<void> checkBottleStockRealTime(
      String bottleType, String enteredQuantity, BuildContext context) async {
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

      Map<String, dynamic>? warehouseData =
          warehouseDoc.data() as Map<String, dynamic>?;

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

        Timer(const Duration(seconds: 5), () {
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
                style: const TextStyle(fontSize: 14),
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 4),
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
      bool staffLoaded = await loadCurrentStaffDetails();

      if (!staffLoaded) {
        print("Could not load staff details. Aborting stock transfer.");
        return;
      }

      String loadedDocumentId = DateTime.now()
          .add(const Duration(milliseconds: 5))
          .millisecondsSinceEpoch
          .toString();
      String unloadedDocumentId = DateTime.now()
          .add(const Duration(milliseconds: 6))
          .millisecondsSinceEpoch
          .toString();

      String loadedTransferIdWareHouse = DateTime.now()
          .add(const Duration(milliseconds: 1))
          .millisecondsSinceEpoch
          .toString();
      String unloadedTransferIdWareHouse = DateTime.now()
          .add(const Duration(milliseconds: 2))
          .millisecondsSinceEpoch
          .toString();
      String commonIdWareHouse = DateTime.now()
          .add(const Duration(milliseconds: 3))
          .millisecondsSinceEpoch
          .toString();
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      // Initialize product arrays
      List<Map<String, dynamic>> loadedProductsWareHouse = [];
      List<Map<String, dynamic>> unloadedProductsWareHouse = [];

      // Get selected region ID
      String selectedRegionId = regionData.firstWhere(
          (region) => region["REGION_NAME"] == selectedRegion,
          orElse: () => {"REGION_ID": ""})["REGION_ID"];

      // Prepare participants array
      List<dynamic> participantsArray = [
        currentStaffDetails?.staffRegionId ?? '',
        selectedRegionId
      ];
      String snetRegionId = selectedRegionId;
      // Check loaded products
      List<LoadedClassStoreManager> loadedProductsWithQuantity =
          warehouseLoadedList
              .where((product) =>
                  product.controller.text.isNotEmpty &&
                  int.parse(product.controller.text) > 0)
              .toList();
      List<CouponModel> loadedCouponsWithQuantity = regionCoupons
          .where((coupon) =>
      (couponQuantityControllers[coupon.couponId]?.text ?? '').isNotEmpty &&
          int.parse(couponQuantityControllers[coupon.couponId]!.text) > 0)
          .toList();
      List<SerializedTransferEntry> activeWarehouseSerializedEntries =
          isWarehouseSerializedTransfer
              ? warehouseSerializedTransferEntries.where((e) {
                  if (e.coupon == null) return false;
                  return e.ranges.any((r) {
                    final s = int.tryParse(r.startController.text.trim());
                    final end = int.tryParse(r.endController.text.trim());
                    return s != null && end != null && s > 0 && end >= s;
                  });
                }).toList()
              : [];
      // Check unloaded products
      List<UnloadedClassStoreManager> unloadedProductsWithQuantity =
          warehouseUnloadedList
              .where((product) =>
                  product.controller.text.isNotEmpty &&
                  int.parse(product.controller.text) > 0)
              .toList();
      bool hasFiveGallonLoaded = (loadedFiveGallonBottleWareHouseController
                  .text.isNotEmpty &&
              int.tryParse(loadedFiveGallonBottleWareHouseController.text) !=
                  null &&
              int.parse(loadedFiveGallonBottleWareHouseController.text) > 0) ||
          (loadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty &&
              int.tryParse(
                      loadedEmptyFiveGallonBottleWareHouseController.text) !=
                  null &&
              int.parse(loadedEmptyFiveGallonBottleWareHouseController.text) >
                  0);

      bool hasFiveGallonUnloaded = (unloadedFiveGallonBottleWareHouseController
                  .text.isNotEmpty &&
              int.tryParse(unloadedFiveGallonBottleWareHouseController.text) !=
                  null &&
              int.parse(unloadedFiveGallonBottleWareHouseController.text) >
                  0) ||
          (unloadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty &&
              int.tryParse(
                      unloadedEmptyFiveGallonBottleWareHouseController.text) !=
                  null &&
              int.parse(unloadedEmptyFiveGallonBottleWareHouseController.text) >
                  0);

      bool hasCouponLoaded = isWarehouseSerializedTransfer
          ? activeWarehouseSerializedEntries.isNotEmpty
          : loadedCouponsWithQuantity.isNotEmpty;

      bool hasLoadedItems =
          loadedProductsWithQuantity.isNotEmpty ||
          hasFiveGallonLoaded ||
          hasCouponLoaded;
      bool hasUnloadedItems =
          unloadedProductsWithQuantity.isNotEmpty || hasFiveGallonUnloaded;

      if (!hasLoadedItems && !hasUnloadedItems) {
        print("No items to transfer. Please add quantities.");
        return;
      }

      String transferId = ((loadedProductsWithQuantity.isNotEmpty || hasCouponLoaded) &&
          unloadedProductsWithQuantity.isNotEmpty)
          ? commonIdWareHouse
          : ((loadedProductsWithQuantity.isNotEmpty || hasCouponLoaded)
          ? loadedTransferIdWareHouse
          : unloadedTransferIdWareHouse);

      // Firestore instance
      WriteBatch batch = db.batch();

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
            'ITEM_CODE': product.itemCode,
          });
        }
      }

      // Add coupons (Serialized or Bulk)
      if (isWarehouseSerializedTransfer && activeWarehouseSerializedEntries.isNotEmpty) {
        int subIdx = 0;
        for (var entry in activeWarehouseSerializedEntries) {
          final coupon = entry.coupon!;
          final seriesName = coupon.serialNumber.trim().toUpperCase().isNotEmpty
              ? coupon.serialNumber.trim().toUpperCase()
              : coupon.name.split(' ').first.toUpperCase();
          final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;
          final couponBookPrice = coupon.couponPrice.toDouble();
          final leafPrice = leafCount > 0 ? (couponBookPrice / leafCount) : 0.0;

          for (int r = 0; r < entry.ranges.length; r++) {
            final range = entry.ranges[r];
            final startBook = int.tryParse(range.startController.text.trim());
            final endBook = int.tryParse(range.endController.text.trim());
            if (startBook == null || endBook == null || startBook <= 0 || endBook < startBook) continue;

            final totalBooks = endBook - startBook + 1;
            final List<String> bookIds = [];
            for (int b = startBook; b <= endBook; b++) {
              final bookId = "$seriesName$b";
              bookIds.add(bookId);

              // Update / create book in COUPONBOOKS with PENDING_TRANSFER status
              final bookRef = db.collection('COUPONBOOKS').doc(bookId);
              final int firstLeafNumeric = (b * leafCount) - leafCount + 1;
              final int lastLeafNumeric = b * leafCount;

              batch.set(bookRef, {
                'bookId': bookId,
                'bookNumber': b,
                'seriesname': seriesName,
                'couponId': coupon.couponId,
                'couponName': coupon.name,
                'leafCount': leafCount,
                'firstLeafNumber': "$seriesName$firstLeafNumeric",
                'lastLeafNumber': "$seriesName$lastLeafNumeric",
                'regionId': currentStaffDetails?.staffRegionId ?? '',
                'regionName': currentStaffDetails?.staffRegion ?? '',
                'couponBookPrice': couponBookPrice,
                'leafPrice': leafPrice,
                'salesStatus': false,
                'status': 'PENDING_TRANSFER',
                'pendingTransferId': transferId,
                'pendingRecipientId': selectedRegionId,
                'pendingRecipientName': selectedRegion,
                'pendingRecipientType': 'WAREHOUSE',
                'updatedAt': FieldValue.serverTimestamp(),
              }, SetOptions(merge: true));

              final String historyId = DateTime.now().millisecondsSinceEpoch.toString();
              final historyRef = bookRef.collection('history').doc(historyId);
              batch.set(historyRef, {
                'id': historyId,
                'transferId': transferId,
                'action': 'TRANSFER_REQUESTED_WAREHOUSE_TO_WAREHOUSE',
                'fromHolderType': 'WAREHOUSE',
                'fromHolderId': currentStaffDetails?.staffRegionId ?? '',
                'fromHolderName': currentStaffDetails?.staffRegion ?? '',
                'toHolderType': 'WAREHOUSE',
                'toHolderId': selectedRegionId,
                'toHolderName': selectedRegion,
                'performedById': currentStaffDetails?.staffId ?? '',
                'performedByName': currentStaffDetails?.staffName ?? '',
                'timestamp': FieldValue.serverTimestamp(),
              });
            }

            loadedProductsWareHouse.add({
              'productName': coupon.name,
              'productCategory': 'Coupon',
              'productId': coupon.couponId,
              'quantity': totalBooks,
              'transferType': 'LOADED',
              'transferId': transferId,
              'ITEM_CODE': coupon.itemCode,
              'IS_SERIALIZED': true,
              'SERIES_NAME': seriesName,
              'START_BOOK': startBook,
              'END_BOOK': endBook,
              'TOTAL_BOOKS': totalBooks,
              'LEAF_COUNT': leafCount,
              'FIRST_LEAF': "$seriesName${(startBook * leafCount) - leafCount + 1}",
              'LAST_LEAF': "$seriesName${endBook * leafCount}",
              'BOOK_IDS': bookIds,
            });

            final subTransferId = "${transferId}_${coupon.couponId}_$subIdx";
            subIdx++;
            final transferDocRef = db.collection('COUPON_BOOK_TRANSFERS').doc(subTransferId);
            final transferModel = CouponBookTransferModel(
              id: subTransferId,
              transferDetails: {
                'transferId': transferId,
                'seriesName': seriesName,
                'couponName': coupon.name,
                'startBook': startBook,
                'endBook': endBook,
                'totalBooks': totalBooks,
                'firstLeaf': "$seriesName${(startBook * leafCount) - leafCount + 1}",
                'lastLeaf': "$seriesName${endBook * leafCount}",
              },
              fromHolderType: 'WAREHOUSE',
              fromHolderId: currentStaffDetails?.staffRegionId ?? '',
              toHolderType: 'WAREHOUSE',
              toHolderId: selectedRegionId,
              seriesName: seriesName,
              couponId: coupon.couponId,
              startBook: startBook,
              endBook: endBook,
              totalBooks: totalBooks,
              bookIds: bookIds,
              status: 'Pending',
              createdAt: DateTime.now(),
            );
            batch.set(transferDocRef, transferModel.toMap());
          }
        }
      } else if (loadedCouponsWithQuantity.isNotEmpty) {
        for (var coupon in loadedCouponsWithQuantity) {
          loadedProductsWareHouse.add({
            'productName': coupon.name,
            'productCategory': 'Coupon',
            'productId': coupon.couponId,
            'quantity': int.parse(couponQuantityControllers[coupon.couponId]!.text),
            'transferType': 'LOADED',
            'transferId': transferId,
            'ITEM_CODE': coupon.itemCode,
            'IS_SERIALIZED': false,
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
            'ITEM_CODE': product.itemCode,
          });
        }
      }

      if (hasLoadedItems) {
        DocumentReference loadedDocRef =
            db.collection("STOCK_TRANSFER").doc(loadedDocumentId);

        final loadedDataMap = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute ?? [],
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "LOADED",
          "TRANSFER_ID": transferId,
          "ID": loadedDocumentId,
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(loadedFiveGallonBottleWareHouseController.text) ?? 0,
          "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(
                  loadedEmptyFiveGallonBottleWareHouseController.text) ??
              0,
          "OTHER_PRODUCTS": loadedProductsWareHouse,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": selectedRegion,
          "TRANSFER_TO_ID": selectedRegionId,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "TYPE": "wareHouse",
          "PARTICIPANTS": [
            selectedRegionId,
            currentStaffDetails?.staffRegionId ?? ''
          ]
        };

        batch.set(loadedDocRef, loadedDataMap);

        final stocksDocSnap = await db
            .collection("STOCKS")
            .where("REGION_ID",
                isEqualTo: currentStaffDetails?.staffRegionId ?? '')
            .where("TYPE_NAME", isEqualTo: "WAREHOUSE")
            .get();

        if (stocksDocSnap.docs.isNotEmpty) {
          final correctStocksDocId = stocksDocSnap.docs.first.id;
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(correctStocksDocId)
              .collection("STOCK_TRANSFER")
              .doc(loadedDocumentId);

          batch.set(stocksRef, loadedDataMap);
        } else {
          print(
              " STOCKS document not found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
        }

        final stocksDocSnapTranferTo = await db
            .collection("STOCKS")
            .where("REGION_ID", isEqualTo: selectedRegionId)
            .where("TYPE_NAME", isEqualTo: "WAREHOUSE")
            .get();

        if (stocksDocSnapTranferTo.docs.isNotEmpty) {
          final correctStocksDocId = stocksDocSnapTranferTo.docs.first.id;
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(correctStocksDocId)
              .collection("STOCK_TRANSFER")
              .doc(loadedDocumentId);

          batch.set(stocksRef, loadedDataMap);
        } else {
          print(
              " STOCKS document not found for REGION_ID: ${currentStaffDetails?.staffRegionId}");
        }
      }

      // Add unloaded products document
      if (hasUnloadedItems) {
        DocumentReference unloadedDocRef =
            db.collection("STOCK_TRANSFER").doc(unloadedDocumentId);
        batch.set(unloadedDocRef, {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute ?? [],
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
          "TRANSFER_ID": transferId,
          "ID": unloadedDocumentId,
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "FILLED_FIVE_GALLON_BOTTLE":
              int.tryParse(unloadedFiveGallonBottleWareHouseController.text) ??
                  0,
          "EMPTY_FIVE_GALLON_BOTTLE": int.tryParse(
                  unloadedEmptyFiveGallonBottleWareHouseController.text) ??
              0,
          "OTHER_PRODUCTS": unloadedProductsWareHouse,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": selectedRegion,
          "TRANSFER_TO_REGION_ID": selectedRegionId,
          "TRANSFER_STATUS": "Pending",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          "PARTICIPANTS": [
            selectedRegionId,
            currentStaffDetails?.staffRegionId ?? ''
          ]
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
  // -------------------------------------------------------------
  // 🔍 CHECK IF PENDING STOCK TRANSFER EXISTS TODAY (ROUTE / EXECUTIVE)
  // -------------------------------------------------------------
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

      QuerySnapshot querySnapshot;

      if (staffType == 'Sales Executive') {
        if (selectedExecutiveId.isEmpty) return false;

        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO_EXECUTIVE_ID", isEqualTo: selectedExecutiveId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
            .get();
      } else {
        String currentRouteId = selectedRouteIdSecond.isNotEmpty
            ? selectedRouteIdSecond
            : selectedRouteIdFirst;

        if (currentRouteId.isEmpty) return false;

        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("TRANSFER_TO_ROUTE_ID", isEqualTo: currentRouteId)
            .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
            .get();
      }

      // Check if any transfer for today is still 'Pending'
      bool hasPending = querySnapshot.docs.any((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return (data["TRANSFER_STATUS"] ?? "") == "Pending";
      });

      return hasPending;
    } catch (e) {
      print("Error checking pending stock transfer: $e");
      return false;
    }
  }
  /// fetch current status..........

  String errorMessage = '';
  bool isLoadingCurrent = false;
  Map<String, int> fiveGallonData = {
    'filled': 0,
    'empty': 0,
    'damaged': 0,
  };
  Map<String, Map<String, dynamic>> petBottlesData = {};
  Map<String, Map<String, dynamic>> accessoriesData = {};
  List<ProductClass> allProducts = [];
  Map<String, Map<String, dynamic>> othersData = {};
  Map<String, Map<String, dynamic>> couponsData = {};
  Map<String, Map<String, dynamic>> sparePartsData = {};
  Map<String, Map<String, dynamic>> serviceData = {};
  StreamSubscription<QuerySnapshot>? warehouseStockSubscription;
  StreamSubscription<QuerySnapshot>? productsStockSubscription;
  Future<void> fetchCurrentStockStatus() async {
    try {
      isLoadingCurrent = true;
      notifyListeners();

      await loadCurrentStaffDetails();
      if (currentStaffDetails?.staffRegionId == null) {
        throw Exception("Staff region ID not found");
      }

      await warehouseStockSubscription?.cancel();
      await productsStockSubscription?.cancel();

      warehouseStockSubscription = db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails!.staffRegionId)
          .snapshots()
          .listen((QuerySnapshot warehouseSnapshot) async {
        if (warehouseSnapshot.docs.isEmpty) {
          errorMessage = "Warehouse not found for your region";
          isLoadingCurrent = false;
          notifyListeners();
          return;
        }

        try {
          String warehouseId = warehouseSnapshot.docs.first.id;
          Map<String, dynamic> warehouseData =
              warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

          fiveGallonData['filled'] =
              warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
          fiveGallonData['empty'] =
              warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

          Future.wait([
            fetchScrapStock(),
            fetchDamageStock(),
          ]);
          notifyListeners();

          _setupProductsSubscription(warehouseId);
        } catch (e) {
          print("Error processing warehouse stock data: $e");
          errorMessage = "Error processing warehouse stock data: $e";
          isLoadingCurrent = false;
          notifyListeners();
        }
      });

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    }
  }

  void _setupProductsSubscription(String warehouseId) {
    productsStockSubscription = db
        .collection("STOCKS")
        .doc(warehouseId)
        .collection("PRODUCTS")
        .snapshots()
        .listen((QuerySnapshot productsSnapshot) async {
      petBottlesData.clear();
      accessoriesData.clear();
      othersData.clear();
      couponsData.clear();
      sparePartsData.clear();
      serviceData.clear();

      Map<String, int> warehouseStocks = {};

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;

        String productId = (productData['PRODUCT_ID'] ?? '').toString();
        String productName =
            (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
        String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
        String productImage = (productData['PRODUCT_IMAGE'] ??
                productData['PRODUCT_IMAGE_BASE64'] ??
                productData['IMAGE'] ??
                '')
            .toString();

        int stock = productData['STOCK'] ?? 0;
        if (productId.isNotEmpty) {
          warehouseStocks[productId] = stock;
        }
        if (productName.isNotEmpty) {
          warehouseStocks[productName] = stock;
        }

        String itemCode = (productData['ITEM_CODE'] ??
                productData['itemCode'] ??
                productData['ITEM_NO'] ??
                '')
            .toString();
        String uom = (productData['UOM'] ??
                productData['UNIT'] ??
                productData['PRODUCT_UNIT'] ??
                '')
            .toString();

        String couponImage = (productData['COUPON_IMAGE'] ?? '').toString();
        String couponId = productData['COUPON_ID'] ?? '';
        String serialNumber = productData['SERIAL_NUMBER'] ?? '';
        int leafCount = productData['LEAF_COUNT'] ?? 0;
        int couponPrice = productData['COUPON_PRICE'] ?? 0;

        Map<String, dynamic> productInfo = {
          'productId': productId,
          'productName': productName,
          'quantity': stock,
          'category': productCategory,
          'imageUrl': productImage,
          'itemCode': itemCode,
          'uom': uom,
        };

        if (couponId.isNotEmpty) {
          productInfo['couponId'] = couponId;
          productInfo['serialNumber'] = serialNumber;
          productInfo['leafCount'] = leafCount;
          productInfo['couponPrice'] = couponPrice;
          productInfo['couponImage'] = couponImage;
        }

        if (productCategory == "Pet Bottles") {
          petBottlesData[productId] = productInfo;
        } else if (productCategory == "Accessories") {
          accessoriesData[productId] = productInfo;
        } else if (productCategory == "Others") {
          othersData[productId] = productInfo;
        } else if (couponId.isNotEmpty) {
          couponsData[couponId] = productInfo;
        } else if (productCategory == "Spare Parts") {
          sparePartsData[productId] = productInfo;
        } else if (productCategory == "Service") {
          serviceData[productId] = productInfo;
        }
      }

      // Follow Admin products page logic: fetch from PRODUCTS collection
      try {
        QuerySnapshot productsColSnapshot =
            await db.collection("PRODUCTS").get();

        Map<String, ProductClass> uniqueProducts = {};
        Map<String, DateTime> productTimestamps = {};

        for (var doc in productsColSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String productName = data['PRODUCT_NAME'] ?? '';  
          DateTime productTime = DateTime.now();
          if (data['ADDED_TIME'] != null) {
            if (data['ADDED_TIME'] is Timestamp) {
              productTime = (data['ADDED_TIME'] as Timestamp).toDate();
            }
          } else if (data['UPDATED_AT'] != null) {
            if (data['UPDATED_AT'] is Timestamp) {
              productTime = (data['UPDATED_AT'] as Timestamp).toDate();
            }
          }

          ProductClass product = ProductClass.fromFirestore(data);

          if (uniqueProducts.containsKey(productName)) {
            ProductClass existingProduct = uniqueProducts[productName]!;
            String existingImage = existingProduct.productImage;
            String newImage = product.productImage;

            bool shouldReplace = false;
            if (newImage.isNotEmpty && existingImage.isEmpty) {
              shouldReplace = true;
            } else if (newImage.isEmpty && existingImage.isNotEmpty) {
              shouldReplace = false;
            } else if (productTimestamps[productName] != null &&
                productTime.isAfter(productTimestamps[productName]!)) {
              shouldReplace = true;
            }

            if (shouldReplace) {
              uniqueProducts[productName] = product;
              productTimestamps[productName] = productTime;
            }
          } else {
            uniqueProducts[productName] = product;
            productTimestamps[productName] = productTime;
          }
        }

        sparePartsList.clear();
        sparePartsData.clear();
        for (var product in uniqueProducts.values) {
          if (product.productCategoryName.trim().toLowerCase() == "spare parts") {
            sparePartsList.add(product);

            int stock = warehouseStocks[product.productId] ??
                warehouseStocks[product.productName] ??
                0;

            sparePartsData[product.productId] = {
              'productId': product.productId,
              'productName': product.productName,
              'quantity': stock,
              'category': 'Spare Parts',
              'imageUrl': product.productImage,
              'itemCode': product.itemCode,
              'uom': 'Pcs',
            };
            
          }
        }

        // Fallback images and itemCode for any products missing them
        for (var item in petBottlesData.values) {
          if (uniqueProducts.containsKey(item['productName'])) {
            var up = uniqueProducts[item['productName']]!;
            if (item['imageUrl'] == null || item['imageUrl'].toString().isEmpty) {
              item['imageUrl'] = up.productImage;
            }
            if ((item['itemCode'] == null || item['itemCode'].toString().isEmpty) && up.itemCode.isNotEmpty) {
              item['itemCode'] = up.itemCode;
            }
          }
        }
        for (var item in accessoriesData.values) {
          if (uniqueProducts.containsKey(item['productName'])) {
            var up = uniqueProducts[item['productName']]!;
            if (item['imageUrl'] == null || item['imageUrl'].toString().isEmpty) {
              item['imageUrl'] = up.productImage;
            }
            if ((item['itemCode'] == null || item['itemCode'].toString().isEmpty) && up.itemCode.isNotEmpty) {
              item['itemCode'] = up.itemCode;
            }
          }
        }
        for (var item in othersData.values) {
          if (uniqueProducts.containsKey(item['productName'])) {
            var up = uniqueProducts[item['productName']]!;
            if (item['imageUrl'] == null || item['imageUrl'].toString().isEmpty) {
              item['imageUrl'] = up.productImage;
            }
            if ((item['itemCode'] == null || item['itemCode'].toString().isEmpty) && up.itemCode.isNotEmpty) {
              item['itemCode'] = up.itemCode;
            }
          }
        }
        for (var item in serviceData.values) {
          if (uniqueProducts.containsKey(item['productName'])) {
            var up = uniqueProducts[item['productName']]!;
            if (item['imageUrl'] == null || item['imageUrl'].toString().isEmpty) {
              item['imageUrl'] = up.productImage;
            }
            if ((item['itemCode'] == null || item['itemCode'].toString().isEmpty) && up.itemCode.isNotEmpty) {
              item['itemCode'] = up.itemCode;
            }
          }
        }

        // Also enrich coupons itemCode from COUPONS collection
        try {
          QuerySnapshot couponSnapshot = await db.collection("COUPONS").get();
          for (var doc in couponSnapshot.docs) {
            Map<String, dynamic> cData = doc.data() as Map<String, dynamic>;
            String cId = (cData['COUPON_ID'] ?? doc.id).toString();
            String cCode = (cData['ITEM_CODE'] ?? cData['itemCode'] ?? '').toString();
            String cName = (cData['NAME'] ?? '').toString();
            for (var item in couponsData.values) {
              if ((item['couponId'] == cId || item['productName'] == cName) &&
                  (item['itemCode'] == null || item['itemCode'].toString().isEmpty)) {
                item['itemCode'] = cCode;
              }
            }
          }
        } catch (e) {
          print("Error enriching coupons itemCode: $e");
        }
      } catch (e) {
        print("Error fetching products from PRODUCTS collection: $e");
      }

      print(
          "Products Data Updated: Pet Bottles=${petBottlesData.length}, Accessories=${accessoriesData.length}, Spare Parts=${sparePartsData.length}");
      notifyListeners();
    });
  }

  StreamSubscription<QuerySnapshot>? damageStockSubscription;
  Future<void> fetchDamageStock() async {
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      damageStockSubscription?.cancel();

      damageStockSubscription = db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: currentStaffDetails!.staffRegionId)
          .where('UNLOADED', isEqualTo: "YES")
          .snapshots()
          .listen((QuerySnapshot damageSnapshot) {
        try {
          int totalDamagedFilled = 0;
          int totalDamagedEmpty = 0;

          for (final damageDoc in damageSnapshot.docs) {
            final damageData = damageDoc.data() as Map<String, dynamic>;

            final damagedFilledQty =
                (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
            totalDamagedFilled += damagedFilledQty;

            final damagedEmptyQty =
                (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
            totalDamagedEmpty += damagedEmptyQty;
          }

          fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
          int scrapped = fiveGallonData['scrapped'] ?? 0;
          fiveGallonData['damageRemaining'] =
              fiveGallonData['damaged']! - scrapped;

          print("Damage: ${fiveGallonData['damaged']}");
          print("Scrapped: $scrapped");
          print("Remaining: ${fiveGallonData['damageRemaining']}");

          print("Damage Stock Updated: ${fiveGallonData['damaged']}");
          notifyListeners();
        } catch (e) {
          print("Error processing damage stock: $e");
          fiveGallonData['damaged'] = 0;
          notifyListeners();
        }
      });
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
    }
  }

  bool isExportingCurrentStockExcel = false;

  Future<void> exportCurrentStockStatusExcel() async {
    try {
      isExportingCurrentStockExcel = true;
      notifyListeners();

      var excel = excelLib.Excel.createExcel();
      excelLib.Sheet sheet = excel['Sheet1'];

      String regionName = (currentStaffDetails?.staffRegion ?? 'Sharjah').trim();
      if (regionName.isEmpty) regionName = 'Sharjah';

      String whseCode = 'SHJ';
      String upperRegion = regionName.toUpperCase();
      if (upperRegion.contains('SHARJAH')) {
        whseCode = 'SHJ';
      } else if (upperRegion.contains('DUBAI')) {
        whseCode = 'DXB';
      } else if (upperRegion.contains('AJMAN')) {
        whseCode = 'AJN';
      } else if (upperRegion.contains('ABU DHABI')) {
        whseCode = 'AUH';
      } else if (upperRegion.contains('AL AIN')) {
        whseCode = 'AAN';
      } else if (upperRegion.contains('RAK') || upperRegion.contains('KHAIMAH')) {
        whseCode = 'RAK';
      } else if (upperRegion.contains('FUJAIRAH')) {
        whseCode = 'FUJ';
      } else if (upperRegion.contains('QUWAIN')) {
        whseCode = 'UAQ';
      } else {
        whseCode = regionName;
      }

      // Title Block with light blue background (Address heading removed as requested)
      sheet.appendRow(['Riviere Mineral Water Desalination and Filling Factory LLC', '', '', '', '']);
      sheet.appendRow(['Inventory Report ( warehouse balance)', '', '', '', '']);
      sheet.appendRow(['Date: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}', '', '', '', '']);

      final titleStyle = excelLib.CellStyle(
        bold: true,
        fontSize: 11,
        backgroundColorHex: "#BDD7EE",
        horizontalAlign: excelLib.HorizontalAlign.Center,
        verticalAlign: excelLib.VerticalAlign.Center,
      );

      for (int r = 0; r <= 2; r++) {
        sheet.merge(
          excelLib.CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: r),
          excelLib.CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: r),
        );
        for (int c = 0; c < 5; c++) {
          sheet.cell(excelLib.CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r)).cellStyle = titleStyle;
        }
      }

      // Table Header (Row 3) with dark blue background and white bold text
      sheet.appendRow(['Item No.', 'Description', 'Whse', 'UoM', 'Counted Qty']);
      final headerStyle = excelLib.CellStyle(
        bold: true,
        fontSize: 10,
        fontColorHex: "#FFFFFF",
        backgroundColorHex: "#2F5597",
        horizontalAlign: excelLib.HorizontalAlign.Center,
        verticalAlign: excelLib.VerticalAlign.Center,
      );
      for (int c = 0; c < 5; c++) {
        sheet.cell(excelLib.CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3)).cellStyle = headerStyle;
      }

      // Helper function to resolve UOM
      String resolveUom(String uom, String name, String category) {
        if (uom.trim().isNotEmpty) return uom.trim();
        String lowerName = name.toLowerCase();
        String lowerCat = category.toLowerCase();
        if (lowerCat.contains('pet') || lowerName.contains('pet')) {
          if (lowerName.contains('30x200') || lowerName.contains('carton')) {
            return 'Carton';
          }
          return 'Outer';
        }
        return 'Pcs';
      }

      // 5 Gallon Bottles (Filled, Empty & Damaged)
      List<Map<String, dynamic>> fiveGallonItems = [];
      int damagedQty =
          fiveGallonData['damageRemaining'] ?? fiveGallonData['damaged'] ?? 0;
      int filledQty = fiveGallonData['filled'] ?? 0;
      int emptyQty = fiveGallonData['empty'] ?? 0;

      fiveGallonItems.add({
        'itemCode': 'I00045',
        'productName': 'Filled Five Gallon',
        'quantity': filledQty,
        'uom': 'Pcs',
        'customWhse': whseCode,
      });

      fiveGallonItems.add({
        'itemCode': 'I00045',
        'productName': 'Empty Five Gallon',
        'quantity': emptyQty,
        'uom': 'Pcs',
        'customWhse': whseCode,
      });

      fiveGallonItems.add({
        'itemCode': 'I00045',
        'productName': 'Damaged Five Gallon',
        'quantity': damagedQty,
        'uom': 'Pcs',
        'customWhse': 'DMG-$whseCode',
      });

      // Service Cooler items
      List<Map<String, dynamic>> serviceCoolerItems = serviceData.values.map((item) {
        return {
          ...item,
          'customWhse': 'SER-$whseCode',
        };
      }).toList();

      final sections = [
        {'title': '5 Gallon Bottles', 'items': fiveGallonItems},
        {'title': 'Pet Bottles', 'items': petBottlesData.values.toList()},
        {'title': 'Accessories', 'items': accessoriesData.values.toList()},
        {'title': 'Others', 'items': othersData.values.toList()},
        {'title': 'Service Cooler', 'items': serviceCoolerItems},
        {'title': 'Spare Parts', 'items': sparePartsData.values.toList()},
        {'title': 'Coupons', 'items': couponsData.values.toList()},
      ];

      final dataStyle = excelLib.CellStyle(
        fontSize: 10,
        horizontalAlign: excelLib.HorizontalAlign.Center,
        verticalAlign: excelLib.VerticalAlign.Center,
      );

      // Append all items continuously without category heading rows
      for (var sec in sections) {
        List<Map<String, dynamic>> items =
            sec['items'] as List<Map<String, dynamic>>;
        if (items.isEmpty) continue;

        for (var item in items) {
          String pName = (item['productName'] ?? 'N/A').toString();
          String code =
              (item['itemCode'] ?? item['ITEM_CODE'] ?? '').toString().trim();
          String whse = (item['customWhse'] ?? whseCode).toString();
          String uom = resolveUom(
            (item['uom'] ?? '').toString(),
            pName,
            (item['category'] ?? '').toString(),
          );
          int countedQty = (item['quantity'] as num?)?.toInt() ?? 0;

          sheet.appendRow([code, pName, whse, uom, countedQty]);
          int rIndex = sheet.maxRows - 1;
          for (int c = 0; c < 5; c++) {
            sheet.cell(excelLib.CellIndex.indexByColumnRow(columnIndex: c, rowIndex: rIndex)).cellStyle = dataStyle;
          }
        }
      }

      // Set column widths matching report layout
      sheet.setColWidth(0, 16);
      sheet.setColWidth(1, 38);
      sheet.setColWidth(2, 24);
      sheet.setColWidth(3, 12);
      sheet.setColWidth(4, 16);

      final bytes = excel.encode();
      if (bytes != null) {
        final String fileName =
            "${regionName}_Inventory_Report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";
        const String mimeType =
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

        if (kIsWeb) {
          final blob = html.Blob([bytes], mimeType);
          final url = html.Url.createObjectUrlFromBlob(blob);
          final anchor = html.AnchorElement(href: url)
            ..setAttribute("download", fileName)
            ..click();
          html.Url.revokeObjectUrl(url);
        } else {
          final XFile xFile = XFile.fromData(
            Uint8List.fromList(bytes),
            name: fileName,
            mimeType: mimeType,
          );
          await Share.shareXFiles([xFile], text: fileName);
        }
      }
    } catch (e) {
      print("Error exporting stock status excel: $e");
    } finally {
      isExportingCurrentStockExcel = false;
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
  /// producttion focus
  final FocusNode filledFiveGallonFocus = FocusNode();
  final FocusNode emptyFiveGallonFocus = FocusNode();
  final FocusNode scrapDamageFocus = FocusNode();
// Dynamic product focus list
  List<FocusNode> productFocusNodes = [];

  void initializeProductFocus(int productCount) {
    if (productFocusNodes.length == productCount) return;

    // dispose old
    for (var node in productFocusNodes) {
      node.dispose();
    }

    productFocusNodes = List.generate(productCount, (_) => FocusNode());
  }

  void disposeFocus() {
    filledFiveGallonFocus.dispose();
    emptyFiveGallonFocus.dispose();
    for (var node in productFocusNodes) {
      node.dispose();
    }
  }

  ///
  String? _selectedUnit;
  List<UnitModel> _productionUnits = [];

  String? get selectedUnit => _selectedUnit;

  List<UnitModel> get productionUnits => _productionUnits;

  String? _selectedUnitId;

  String? get selectedUnitId => _selectedUnitId;
  void clearSelectedUnit() {
    _selectedUnit = null;
    _selectedUnitId = null;
    notifyListeners();
  }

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
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection("PRODUCTION_UNIT").get();
      print('72139879870984894981474284298948');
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      Map<String, dynamic> purchaseData = {
        "ID": docId,
        "ADDED_DATE": addedDate,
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
        const SnackBar(content: Text('Purchase added successfully')),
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      Map<String, dynamic> purchaseData = {
        "ID": docId,
        "ADDED_DATE": addedDate,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "REMARKS": remarckController.text,
        "EMPTY_FIVE_GALLON_BOTTLE":
            unloadedEmptyFiveGallonBottleController.text,
      };

      await FirebaseFirestore.instance
          .collection('BOTTLE_MANUFACTURING')
          .doc(docId)
          .set(purchaseData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(' added successfully')),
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
      print("DEBUG: Starting approval for transferId: $transferId");

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      print("DEBUG: Found ${transferDocs.docs.length} transfer docs");

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;
        print("DEBUG: Processing doc ${doc.id}, TRANSFER_TYPE: ${data['TRANSFER_TYPE']}");

        try {
          await updateSenderStock(data);
          print("DEBUG: updateSenderStock completed for ${doc.id}");
        } catch (e, st) {
          print("DEBUG ERROR in updateSenderStock: $e");
          print(st);
        }

        try {
          await updateReceiverStock(data);
          print("DEBUG: updateReceiverStock completed for ${doc.id}");
        } catch (e, st) {
          print("DEBUG ERROR in updateReceiverStock: $e");
          print(st);
        }

        await doc.reference.update({
          "TRANSFER_STATUS": "Approved",
          "APPROVED_BY": currentStaffDetails?.staffId,
          "APPROVED_DATE": DateTime.now(),
          "APPROVED_USER_TYPE": currentStaffDetails?.staffJobRole,
        });
        print("DEBUG: TRANSFER_STATUS updated to Approved for ${doc.id}");
      }

      // Finalize any serialized coupon books transferred in this warehouse transfer
      try {
        final cbtQuery = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .where('transferDetails.transferId', isEqualTo: transferId)
            .get();

        if (cbtQuery.docs.isNotEmpty) {
          final cbtBatch = FirebaseFirestore.instance.batch();
          for (var cbtDoc in cbtQuery.docs) {
            final cbtData = cbtDoc.data();
            final toRegionId = cbtData['toHolderId'] ?? '';
            final toRegionName = transferDocs.docs.isNotEmpty
                ? ((transferDocs.docs.first.data() as Map<String, dynamic>)['TRANSFER_TO'] ?? '')
                : '';

            cbtBatch.update(cbtDoc.reference, {
              'status': 'Approved',
              'approvedBy': currentStaffDetails?.staffId ?? '',
              'approvedByName': currentStaffDetails?.staffName ?? '',
              'approvedAt': FieldValue.serverTimestamp(),
            });

            final bookIds = cbtData['bookIds'];
            if (bookIds is List) {
              for (var bId in bookIds) {
                if (bId != null) {
                  final bookRef = FirebaseFirestore.instance
                      .collection('COUPONBOOKS')
                      .doc(bId.toString());
                  cbtBatch.update(bookRef, {
                    'regionId': toRegionId,
                    if (toRegionName.toString().isNotEmpty) 'regionName': toRegionName,
                    'currentHolderType': 'WAREHOUSE',
                    'currentHolderId': toRegionId,
                    'currentHolderName': toRegionName,
                    'status': 'WITH_WAREHOUSE',
                    'pendingTransferId': FieldValue.delete(),
                    'pendingRecipientId': FieldValue.delete(),
                    'pendingRecipientName': FieldValue.delete(),
                    'pendingRecipientType': FieldValue.delete(),
                    'lastTransferredAt': FieldValue.serverTimestamp(),
                  });

                  final String historyId = DateTime.now().millisecondsSinceEpoch.toString();
                  final histRef = bookRef.collection('history').doc(historyId);
                  cbtBatch.set(histRef, {
                    'id': historyId,
                    'action': 'TRANSFER_APPROVED_WAREHOUSE_TO_WAREHOUSE',
                    'toHolderType': 'WAREHOUSE',
                    'toHolderId': toRegionId,
                    'toHolderName': toRegionName,
                    'performedById': currentStaffDetails?.staffId ?? '',
                    'performedByName': currentStaffDetails?.staffName ?? '',
                    'timestamp': FieldValue.serverTimestamp(),
                  });
                }
              }
            }
          }
          await cbtBatch.commit();
        }
      } catch (e) {
        print("Error finalizing serialized coupon books in warehouse approval: $e");
      }

      await getWarehousePending();
      await getWarehouseApproved();

      isApproving = false;
      notifyListeners();
    } catch (e, st) {
      print("Approval error: $e");
      print(st);
      isApproving = false;
      notifyListeners();
    }
  }

  Future<String?> getProductId(
      String warehouseId, String productName, String categoryName) async {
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

      int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
      int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

      if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
        WriteBatch batch = FirebaseFirestore.instance.batch();
        DocumentReference warehouseRef =
            FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId);

        batch.update(warehouseRef, {
          "FILLED_FIVE_GALLON_BOTTLE_STOCK":
              FieldValue.increment(-filledBottles),
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(-emptyBottles),
          "TOTAL_FILLED_STOCK": FieldValue.increment(-filledBottles),
          "LAST_UPDATED": Timestamp.now()
        });

        List<Future> productFutures = [];

        if (filledBottles > 0) {
          productFutures.add(getProductId(
                  warehouseId,
                  ProductConstants.FILLED_FIVE_GALLON_NAME,
                  ProductConstants.FIVE_GALLON_CATEGORY)
              .then((filledProductId) async {
            if (filledProductId != null) {
              QuerySnapshot filledProductQuery = await FirebaseFirestore
                  .instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .where("PRODUCT_ID", isEqualTo: filledProductId)
                  .get();

              if (filledProductQuery.docs.isNotEmpty) {
                batch.update(filledProductQuery.docs.first.reference, {
                  "STOCK": FieldValue.increment(-filledBottles),
                  "TOTAL_STOCK": FieldValue.increment(-filledBottles),
                  "LAST_UPDATE": Timestamp.now()
                });
                print("Filled bottle stock decremented by $filledBottles");
              }
            } else {
              print("Filled bottle product ID not found in sender warehouse");
            }
          }));
        }

        if (emptyBottles > 0) {
          productFutures.add(getProductId(
                  warehouseId,
                  ProductConstants.EMPTY_FIVE_GALLON_NAME,
                  ProductConstants.FIVE_GALLON_CATEGORY)
              .then((emptyProductId) async {
            if (emptyProductId != null) {
              QuerySnapshot emptyProductQuery = await FirebaseFirestore.instance
                  .collection("STOCKS")
                  .doc(warehouseId)
                  .collection("PRODUCTS")
                  .where("PRODUCT_ID", isEqualTo: emptyProductId)
                  .get();

              if (emptyProductQuery.docs.isNotEmpty) {
                batch.update(emptyProductQuery.docs.first.reference, {
                  "STOCK": FieldValue.increment(-emptyBottles),
                  "TOTAL_STOCK": FieldValue.increment(-emptyBottles),
                  "LAST_UPDATE": Timestamp.now()
                });
                print("Empty bottle stock decremented by $emptyBottles");
              }
            } else {
              print("Empty bottle product ID not found in sender warehouse");
            }
          }));
        }

        for (var product in otherProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String category = product["productCategory"] ?? '';
          String productName = product["productName"] ?? '';
          String fieldName = category == 'Coupon' ? "NAME" : "PRODUCT_ID";
          String matchValue = category == 'Coupon' ? productName : productId;

          productFutures.add(FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where(fieldName, isEqualTo: matchValue)
              .get()
              .then((productQuery) {
            print("DEBUG: category=$category fieldName=$fieldName matchValue=$matchValue found=${productQuery.docs.length}");
            if (productQuery.docs.isNotEmpty) {
              batch.update(productQuery.docs.first.reference, {
                "STOCK": FieldValue.increment(-quantity),
                "TOTAL_STOCK": FieldValue.increment(-quantity),
                "LAST_UPDATE": Timestamp.now()
              });
            }
          }));
        }


        await Future.wait(productFutures);
        await batch.commit();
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
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          WriteBatch batch = FirebaseFirestore.instance.batch();

          // Main collection update
          DocumentReference warehouseRef =
              FirebaseFirestore.instance.collection("STOCKS").doc(warehouseId);

          batch.update(warehouseRef, {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledBottles),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyBottles),
            "TOTAL_FILLED_STOCK": FieldValue.increment(filledBottles),
            "LAST_UPDATED": Timestamp.now()
          });

          List<Future> productFutures = [];

          if (filledBottles > 0) {
            productFutures.add(getProductId(
                    warehouseId,
                    ProductConstants.FILLED_FIVE_GALLON_NAME,
                    ProductConstants.FIVE_GALLON_CATEGORY)
                .then((filledProductId) async {
              if (filledProductId != null) {
                QuerySnapshot filledProductQuery = await FirebaseFirestore
                    .instance
                    .collection("STOCKS")
                    .doc(warehouseId)
                    .collection("PRODUCTS")
                    .where("PRODUCT_ID", isEqualTo: filledProductId)
                    .get();

                if (filledProductQuery.docs.isNotEmpty) {
                  batch.update(filledProductQuery.docs.first.reference, {
                    "STOCK": FieldValue.increment(filledBottles),
                    "TOTAL_STOCK": FieldValue.increment(filledBottles),
                    "LAST_UPDATE": Timestamp.now()
                  });
                  print("Filled bottle stock incremented by $filledBottles");
                }
              } else {
                print(
                    "Filled bottle product not found in receiver warehouse - need to create");
              }
            }));
          }

          if (emptyBottles > 0) {
            productFutures.add(getProductId(
                    warehouseId,
                    ProductConstants.EMPTY_FIVE_GALLON_NAME,
                    ProductConstants.FIVE_GALLON_CATEGORY)
                .then((emptyProductId) async {
              if (emptyProductId != null) {
                QuerySnapshot emptyProductQuery = await FirebaseFirestore
                    .instance
                    .collection("STOCKS")
                    .doc(warehouseId)
                    .collection("PRODUCTS")
                    .where("PRODUCT_ID", isEqualTo: emptyProductId)
                    .get();

                if (emptyProductQuery.docs.isNotEmpty) {
                  batch.update(emptyProductQuery.docs.first.reference, {
                    "STOCK": FieldValue.increment(emptyBottles),
                    "TOTAL_STOCK": FieldValue.increment(emptyBottles),
                    "LAST_UPDATE": Timestamp.now()
                  });
                  print("Empty bottle stock incremented by $emptyBottles");
                }
              } else {
                print(
                    "Empty bottle product not found in receiver warehouse - need to create");
              }
            }));
          }

          for (var product in otherProducts) {
            String productId = product["productId"];
            int quantity = product["quantity"];
            String category = product["productCategory"] ?? '';
            String productName = product["productName"] ?? '';
            String fieldName = category == 'Coupon' ? "NAME" : "PRODUCT_ID";
            String matchValue = category == 'Coupon' ? productName : productId;

            productFutures.add(FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseId)
                .collection("PRODUCTS")
                .where(fieldName, isEqualTo: matchValue)
                .get()
                .then((productQuery) {
              print("DEBUG: category=$category fieldName=$fieldName matchValue=$matchValue found=${productQuery.docs.length}");
              if (productQuery.docs.isNotEmpty) {
                batch.update(productQuery.docs.first.reference, {
                  "STOCK": FieldValue.increment(quantity),
                  "TOTAL_STOCK": FieldValue.increment(quantity),
                  "LAST_UPDATE": Timestamp.now()
                });
              }
            }));
          }
          await Future.wait(productFutures);
          await batch.commit();
        }
      }
    }
  }

  Future<void> cancelTransfer(TransferModel2 transferItem) async {
    try {
      isCancelling = true;
      notifyListeners();

      String rejectedBy = currentStaffDetails?.staffId.isNotEmpty == true
          ? currentStaffDetails!.staffId
          : currentStaffDetails?.staffId ?? "Staff";

      String rejectedByName = currentStaffDetails?.staffId.isNotEmpty == true
          ? currentStaffDetails!.staffName
          : currentStaffDetails?.staffName ?? "Staff";

      await db.collection("STOCK_TRANSFER").doc(transferItem.id).set({
        'REJECTED_BY_ID': rejectedBy,
        'REJECTED_BY_NAME': rejectedByName,
        'REJECTED_DATE': DateTime.now(),
        'REJECTED_USER_TYPE': currentStaffDetails?.staffJobRole ?? "Staff",
        'TRANSFER_STATUS': "Rejected"
      }, SetOptions(merge: true));
      //

      // Revert any pending serialized coupon books in this warehouse transfer
      try {
        final cbtQuery = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .where('transferDetails.transferId', isEqualTo: transferItem.transferId)
            .get();
        if (cbtQuery.docs.isNotEmpty) {
          final cbtBatch = FirebaseFirestore.instance.batch();
          for (var cbtDoc in cbtQuery.docs) {
            cbtBatch.update(cbtDoc.reference, {
              'status': 'Rejected',
              'rejectedBy': rejectedBy,
              'rejectedByName': rejectedByName,
              'rejectedAt': FieldValue.serverTimestamp(),
            });
            final bookIds = cbtDoc.data()['bookIds'];
            if (bookIds is List) {
              for (var bId in bookIds) {
                if (bId != null) {
                  final bookRef = FirebaseFirestore.instance
                      .collection('COUPONBOOKS')
                      .doc(bId.toString());
                  cbtBatch.update(bookRef, {
                    'status': 'WITH_WAREHOUSE',
                    'pendingTransferId': FieldValue.delete(),
                    'pendingRecipientId': FieldValue.delete(),
                    'pendingRecipientName': FieldValue.delete(),
                    'pendingRecipientType': FieldValue.delete(),
                  });
                }
              }
            }
          }
          await cbtBatch.commit();
        }
      } catch (e) {
        print("Error cancelling serialized coupon books in warehouse transfer: $e");
      }

      transferItem.transferStatus = "Rejected";

      // Remove from active lists
      loadedOnlyPendingList
          .removeWhere((e) => e.transferId == transferItem.transferId);
      loadedAndUnloadedListForInventory
          .removeWhere((e) => e.transferId == transferItem.transferId);
      loadedAndUnloadedList
          .removeWhere((e) => e.transferId == transferItem.transferId);

      await getWarehousePending();
      await getWarehouseApproved();
      await getWarehouseRejected();

      isCancelling = false;
      notifyListeners();
    } catch (e) {
      print("Cancel error: $e");
    }
  }

  void clearRouteSelectionStock() {
    _selectedRoute = '';
    _selectedRouteId = '';
    notifyListeners();
  }

  /// add Stock transfer.....

  bool isLoadingStock = false;



  Map<String, Map<String, bool>> unloadedStockStatusMap = {};

  void _initStockStatus(String productKey) {
    unloadedStockStatusMap.putIfAbsent(
      productKey,
          () => {"IS_MANUAL": false, "IS_CURRENT_STOCK": false},
    );
  }

  void markManual(String productKey) {
    _initStockStatus(productKey);
    unloadedStockStatusMap[productKey]!["IS_MANUAL"] = true;
    notifyListeners();
  }

  void markCurrentStock(String productKey) {
    _initStockStatus(productKey);
    unloadedStockStatusMap[productKey]!["IS_CURRENT_STOCK"] = true;
    notifyListeners();
  }
  Future<void> addStockTranferStoreManager() async {
    print("Selected Route: $selectedRoute");
    print("Selected Route ID: $selectedRouteIdFirst");
    print("Staff Type: $staffType");

    try {
      isLoadingStock = true;
      notifyListeners();
      bool staffLoaded = await loadCurrentStaffDetails();
      if (!staffLoaded) {
        print("Staff details erorror .");
        isLoadingStock = false;
        notifyListeners();
        return;
      }

      String currentRoute = this.selectedRoute;
      String currentRouteId = this.selectedRouteIdSecond.isNotEmpty
          ? this.selectedRouteIdSecond
          : this.selectedRouteIdFirst;


      String LdocumentId = DateTime.now()
          .add(const Duration(milliseconds: 5))
          .millisecondsSinceEpoch
          .toString();
      String UdocumentId = DateTime.now()
          .add(const Duration(milliseconds: 6))
          .millisecondsSinceEpoch
          .toString();
      String loadedTransferId = DateTime.now()
          .add(const Duration(milliseconds: 1))
          .millisecondsSinceEpoch
          .toString();
      String unloadedTransferId = DateTime.now()
          .add(const Duration(milliseconds: 2))
          .millisecondsSinceEpoch
          .toString();
      String commonId = DateTime.now()
          .add(const Duration(milliseconds: 3))
          .millisecondsSinceEpoch
          .toString();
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      String operatorId = currentStaffDetails?.staffId ?? '';
      String stocksDocumentId = (staffType == 'Sales Executive')
          ? selectedExecutiveId
          : currentRouteId;
      List<Map<String, dynamic>> loadedProducts = [];
      List<Map<String, dynamic>> unloadedProducts = [];

      List<LoadedClassStoreManager> loadedProductsWithQuantity = loadingList
          .where((product) =>
              product.controller.text.isNotEmpty &&
              int.parse(product.controller.text) > 0 &&
              product.productCategory != "Five Gallon Bottle")
          .toList();

      List<UnloadedClassStoreManager> unloadedProductsWithQuantity =
          unloadedList
              .where((product) =>
                  product.controller.text.isNotEmpty &&
                  int.parse(product.controller.text) > 0 &&
                  product.productCategory != "Five Gallon Bottle")
              .toList();

      // Check five gallon bottles loaded
      bool hasFiveGallonLoaded = (loadingFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(loadingFiveGallonBottleController.text) != null &&
              int.parse(loadingFiveGallonBottleController.text) > 0) ||
          (loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(loadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(loadedEmptyFiveGallonBottleController.text) > 0);

      // Check five gallon bottles unloaded
      bool hasFiveGallonUnloaded = (unloadedFiveGallonBottleController
                  .text.isNotEmpty &&
              int.tryParse(unloadedFiveGallonBottleController.text) != null &&
              int.parse(unloadedFiveGallonBottleController.text) > 0) ||
          (unloadedEmptyFiveGallonBottleController.text.isNotEmpty &&
              int.tryParse(unloadedEmptyFiveGallonBottleController.text) !=
                  null &&
              int.parse(unloadedEmptyFiveGallonBottleController.text) > 0);

      bool hasLoadedItems =
          loadedProductsWithQuantity.isNotEmpty || hasFiveGallonLoaded;
      bool hasUnloadedItems =
          unloadedProductsWithQuantity.isNotEmpty || hasFiveGallonUnloaded;

      String transferId = (hasLoadedItems && hasUnloadedItems)
          ? commonId
          : (hasLoadedItems ? loadedTransferId : unloadedTransferId);

      if (hasLoadedItems) {
        for (var product in loadedProductsWithQuantity) {
          loadedProducts.add({
            'productName': product.productName,
            'productCategory': product.productCategory,
            'productId': product.productId,
            'quantity': int.parse(product.controller.text),
            'transferType': 'LOADED',
            'transferId': transferId,
            'ITEM_CODE': product.itemCode,
          });
        }
      }

      if (hasUnloadedItems) {
        for (var product in unloadedProductsWithQuantity) {
          var productData = {
            'productName': product.productName,
            'productCategory': product.productCategory,
            'productId': product.productId,
            'quantity': int.parse(product.controller.text),
            'transferType': 'UNLOADED',
            'transferId': transferId,
            'ITEM_CODE': product.itemCode,
            'IS_MANUAL': unloadedStockStatusMap[product.productId]?["IS_MANUAL"] ?? false,
            'IS_CURRENT_STOCK': unloadedStockStatusMap[product.productId]?["IS_CURRENT_STOCK"] ?? false,
          };

          if (product.productName == 'Others' &&
              product.additionalController != null &&
              product.additionalController!.text.isNotEmpty) {
            productData['remark'] = product.additionalController!.text;
          }
          unloadedProducts.add(productData);
        }

        if (stockTransferData.otherProducts != null) {
          Map<String, dynamic> otherProducts =
              stockTransferData.otherProducts as Map<String, dynamic>;

          if (otherProducts.containsKey('UNLOADED')) {
            List<dynamic> unloadedOthersFromUI =
                otherProducts['UNLOADED'] as List<dynamic>;

            Set<String> addedProductIds =
                unloadedProducts.map((p) => p['productId'].toString()).toSet();

            for (var product in unloadedOthersFromUI) {
              if (product is Map) {
                String productId = product['productId']?.toString() ?? '';
                if (addedProductIds.contains(productId)) {
                  continue;
                }

                if (product['productCategory'] ==
                        'Five Gallon Filled Damage Bottle' ||
                    product['productCategory'] ==
                        'Empty Gallon Damage Bottle' ||
                    product['productCategory'] == 'Service') {
                  var serviceOrDamageData = {
                    'productName': product['productName'],
                    'productCategory': product['productCategory'],
                    'productId': productId,
                    'quantity': product['quantity'],
                    'transferType': 'UNLOADED',
                    'transferId': transferId,
                    'ITEM_CODE': product['ITEM_CODE'] ?? product['itemCode'] ?? '',
                    'IS_MANUAL': unloadedStockStatusMap[productId]?["IS_MANUAL"] ?? false,
                    'IS_CURRENT_STOCK': unloadedStockStatusMap[productId]?["IS_CURRENT_STOCK"] ?? false,
                  };

                  if (product['productName'] == 'Others' &&
                      product['remark'] != null &&
                      product['remark'].toString().isNotEmpty) {
                    serviceOrDamageData['remark'] =
                        product['remark'].toString();
                  }

                  unloadedProducts.add(serviceOrDamageData);
                }
              }
            }
          }
        }
      }

      WriteBatch batch = db.batch();
      if (hasLoadedItems) {
        DocumentReference loadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(LdocumentId);

        var loadedDataMap = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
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
          "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
          "OTHER_PRODUCTS": loadedProducts,
          "ADDED_BY": currentStaffDetails?.staffId,
          "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
          "ADDED_BY_NAME": currentStaffDetails?.staffName,
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "APPROVED_USER_TYPE": '',
          if (staffType == 'Sales Executive')
            "SALES_EXECUTIVE_NAME": selectedExecutive,
          if (staffType == 'Sales Executive')
            "TRANSFER_TO_EXECUTIVE_ID": selectedExecutiveId,
          if (staffType == 'Route') "TRANSFER_TO_ROUTE_NUMBER": currentRoute,
          if (staffType == 'Route') "TRANSFER_TO_ROUTE_ID": currentRouteId,
        };

        batch.set(loadedTransferRef, loadedDataMap);

        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedDataMap);
        }
        if (operatorId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(operatorId)
              .collection("STOCK_TRANSFER")
              .doc(LdocumentId);

          batch.set(stocksRef, loadedDataMap);
        }
      }

      if (hasUnloadedItems) {
        DocumentReference unloadedTransferRef =
            db.collection("STOCK_TRANSFER").doc(UdocumentId);

        var unloadedDataMap = {
          "ROUTE_NUMBER": currentStaffDetails?.staffRoute,
          "ROUTE_ID": currentStaffDetails?.staffRouteId,
          "REGION_NAME": currentStaffDetails?.staffRegion ?? '',
          "REGION_ID": currentStaffDetails?.staffRegionId ?? '',
          "TRANSFER_TYPE": "UNLOADED",
           "FILLED_FIVE_GALLON_BOTTLE_ID":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '',
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.productId
              : '',
          "FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE":
              fiveGallonList.isNotEmpty ? fiveGallonList.first.itemCode : (filledFiveGallonList.isNotEmpty ? filledFiveGallonList.first.itemCode : ''),
          "EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE": emptyFiveGallonList.isNotEmpty
              ? emptyFiveGallonList.first.itemCode
              : '',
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
          "ADDED_DATE": addedDate,
          "TRANSFER_TO": staffType,
          "TRANSFER_STATUS": "Pending",
          "DAILY_CLOSING_STATUS": "Pending",
          "DAILY_CLOSING_UPDATED_BY_DATE": "",
          "DAILY_CLOSING_UPDATED_BY_TYPE": "",
          "APPROVED_DATE": '',
          "APPROVED_BY": '',
          "ADDED_BY_NAME": currentStaffDetails?.staffName,
          "APPROVED_USER_TYPE": '',
          if (staffType == 'Sales Executive')
            "SALES_EXECUTIVE_NAME": selectedExecutive,
          if (staffType == 'Sales Executive')
            "TRANSFER_TO_EXECUTIVE_ID": selectedExecutiveId,
          if (staffType == 'Route') "TRANSFER_TO_ROUTE_NUMBER": currentRoute,
          if (staffType == 'Route') "TRANSFER_TO_ROUTE_ID": currentRouteId,
          "IS_MANUAL_FILLED_FIVE_GALLON": unloadedStockStatusMap["FIVE_GALLON_FILLED"]?["IS_MANUAL"] ?? false,
          "IS_CURRENT_STOCK_FILLED_FIVE_GALLON": unloadedStockStatusMap["FIVE_GALLON_FILLED"]?["IS_CURRENT_STOCK"] ?? false,
          "IS_MANUAL_EMPTY_FIVE_GALLON": unloadedStockStatusMap["FIVE_GALLON_EMPTY"]?["IS_MANUAL"] ?? false,
          "IS_CURRENT_STOCK_EMPTY_FIVE_GALLON": unloadedStockStatusMap["FIVE_GALLON_EMPTY"]?["IS_CURRENT_STOCK"] ?? false,
        };

        batch.set(unloadedTransferRef, unloadedDataMap);

        if (stocksDocumentId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(stocksDocumentId)
              .collection("STOCK_TRANSFER")
              .doc(UdocumentId);

          batch.set(stocksRef, unloadedDataMap);
        }
        if (operatorId.isNotEmpty) {
          DocumentReference stocksRef = db
              .collection("STOCKS")
              .doc(operatorId)
              .collection("STOCK_TRANSFER")
              .doc(UdocumentId);

          batch.set(stocksRef, unloadedDataMap);
        }
      }

      try {
        await batch.commit();
        if (hasUnloadedItems) {
          await linkDamageItemsToTransfer(
            transferId: transferId,
            transferTo: staffType,
            executiveId:
                staffType == 'Sales Executive' ? selectedExecutiveId : null,
            routeNumber: staffType == 'Route' ? currentRoute : null,
            regionId: currentStaffDetails?.staffRegionId,
          );
        }
        unloadedStockStatusMap.clear();
        clearSelection();
        if (staffType == 'Sales Executive') {
          await pendingStatusAddExe(selectedExecutiveId, selectedExecutive);
        } else {
          await pendingStatusAddRoute(currentRouteId, currentRoute);
        }

        // getRoutePendingTransfers();
        if (selectedExecutiveId == null || selectedExecutiveId.isEmpty) {
          if (currentRouteId != null && currentRouteId.isNotEmpty) {
            await statusSetting(routeId: currentRouteId);
          }
        } else {
          await statusSetting(executiveId: selectedExecutiveId);
        }
        isLoadingStock = false;
        notifyListeners();

        print("Route stock transfer successfully initiated");
      } catch (e) {
        print("Batch write error: $e");
        isLoadingStock = false;
        notifyListeners();
      }
    } catch (e) {
      print("Route stock transfer unexpected error: $e");
      isLoadingStock = false;
      notifyListeners();
    }
  }

  Future<void> linkDamageItemsToTransfer({
    required String transferId,
    required String transferTo,
    String? executiveId,
    String? routeNumber,
    String? regionId,
  }) async {
    try {
      print("Starting damage link process...");
      print("TRANSFER_ID: $transferId");
      print("TRANSFER_TO: $transferTo");

      final now = DateTime.now();
      final startDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      Query damageQuery = FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('UNLOADED', isEqualTo: 'NO');

      if (transferTo == 'Sales Executive') {
        if (executiveId == null || executiveId.isEmpty) {
          print("ERROR: Executive ID is required");
          return;
        }
        damageQuery = damageQuery.where('ADDED_BY', isEqualTo: executiveId);
        // print("Searching damage for Executive: $executiveId");
      } else {
        if (regionId == null || regionId.isEmpty) {
          print("ERROR: Region ID is required");
          return;
        }

        damageQuery = damageQuery.where('REGION_ID', isEqualTo: regionId);
        // print("Searching damage for Route: $routeNumber, Region: $regionId");
      }

      final damageSnapshot = await damageQuery.get();

      if (damageSnapshot.docs.isEmpty) {
        // print("ℹNo matching damage documents found");
        return;
      }

      // print(" Found ${damageSnapshot.docs.length} damage document(s)");

      List<QueryDocumentSnapshot> filteredDocs = [];

      if (transferTo == 'Route') {
        for (final doc in damageSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final routeNumbers = data['ROUTE_NUMBER'] as List<dynamic>?;

          if (routeNumbers != null && routeNumbers.contains(routeNumber)) {
            filteredDocs.add(doc);
            // print(" Matched route number: ${doc.id}");
          }
        }
      } else {
        filteredDocs = damageSnapshot.docs;
      }

      if (filteredDocs.isEmpty) {
        print("ℹ️ No damage documents after route number filtering");
        return;
      }

      WriteBatch damageBatch = FirebaseFirestore.instance.batch();
      int updateCount = 0;

      for (final damageDoc in filteredDocs) {
        damageBatch.set(
          damageDoc.reference,
          {'TRANSFER_ID': transferId},
          SetOptions(merge: true),
        );
        updateCount++;
        // print(" Linked damage doc ${damageDoc.id} → TRANSFER_ID: $transferId");
      }

      if (updateCount > 0) {
        await damageBatch.commit();
        print(
            "Successfully linked $updateCount damage document(s) to TRANSFER_ID: $transferId");
      }
    } catch (e) {
      print("Error linking damage items to transfer: $e");
    }
  }

  /// incremet and decrement....... Driver
  bool isApprovingDriverStoreManager = false;
  bool isCancellingDriverStoreManager = false;

  Future<void> updateDriverApproval(
      String transferId, BuildContext context) async {
    try {
      isApprovingDriverStoreManager = true;
      notifyListeners();

      QuerySnapshot transferDocs = await db
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      List<Future<void>> parallelOperations = [];

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String transferType = data["TRANSFER_TYPE"] ?? "";

        if (transferType == "LOADED") {
          parallelOperations
              .add(updateStoreManagerStock(data, isDecrement: true));
          parallelOperations.add(updateDriverStock(data, isDecrement: false));
        } else if (transferType == "UNLOADED") {
          parallelOperations.add(updateDriverStock(data, isDecrement: true));
          parallelOperations
              .add(updateStoreManagerStock(data, isDecrement: false));

          // NEW LOGIC:  damage products for UNLOADED transfers
          parallelOperations.add(handleDamageProducts(data));
        }
      }

      await Future.wait(parallelOperations);

      final driverProvider =
          Provider.of<DriverProvider>(context, listen: false);
      await driverProvider.getStockTransferPending();

      isApprovingDriverStoreManager = false;
      notifyListeners();

      print("Driver approval successfully completed");
    } catch (e) {
      print("Driver approval error: $e");
      isApprovingDriverStoreManager = false;
      notifyListeners();
    }
  }

  Future<void> updateStoreManagerStock(Map<String, dynamic> transferData,
      {required bool isDecrement}) async {
    try {
      String regionId = transferData["REGION_ID"];

      QuerySnapshot storeManagerStock = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (storeManagerStock.docs.isNotEmpty) {
        String stockId = storeManagerStock.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<Future<void>> batchOperations = [];
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          int filledIncrement = isDecrement ? -filledBottles : filledBottles;
          int emptyIncrement = isDecrement ? -emptyBottles : emptyBottles;

          batchOperations.add(db.collection("STOCKS").doc(stockId).update({
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledIncrement),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyIncrement),
            "TOTAL_FILLED_STOCK": FieldValue.increment(filledIncrement),
            "LAST_UPDATED": Timestamp.now()
          }));

          if (filledBottles > 0) {
            batchOperations.add(_updateProductStock(
                stockId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                filledIncrement,
                "Store Manager",
                transferData["TRANSFER_TYPE"] ?? ""));
          }

          if (emptyBottles > 0) {
            batchOperations.add(_updateProductStock(
                stockId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY,
                emptyIncrement,
                "Store Manager",
                transferData["TRANSFER_TYPE"] ?? ""));
          }
        }

        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String productCategory = product["productCategory"] ?? "";
          int quantityIncrement = isDecrement ? -quantity : quantity;

          if (productCategory != "Five Gallon Filled Damage Bottle") {
            batchOperations.add(_updateOtherProductStock(
                stockId, productId, quantityIncrement, 'LOADED', "Driver"));
          }
        }

        await Future.wait(batchOperations);
      } else {
        print("Could not find Store Manager stock");
      }
    } catch (e) {
      print("Store Manager stock update error: $e");
    }
  }

  Future<void> updateDriverStock(Map<String, dynamic> transferData,
      {required bool isDecrement}) async {
    try {
      String regionId = transferData["REGION_ID"];
      String routeNumber = transferData['TRANSFER_TO_ROUTE_NUMBER'] is List
          ? (transferData['TRANSFER_TO_ROUTE_NUMBER'] as List).first.toString()
          : transferData['TRANSFER_TO_ROUTE_NUMBER'].toString();
      String transferType = transferData["TRANSFER_TYPE"] ?? "";
      QuerySnapshot routeStock = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_NAME", isEqualTo: routeNumber)
          .get();

      if (routeStock.docs.isNotEmpty) {
        String stockId = routeStock.docs.first.id;

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;

        List<Future<void>> batchOperations = [];
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          int filledIncrement = isDecrement ? -filledBottles : filledBottles;
          int emptyIncrement = isDecrement ? -emptyBottles : emptyBottles;

          Map<String, dynamic> stockUpdateData = {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledIncrement),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyIncrement),
            "LAST_UPDATED": Timestamp.now()
          };

          if (transferType == "LOADED" && filledIncrement > 0) {
            stockUpdateData["TOTAL_FILLED_STOCK"] =
                FieldValue.increment(filledIncrement);
          }

          // Main stock update
          batchOperations.add(
              db.collection("STOCKS").doc(stockId).update(stockUpdateData));

          if (filledBottles > 0) {
            batchOperations.add(_updateProductStock(
              stockId,
              ProductConstants.FILLED_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY,
              filledIncrement,
              "Driver",
              transferType,
            ));
          }

          if (emptyBottles > 0) {
            batchOperations.add(_updateProductStock(
              stockId,
              ProductConstants.EMPTY_FIVE_GALLON_NAME,
              ProductConstants.FIVE_GALLON_CATEGORY,
              emptyIncrement,
              "Driver",
              transferType,
            ));
          }
        }

        // List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
        for (var product in otherProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String productCategory = product["productCategory"] ?? "";
          int quantityIncrement = isDecrement ? -quantity : quantity;

          if (transferType == "UNLOADED" &&
              productCategory == "Five Gallon Filled Damage Bottle") {
            continue;
          }
          batchOperations.add(_updateOtherProductStock(
              stockId, productId, quantityIncrement, transferType, "Driver"));
        }

        await Future.wait(batchOperations);
      } else {
        print("Could not find Driver stock");
      }
    } catch (e) {
      print("Driver stock update error: $e");
    }
  }

  Future<void> _updateProductStock(
      String stockId,
      String productName,
      String productCategory,
      int increment,
      String stockType,
      String transferType) async {
    try {
      String? productId =
          await getProductId(stockId, productName, productCategory);

      if (productId != null) {
        QuerySnapshot productQuery = await db
            .collection("STOCKS")
            .doc(stockId)
            .collection("PRODUCTS")
            .where("PRODUCT_ID", isEqualTo: productId)
            .get();

        if (productQuery.docs.isNotEmpty) {
          Map<String, dynamic> updateData = {
            "STOCK": FieldValue.increment(increment),
            "LAST_UPDATE": Timestamp.now()
          };

          if (!(transferType == "UNLOADED" && stockType == "Driver")) {
            updateData["TOTAL_STOCK"] = FieldValue.increment(increment);
          }

          await productQuery.docs.first.reference.update(updateData);
          String operation = increment < 0 ? "Reduced" : "Added";
        } else {
          // print("$productName not found in $stockType stock - needs to be created");
        }
      } else {
        print("$productName product ID not found");
      }
    } catch (e) {
      print("Product stock update error for $productName: $e");
    }
  }

  Future<void> _updateOtherProductStock(String stockId, String productId,
      int quantityIncrement, String transferType, String stockType) async {
    try {
      QuerySnapshot productQuery = await db
          .collection("STOCKS")
          .doc(stockId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> updateData = {
          "STOCK": FieldValue.increment(quantityIncrement),
          "LAST_UPDATE": Timestamp.now()
        };

        if (!(transferType == "UNLOADED" && stockType == "Driver")) {
          updateData["TOTAL_STOCK"] = FieldValue.increment(quantityIncrement);
        }

        await productQuery.docs.first.reference.update(updateData);
      } else {
        print("Product $productId not found in stock - needs to be created");
      }
    } catch (e) {
      print("Other product stock update error: $e");
    }
  }

  /// NEW METHOD: Handle damage products ......
  Future<void> handleDamageProducts(Map<String, dynamic> transferData) async {
    try {
      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
      String regionId = transferData["REGION_ID"];
      String routeNumber = transferData['TRANSFER_TO_ROUTE_NUMBER'] is List
          ? (transferData['TRANSFER_TO_ROUTE_NUMBER'] as List).first.toString()
          : transferData['TRANSFER_TO_ROUTE_NUMBER'].toString();

      List<Map<String, dynamic>> damageProducts = [];

      for (var product in otherProducts) {
        String productCategory = product["productCategory"] ?? "";
        if (productCategory == "Five Gallon Filled Damage Bottle") {
          damageProducts.add({
            "productId": product["productId"],
            "productName": product["productName"],
            "quantity": product["quantity"],
            "productCategory": product["productCategory"],
          });
        }
      }

      if (damageProducts.isNotEmpty) {
        List<Future<void>> damageOperations = [];

        /// Update damage products in Driver stock (only STOCK field increment)...........
        damageOperations.add(updateDamageProductsInDriverStock(
            damageProducts, regionId, routeNumber));

        /// Update damage products in Store Manager stock (STOCK and TOTAL_STOCK increment).......
        damageOperations.add(
            updateDamageProductsInStoreManagerStock(damageProducts, regionId));

        await Future.wait(damageOperations);
        print(
            "Damage products handled successfully: ${damageProducts.length} products");
      }
    } catch (e) {
      print("Damage products handling error: $e");
    }
  }

  /// NEW METHOD: Update damage products in Driver stock.......
  Future<void> updateDamageProductsInDriverStock(
      List<Map<String, dynamic>> damageProducts,
      String regionId,
      String routeNumber) async {
    try {
      QuerySnapshot routeStock = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Route")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_NAME", isEqualTo: routeNumber)
          .get();

      if (routeStock.docs.isNotEmpty) {
        String stockId = routeStock.docs.first.id;
        List<Future<void>> batchOperations = [];

        for (var product in damageProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String productName = product["productName"];

          batchOperations.add(_updateDamageProductStockForDriver(
              stockId, productId, quantity, productName));
        }

        await Future.wait(batchOperations);
        print("Driver damage products updated successfully");
      } else {
        print("Driver stock not found for damage products update");
      }
    } catch (e) {
      print("Driver damage products update error: $e");
    }
  }

  /// NEW METHOD: Driver only STOCK field increment ...........
  Future<void> _updateDamageProductStockForDriver(String stockId,
      String productId, int quantity, String productName) async {
    try {
      QuerySnapshot productQuery = await db
          .collection("STOCKS")
          .doc(stockId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> updateData = {
          "STOCK": FieldValue.increment(quantity),
          "LAST_UPDATE": Timestamp.now()
        };

        await productQuery.docs.first.reference.update(updateData);
      } else {
        print(
            "Damage product '$productName' (ID: $productId) not found in Driver stock - needs to be created");
      }
    } catch (e) {
      print(
          "Driver damage product stock update error for '$productName' (ID: $productId): $e");
    }
  }

  /// NEW METHOD: Update damage products in Store Manager stock......
  Future<void> updateDamageProductsInStoreManagerStock(
      List<Map<String, dynamic>> damageProducts, String regionId) async {
    try {
      QuerySnapshot storeManagerStock = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (storeManagerStock.docs.isNotEmpty) {
        String stockId = storeManagerStock.docs.first.id;
        List<Future<void>> batchOperations = [];

        for (var product in damageProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String productName = product["productName"];

          batchOperations.add(_updateDamageProductStock(
              stockId, productId, quantity, "Store Manager", productName));
        }

        await Future.wait(batchOperations);
        print("Store Manager damage products updated successfully");
      } else {
        print("Store Manager stock not found for damage products update");
      }
    } catch (e) {
      print("Store Manager damage products update error: $e");
    }
  }

  /// NEW METHOD: Update stock increment storeManager........
  Future<void> _updateDamageProductStock(String stockId, String productId,
      int quantity, String stockType, String productName) async {
    try {
      QuerySnapshot productQuery = await db
          .collection("STOCKS")
          .doc(stockId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> updateData = {
          "STOCK": FieldValue.increment(quantity),
          'TOTAL_STOCK': FieldValue.increment(quantity),
          "LAST_UPDATE": Timestamp.now()
        };

        await productQuery.docs.first.reference.update(updateData);
        // print("Damage product '$productName' (ID: $productId) incremented by $quantity in $stockType stock");
      } else {
        print(
            "Damage product '$productName' (ID: $productId) not found in $stockType stock - needs to be created");
      }
    } catch (e) {
      print(
          "Damage product stock update error for '$productName' (ID: $productId): $e");
    }
  }

  Future<void> cancelRouteTransfer(String transferId) async {
    try {
      isCancellingDriverStoreManager = true;
      notifyListeners();

      QuerySnapshot transferDocs = await db
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      WriteBatch batch = db.batch();

      for (var doc in transferDocs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();

      isCancellingDriverStoreManager = false;
      notifyListeners();

      print("Route transfer successfully cancelled");
    } catch (e) {
      print("Route transfer cancel error: $e");
      isCancellingDriverStoreManager = false;
      notifyListeners();
    }
  }

  /// incremet and decrement....... Executive....

  bool isApprovingExecutiveStoreManager = false;
  bool isCancellingExecutiveStoreManager = false;

  Future<void> updateExecutiveApproval(
      String transferId, BuildContext context) async {
    try {
      isApprovingExecutiveStoreManager = true;
      notifyListeners();

      QuerySnapshot transferDocs = await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .where("TRANSFER_ID", isEqualTo: transferId)
          .get();

      List<Future> operations = [];

      for (var doc in transferDocs.docs) {
        var data = doc.data() as Map<String, dynamic>;
        String transferType = data["TRANSFER_TYPE"] ?? "";

        if (transferType == "LOADED") {
          operations.add(updateStoreManagerStock(data, isDecrement: true));
          operations.add(updateExecutiveStock(data, isDecrement: false));
          print(
              "LOADED transfer processed - Manager decreased, Executive increased");
        } else if (transferType == "UNLOADED") {
          operations.add(updateExecutiveStock(data, isDecrement: true));
          operations.add(updateStoreManagerStock(data, isDecrement: false));

          /// NEW LOGIC: damage products for UNLOADED transfers ....
          operations.add(handleDamageProductsForExecutive(data));

          print(
              "UNLOADED transfer processed - Executive decreased, Manager increased");
        }
      }

      await Future.wait(operations);

      isApprovingExecutiveStoreManager = false;
      notifyListeners();

      print("Executive approval successfully completed");
    } catch (e) {
      print("Executive approval error: $e");
      isApprovingExecutiveStoreManager = false;
      notifyListeners();
    }
  }

  Future<void> updateExecutiveStock(Map<String, dynamic> transferData,
      {required bool isDecrement}) async {
    try {
      String regionId = transferData["REGION_ID"];
      String executiveId = transferData["APPROVED_BY"];
      String transferType = transferData["TRANSFER_TYPE"] ?? "";

      QuerySnapshot executiveStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_ID", isEqualTo: executiveId)
          .get();

      print(
          "Executive stock query returned ${executiveStock.docs.length} documents");

      if (executiveStock.docs.isNotEmpty) {
        String stockId = executiveStock.docs.first.id;
        WriteBatch batch = FirebaseFirestore.instance.batch();

        int filledBottles = transferData["FILLED_FIVE_GALLON_BOTTLE"] ?? 0;
        int emptyBottles = transferData["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0;
        List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];

        if (filledBottles > 0 || emptyBottles > 0 || otherProducts.isNotEmpty) {
          int filledIncrement = isDecrement ? -filledBottles : filledBottles;
          int emptyIncrement = isDecrement ? -emptyBottles : emptyBottles;
          DocumentReference mainStockRef =
              FirebaseFirestore.instance.collection("STOCKS").doc(stockId);

          // Main stock update with new fields
          Map<String, dynamic> stockUpdateData = {
            "FILLED_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(filledIncrement),
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
                FieldValue.increment(emptyIncrement),
            "LAST_UPDATED": Timestamp.now()
          };

          if (transferType == "LOADED" && filledIncrement > 0) {
            stockUpdateData["TOTAL_FILLED_STOCK"] =
                FieldValue.increment(filledIncrement);
          }

          batch.update(mainStockRef, stockUpdateData);

          QuerySnapshot allProducts = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(stockId)
              .collection("PRODUCTS")
              .get();

          Map<String, DocumentSnapshot> productMap = {};
          for (var doc in allProducts.docs) {
            var data = doc.data() as Map<String, dynamic>;
            String productId = data["PRODUCT_ID"] ?? "";
            if (productId.isNotEmpty) {
              productMap[productId] = doc;
            }
          }

          if (filledBottles > 0) {
            String? filledProductId = await getProductId(
                stockId,
                ProductConstants.FILLED_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY);

            if (filledProductId != null &&
                productMap.containsKey(filledProductId)) {
              Map<String, dynamic> productUpdateData = {
                "STOCK": FieldValue.increment(filledIncrement),
                "LAST_UPDATE": Timestamp.now()
              };

              if (!(transferType == "UNLOADED" && isDecrement)) {
                productUpdateData["TOTAL_STOCK"] =
                    FieldValue.increment(filledIncrement);
              }

              batch.update(
                  productMap[filledProductId]!.reference, productUpdateData);
              String operation = isDecrement ? "Reduced" : "Added";
              // print("$operation $filledBottles filled bottles ${isDecrement ? 'from' : 'to'} Executive stock");
            } else {
              print(
                  "Filled bottle product not found in Executive stock - needs to be created");
            }
          }

          if (emptyBottles > 0) {
            String? emptyProductId = await getProductId(
                stockId,
                ProductConstants.EMPTY_FIVE_GALLON_NAME,
                ProductConstants.FIVE_GALLON_CATEGORY);

            if (emptyProductId != null &&
                productMap.containsKey(emptyProductId)) {
              Map<String, dynamic> productUpdateData = {
                "STOCK": FieldValue.increment(emptyIncrement),
                "LAST_UPDATE": Timestamp.now()
              };

              if (!(transferType == "UNLOADED" && isDecrement)) {
                productUpdateData["TOTAL_STOCK"] =
                    FieldValue.increment(emptyIncrement);
              }

              batch.update(
                  productMap[emptyProductId]!.reference, productUpdateData);
              String operation = isDecrement ? "Reduced" : "Added";
              print(
                  "$operation $emptyBottles empty bottles ${isDecrement ? 'from' : 'to'} Executive stock");
            } else {
              print(
                  "Empty bottle product not found in Executive stock - needs to be created");
            }
          }

          // Other products with TOTAL_STOCK logic
          for (var product in otherProducts) {
            String productId = product["productId"];
            int quantity = product["quantity"];
            int quantityIncrement = isDecrement ? -quantity : quantity;
            String productCategory = product["productCategory"] ?? "";

            if (transferType == "UNLOADED" &&
                productCategory == "Five Gallon Filled Damage Bottle") {
              continue;
            }
            if (productMap.containsKey(productId)) {
              Map<String, dynamic> productUpdateData = {
                "STOCK": FieldValue.increment(quantityIncrement),
                "LAST_UPDATE": Timestamp.now()
              };

              if (!(transferType == "UNLOADED" && isDecrement)) {
                productUpdateData["TOTAL_STOCK"] =
                    FieldValue.increment(quantityIncrement);
              }

              batch.update(productMap[productId]!.reference, productUpdateData);
              String operation = isDecrement ? "Reduced" : "Added";
              print(
                  "$operation $quantity of ${product["productName"]} ${isDecrement ? 'from' : 'to'} Executive stock");
            } else {
              print(
                  "${product["productName"]} not found in Executive stock - needs to be created");
            }
          }

          await batch.commit();
        }
      } else {
        print(
            "Could not find Executive stock for region: $regionId, executiveId: $executiveId");
      }
    } catch (e) {
      print("Executive stock update error: $e");
    }
  }

  /// NEW METHOD: Handle damage products for Executive ........
  Future<void> handleDamageProductsForExecutive(
      Map<String, dynamic> transferData) async {
    try {
      List<dynamic> otherProducts = transferData["OTHER_PRODUCTS"] ?? [];
      String regionId = transferData["REGION_ID"];
      String executiveId = transferData["APPROVED_BY"];

      List<Map<String, dynamic>> damageProducts = [];

      for (var product in otherProducts) {
        String productCategory = product["productCategory"] ?? "";
        if (productCategory == "Five Gallon Filled Damage Bottle") {
          damageProducts.add({
            "productId": product["productId"],
            "productName": product["productName"],
            "quantity": product["quantity"],
            "productCategory": product["productCategory"],
          });
        }
      }

      if (damageProducts.isNotEmpty) {
        List<Future<void>> damageOperations = [];

        /// Update damage products in Executive stock only STOCK field increment.........
        damageOperations.add(updateDamageProductsInExecutiveStock(
            damageProducts, regionId, executiveId));
        damageOperations.add(
            updateDamageProductsInStoreManagerStock(damageProducts, regionId));

        await Future.wait(damageOperations);
        // print("Executive damage products handled successfully: ${damageProducts.length} products");
      }
    } catch (e) {
      print("Executive damage products handling error: $e");
    }
  }

  /// NEW METHOD: Update damage products in Executive stock.....
  Future<void> updateDamageProductsInExecutiveStock(
      List<Map<String, dynamic>> damageProducts,
      String regionId,
      String executiveId) async {
    try {
      QuerySnapshot executiveStock = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "Sales Executive")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_ID", isEqualTo: executiveId)
          .get();

      if (executiveStock.docs.isNotEmpty) {
        String stockId = executiveStock.docs.first.id;
        List<Future<void>> batchOperations = [];

        for (var product in damageProducts) {
          String productId = product["productId"];
          int quantity = product["quantity"];
          String productName = product["productName"];

          batchOperations.add(_updateDamageProductStockForExecutive(
              stockId, productId, quantity, productName));
        }

        await Future.wait(batchOperations);
        print("Executive damage products updated successfully");
      } else {
        print("Executive stock not found for damage products update");
      }
    } catch (e) {
      print("Executive damage products update error: $e");
    }
  }

  /// NEW METHOD: Executive damage products only STOCK field increment ....
  Future<void> _updateDamageProductStockForExecutive(String stockId,
      String productId, int quantity, String productName) async {
    try {
      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(stockId)
          .collection("PRODUCTS")
          .where("PRODUCT_ID", isEqualTo: productId)
          .get();

      if (productQuery.docs.isNotEmpty) {
        Map<String, dynamic> updateData = {
          "STOCK": FieldValue.increment(quantity),
          "LAST_UPDATE": Timestamp.now()
        };

        await productQuery.docs.first.reference.update(updateData);
      } else {
        print(
            "Damage product '$productName' (ID: $productId) not found in Executive stock - needs to be created");
      }
    } catch (e) {
      print(
          "Executive damage product stock update error for '$productName' (ID: $productId): $e");
    }
  }

  Future<void> cancelRouteTransferExecutive(String transferId) async {
    try {
      isCancellingExecutiveStoreManager = true;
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
      ////////////////////////////////////

      isCancellingExecutiveStoreManager = false;
      notifyListeners();

      print("Route transfer successfully cancelled");
    } catch (e) {
      print("Route transfer cancel error: $e");
      isCancellingExecutiveStoreManager = false;
      notifyListeners();
    }
  }

  /// fetch route stocks ........

  List<ProductStock> petBottleStockList = [];
  List<ProductStock> accessoryStockList = [];
  List<ProductStock> otherStockList = [];
  int totalFilledCount = 0;
  int totalEmptyCountt = 0;
  bool stockLoading = false;
  Future<bool> fetchRouteStocks(String routeName) async {
    isClickedLoading = true;
    notifyListeners();
    petBottleStockList.clear();
    accessoryStockList.clear();
    otherStockList.clear();
    totalFilledCount = 0;
    totalEmptyCountt = 0;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
    if (routeName.isEmpty) {
      print("Error: Route number empty");
      return false;
    }

    print("Driver stock fetch ...");
    print("route: $routeName");

    try {
      QuerySnapshot stockSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where('TYPE', isEqualTo: "Route")
          .where('TYPE_NAME', isEqualTo: routeName)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .get();

      print("Total drivers found: ${stockSnapshot.docs.length}");

      if (stockSnapshot.docs.isEmpty) {
        print("No drivers found for route $routeName");
        return false;
      }

      DocumentSnapshot? correctDriverDoc = stockSnapshot.docs.first;

      print(
          "Driver found: ${(correctDriverDoc.data() as Map<String, dynamic>)['TYPE_NAME']}");

      // print("Products fetch ...");

      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(correctDriverDoc.id)
          .collection("PRODUCTS")
          .get();

      // print("Total products: ${productsSnapshot.docs.length}");

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          // print("Product: $productName | Category: $categoryName | Stock: $stock");
          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockList.add(product);
              // print("Pet Bottles list add");
              break;
            case "Accessories":
              accessoryStockList.add(product);
              print("Accessories list add");
              break;
            case "Others":
              otherStockList.add(product);
              print("Others list add");
              break;
            case "Five Gallon Bottle":
              if (productName.contains("Filled")) {
                totalFilledCount += stock;
                print("Added to totalFilledCount: $totalFilledCount");
              } else if (productName.contains("Empty")) {
                totalEmptyCountt += stock;
                print("Added to totalEmptyCountt: $totalEmptyCountt");
              }
              break;
            default:
              // otherStockList.add(product);
              print("Unknown category '$categoryName' - Others add");
              break;
          }
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }

      print("Lists Final Count:");
      print("Pet Bottles: ${petBottleStockList.length}");
      print("Accessories: ${accessoryStockList.length}");
      print("Others: ${otherStockList.length}");
      petBottleStockList = petBottleStockList;
      accessoryStockList = accessoryStockList;
      otherStockList = otherStockList;
      isClickedLoading = false;
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      print("Fetch error: $e");
      print("StackTrace: $stackTrace");
      isClickedLoading = false;
      notifyListeners();
      return false;
    }
  }

  bool isClickedLoading = false;
  Future<bool> fetchExecutiveStocks(String executivId) async {
    isClickedLoading = true;
    notifyListeners();
    petBottleStockList.clear();
    accessoryStockList.clear();
    otherStockList.clear();
    totalFilledCount = 0;
    totalEmptyCountt = 0;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
    print("regionId${staffRegionId!}");
    if (executivId.isEmpty) {
      print("Error: executive empty");
      return false;
    }

    print("ecutive stock fetch ...");
    print("executive: $executivId");

    try {
      QuerySnapshot stockSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where('TYPE', isEqualTo: "Sales Executive")
          .where('TYPE_ID', isEqualTo: executivId)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .get();

      print("Total drivers found: ${stockSnapshot.docs.length}");

      if (stockSnapshot.docs.isEmpty) {
        print("No executive found for  $executivId");
        return false;
      }

      DocumentSnapshot? correctDriverDoc = stockSnapshot.docs.first;

      print(
          "executive found: ${(correctDriverDoc.data() as Map<String, dynamic>)['TYPE_NAME']}");

      print("Products fetch ...${correctDriverDoc.id}");

      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(correctDriverDoc.id)
          .collection("PRODUCTS")
          .get();

      print("Total products: ${productsSnapshot.docs.length}");

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          print(
              "Product: $productName | Category: $categoryName | Stock: $stock");
          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockList.add(product);
              // print("Pet Bottles list add");
              break;
            case "Accessories":
              accessoryStockList.add(product);
              print("Accessories list add");
              break;
            case "Others":
              otherStockList.add(product);
              print("Others list add");
              break;
            case "Five Gallon Bottle":
              if (productName.contains("Filled")) {
                totalFilledCount += stock;
                print("Added to totalFilledCount: $totalFilledCount");
              } else if (productName.contains("Empty")) {
                totalEmptyCountt += stock;
                print("Added to totalEmptyCount: $totalEmptyCountt");
              }
              break;
            default:
              // otherStockList.add(product);
              print("Unknown category '$categoryName' - Others add");
              break;
          }
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }

      print("Lists Final Count:");
      print("Pet Bottles: ${petBottleStockList.length}");
      print("Accessories: ${accessoryStockList.length}");
      print("Others: ${otherStockList.length}");
      petBottleStockList = petBottleStockList;
      accessoryStockList = accessoryStockList;
      otherStockList = otherStockList;
      isClickedLoading = false;
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      print("Fetch error: $e");
      print("StackTrace: $stackTrace");
      isClickedLoading = false;
      notifyListeners();
      return false;
    }
  }

  bool isUpdating = false;
  void setUpdatingState(bool value) {
    isUpdating = value;
    notifyListeners();
  }

  Future<void> dailyClosingRoute({required String routeNumber}) async {
    isUpdating = true;
    notifyListeners();
    try {
      if (currentStaffDetails == null) {
        print(
            "ERROR: currentStaffDetails is null. Loading staff details... for route");
        await loadSavedStaffDetails();

        if (currentStaffDetails == null) {
          print("ERROR: Still unable to load staff details");
          return;
        }
      }

      if (currentStaffDetails?.staffId == null ||
          currentStaffDetails?.staffId == '' ||
          currentStaffDetails?.staffRegionId == null ||
          currentStaffDetails?.staffRegionId == '') {
        print("ERROR: Required staff details are missing");
        return;
      }
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final querySnapshot = await FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('STATUS', whereIn: ["Approval Pending", 'Pending'])
          .where('ADDED_BY_REGION_ID',
              isEqualTo: currentStaffDetails!.staffRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      print(
          "Debug: Found ${querySnapshot.docs.length} documents for routeId: $routeNumber");

      if (querySnapshot.docs.isEmpty) {
        print("Error: No document found with ADDED_ROUTE_ID: $routeNumber and "
            "REGION_ID: ${currentStaffDetails!.staffRegionId} for today");
        return;
      }

      for (var docSnapshot in querySnapshot.docs) {
        final docRef = docSnapshot.reference;
        final data = docSnapshot.data();

        print("Debug: Processing document ID: ${docSnapshot.id}");

        Map<String, dynamic> updateData = {
          'CLOSED_BY_ID': currentStaffDetails!.staffId,
          'CLOSED_BY_NAME': currentStaffDetails!.staffName,
          'CLOSED_BY_PHONE': currentStaffDetails!.staffPhoneNumber,
          'CLOSED_BY_REGION': currentStaffDetails!.staffRegion,
          'CLOSED_BY_REGION_ID': currentStaffDetails!.staffRegionId,
          'CLOSED_BY_DATE': FieldValue.serverTimestamp(),
          'STATUS': 'Closed',
        };

        await docRef.update(updateData);
        print(
            "Route Daily Closing updated successfully for document ID: ${docSnapshot.id}");
      }

      isUpdating = false;
      notifyListeners();
      print("All route documents updated for route ID: $routeNumber");
    } catch (e, stackTrace) {
      print("Error updating Route Daily Closing: $e");
      print("Stack trace: $stackTrace");
      isUpdating = false;
      notifyListeners();
    }
  }

  Future<void> dailyClosingExecutive({required String executiveId}) async {
    isUpdating = true;
    notifyListeners();
    try {
      print("Updating Executive Daily Closing for executive ID: $executiveId");

      if (currentStaffDetails == null) {
        print("ERROR: currentStaffDetails is null. Loading staff details...");
        await loadSavedStaffDetails();
        if (currentStaffDetails == null) {
          print("ERROR: Still unable to load staff details");
          return;
        }
      }

      if (currentStaffDetails?.staffId == null ||
          currentStaffDetails?.staffId == '' ||
          currentStaffDetails?.staffRegionId == null ||
          currentStaffDetails?.staffRegionId == '') {
        print("ERROR: Required staff details are missing");
        return;
      }

      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final querySnapshot = await db
          .collection('DAILY_CLOSING')
          .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('STATUS', whereIn: ["Approval Pending", 'Pending']).get();

      print(
          "Debug: Found ${querySnapshot.docs.length} documents for executiveId: $executiveId");

      if (querySnapshot.docs.isEmpty) {
        print(
            "Error: No document found with ADDED_EXECUTIVE_ID: $executiveId for today");
        return;
      }

      for (var docSnapshot in querySnapshot.docs) {
        final docRef = docSnapshot.reference;
        final data = docSnapshot.data();

        print("Debug: Processing document ID: ${docSnapshot.id}");

        await docRef.set({
          'CLOSED_BY_ID': currentStaffDetails!.staffId,
          'CLOSED_BY_NAME': currentStaffDetails!.staffName,
          'CLOSED_BY_PHONE': currentStaffDetails!.staffPhoneNumber,
          'CLOSED_BY_REGION': currentStaffDetails!.staffRegion,
          'CLOSED_BY_REGION_ID': currentStaffDetails!.staffRegionId,
          'CLOSED_BY_DATE': FieldValue.serverTimestamp(),
          'STATUS': 'Closed',
        }, SetOptions(merge: true));
        print(
            "Executive Daily Closing updated successfully for document ID: ${docSnapshot.id}");
      }

      isUpdating = false;
      notifyListeners();
      print("All matching documents updated for executive ID: $executiveId");
    } catch (e, stackTrace) {
      print("Error updating Executive Daily Closing: $e");
      print("Stack trace: $stackTrace");
      isUpdating = false;
      notifyListeners();
    }
  }

  Future<void> pendingStatusAddRoute(String routeId, String route) async {
    try {
      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_ROUTE_ID", isEqualTo: routeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (existingEntries.docs.isNotEmpty) {
        print(
            "Daily closing entry already exists for route $route today. Skipping...");
        return;
      }

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      final docRef = db.collection("DAILY_CLOSING").doc(id);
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      final data = {
        "ID": id,
        "ADDED_BY_REGION_ID": currentStaffDetails!.staffRegionId,
        "ADDED_BY_ID": currentStaffDetails!.staffId,
        "ADDED_NAME": currentStaffDetails!.staffName,
        "ADDED_BY_PHONE": currentStaffDetails!.staffPhoneNumber,
        "ADDED_DATE": addedDate,
        "STATUS": "Pending",
        "ADDED_ROUTE_ID": routeId,
        "ADDED_ROUTE_NUMBER": route,
      };
      await docRef.set(data, SetOptions(merge: true));
      print("Daily closing entry added successfully for route: $route");
    } catch (e) {}
  }

  Future<void> pendingStatusAddExe(String exeId, String exeName) async {
    try {
      String id = DateTime.now().millisecondsSinceEpoch.toString();

      final now = DateTime.now();
      final startOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot existingEntries = await db
          .collection("DAILY_CLOSING")
          .where("ADDED_EXECUTIVE_ID", isEqualTo: exeId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      if (existingEntries.docs.isNotEmpty) {
        print(
            "Daily closing entry already exists for executive $exeId today. Skipping...");
        return;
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      final docRef = db.collection("DAILY_CLOSING").doc(id);
      final data = {
        "ADDED_BY_REGION_ID": currentStaffDetails!.staffRegionId,
        "ADDED_BY_ID": currentStaffDetails!.staffId,
        "ADDED_NAME": currentStaffDetails!.staffName,
        "ADDED_BY_PHONE": currentStaffDetails!.staffPhoneNumber,
        "ADDED_DATE": addedDate,
        "ADDED_EXECUTIVE_ID": exeId,
        "STATUS": "Pending",
        "ADDED_EXECUTIVE_NAME": exeName,
      };

      await docRef.set(data, SetOptions(merge: true));
      print("Daily closing entry added successfully for executive: $exeId");
    } catch (e) {
      print("Error adding approval status: $e");
    }
  }

  var outputTimeFormate = DateFormat("h:mm a");
  List<List<String>> allRows = [];
  List<AllStoreDetailModel> allStoreTransferList = [];
  DocumentSnapshot? lastDocument;
  bool hasMore = true;
  bool loaderBool = false;
  List<DocumentSnapshot> pageSnapshots = [];

  // Future<void> fetchAllStoreTransferReport({bool isNextPage = false, bool isJump = false}) async {
  //   if (loaderBool || !hasMore) return;
  //
  //   loaderBool = true;
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //
  //   Query query = db
  //       .collection('STOCK_TRANSFER')
  //       .where('REGION_ID', isEqualTo: staffRegionId)
  //       .where('TRANSFER_STATUS', isEqualTo: "Approved")
  //       // .where('ADDED_BY_TYPE', whereIn: ["Store Manager",'Store Operator'])
  //       .orderBy('ADDED_DATE', descending: true)
  //       .limit(5);
  //
  //   if ((isNextPage || isJump) && lastDocument != null) {
  //     query = query.startAfterDocument(lastDocument!);
  //   }
  //
  //   Query inventoryQuery = db
  //       .collection('STOCK_TRANSFER')
  //       .where('REGION_ID', isEqualTo: staffRegionId)
  //       .where('INVENTORY_STATUS', whereIn: ["Inventory In", 'Inventory Out'])
  //       .orderBy('ADDED_DATE', descending: true)
  //       .limit(5);
  //
  //   if ((isNextPage || isJump) && lastDocument != null) {
  //     inventoryQuery = inventoryQuery.startAfterDocument(lastDocument!);
  //   }
  //
  //
  //   try {
  //     final snapshot = await query.get();
  //     final docs = snapshot.docs;
  //     print(docs.length.toString()+' FKERKFERF ');
  //
  //     if (docs.isNotEmpty) {
  //       lastDocument = docs.last;
  //
  //       if (isNextPage) {
  //         pageSnapshots.add(lastDocument!);
  //       }
  //     } else {
  //       hasMore = false;
  //     }
  //
  //     if (isNextPage || isJump || allStoreTransferList.isEmpty) {
  //       allStoreTransferList.clear();
  //       allRows.clear();
  //     }
  //
  //     for (var element in docs) {
  //       Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
  //
  //       DateTime date = dataMap['ADDED_DATE'] != null
  //           ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();
  //
  //       String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
  //       String transferType = dataMap['TRANSFER_TYPE'] ?? '';
  //
  //       int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //       int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //
  //       if (emptyBottles > 0) {
  //         final modelEmpty = AllStoreDetailModel(
  //           element.id,
  //           date,
  //           addedByType,
  //           transferType,
  //           emptyBottles.toString(),
  //           '0',
  //           emptyBottles.toString(),
  //         );
  //         allStoreTransferList.add(modelEmpty);
  //         allRows.add([
  //           '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
  //           outputTimeFormate.format(date),
  //           '${addedByType} - EMPTY BOTTLES',
  //           modelEmpty.inventryIn,
  //           modelEmpty.inventryOut,
  //           '0'
  //           // modelEmpty.balance,
  //         ]);
  //       }
  //
  //       if (filledBottles > 0) {
  //         final modelFilled = AllStoreDetailModel(
  //           element.id,
  //           date,
  //           addedByType,
  //           transferType,
  //           '0',
  //           filledBottles.toString(),
  //           (-filledBottles).toString(),
  //         );
  //         allStoreTransferList.add(modelFilled);
  //         allRows.add([
  //           '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
  //           outputTimeFormate.format(date),
  //           '${addedByType} - FILLED BOTTLES',
  //           modelFilled.inventryIn,
  //           modelFilled.inventryOut,'0'
  //           // modelFilled.balance,
  //         ]);
  //       }
  //       if (dataMap.containsKey('OTHER_PRODUCTS') &&
  //           dataMap['OTHER_PRODUCTS'] is List) {
  //         List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
  //
  //         for (var product in otherProducts) {
  //           if (product is Map<String, dynamic>) {
  //             String productName = product['productName'] ?? 'Unknown';
  //             String quantity = product['quantity']?.toString() ?? '0';
  //
  //             final modelOther = AllStoreDetailModel(
  //               element.id,
  //               date,
  //               addedByType,
  //               transferType,
  //               quantity,
  //               '0',
  //               quantity,
  //             );
  //
  //             allStoreTransferList.add(modelOther);
  //             allRows.add([
  //               '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
  //               outputTimeFormate.format(date),
  //               '${addedByType} - $productName',
  //               modelOther.inventryIn,
  //               modelOther.inventryOut,'0'
  //               // modelOther.balance,
  //             ]);
  //           }
  //         }
  //       }
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching store transfers: $e');
  //   } finally {
  //     loaderBool = false;
  //   }
  // }

  Future<void> fetchAllStoreTransferReport({
    bool isNextPage = false,
    bool isJump = false,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    if (loaderBool || !hasMore) return;

    loaderBool = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
    DateTime day = DateTime.now();
    String queryFromDate;
    String queryToDate;

    if (fromDate != null) {
      queryFromDate =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
    } else {
      queryFromDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
    }

    if (toDate != null) {
      queryToDate =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
    } else if (fromDate == null) {
      queryToDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";
    } else {
      return;
    }

    if (productId != null && !isNextPage && !isJump) {
      allStoreTransferList.clear();
      allRows.clear();
    }

    Query query = db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .orderBy('ADDED_DATE', descending: true)
        .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      query = query.startAfterDocument(lastDocument!);
    }

    Query inventoryQuery = db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .where('INVENTORY_STATUS',
            whereIn: ["Inventory In", 'Inventory Out', "OUT"])
        .orderBy('ADDED_DATE', descending: true)
        .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      inventoryQuery = inventoryQuery.startAfterDocument(lastDocument!);
    }

    try {
      // Use Future.wait() to parallelize both Firestore queries
      final results = await Future.wait([
        query.get(),
        inventoryQuery.get(),
      ]);

      final snapshot = results[0];
      final inventorySnapshot = results[1];
      final docs = snapshot.docs;
      final inventoryDocs = inventorySnapshot.docs;

      print('${docs.length} documents fetched for product filter');

      if (docs.isNotEmpty) {
        lastDocument = docs.last;
        if (isNextPage) {
          pageSnapshots.add(lastDocument!);
        }
      } else {
        hasMore = false;
      }

      String? selectedProductName;
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          isFiveGallonBottleProduct =
              selectedProductName.toLowerCase().contains("five gallon") ||
                  selectedProductName.toLowerCase().contains("5 gallon");
          isFilledBottle = selectedProductName.toLowerCase().contains("filled");
          isEmptyBottle = selectedProductName.toLowerCase().contains("empty");
        } catch (e) {
          print('Error finding product: $e');
          selectedProductName = null;
        }
      }

      // Convert QueryDocumentSnapshot to serializable Map for compute()
      final docsData = docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {'id': doc.id, ...data};
      }).toList();

      final inventoryDocsData = inventoryDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {'id': doc.id, ...data};
      }).toList();

      // Process documents in background isolate
      final result = await compute(
        _processStoreTransferDocuments,
        {
          'docs': docsData,
          'inventoryDocs': inventoryDocsData,
          'productId': productId,
          'isFiveGallonBottleProduct': isFiveGallonBottleProduct,
          'isFilledBottle': isFilledBottle,
          'isEmptyBottle': isEmptyBottle,
        },
      );

      // Convert serialized data back to AllStoreDetailModel objects
      List<AllStoreDetailModel> tempTransferList = [];
      List<List<String>> tempRows = result['rows'];

      for (var model in result['models']) {
        final Map<String, dynamic> modelData = model as Map<String, dynamic>;
        tempTransferList.add(
          AllStoreDetailModel(
            modelData['id'] ?? '',
            DateTime.fromMillisecondsSinceEpoch(modelData['date'] ?? 0),
            modelData['addedByType'] ?? '',
            modelData['transferType'] ?? '',
            modelData['inventryIn'] ?? '0',
            modelData['inventryOut'] ?? '0',
            modelData['balance'] ?? '0',
          ),
        );
      }

      if (productId != null) {
        allStoreTransferList = tempTransferList;
        allRows = tempRows;
      } else {
        allStoreTransferList.addAll(tempTransferList);
        allRows.addAll(tempRows);
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching store transfers:sss $e');
    } finally {
      loaderBool = false;
    }
  }

  // Top-level function for compute() to process store transfer documents in background isolate
  Map<String, dynamic> _processStoreTransferDocuments(
      Map<String, dynamic> params) {
    final List<dynamic> docs = params['docs'] ?? [];
    final List<dynamic> inventoryDocs = params['inventoryDocs'] ?? [];
    final String? productId = params['productId'];
    final bool isFiveGallonBottleProduct =
        params['isFiveGallonBottleProduct'] ?? false;
    final bool isFilledBottle = params['isFilledBottle'] ?? false;
    final bool isEmptyBottle = params['isEmptyBottle'] ?? false;

    List<Map<String, dynamic>> tempTransferModels = [];
    List<List<String>> tempRows = [];

    final outputTimeFormat = DateFormat("h:mm a");

    // Process transfer docs
    for (var element in docs) {
      final Map<String, dynamic> dataMap = element as Map<String, dynamic>;
      final String docId = dataMap['id'] ?? '';

      final dynamic addedDateValue = dataMap['ADDED_DATE'];
      DateTime date;
      if (addedDateValue is int) {
        date = DateTime.fromMillisecondsSinceEpoch(addedDateValue);
      } else if (addedDateValue is Timestamp) {
        date = addedDateValue.toDate();
      } else if (addedDateValue is String) {
        date = DateTime.tryParse(addedDateValue) ?? DateTime.now();
      } else {
        date = DateTime.now();
      }

      String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
      String transferType = dataMap['TRANSFER_TYPE'] ?? '';

      int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
      int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

      if (emptyBottles > 0) {
        bool shouldAddEmpty = false;

        if (productId == null) {
          shouldAddEmpty = true;
        } else if (isFiveGallonBottleProduct && isEmptyBottle) {
          shouldAddEmpty = true;
        }

        if (shouldAddEmpty) {
          tempTransferModels.add({
            'id': docId,
            'date': date.millisecondsSinceEpoch,
            'addedByType': addedByType,
            'transferType': transferType,
            'inventryIn': emptyBottles.toString(),
            'inventryOut': '0',
            'balance': emptyBottles.toString(),
          });
          tempRows.add([
            '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
            outputTimeFormat.format(date),
            '$addedByType - EMPTY BOTTLES',
            emptyBottles.toString(),
            '0',
            "0"
          ]);
        }
      }

      if (filledBottles > 0) {
        bool shouldAddFilled = false;

        if (productId == null) {
          shouldAddFilled = true;
        } else if (isFiveGallonBottleProduct && isFilledBottle) {
          shouldAddFilled = true;
        }

        if (shouldAddFilled) {
          String inventryIn = '0';
          String inventryOut = '0';

          if (transferType == 'LOADED') {
            inventryIn = filledBottles.toString();
          } else if (transferType == 'UNLOADED') {
            inventryOut = filledBottles.toString();
          }

          tempTransferModels.add({
            'id': docId,
            'date': date.millisecondsSinceEpoch,
            'addedByType': addedByType,
            'transferType': transferType,
            'inventryIn': inventryIn,
            'inventryOut': inventryOut,
            'balance': transferType == 'UNLOADED'
                ? filledBottles.toString()
                : (-filledBottles).toString(),
          });
          tempRows.add([
            '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
            outputTimeFormat.format(date),
            '$addedByType - FILLED BOTTLES',
            inventryIn,
            inventryOut,
            "0"
          ]);
        }
      }

      if (dataMap.containsKey('OTHER_PRODUCTS') &&
          dataMap['OTHER_PRODUCTS'] is List) {
        List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

        for (var product in otherProducts) {
          if (product is Map<String, dynamic>) {
            String productName = product['productName'] ?? 'Unknown';
            String quantity = product['quantity']?.toString() ?? '0';
            String productIdFromData = product['productId'] ?? '';

            bool shouldAddOtherProduct = false;

            if (productId == null) {
              shouldAddOtherProduct = true;
            } else if (!isFiveGallonBottleProduct &&
                productIdFromData == productId) {
              shouldAddOtherProduct = true;
            }

            if (shouldAddOtherProduct) {
              tempTransferModels.add({
                'id': docId,
                'date': date.millisecondsSinceEpoch,
                'addedByType': addedByType,
                'transferType': transferType,
                'inventryIn': quantity,
                'inventryOut': '0',
                'balance': quantity,
              });
              tempRows.add([
                '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                outputTimeFormat.format(date),
                '$addedByType - $productName',
                quantity,
                '0',
                "0"
              ]);
            }
          }
        }
      }
    }

    // Process inventory docs
    for (var element in inventoryDocs) {
      final Map<String, dynamic> dataMap = element as Map<String, dynamic>;
      final String docId = dataMap['id'] ?? '';

      final dynamic addedDateValue = dataMap['ADDED_DATE'];
      DateTime date;
      if (addedDateValue is int) {
        date = DateTime.fromMillisecondsSinceEpoch(addedDateValue);
      } else {
        date = DateTime.now();
      }

      String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
      String inventoryStatus = dataMap['INVENTORY_STATUS'] ?? '';

      int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
      int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

      if (emptyBottles > 0) {
        bool shouldAddEmpty = false;

        if (productId == null) {
          shouldAddEmpty = true;
        } else if (isFiveGallonBottleProduct && isEmptyBottle) {
          shouldAddEmpty = true;
        }

        if (shouldAddEmpty) {
          String inventryIn = '0';
          String inventryOut = '0';
          if (inventoryStatus == 'Inventory In') {
            inventryIn = emptyBottles.toString();
          } else if (inventoryStatus == 'Inventory Out' ||
              inventoryStatus == 'OUT') {
            inventryOut = emptyBottles.toString();
          }

          tempTransferModels.add({
            'id': docId,
            'date': date.millisecondsSinceEpoch,
            'addedByType': addedByType,
            'transferType': inventoryStatus,
            'inventryIn': inventryIn,
            'inventryOut': inventryOut,
            'balance': inventoryStatus == 'Inventory In'
                ? emptyBottles.toString()
                : (-emptyBottles).toString(),
          });

          tempRows.add([
            '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
            outputTimeFormat.format(date),
            '$addedByType - EMPTY BOTTLES ($inventoryStatus)',
            inventryIn,
            inventryOut,
            "0"
          ]);
        }
      }

      if (filledBottles > 0) {
        bool shouldAddFilled = false;

        if (productId == null) {
          shouldAddFilled = true;
        } else if (isFiveGallonBottleProduct && isFilledBottle) {
          shouldAddFilled = true;
        }

        if (shouldAddFilled) {
          String inventryIn = '0';
          String inventryOut = '0';
          if (inventoryStatus == 'Inventory In') {
            inventryIn = filledBottles.toString();
          } else if (inventoryStatus == 'Inventory Out' ||
              inventoryStatus == 'OUT') {
            inventryOut = filledBottles.toString();
          }

          tempTransferModels.add({
            'id': docId,
            'date': date.millisecondsSinceEpoch,
            'addedByType': addedByType,
            'transferType': inventoryStatus,
            'inventryIn': inventryIn,
            'inventryOut': inventryOut,
            'balance': inventoryStatus == 'Inventory In'
                ? filledBottles.toString()
                : (-filledBottles).toString(),
          });

          tempRows.add([
            '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
            outputTimeFormat.format(date),
            '$addedByType - FILLED BOTTLES ($inventoryStatus)',
            inventryIn,
            inventryOut,
            "0"
          ]);
        }
      }

      if (dataMap.containsKey('OTHER_PRODUCTS') &&
          dataMap['OTHER_PRODUCTS'] is List) {
        List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

        for (var product in otherProducts) {
          if (product is Map<String, dynamic>) {
            String productName = product['productName'] ?? 'Unknown';
            String quantity = product['quantity']?.toString() ?? '0';
            String productIdFromData = product['productId'] ?? '';

            bool shouldAddOtherProduct = false;

            if (productId == null) {
              shouldAddOtherProduct = true;
            } else if (!isFiveGallonBottleProduct &&
                productIdFromData == productId) {
              shouldAddOtherProduct = true;
            }

            if (shouldAddOtherProduct) {
              String inventryIn = '0';
              String inventryOut = '0';

              if (inventoryStatus == 'Inventory In') {
                inventryIn = quantity;
              } else if (inventoryStatus == 'Inventory Out' ||
                  inventoryStatus == 'OUT') {
                inventryOut = quantity;
              }

              tempTransferModels.add({
                'id': docId,
                'date': date.millisecondsSinceEpoch,
                'addedByType': addedByType,
                'transferType': inventoryStatus,
                'inventryIn': inventryIn,
                'inventryOut': inventryOut,
                'balance': inventoryStatus == 'Inventory In'
                    ? quantity
                    : (-int.parse(quantity)).toString(),
              });

              tempRows.add([
                '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                outputTimeFormat.format(date),
                '$addedByType - $productName ($inventoryStatus)',
                inventryIn,
                inventryOut,
                "0"
              ]);
            }
          }
        }
      }
    }

    return {
      'models': tempTransferModels,
      'rows': tempRows,
    };
  }

  Future<void> fetchAllStoreTransferReportByProduct(
      String productId, String productName) async {
    print(
        'Fetching All Store Transfer Report for product: $productName (ID: $productId)');

    allStoreTransferList.clear();
    allRows.clear();

    await fetchAllStoreTransferReport(
      productId: productId,
      isNextPage: false,
      isJump: false,
    );
  }

  Future<void> goToNextPage() async {
    print('$selectedFilter KFJERKFERF');

    if (currentPage < totalPageStoremanager) {
      currentPage++;

      switch (selectedFilter) {
        case 'All':
          await fetchAllStoreTransferReport(isNextPage: true);
          break;
        case 'Inventory In':
          await getInventoryInOutReports('Inventory In',
              page: currentPage + 1, productId: selectedProductInventoryIn
              // isNextPage: true,
              );
          break;
        case 'Inventory Out':
          await getInventoryInOutReports(
              page: currentPage + 1,
              'OUT',
              productId: selectedProductInventoryOut
              // isNextPage: true,
              );
          break;
      }

      notifyListeners();
    }
  }

  Future<void> goToPreviousPage() async {
    if (currentPage > 1) {
      currentPage--;
      lastDocument = currentPage == 1 ? null : pageSnapshots[currentPage - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
        case 'Inventory In':
          await getInventoryInOutReports(
            'Inventory In',
            page: currentPage - 1,
            // isNextPage: true,
            productId: selectedProductInventoryIn,
          );
          break;
      }

      notifyListeners();
    }
  }

  void jumpToPage(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;
      lastDocument = page == 1 ? null : pageSnapshots[page - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
      }
      notifyListeners();
    }
  }

  Future<void> allStoretransferWithDateFilter() async {
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

    if (transferAlReporFromDate == null || transferAlReporToDate == null) {
      print('Please select both From and To dates.');
      return;
    }

    String startDate =
        "${transferAlReporFromDate!.year}-${transferAlReporFromDate!.month.toString().padLeft(2, '0')}-${transferAlReporFromDate!.day.toString().padLeft(2, '0')} 00:00:00";

    String endDate =
        "${transferAlReporToDate!.year}-${transferAlReporToDate!.month.toString().padLeft(2, '0')}-${transferAlReporToDate!.day.toString().padLeft(2, '0')} 23:59:59";

    try {
      final value = await db
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          print('${element.id} KFMLERMFR ');
          final dataMap = element.data();
          DateTime date;
          final addedDateVal = dataMap['ADDED_DATE'];
          if (addedDateVal is Timestamp) {
            date = addedDateVal.toDate();
          } else if (addedDateVal is String) {
            date = DateTime.tryParse(addedDateVal) ?? DateTime.now();
          } else {
            date = DateTime.now();
          }
          final String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
          final String transferType = dataMap['TRANSFER_TYPE'] ?? '';

          int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

          // 🟦 Entry for EMPTY bottles
          if (emptyBottles > 0) {
            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              emptyBottles.toString(),
              '0',
              emptyBottles.toString(),
            );
            allStoreTransferList.add(modelEmpty);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              modelEmpty.balance,
            ]);
          }

          // 🟩 Entry for FILLED bottles
          if (filledBottles > 0) {
            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              '0',
              filledBottles.toString(),
              (-filledBottles).toString(),
            );
            allStoreTransferList.add(modelFilled);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              modelFilled.balance,
            ]);
          }

          // 🟨 Entry for each item in OTHER_PRODUCTS
          if (dataMap.containsKey('OTHER_PRODUCTS')) {
            final List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              final String productName = product['productName'] ?? 'Unknown';
              final int quantity = product['quantity'] ?? 0;

              if (quantity > 0) {
                final productModel = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  productName,
                  quantity.toString(),
                  '0',
                  quantity.toString(),
                );
                allStoreTransferList.add(productModel);
                allRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  productName,
                  productModel.inventryIn,
                  productModel.inventryOut,
                  productModel.balance,
                ]);
              }
            }
          }
        }

        print('${allRows.length} rows fetched.');
        notifyListeners();
      } else {
        print('No store transfer records found in the selected date range.');
      }
    } catch (error) {
      print('Error fetching store transfers:ssss $error');
    }
  }

  // Future<void> fetchAllStoreTransferReportByProduct(String filterProductId, String productName) async {
  //   print('Fetching Store Transfer Reports by Product ID: $filterProductId, Name: $productName');
  //   allStoreTransferList.clear();
  //   allRows.clear();
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');
  //
  //   try {
  //     final snapshot = await db
  //         .collection('STOCK_TRANSFER')
  //         .where('REGION_ID', isEqualTo: staffRegionId)
  //         .where('ADDED_BY_TYPE', whereIn: ["Store Manager",'Store Operator'])
  //         .orderBy('ADDED_DATE', descending: true)
  //     .limit(20)
  //         .get();
  //
  //     for (var doc in snapshot.docs) {
  //       print(doc.id+' FKRENKFJERF ');
  //       final dataMap = doc.data();
  //       final List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'] ?? [];
  //
  //       bool containsProduct = false;
  //
  //       // ✅ Special case: check if it's a 5-gallon bottle
  //       if (productName == "Filled Five Gallon Bottle") {
  //         containsProduct = (dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) > 0;
  //       } else if (productName == "Empty Five Gallon Bottle") {
  //         containsProduct = (dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) > 0;
  //       } else {
  //         // ✅ Regular check in OTHER_PRODUCTS list
  //         containsProduct = otherProducts.any((product) => product['productId'] == filterProductId);
  //       }
  //
  //       if (!containsProduct) continue;
  //
  //       String noOfItemsIn = '0';
  //       String noOfItemsOut = '0';
  //       final inventoryStatus = dataMap['INVENTORY_STATUS']?.toString().toUpperCase() ?? '';
  //
  //       if (inventoryStatus == 'INVENTORY IN') {
  //         noOfItemsIn = dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
  //       } else if (inventoryStatus == 'INVENTORY_OUT') {
  //         noOfItemsOut = dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
  //       }
  //
  //       final int inCount = int.tryParse(noOfItemsIn) ?? 0;
  //       final int outCount = int.tryParse(noOfItemsOut) ?? 0;
  //          String balance ='0';
  //         if(inCount>0&&outCount>0){
  //            balance = (inCount - outCount).toString();
  //         }
  //
  //
  //       final addedTime = dataMap['ADDED_DATE'] != null
  //           ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();
  //
  //       allStoreTransferList.add(
  //         AllStoreDetailModel(
  //           doc.id,
  //           addedTime,
  //           dataMap['ADDED_BY_TYPE'] ?? '',
  //           dataMap['TRANSFER_TYPE'] ?? '',
  //           noOfItemsIn,
  //           noOfItemsOut,'0'
  //           // balance,
  //         ),
  //       );
  //
  //       allRows.add([
  //         '${addedTime.day.toString().padLeft(2, '0')}/${addedTime.month.toString().padLeft(2, '0')}/${addedTime.year}',
  //         outputTimeFormate.format(addedTime).toString(),
  //         dataMap['ADDED_BY_TYPE'] ?? '',
  //         noOfItemsIn,
  //         noOfItemsOut,'0'
  //         // balance,
  //       ]);
  //     }
  //
  //     print('${allStoreTransferList.length} filtered results with product $productName ($filterProductId)');
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error while fetching store transfers: $e');
  //   }
  // }

  Future<void> routeWiseFilterStoreTrasnferData(String RoutID) async {
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId');

    print('$staffRegionId JKFERKFERF ');

    db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ROUTE_NUMBER', isEqualTo: RoutID)
        .orderBy('ADDED_DATE', descending: true)
        .limit(20)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> dataMap = element.data();

          String noOfItemsIn = '0';
          String noOfItemsOut = '0';

          final inventoryStatus =
              dataMap['INVENTORY_STATUS']?.toString().toUpperCase() ?? '';
          if (inventoryStatus == 'INVENTORY IN') {
            noOfItemsIn =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          } else if (inventoryStatus == 'OUT') {
            noOfItemsOut =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          }

          final int inCount = int.tryParse(noOfItemsIn) ?? 0;
          final int outCount = int.tryParse(noOfItemsOut) ?? 0;
          String balance = '0';
          if (inCount > 0 && outCount > 0) {
            balance = (inCount - outCount).toString();
          }

          allStoreTransferList.add(
            AllStoreDetailModel(
                element.id,
                dataMap['ADDED_DATE'] != null
                    ? (dataMap['ADDED_DATE'] is Timestamp
                        ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
                        : DateTime.tryParse(dataMap['ADDED_DATE'].toString()) ?? DateTime.now())
                    : DateTime.now(),
                dataMap['ADDED_BY_TYPE'] ?? '',
                dataMap['TRANSFER_TYPE'] ?? '',
                noOfItemsIn,
                noOfItemsOut,
                '0'
                // balance,
                ),
          );

          print('Loaded Store Transfer Entry: ${allStoreTransferList.length}');
        }
        for (var item in allStoreTransferList) {
          allRows.add([
            '${item.date.day.toString().padLeft(2, '0')}/${item.date.month.toString().padLeft(2, '0')}/${item.date.year}',
            outputTimeFormate.format(item.date).toString(),
            item.particulars,
            item.inventryIn,
            item.inventryOut,
            '0', // item.balance,
          ]);
        }

        print('${allRows.length} MFKRFRKFMRKFRKN ');

        notifyListeners();
      } else {
        print('No store transfer records found.');
      }
    }).catchError((error) {
      print('Error fetching store transfers:ssss $error');
    });
  }

  int totalPageStoremanager = 1;
  int perPageLimit = 10;
  Future<void> calculateTotalPagesInventory(
    String status, {
    int? limit,
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final int effectiveLimit = limit ?? perPageLimit;
    if (allInventoryRowsMaster.isNotEmpty) {
      totalPageStoremanager = (allInventoryRowsMaster.length / effectiveLimit).ceil();
      if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      notifyListeners();
    }
  }

  Future<void> goToNextPageForInventoryReports() async {
    if (currentPage < totalPageStoremanager) {
      await jumpToPageForInventoryReports(currentPage + 1);
    }
  }

  Future<void> goToPreviousPageForInventoryReports() async {
    if (currentPage > 1) {
      await jumpToPageForInventoryReports(currentPage - 1);
    }
  }

  Future<void> jumpToPageForInventoryReports(int targetPage) async {
    if (targetPage < 1 || targetPage > totalPageStoremanager) {
      return;
    }

    currentPage = targetPage;
    final int effectiveLimit = perPageLimit;
    final int startIndex = (currentPage - 1) * effectiveLimit;
    final pagedRows = allInventoryRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    if (selectedFilter == 'Inventory In') {
      inventoryInRows = List.from(pagedRows);
    } else {
      inventoryOutRows = List.from(pagedRows);
    }

    notifyListeners();
  }

  void setReportRowsPerPage(int limit) {
    perPageLimit = limit;
    pageSizeRoute = limit;
    pageSizeExecutive = limit;
    pageSize = limit;

    if (allInventoryRowsMaster.isNotEmpty) {
      totalPageStoremanager = (allInventoryRowsMaster.length / perPageLimit).ceil();
      if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      currentPage = 1;
      final pagedRows = allInventoryRowsMaster.take(perPageLimit).toList();
      if (selectedFilter == 'Inventory In') {
        inventoryInRows = List.from(pagedRows);
      } else {
        inventoryOutRows = List.from(pagedRows);
      }
    }

    if (allRouteRowsMaster.isNotEmpty) {
      totalPageRoute = (allRouteRowsMaster.length / pageSizeRoute).ceil();
      if (totalPageRoute < 1) totalPageRoute = 1;
      currentPageRoute = 1;
      final pagedRows = allRouteRowsMaster.take(pageSizeRoute).toList();
      routeRows = List.from(pagedRows);
      filteredRouteRows = List.from(pagedRows);
    }

    if (allExecutiveRowsMaster.isNotEmpty) {
      totalPageExecutive = (allExecutiveRowsMaster.length / pageSizeExecutive).ceil();
      if (totalPageExecutive < 1) totalPageExecutive = 1;
      currentPageExecutive = 1;
      final pagedRows = allExecutiveRowsMaster.take(pageSizeExecutive).toList();
      executiveRow = List.from(pagedRows);
      filteredExecutiveRows = List.from(pagedRows);
    }

    if (allWareHouseRowsMaster.isNotEmpty) {
      totalPageWareHouse = (allWareHouseRowsMaster.length / pageSize).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      currentPageWareHouse = 1;
      final pagedRows = allWareHouseRowsMaster.take(pageSize).toList();
      wareHouseRow = List.from(pagedRows);
    }

    notifyListeners();
  }

  int currentPageWareHouse = 1;
  int totalPageWareHouse = 1;

  void setTotalPageWareHouse(int total) {
    totalPageWareHouse = total;
    notifyListeners();
  }

  Future<void> jumpToWareHousePage(int pageNumber) async {
    if (pageNumber < 1 || pageNumber > totalPageWareHouse) return;

    currentPageWareHouse = pageNumber;
    final int effectiveLimit = pageSize;
    final int startIndex = (currentPageWareHouse - 1) * effectiveLimit;
    final pagedRows = allWareHouseRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    wareHouseRow = List.from(pagedRows);
    notifyListeners();
  }

  void goToNextPageForWareHouseReports() {
    if (currentPageWareHouse < totalPageWareHouse) {
      jumpToWareHousePage(currentPageWareHouse + 1);
    }
  }

  void goToPreviousPageForWareHouseReports() {
    if (currentPageWareHouse > 1) {
      jumpToWareHousePage(currentPageWareHouse - 1);
    }
  }

  bool isWareHousePaginationReady = false;
  int pageSize = 10;
  Future<void> calculateTotalPagesWareHouseReports({int? limit}) async {
    final int effectiveLimit = limit ?? pageSize;
    if (allWareHouseRowsMaster.isNotEmpty) {
      totalPageWareHouse = (allWareHouseRowsMaster.length / effectiveLimit).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      isWareHousePaginationReady = true;
      notifyListeners();
    }
  }

  int currentPageRoute = 1;
  int totalPageRoute = 1;

  Future<void> jumpToRoutePage(int pageNumber) async {
    if (pageNumber < 1 || pageNumber > totalPageRoute) return;

    currentPageRoute = pageNumber;
    final int effectiveLimit = pageSizeRoute;
    final int startIndex = (currentPageRoute - 1) * effectiveLimit;
    final pagedRows = allRouteRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    routeRows = List.from(pagedRows);
    filteredRouteRows = List.from(pagedRows);
    notifyListeners();
  }

  void goToNextPageForRouteReports([int? page]) {
    if (currentPageRoute < totalPageRoute) {
      jumpToRoutePage(currentPageRoute + 1);
    }
  }

  void goToPreviousPageForRouteReports([int? page]) {
    if (currentPageRoute > 1) {
      jumpToRoutePage(currentPageRoute - 1);
    }
  }

  bool isRoutePaginationReady = false;

  Future<void> calculateTotalPagesRouteReports({
    int? limit,
    DateTime? fromDate,
    DateTime? toDate,
    String? route,
    String? productId,
  }) async {
    final int effectiveLimit = limit ?? pageSizeRoute;
    if (allRouteRowsMaster.isNotEmpty) {
      totalPageRoute = (allRouteRowsMaster.length / effectiveLimit).ceil();
      if (totalPageRoute < 1) totalPageRoute = 1;
      isRoutePaginationReady = true;
      notifyListeners();
    }
  }

  Future<void> jumpToExecutivePage(
    int targetPage, {
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (targetPage < 1 || targetPage > totalPageExecutive) {
      return;
    }

    currentPageExecutive = targetPage;
    final int effectiveLimit = pageSizeExecutive;
    final int startIndex = (currentPageExecutive - 1) * effectiveLimit;
    final pagedRows = allExecutiveRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    executiveRow = List.from(pagedRows);
    filteredExecutiveRows = List.from(pagedRows);

    notifyListeners();
  }

  void goToNextPageForExecutiveReports() {
    if (currentPageExecutive < totalPageExecutive) {
      jumpToExecutivePage(currentPageExecutive + 1);
    }
  }

  void goToPreviousPageForExecutiveReports() {
    if (currentPageExecutive > 1) {
      jumpToExecutivePage(currentPageExecutive - 1);
    }
  }

  Future<void> calculateTotalPagesExecutiveReports({
    int? limit,
    String? productId,
    String? executive,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final int effectiveLimit = limit ?? pageSizeExecutive;
    if (allExecutiveRowsMaster.isNotEmpty) {
      totalPageExecutive = (allExecutiveRowsMaster.length / effectiveLimit).ceil();
      if (totalPageExecutive < 1) totalPageExecutive = 1;
      isExecutivePaginationReady = true;
      notifyListeners();
    }
  }

  int currentPageStoreManager = 1;
  void setCurrentPageStoreManager(int page) {
    currentPageStoreManager = page;
    notifyListeners();
    fetchAllStoreTransferReport(); // or a related function
  }

  void setCurrentPageWareHouse(int page) {
    currentPageWareHouse = page;
    notifyListeners();
    getWareHouseTransferReports(
        isNextPage: false); // Reload warehouse data for selected page
  }

  String warehouseDocId = "";

  Map<String, TextEditingController> moqControllers = {};
  Map<String, String> productPaths = {}; // productKey => productId
  Map<String, String> initialValues = {};

  // Future<Map<String, List<Map<String, dynamic>>>> fetchMinimumStockGroupedByCategory() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
  //
  //   final Map<String, List<Map<String, dynamic>>> categoryMap = {};
  //
  //   try {
  //     QuerySnapshot warehouseSnapshot = await FirebaseFirestore.instance
  //         .collection("STOCKS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: "WAREHOUSE")
  //         .get();
  //
  //     if (warehouseSnapshot.docs.isNotEmpty) {
  //       warehouseDocId = warehouseSnapshot.docs.first.id;
  //
  //       QuerySnapshot productSnapshot = await FirebaseFirestore.instance
  //           .collection("STOCKS")
  //           .doc(warehouseDocId)
  //           .collection("PRODUCTS")
  //           .get();
  //
  //       for (var doc in productSnapshot.docs) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //         String categoryName = data["PRODUCT_CATEGORY_NAME"] ?? "Uncategorized";
  //         if (!categoryMap.containsKey(categoryName)) {
  //           categoryMap[categoryName] = [];
  //         }
  //
  //         final productId = doc.id;
  //         final key = "$warehouseDocId|$productId";
  //
  //         categoryMap[categoryName]!.add({
  //           "id": productId,
  //           ...data,
  //         });
  //
  //         // Initialize controller
  //         if (!moqControllers.containsKey(key)) {
  //           final moqText = data["MINIMUM_STOCK"]?.toString() ?? "0";
  //           moqControllers[key] = TextEditingController(text: moqText);
  //           productPaths[key] = productId;
  //           initialValues[key] = moqText;
  //         }
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching MOQ: $e");
  //   }
  //
  //   return categoryMap;
  // }
  Future<Map<String, List<Map<String, dynamic>>>>
      fetchMinimumStockGroupedByCategory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

    final Map<String, List<Map<String, dynamic>>> categoryMap = {};
    final List<String> hiddenCategories = [
      "Five Gallon Filled Damage Bottle",
    ];

    try {
      QuerySnapshot warehouseSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .get();

      if (warehouseSnapshot.docs.isNotEmpty) {
        warehouseDocId = warehouseSnapshot.docs.first.id;

        QuerySnapshot productSnapshot = await FirebaseFirestore.instance
            .collection("STOCKS")
            .doc(warehouseDocId)
            .collection("PRODUCTS")
            .get();

        for (var doc in productSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          // Check if product has COUPON_ID - if yes, categorize as "Coupons"
          String categoryName;
          if (data["COUPON_ID"] != null &&
              data["COUPON_ID"].toString().isNotEmpty) {
            categoryName = "Coupons";
          } else {
            categoryName = data["PRODUCT_CATEGORY_NAME"] ?? "Uncategorized";
          }

          if (hiddenCategories.contains(categoryName)) {
            continue;
          }

          if (!categoryMap.containsKey(categoryName)) {
            categoryMap[categoryName] = [];
          }

          final productId = doc.id;
          final key = "$warehouseDocId|$productId";

          categoryMap[categoryName]!.add({
            "id": productId,
            ...data,
          });

          if (!moqControllers.containsKey(key)) {
            final moqText = data["MINIMUM_STOCK"]?.toString() ?? "0";
            moqControllers[key] = TextEditingController(text: moqText);
            productPaths[key] = productId;
            initialValues[key] = moqText;
          }
        }
      }
    } catch (e) {
      print("Error fetching MOQ: $e");
    }

    return categoryMap;
  }

  Future<void> updateChangedMOQsToFirestore() async {
    try {
      for (final key in moqControllers.keys) {
        final controller = moqControllers[key];
        final newValue = controller?.text.trim();

        if (controller == null || newValue == null) {
          print("⚠️ Controller or value is null for key: $key");
          continue;
        }

        final initial = initialValues[key];
        final productId = productPaths[key];

        if (initial == null || productId == null) {
          print("⚠️ Missing initial or product ID for key: $key");
          continue;
        }

        if (newValue != initial && newValue.isNotEmpty) {
          try {
            await FirebaseFirestore.instance
                .collection("STOCKS")
                .doc(warehouseDocId)
                .collection("PRODUCTS")
                .doc(productId)
                .set({"MINIMUM_STOCK": int.tryParse(newValue) ?? 0},
                    SetOptions(merge: true));

            print("✅ Updated $productId with new MOQ: $newValue");
          } catch (e) {
            print("❌ Error updating product $productId: $e");
          }
        }
      }
    } catch (e) {
      print("❌ Unexpected error while updating MOQs: $e");
    }
  }

  void clearMoqData() {
    for (var controller in moqControllers.values) {
      controller.dispose();
    }
    moqControllers.clear();
    productPaths.clear();
    initialValues.clear();
  }

  bool allTabLoading = false;
  bool inventoryInLoading = false;
  bool inventoryOutLoading = false;
  bool routeLoading = false;
  bool executiveLoading = false;
  bool warehouseLoading = false;

  int activeTabIndex = 0;

  void setActiveTab(int index) {
    activeTabIndex = index;
    notifyListeners();
  }

  void setAllTabLoading(bool value) {
    allTabLoading = value;
    notifyListeners();
  }

  void setInventoryInLoading(bool value) {
    inventoryInLoading = value;
    notifyListeners();
  }

  List<FocusNode> focusNodes = [];
  int currentFocusIndex = 0;
  Map<FocusNode, int> focusNodeIndexMap = {};
  bool isInitialized = false;

  List<FocusNode> focusNodesUnloading = [];
  int currentFocusIndexUnloading = 0;
  Map<FocusNode, int> focusNodeIndexMapUnloading = {};
  bool isInitializedUnloading = false;

  void initializeFocusNodes() {
    if (isInitialized) return;

    focusNodes.clear();
    focusNodeIndexMap.clear();
    currentFocusIndex = 0;

    // Loading section focus nodes
    focusNodes.add(FocusNode());
    focusNodes.add(FocusNode());

    // Loading other products
    if (loadingList.isNotEmpty) {
      for (int i = 0; i < loadingList.length; i++) {
        focusNodes.add(FocusNode());
      }
    } else {
      print(
          'Warning: loadingList is empty, no focus nodes created for products.');
    }

    for (int i = 0; i < focusNodes.length; i++) {
      focusNodeIndexMap[focusNodes[i]] = i;
      focusNodes[i].addListener(() {
        if (focusNodes[i].hasFocus) {
          currentFocusIndex = i;
          print('Focus moved to index: $currentFocusIndex (Loading)');
        }
      });
    }

    isInitialized = true;

    if (focusNodes.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        focusNodes[0].requestFocus();
      });
    }
  }

  void initializeFocusNodesUnloading() {
    if (isInitializedUnloading) return;

    focusNodesUnloading.clear();
    focusNodeIndexMapUnloading.clear();
    currentFocusIndexUnloading = 0;

    // Unloading section focus nodes
    focusNodesUnloading.add(FocusNode());
    focusNodesUnloading.add(FocusNode());
    // Unloading other products
    if (unloadedList.isNotEmpty) {
      for (int i = 0; i < unloadedList.length; i++) {
        focusNodesUnloading.add(FocusNode());
      }
    } else {
      print(
          'Warning: unloadedList is empty, no focus nodes created for products.');
    }

    for (int i = 0; i < focusNodesUnloading.length; i++) {
      focusNodeIndexMapUnloading[focusNodesUnloading[i]] = i;
      focusNodesUnloading[i].addListener(() {
        if (focusNodesUnloading[i].hasFocus) {
          currentFocusIndexUnloading = i;
        }
      });
    }

    isInitializedUnloading = true;
    // if (focusNodesUnloading.isNotEmpty) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     focusNodesUnloading[0].requestFocus();
    //   });
    // }
  }

  void handleEnterKey({required int fieldIndex}) {
    int nextIndex = fieldIndex + 1;
    if (nextIndex < focusNodes.length) {
      currentFocusIndex = nextIndex;
      focusNodes[nextIndex].requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }

    // notifyListeners();
  }

  void setFocusToIndex(int index, {bool isUnloading = false}) {
    if (isUnloading) {
      if (index >= 0 && index < focusNodesUnloading.length) {
        currentFocusIndexUnloading = index;
        focusNodesUnloading[index].requestFocus();
        print('Focus set to index: $index (Unloading)');
      } else {
        print('Invalid focus index: $index (Unloading)');
      }
    } else {
      if (index >= 0 && index < focusNodes.length) {
        currentFocusIndex = index;
        focusNodes[index].requestFocus();
        print('Focus set to index: $index (Loading)');
      } else {
        print('Invalid focus index: $index (Loading)');
      }
    }
    notifyListeners();
  }

  void moveToNextField() {
    if (currentFocusIndex < focusNodes.length - 1) {
      currentFocusIndex++;
      focusNodes[currentFocusIndex].requestFocus();
      print('Moving to next field: $currentFocusIndex (Loading)');
    } else {
      print('No more fields to move to in Loading section.');
      FocusManager.instance.primaryFocus?.unfocus();
    }
    notifyListeners();
  }

  void moveToPreviousField() {
    if (currentFocusIndex > 0) {
      currentFocusIndex--;
      focusNodes[currentFocusIndex].requestFocus();
      print('Moving to previous field: $currentFocusIndex (Loading)');
    } else {
      print('Already at first field in Loading section');
    }
    notifyListeners();
  }

  void moveToNextFieldUnloading() {
    if (currentFocusIndexUnloading < focusNodesUnloading.length - 1) {
      currentFocusIndexUnloading++;
      focusNodesUnloading[currentFocusIndexUnloading].requestFocus();
      print('Moving to next field: $currentFocusIndexUnloading (Unloading)');
    } else {
      print('No more fields to move to in Unloading section.');
      FocusManager.instance.primaryFocus?.unfocus();
    }
    notifyListeners();
  }

  // Move to previous field for Unloading section (unchanged)
  void moveToPreviousFieldUnloading() {
    if (currentFocusIndexUnloading > 0) {
      currentFocusIndexUnloading--;
      focusNodesUnloading[currentFocusIndexUnloading].requestFocus();
    } else {
      print('Already at first field in Unloading section');
    }
    notifyListeners();
  }

  FocusNode? getFocusNode(int index) {
    if (index >= 0 && index < focusNodes.length) {
      return focusNodes[index];
    }
    return null;
  }

  FocusNode? getFocusNodeUnloading(int index) {
    if (index >= 0 && index < focusNodesUnloading.length) {
      return focusNodesUnloading[index];
    }
    return null;
  }

  int getCurrentFocusIndex() {
    return currentFocusIndex;
  }

  int getCurrentFocusIndexUnloading() {
    return currentFocusIndexUnloading;
  }

  void disposeFocusNodes() {
    for (var node in focusNodes) {
      node.dispose();
    }
    focusNodes.clear();
    focusNodeIndexMap.clear();
  }

  void disposeFocusNodesUnloading() {
    for (var node in focusNodesUnloading) {
      node.dispose();
    }
    focusNodesUnloading.clear();
    focusNodeIndexMapUnloading.clear();
  }

  int getFocusIndexForSection(String section, int index) {
    int baseIndex = 2; // After Filled and Empty Gallons
    final petBottles = loadingList
        .where((item) => item.productCategory == "Pet Bottles")
        .toList();
    final hotCoolDispensers = loadingList
        .where((item) => item.subCategoryName == "Hot&CoolDispenser")
        .toList();
    final miniDispensers = loadingList
        .where((item) => item.subCategoryName == "MiniWaterDispenser")
        .toList();
    final manualPumps = loadingList
        .where((item) => item.subCategoryName == "ManualPump")
        .toList();
    final bottleRacks = loadingList
        .where((item) => item.subCategoryName == "BottleRack")
        .toList();
    final tissues = loadingList
        .where(
          (item) => item.subCategoryName == "Cup holder",
        )
        .toList();
    final others =
        loadingList.where((item) => item.subCategoryName == "Others").toList();
    final serviced = loadingList
        .where(
            (item) => item.subCategoryName == "Serviced Hot and Cool Dispenser")
        .toList();

    if (section == "PetBottles") {
      return baseIndex + index;
    }
    baseIndex += petBottles.length;
    if (section == "Hot&CoolDispenser") {
      return baseIndex + index;
    }
    baseIndex += hotCoolDispensers.length;
    if (section == "MiniWaterDispenser") {
      return baseIndex + index;
    }
    baseIndex += miniDispensers.length;
    if (section == "ManualPump") {
      return baseIndex + index;
    }
    baseIndex += manualPumps.length;
    if (section == "BottleRack") {
      return baseIndex + index;
    }
    baseIndex += bottleRacks.length;
    if (section == "Cup holder") {
      return baseIndex + index;
    }
    baseIndex += tissues.length;
    if (section == "Others") return baseIndex + index;
    baseIndex += others.length;

    if (section == "Serviced Hot and Cool Dispenser") return baseIndex + index;
    baseIndex += serviced.length;
    return -1; // Invalid section
  }

  int getFocusIndexForSectionUnloading(String section, int index) {
    int baseIndex = 2;
    final damageBottles = unloadedList
        .where((item) =>
            item.productCategory == "Five Gallon Filled Damage Bottle")
        .toList();
    final petBottles = unloadedList
        .where((item) => item.productCategory == "Pet Bottles")
        .toList();
    final hotCoolDispensers = unloadedList
        .where((item) => item.subCategoryName == "Hot&CoolDispenser")
        .toList();
    final miniDispensers = unloadedList
        .where((item) => item.subCategoryName == "MiniWaterDispenser")
        .toList();
    final manualPumps = unloadedList
        .where((item) => item.subCategoryName == "ManualPump")
        .toList();
    final bottleRacks = unloadedList
        .where((item) => item.subCategoryName == "BottleRack")
        .toList();
    final tissues = unloadedList
        .where((item) => item.subCategoryName == "Cup holder")
        .toList();
    final others =
        unloadedList.where((item) => item.subCategoryName == "Others").toList();
    final serviced = loadingList
        .where(
          (item) => item.subCategoryName == "Serviced Hot and Cool Dispenser",
        )
        .toList();

    if (section == "Five Gallon Filled Damage Bottle") {
      return baseIndex + index;
    }
    baseIndex += damageBottles.length;
    if (section == "PetBottles") {
      return baseIndex + index;
    }
    baseIndex += petBottles.length;
    if (section == "Hot&CoolDispenser") {
      return baseIndex + index;
    }
    baseIndex += hotCoolDispensers.length;
    if (section == "MiniWaterDispenser") {
      return baseIndex + index;
    }
    baseIndex += miniDispensers.length;
    if (section == "ManualPump") {
      return baseIndex + index;
    }
    baseIndex += manualPumps.length;
    if (section == "BottleRack") {
      return baseIndex + index;
    }
    baseIndex += bottleRacks.length;
    if (section == "Cup holder") {
      return baseIndex + index;
    }
    baseIndex += tissues.length;
    if (section == "Others") return baseIndex + index;
    baseIndex += others.length;

    if (section == "Serviced Hot and Cool Dispenser") return baseIndex + index;
    baseIndex += serviced.length;
    return -1; // Invalid section
  }

  void handleEnterKeyUnloading({required int fieldIndex}) {
    int nextIndex = fieldIndex + 1;

    if (nextIndex < focusNodesUnloading.length) {
      currentFocusIndexUnloading = nextIndex;
      focusNodesUnloading[nextIndex].requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }

    // notifyListeners();
  }

  Future<bool> isRouteClosedToday(String routeNumber) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? operatorRegionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      print("Searching for route: $routeNumber");
      print("Region ID: $operatorRegionId");
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot result = await FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('STATUS', isEqualTo: 'Closed')
          .where('ADDED_BY_REGION_ID', isEqualTo: operatorRegionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      return result.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isExecutiveClosedToday(String executiveId) async {
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot result = await FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
          .where('STATUS', isEqualTo: 'Closed')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      return result.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  void onCurrentStockButtonPressedForManager(BuildContext context) async {
    print("=== DEBUG INFO ===");
    print("staffType: $staffType");
    print("selectedRoute: $selectedRoute");
    print("selectedExecutive: $selectedExecutive");
    print("selectedExecutiveId: $selectedExecutiveId");
    print("==================");

    if (staffType.isEmpty) {
      print("Please select staff type first");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text("Please select staff type first"),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ));
      return;
    }

    if ((staffType == 'Route' && selectedRouteForCurrentReport!.isEmpty) ||
        (staffType == 'Sales Executive' && selectedExecutive.isEmpty)) {
      print("Please select ${staffType.toLowerCase()} first");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select ${staffType.toLowerCase()} first"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    isLoadingStock = true;
    notifyListeners();

    bool success = await fetchCurrentStocks(context);

    isLoadingStock = false;
    notifyListeners();

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Current stocks loaded successfully"),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Failed to load current stocks"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  Future<bool> fetchCurrentStocks(BuildContext context) async {
    if (staffType.isEmpty) {
      print("Error: Staff type not selected");
      return false;
    }

    String typeId = '';
    String typeName = '';

    if (staffType == 'Route') {
      String routeToUse = selectedRoute ?? '';

      if (routeToUse.isEmpty) {
        print("Error: Route not selected");
        return false;
      }

      if (selectedRouteIdSecond.isNotEmpty) {
        typeId = selectedRouteIdSecond;
      } else if (selectedRouteIdFirst.isNotEmpty) {
        typeId = selectedRouteIdFirst;
      } else {
        typeId = routeToUse;
      }
      typeName = routeToUse;
    } else if (staffType == 'Sales Executive') {
      if (selectedExecutiveId.isEmpty || selectedExecutive.isEmpty) {
        print("Error: Executive not selected");
        return false;
      }
      typeId = selectedExecutiveId;
      typeName = selectedExecutive;
    }

    petBottleStockList.clear();
    accessoryStockList.clear();
    otherStockList.clear();
    totalFilledCount = 0;
    totalEmptyCountt = 0;

    print("Fetching current stocks for $staffType...");
    print("TypeId: $typeId, TypeName: $typeName");

    try {
      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where('TYPE', isEqualTo: staffType)
          .where('TYPE_ID', isEqualTo: typeId)
          // .where('TYPE_NAME', isEqualTo: typeName)
          .get();

      if (stockSnapshot.docs.isEmpty) {
        print("No stocks found for $staffType: $typeName");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("No stocks found for $staffType: $typeName"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      DocumentSnapshot correctStockDoc = stockSnapshot.docs.first;

      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(correctStockDoc.id)
          .collection("PRODUCTS")
          .get();

      if (productsSnapshot.docs.isEmpty) {
        print("No products found in stock document");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("No products found in stock"),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      bool hasNonZeroStock = false;
      int totalProductsProcessed = 0;

      for (var productDoc in productsSnapshot.docs) {
        try {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;

          String categoryName = productData['PRODUCT_CATEGORY_NAME'] ?? '';
          String subCategoryName =
              productData['PRODUCT_SUB_CATEGORY_NAME'] ?? '';
          String productName =
              (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
          int stock = productData['STOCK'] ?? 0;

          totalProductsProcessed++;
          if (stock > 0) {
            hasNonZeroStock = true;
          }

          ProductStock product = ProductStock.fromMap(productData);

          switch (categoryName) {
            case "Pet Bottles":
              petBottleStockList.add(product);
              break;

            case "Accessories":
              accessoryStockList.add(product);
              break;

            case "Others":
              otherStockList.add(product);
              break;

            case "Five Gallon Bottle":
              if (productName.contains("Filled")) {
                totalFilledCount += stock;
                unloadedFiveGallonBottleController.text = stock.toString();
                markCurrentStock("FIVE_GALLON_FILLED");
              } else if (productName.contains("Empty")) {
                totalEmptyCountt += stock;
                unloadedEmptyFiveGallonBottleController.text = stock.toString();
                markCurrentStock("FIVE_GALLON_EMPTY");
              }
              break;

            case "Five Gallon Filled Damage Bottle":
              otherStockList.add(product);
              break;

            default:
              otherStockList.add(product);
              print(
                  "Unknown category '$categoryName' - Added to Others: $productName (Stock: $stock)");
              break;
          }

          _populateUnloadedFields(product, categoryName, subCategoryName);
        } catch (e) {
          print("Product processing error: $e");
          continue;
        }
      }
      await fetchAndApplyDamageDataForManager(typeId, typeName, staffType);
      await fetchSalesmanReplaceDamage(typeId, typeName, staffType);
      notifyListeners();

      if (!hasNonZeroStock && totalProductsProcessed > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("All stocks are zero for $staffType: $typeName"),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return false;
      }

      return true;
    } catch (e, stackTrace) {
      print("Fetch current stocks error: $e");
      print("StackTrace: $stackTrace");
      return false;
    }
  }

  Future<void> fetchAndApplyDamageDataForManager(
      String typeId, String typeName, String staffType) async {
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      Query query = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("UNLOADED", isEqualTo: "NO")
          .where("REGION_ID", isEqualTo: regionId);

      if (staffType == "Route") {
        query = query
            .where("ROUTE_NUMBER", arrayContains: typeName)
            .where("ADDED_BY_TYPE", isEqualTo: "Driver");
      } else if (staffType == "Sales Executive") {
        query = query
            .where("ADDED_BY", isEqualTo: typeId)
            .where("ADDED_BY_TYPE", isEqualTo: "Sales Executive");
      }

      QuerySnapshot querySnapshot = await query.get();
      Map<String, int> damageQuantityMap = {};

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        List<dynamic> damageItems = data['DAMAGE_ITEMS'] ?? [];

        for (var damageItem in damageItems) {
          String productId = damageItem['productId'] ?? '';
          int quantity = (damageItem['quantity'] ?? 0) as int;

          if (productId.isNotEmpty) {
            damageQuantityMap[productId] =
                (damageQuantityMap[productId] ?? 0) + quantity;
          }
        }
      }

      for (var item in unloadedList) {
        if (item.productCategory == "Five Gallon Filled Damage Bottle" ||
            item.productCategory == "Empty Gallon Damage Bottle") {
          item.controller.text =
              damageQuantityMap[item.productId]?.toString() ?? "0";

          if (damageQuantityMap.containsKey(item.productId)) {
            print(
                "Applied damage for ${item.productName} (${item.productId}): ${damageQuantityMap[item.productId]}");
          }
        }
      }

      notifyListeners();
      print(
          "Damage data applied successfully. Total unique damaged products: ${damageQuantityMap.length}");
    } catch (e, stackTrace) {
      print("Error fetching damage data: $e");
      print("StackTrace: $stackTrace");
    }
  }

  Future<void> fetchSalesmanReplaceDamage(
      String typeId, String typeName, String staffType) async {
    try {
      final now = DateTime.now();
      final firstDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      Query salesmanQuery = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("UNLOADED", isEqualTo: "NO")
          .where("FROM", isEqualTo: "SALESMAN_REPLACE");

      if (staffType == "Route") {
        salesmanQuery =
            salesmanQuery.where("ROUTE_NUMBER", arrayContains: typeName);
      } else if (staffType == "Sales Executive") {
        salesmanQuery = salesmanQuery.where("ADDED_BY", isEqualTo: typeId);
      }

      QuerySnapshot salesmanSnapshot = await salesmanQuery.get();

      Query executiveQuery = db
          .collection("MARK_DAMAGE")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where("UNLOADED", isEqualTo: "NO")
          .where("FROM", isEqualTo: "SALES_EXECUTIVE_REPLACE");

      if (staffType == "Route") {
        executiveQuery =
            executiveQuery.where("ROUTE_NUMBER", arrayContains: typeName);
      } else if (staffType == "Sales Executive") {
        executiveQuery = executiveQuery.where("ADDED_BY", isEqualTo: typeId);
      }

      QuerySnapshot executiveSnapshot = await executiveQuery.get();

      int totalBottleLeakCount = 0;

      totalBottleLeakCount += salesmanSnapshot.docs.fold<int>(
          0,
          (sum, doc) => sum +
              ((doc.data()
                      as Map<String, dynamic>)['FILLED_FIVE_GALLON_BOTTLE'] ??
                  0) as int);

      totalBottleLeakCount += executiveSnapshot.docs.fold<int>(
          0,
          (sum, doc) => sum +
              ((doc.data()
                      as Map<String, dynamic>)['FILLED_FIVE_GALLON_BOTTLE'] ??
                  0) as int);

      print("Salesman Replace count: ${salesmanSnapshot.docs.length}");
      print("Executive Replace count: ${executiveSnapshot.docs.length}");
      print("Total Bottle Leak count: $totalBottleLeakCount");

      for (var item in unloadedList) {
        if (item.productCategory == "Five Gallon Filled Damage Bottle" &&
            item.productName == "Bottle Leak") {
          int currentValue = int.tryParse(item.controller.text) ?? 0;
          int newTotal = currentValue + totalBottleLeakCount;

          item.controller.text = newTotal.toString();
          item.quantity = newTotal;

          print(
              "Bottle Leak - Previous: $currentValue, Added: $totalBottleLeakCount, Total: $newTotal");
          break;
        }
      }

      notifyListeners();
    } catch (e, stackTrace) {
      print("Error fetching salesman replace damage: $e");
      print("StackTrace: $stackTrace");
    }
  }

  void _populateUnloadedFields(
      ProductStock product, String categoryName, String subCategoryName) {
    for (var unloadedItem in unloadedList) {
      if (unloadedItem.productId == product.productId) {
        unloadedItem.controller.text = product.stock.toString();
        unloadedItem.quantity = product.stock;
        markCurrentStock(product.productId);
        break;
      }
    }
  }

  Future<void> statusSetting({
    String? routeId,
    String? executiveId,
    String from = "default",
  }) async {
    try {
      print(
          "Updating status for routeId: $routeId, executiveId: $executiveId, from: $from");
      if (from == "closing") {
        if (routeId != null && routeId.isNotEmpty) {
          await db.collection("ROUTES").doc(routeId).set({
            "DAILY_CLOSING": "YES",
            "CLOSING_STATUS": "Closed",
            "CLOSING_TIME": DateTime.now(),
          }, SetOptions(merge: true));
        }

        if (executiveId != null && executiveId.isNotEmpty) {
          await db.collection("STAFF_DETAILS").doc(executiveId).set({
            "DAILY_CLOSING": "YES",
            "CLOSING_STATUS": "Closed",
            "CLOSING_TIME": DateTime.now(),
          }, SetOptions(merge: true));
        }
      } else {
        if (routeId != null && routeId.isNotEmpty) {
          await db.collection("ROUTES").doc(routeId).set({
            "DAILY_CLOSING": "NO",
            "CLOSING_STATUS": "Pending",
          }, SetOptions(merge: true));
        }

        if (executiveId != null && executiveId.isNotEmpty) {
          await db.collection("STAFF_DETAILS").doc(executiveId).set({
            "DAILY_CLOSING": "NO",
            "CLOSING_STATUS": "Pending",
          }, SetOptions(merge: true));
        }
      }
    } catch (e) {
      print("Error updating status: $e");
    }
  }

  /// block continue button no stock .....................
  bool isValidating = false;
  Future<bool> validateAllStocksBeforeContinue(BuildContext context) async {
    try {
      isValidating = true;
      notifyListeners();
      List<Map<String, dynamic>> stockErrors = [];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      print('regionId.........$regionId');
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        return true;
      }

      String warehouseId = warehouseQuery.docs.first.id;
      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .get();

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
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: item.productId)
              .get();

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
    }
  }

  Future<bool> validateAllStocksBeforeContinueWareHouse(
      BuildContext context) async {
    try {
      isValidating = true;
      notifyListeners();
      List<Map<String, dynamic>> stockErrors = [];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      print('regionId.........$regionId');
      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        return true;
      }

      String warehouseId = warehouseQuery.docs.first.id;
      DocumentSnapshot warehouseDoc = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .get();

      Map<String, dynamic>? warehouseData =
          warehouseDoc.data() as Map<String, dynamic>?;

      int filledBottleQty =
          int.tryParse(loadedFiveGallonBottleWareHouseController.text.trim()) ??
              0;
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

      int emptyBottleQty = int.tryParse(
              loadedEmptyFiveGallonBottleWareHouseController.text.trim()) ??
          0;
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
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("PRODUCT_ID", isEqualTo: item.productId)
              .get();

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

  TextEditingController vendorNameController = TextEditingController();
  TextEditingController vendorDescriptionController = TextEditingController();

  bool isLoadingAddVendor = false;

  Future<void> addVendors(
      BuildContext context, String from, String editedId) async {
    isLoadingAddVendor = true;
    notifyListeners();
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? staffName = prefs.getString('staffName');
      String? staffID = prefs.getString('staffId');
      String? staffPhone = prefs.getString('staffPhoneNumber');

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      Map<String, dynamic> map = Map();

      if (from != 'edit') {
        map["ADDED_BY_ID"] = staffID ?? "";
        map["ADDED_BY_NAME"] = staffName ?? "";
        map["ADDED_BY_PHONE"] = staffPhone ?? "";
        map["ADDED_DATE"] = DateTime.now();
        map["VENDOR_ID"] = id;
      } else {
        map["EDITED_BY_ID"] = staffID ?? "";
        map["EDITED_BY_NAME"] = staffName ?? "";
        map["EDITED_BY_PHONE"] = staffPhone ?? "";
        map["EDITED_DATE"] = DateTime.now();
      }
      map["VENDOR_NAME"] = vendorNameController.text.trim() ?? "";
      map["DESCRIPTION"] = vendorDescriptionController.text.trim() ?? "";

      if (from != 'edit') {
        db.collection("VENDORS").doc(id).set(map, SetOptions(merge: true));
      } else {
        db
            .collection("VENDORS")
            .doc(editedId)
            .set(map, SetOptions(merge: true));
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(from != 'edit'
              ? "Vendor Added Successfully"
              : "Vendor Edited Successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      isLoadingAddVendor = false;
      notifyListeners();
      print("failed to add vendors: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed To Add Vendor"),
          backgroundColor: Colors.green,
        ),
      );
    }
    fetchVendors();
    finish(context);
    isLoadingAddVendor = false;
    notifyListeners();
  }

  void clearVendors() {
    vendorNameController.clear();
    vendorDescriptionController.clear();
    notifyListeners();
  }

  List<VendorModel> vendorModelList = [];
  bool isVendorsListLoader = false;
  List<String> vendorsNameList = [];

  Future<void> fetchVendors() async {
    print('🏪 [fetchVendors] STARTED');
    isVendorsListLoader = true;
    notifyListeners();
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffID = prefs.getString('staffId');
      print('🏪 [fetchVendors] staffID from prefs: $staffID');
      if (staffID == null) {
        debugPrint("No staff ID found in SharedPreferences");
        isVendorsListLoader = false;
        notifyListeners();
        return;
      }
      print(
          '🏪 [fetchVendors] Querying VENDORS collection with ADDED_BY_ID=$staffID');
      var querySnapshot = await db
          .collection("VENDORS")
          .where("ADDED_BY_ID", isEqualTo: staffID)
          .get();
      print(
          '🏪 [fetchVendors] Query returned ${querySnapshot.docs.length} documents');

      vendorModelList = querySnapshot.docs.map((doc) {
        return VendorModel.fromMap(doc.data());
      }).toList();

      vendorsNameList = vendorModelList
          .map((vendor) => vendor.vendorName ?? '')
          .where((name) => name.isNotEmpty)
          .toList();
      print('🏪 [fetchVendors] Parsed ${vendorModelList.length} vendors');
    } catch (e) {
      isVendorsListLoader = false;
      notifyListeners();
      debugPrint("Failed to fetch vendors: $e");
      print('🏪 [fetchVendors] ERROR: $e');
    }
    isVendorsListLoader = false;
    notifyListeners();
    print('🏪 [fetchVendors] ENDED');
  }

  void fetchToEditVendor(VendorModel model) {
    vendorNameController.text = model.vendorName;
    vendorDescriptionController.text = model.description;
    notifyListeners();
  }

  void deleteVendor(String vendorId, BuildContext context) {
    try {
      db.collection("VENDORS").doc(vendorId).delete();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Vendor Deleted Successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      debugPrint("failed to delete vendor : $e");
    }
    finish(context);
    fetchVendors();
    notifyListeners();
  }

  /// FETCH COUPONS FOR INVENTORY,,,,,,,,,,,,,,,,
  ///coupon focus
  List<FocusNode> couponFocusNodes = [];
  int currentCouponFocusIndex = -1;

  FocusNode getCouponFocusNode(int index) {
    if (index >= 0 && index < couponFocusNodes.length) {
      return couponFocusNodes[index];
    }
    return FocusNode(); // safe fallback
  }

  void initializeCouponFocus(int count) {
    // Dispose old nodes first
    for (var node in couponFocusNodes) {
      node.dispose();
    }

    couponFocusNodes = List.generate(count, (index) => FocusNode());

    currentCouponFocusIndex = -1;
  }

  void handleCouponEnterKey({required int fieldIndex}) {
    int nextIndex = fieldIndex + 1;

    if (nextIndex < couponFocusNodes.length) {
      currentCouponFocusIndex = nextIndex;
      couponFocusNodes[nextIndex].requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  List<CouponModel> regionCoupons = [];
  List<CouponModel> couponTransferList = [];
  Map<String, TextEditingController> couponQuantityControllers = {};
  Map<String, TextEditingController> couponStartBookControllers = {};
  Map<String, TextEditingController> couponEndBookControllers = {};
  Map<String, FocusNode> couponStartBookFocusNodes = {};
  Map<String, FocusNode> couponEndBookFocusNodes = {};
  Map<String, bool> couponExpandedState = {};
  Map<String, List<CouponBookRange>> couponBookRanges = {};
  bool expandAllCoupons = false;
  bool isFetchingCoupons = false;

  FocusNode getCouponStartFocusNode(String couponId) {
    return couponStartBookFocusNodes.putIfAbsent(couponId, () => FocusNode());
  }

  FocusNode getCouponEndFocusNode(String couponId) {
    return couponEndBookFocusNodes.putIfAbsent(couponId, () => FocusNode());
  }

  List<CouponBookRange> getCouponRanges(String couponId) {
    if (!couponBookRanges.containsKey(couponId) ||
        couponBookRanges[couponId]!.isEmpty) {
      final existingStart =
          couponStartBookControllers[couponId] ?? TextEditingController();
      final existingEnd =
          couponEndBookControllers[couponId] ?? TextEditingController();
      final existingStartFocus = getCouponStartFocusNode(couponId);
      final existingEndFocus = getCouponEndFocusNode(couponId);

      couponStartBookControllers[couponId] = existingStart;
      couponEndBookControllers[couponId] = existingEnd;

      couponBookRanges[couponId] = [
        CouponBookRange(
          startController: existingStart,
          endController: existingEnd,
          startFocusNode: existingStartFocus,
          endFocusNode: existingEndFocus,
        )
      ];
    }
    return couponBookRanges[couponId]!;
  }

  void addCouponRangeRow(String couponId) {
    final ranges = getCouponRanges(couponId);
    ranges.add(CouponBookRange());
    notifyListeners();
  }

  void removeCouponRangeRow(String couponId, int index) {
    final ranges = getCouponRanges(couponId);
    if (ranges.length > 1 && index >= 0 && index < ranges.length) {
      final removed = ranges.removeAt(index);
      removed.dispose();
      updateCouponRange(couponId);
      notifyListeners();
    }
  }

  void clearCouponRanges(String couponId) {
    final ranges = getCouponRanges(couponId);
    for (int i = 1; i < ranges.length; i++) {
      ranges[i].dispose();
    }
    ranges.length = 1;
    ranges[0].startController.clear();
    ranges[0].endController.clear();
    couponQuantityControllers[couponId]?.clear();
    updateCouponRange(couponId);
    notifyListeners();
  }

  void toggleExpandAllCoupons() {
    expandAllCoupons = !expandAllCoupons;
    for (var key in couponExpandedState.keys) {
      couponExpandedState[key] = expandAllCoupons;
    }
    notifyListeners();
  }

  void setCouponExpanded(String couponId, bool expanded) {
    couponExpandedState[couponId] = expanded;
    notifyListeners();
  }

  void toggleCouponExpanded(String couponId) {
    couponExpandedState[couponId] = !(couponExpandedState[couponId] ?? expandAllCoupons);
    notifyListeners();
  }

  void updateCouponRange(String couponId) {
    final ranges = getCouponRanges(couponId);
    int totalBooks = 0;
    bool hasAnyValidRange = false;

    for (var r in ranges) {
      final start = int.tryParse(r.startController.text.trim());
      final end = int.tryParse(r.endController.text.trim());
      if (start != null && end != null && end >= start) {
        totalBooks += (end - start) + 1;
        hasAnyValidRange = true;
      }
    }

    if (hasAnyValidRange) {
      couponQuantityControllers[couponId]?.text = totalBooks.toString();
    } else {
      if (ranges.every((r) =>
          r.startController.text.trim().isEmpty &&
          r.endController.text.trim().isEmpty)) {
        couponQuantityControllers[couponId]?.clear();
      }
    }
    notifyListeners();
  }

  Future<void> fetchRegionCoupons() async {
    try {
      isFetchingCoupons = true;
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      if (regionId == null) {
        isFetchingCoupons = false;
        notifyListeners();
        print("Region ID not found in SharedPreferences");
        return;
      }

      QuerySnapshot couponSnapshot = await FirebaseFirestore.instance
          .collection("COUPONS")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      List<CouponModel> fetchedData = couponSnapshot.docs
          .map((doc) {
            final data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
            final rawId = (data['COUPON_ID'] ?? data['couponId'] ?? doc.id).toString();
            data['COUPON_ID'] = rawId;
            return CouponModel.fromJson(data);
          })
          .toList();

      fetchedData.sort((a, b) => a.index.compareTo(b.index));

      regionCoupons = fetchedData;
      couponTransferList = List.from(fetchedData);

      /// ✅ CREATE TEXT CONTROLLERS
      for (var coupon in regionCoupons) {
        if (!couponQuantityControllers.containsKey(coupon.couponId)) {
          couponQuantityControllers[coupon.couponId] = TextEditingController();
        }
        if (!couponStartBookControllers.containsKey(coupon.couponId)) {
          couponStartBookControllers[coupon.couponId] = TextEditingController();
        }
        if (!couponEndBookControllers.containsKey(coupon.couponId)) {
          couponEndBookControllers[coupon.couponId] = TextEditingController();
        }
      }

      /// ✅ VERY IMPORTANT — INITIALIZE FOCUS HERE
      initializeCouponFocus(couponTransferList.length);

      print("Fetched ${regionCoupons.length} coupons for Region ID: $regionId");
      isFetchingCoupons = false;
      notifyListeners();
    } catch (e) {
      isFetchingCoupons = false;
      notifyListeners();
      print("Error fetching coupons: $e");
    }
  }

  /// the coupon transfer all funtions ..........

  List<CashierModel> cashierList = [];
  CashierModel? selectedCashier;
  Map<String, bool> hasCouponStockWarning = {};
  bool isCouponTransferSubmitting = false;
  void setCouponTransferSubmitting(bool value) {
    isCouponTransferSubmitting = value;
    notifyListeners();
  }

  Future<void> fetchCashiersForRegion() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      if (regionId == null) return;

      QuerySnapshot cashierSnapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Cashier")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      cashierList = cashierSnapshot.docs
          .map((doc) =>
              CashierModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching cashiers: $e");
    }
  }

  Future<void> checkCouponStockRealTime(String couponId, String couponName,
      String enteredQuantity, BuildContext context) async {
    try {
      String warningKey = "${couponId}_${enteredQuantity}";
      if (hasCouponStockWarning[warningKey] == true) {
        return;
      }

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) {
        return;
      }

      int requestedQuantity = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQuantity <= 0) {
        return;
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        return;
      }

      String warehouseId = warehouseQuery.docs.first.id;

      QuerySnapshot couponQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("PRODUCTS")
          .where("COUPON_ID", isEqualTo: couponId)
          .get();

      if (couponQuery.docs.isNotEmpty) {
        Map<String, dynamic> couponData =
            couponQuery.docs.first.data() as Map<String, dynamic>;
        int currentStock = couponData["STOCK"] ?? 0;

        if (currentStock < requestedQuantity) {
          hasCouponStockWarning[warningKey] = true;
          Timer(const Duration(seconds: 5), () {
            hasCouponStockWarning.remove(warningKey);
          });

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Stock Warning!\n"
                  "Coupon: $couponName\n"
                  "Current Stock: $currentStock\n"
                  "Requested Quantity: $requestedQuantity\n",
                  style: const TextStyle(fontSize: 14),
                ),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 4),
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
      print("Error in checkCouponStockRealTime: $e");
    }
  }

  Future<bool> validateCouponStocksBeforeSubmit(BuildContext context) async {
    try {
      isValidating = true;
      notifyListeners();
      List<Map<String, dynamic>> stockErrors = [];

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        isValidating = false;
        notifyListeners();
        return true;
      }

      String warehouseId = warehouseQuery.docs.first.id;

      for (var coupon in couponTransferList) {
        int enteredQty = int.tryParse(
                couponQuantityControllers[coupon.couponId]?.text.trim() ??
                    '') ??
            0;

        if (enteredQty > 0) {
          QuerySnapshot couponQuery = await FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("PRODUCTS")
              .where("COUPON_ID", isEqualTo: coupon.couponId)
              .get();

          int availableStock = 0;
          if (couponQuery.docs.isNotEmpty) {
            availableStock = couponQuery.docs.first.get("STOCK") ?? 0;
          }

          if (enteredQty > availableStock) {
            stockErrors.add({
              'name': coupon.name,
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
      isValidating = false;
      notifyListeners();
      print("Error in validateCouponStocksBeforeSubmit: $e");
      return true;
    }
  }

  Future<void> submitCouponTransfer(BuildContext context) async {
    try {
      if (selectedCashier == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select a cashier"),
            backgroundColor: Colors.red,
          ),
        );
        return;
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      List<Map<String, dynamic>> couponList = [];

      for (var coupon in couponTransferList) {
        String quantity =
            couponQuantityControllers[coupon.couponId]?.text ?? "";
        if (quantity.isNotEmpty && quantity.trim().isNotEmpty) {
          int quantityToTransfer = int.parse(quantity.trim());
          if (quantityToTransfer > 0) {
            String itemCode = coupon.itemCode;
            if (itemCode.isEmpty) {
              try {
                final couponDoc = await FirebaseFirestore.instance
                    .collection("COUPONS")
                    .doc(coupon.couponId)
                    .get();
                if (couponDoc.exists) {
                  itemCode = couponDoc.data()?['ITEM_CODE'] ?? '';
                }
              } catch (e) {
                print("Error fetching coupon item code: $e");
              }
            }
            final int cLeaf = coupon.leafCount > 0 ? coupon.leafCount : 11;
            couponList.add({
              "couponId": coupon.couponId,
              "couponName": coupon.name,
              "quantity": quantityToTransfer,
              "ITEM_CODE": itemCode,
              "leafCount": cLeaf,
              "LEAF_COUNT": cLeaf,
            });
          }
        }
      }

      if (couponList.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter at least one coupon quantity"),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      String documentId = DateTime.now().millisecondsSinceEpoch.toString();
      print("ADDED_BY: ${currentStaffDetails?.staffId}");
      print("ADDED_BY_NAME: ${currentStaffDetails?.staffName}");
      print("ADDED_BY_TYPE: ${currentStaffDetails?.staffJobRole}");
      await FirebaseFirestore.instance
          .collection("STOCK_TRANSFER")
          .doc(documentId)
          .set({
        "ID": documentId,
        "ADDED_DATE": addedDate,
        "ADDED_DATE_MILLIS": ts.millisecondsSinceEpoch,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_NAME": currentStaffDetails?.staffName,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "TRANSFER_TYPE": "COUPON_TRANSFER",
        "APPROVED_BY": "",
        "APPROVED_DATE": "",
        "TRANSFER_STATUS": "Pending",
        "TRANSFER_TO_CASHIER_ID": selectedCashier!.staffId,
        "TRANSFER_TO_CASHIER_NAME": selectedCashier!.staffName,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "COUPONS": couponList,
      });

      QuerySnapshot warehouseQuery = await FirebaseFirestore.instance
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: currentStaffDetails?.staffRegionId)
          .get();

      if (warehouseQuery.docs.isEmpty) {
        throw Exception("Warehouse not found");
      }

      String warehouseId = warehouseQuery.docs.first.id;

      await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(warehouseId)
          .collection("STOCK_TRANSFER")
          .doc(documentId)
          .set({
        "ID": documentId,
        "ADDED_DATE": addedDate,
        "ADDED_DATE_MILLIS": ts.millisecondsSinceEpoch,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_NAME": currentStaffDetails?.staffName,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "TRANSFER_TYPE": "COUPON_TRANSFER",
        "APPROVED_BY": "",
        "APPROVED_DATE": "",
        "TRANSFER_STATUS": "Pending",
        "TRANSFER_TO_CASHIER_ID": selectedCashier!.staffId,
        "TRANSFER_TO_CASHIER_NAME": selectedCashier!.staffName,
        "REGION_ID": currentStaffDetails?.staffRegionId,
        "REGION_NAME": currentStaffDetails?.staffRegion,
        "COUPONS": couponList,
      });

      // NEW: cashier coupon stock update
      await _updateCashierCouponStocks(
        cashierId: selectedCashier!.staffId,
        couponList: couponList,
        addedDate: addedDate,
        addedDateMillis: ts.millisecondsSinceEpoch,
        documentId: documentId,
      );

      selectedCashier = null;
      couponQuantityControllers.forEach((key, controller) {
        controller.clear();
      });

      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Coupon transfer completed successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      print("Error in submitCouponTransfer: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  Future<void> _updateCashierCouponStocks({
    required String cashierId,
    required List<Map<String, dynamic>> couponList,
    required String addedDate,
    required int addedDateMillis,
    required String documentId,
  })
  async {
    final db = FirebaseFirestore.instance;

    // "yyyy-MM-dd HH:mm:ss" -> "yyyy-MM-dd"
    final String today = addedDate.substring(0, 10);

    // one doc per cashier per day: COUPON_STOCKS/{cashierId}_{date}
    final String todayDocId = '${cashierId}_$today';
    final todayRef = db.collection('COUPON_STOCKS').doc(todayDocId);

    // Firestore number -> int (null safe)
    int n(dynamic v) => (v as num?)?.toInt() ?? 0;

    // store manager only loads -> loaded = quantity, unloaded = 0
    final Map<String, Map<String, dynamic>> agg = {};
    for (final c in couponList) {
      final e = agg.putIfAbsent(
        c['couponId'] as String,
            () => {
          'couponId': c['couponId'],
          'couponName': c['couponName'],
          'ITEM_CODE': c['ITEM_CODE'],
          'loaded': 0,
          'unloaded': 0,
        },
      );
      e['loaded'] = (e['loaded'] as int) + (c['quantity'] as int);
    }

    // ---- latest previous day doc of this cashier (yesterday) ----
    final prevSnap = await db
        .collection('COUPON_STOCKS')
        .where(FieldPath.documentId, isGreaterThan: '${cashierId}_')
        .where(FieldPath.documentId, isLessThan: todayDocId)
        .orderBy(FieldPath.documentId, descending: true)
        .limit(1)
        .get();

    final Map prevCoupons = (prevSnap.docs.isNotEmpty &&
        prevSnap.docs.first.data()['COUPONS'] is Map)
        ? prevSnap.docs.first.data()['COUPONS'] as Map
        : {};
    print('CASHIER COUPON_STOCKS cashier=$cashierId today=$today '
        'yesterdayDoc=${prevSnap.docs.isNotEmpty ? prevSnap.docs.first.id : "NONE"}');

    // ================= REGION SIDE =================
    // region docs: INVENTORY_STATUS = Inventory In + same REGION_ID
    final regionQuery = await db
        .collection('COUPON_STOCKS')
        .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
        .where('REGION_ID', isEqualTo: currentStaffDetails?.staffRegionId)
        .get();

    // LAST region doc = highest STOCK_DATE. this existing doc is updated.
    QueryDocumentSnapshot<Map<String, dynamic>>? regionLastDoc;
    String regionLastDate = '';
    for (final d in regionQuery.docs) {
      final String sd = (d.data()['STOCK_DATE'] ?? '').toString();
      if (regionLastDoc == null || sd.compareTo(regionLastDate) > 0) {
        regionLastDoc = d;
        regionLastDate = sd;
      }
    }
    final DocumentReference<Map<String, dynamic>>? regionRef =
        regionLastDoc?.reference;
    print('REGION COUPON_STOCKS found=${regionQuery.docs.length} '
        'lastDoc=${regionLastDoc?.id ?? "NONE"}');
    // ===============================================

    // coupons already approved by cashier (stock != 0) -> no new pending entry.
    // query is outside the transaction (queries not allowed inside).
    final Set<String> blocked = await _alreadyApprovedCouponIds(cashierId);

    await db.runTransaction((tx) async {
      // all reads first
      final snap = await tx.get(todayRef);
      final regionSnap = regionRef != null ? await tx.get(regionRef) : null;

      final Map todayCoupons = (snap.exists && snap.data()?['COUPONS'] is Map)
          ? snap.data()!['COUPONS'] as Map
          : {};
      final Map regionCoupons = (regionSnap != null &&
          regionSnap.exists &&
          regionSnap.data()?['COUPONS'] is Map)
          ? regionSnap.data()!['COUPONS'] as Map
          : {};
      print('  todayDoc=$todayDocId exists=${snap.exists}');
      print('  regionDoc=${regionRef?.id} exists=${regionSnap?.exists}');

      final Map<String, dynamic> couponsMap = agg.map((id, e) {
        final int l = e['loaded'] as int; // this submit loaded
        final int u = e['unloaded'] as int; // this submit unloaded (0)

        final dynamic t = todayCoupons[id];
        final dynamic y = prevCoupons[id];
        final bool inToday = t is Map;

        final Map ym = y is Map ? y : const {};
        final int yC = n(ym['current']); // yesterday closing current

        // base: today's running current, else yesterday closing current
        final Map tm = inToday ? t : const {};
        final int base = inToday ? n(tm['current']) : yC;

        // loaded / unloaded = TODAY counts only
        final int tL = n(tm['loaded']) + l;
        final int tU = n(tm['unloaded']) + u;

        final int current = base + l - u;

        // set only when newly created in today's doc, else keep old
        final int todayCurrent =
        (inToday && tm.containsKey('today_current'))
            ? n(tm['today_current'])
            : current;
        final int yesterdayCurrent =
        (inToday && tm.containsKey('yesterday_current'))
            ? n(tm['yesterday_current'])
            : yC;

        print('  [CASHIER] coupon=$id inTodayDoc=$inToday loaded=$tL '
            'unloaded=$tU current = $base + $l - $u = $current '
            'today_current=$todayCurrent yesterday_current=$yesterdayCurrent');

        return MapEntry(id, {
          'couponId': e['couponId'],
          'couponName': e['couponName'],
          'ITEM_CODE': e['ITEM_CODE'],
          'loaded': tL,
          'unloaded': tU,
          'sent': n(tm['sent']),
          'current': current,
          'today_current': todayCurrent,
          'yesterday_current': yesterdayCurrent,
        });
      });

      // pending map: cashier not approved yet. no calculation.
      // already approved (stock != 0) coupons are skipped
      final Map<String, dynamic> pendingMap = {};
      agg.forEach((id, e) {
        if (blocked.contains(id)) {
          print('SKIP pending add: $id already approved (stock != 0)');
          return;
        }
        pendingMap[id] = {
          'couponId': e['couponId'],
          'couponName': e['couponName'],
          'ITEM_CODE': e['ITEM_CODE'],
          'stock': 0,
          'status': 'Pending',
        };
      });

      // ---- REGION: update LAST existing doc only ----
      // loaded += transfer qty, current = current - transfer qty
      // inventory_in / unloaded / today_current / yesterday_current untouched
      final Map<String, dynamic> regionCouponsMap = agg.map((id, e) {
        final int l = e['loaded'] as int; // transfer to cashier

        final dynamic rt = regionCoupons[id];
        if (rt is Map) {
          final int rLoaded = n(rt['loaded']) + l;
          final int rCurrent = n(rt['current']) - l;
          print('  [REGION] coupon=$id loaded=$rLoaded '
              'current = ${n(rt['current'])} - $l = $rCurrent');
          return MapEntry(id, {
            'loaded': rLoaded,
            'current': rCurrent,
          });
        }

        // coupon not in region doc yet -> add full entry
        final int rCurrent = 0 - l;
        print('  [REGION] coupon=$id NEW in region doc loaded=$l '
            'current=$rCurrent');
        return MapEntry(id, {
          'couponId': e['couponId'],
          'couponName': e['couponName'],
          'ITEM_CODE': e['ITEM_CODE'],
          'inventory_in': 0,
          'loaded': l,
          'unloaded': 0,
          'current': rCurrent,
          'today_current': rCurrent,
          'yesterday_current': 0,
        });
      });

      final Map<String, dynamic> data = {
        'ID': documentId,
        'TRANSFER_TYPE': 'COUPON_TRANSFER',
        'TRANSFER_STATUS': 'Pending',
        'ADDED_BY': currentStaffDetails?.staffId,
        'ADDED_BY_NAME': currentStaffDetails?.staffName,
        'ADDED_BY_TYPE': currentStaffDetails?.staffJobRole,
        'ADDED_DATE': addedDate,
        'ADDED_DATE_MILLIS': addedDateMillis,
        'APPROVED_BY': '',
        'APPROVED_DATE': '',
        'REGION_ID': currentStaffDetails?.staffRegionId,
        'REGION_NAME': currentStaffDetails?.staffRegion,
        'TRANSFER_TO_CASHIER_ID': selectedCashier!.staffId,
        'TRANSFER_TO_CASHIER_NAME': selectedCashier!.staffName,
        'COUPONS': couponsMap,
        if (pendingMap.isNotEmpty) 'PENDING_COUPONS': pendingMap,
        'STOCK_DATE': today,
      };

      tx.set(todayRef, data, SetOptions(merge: true));

      // region: only if last doc exists. never create new region doc.
      if (regionRef != null && regionSnap != null && regionSnap.exists) {
        tx.set(
          regionRef,
          {'COUPONS': regionCouponsMap},
          SetOptions(merge: true),
        );
      }
    });

    print('CASHIER COUPON_STOCKS updated doc=$todayDocId');
    print('REGION COUPON_STOCKS updated doc=${regionRef?.id}');
  }
  void clearCouponTransferData() {
    selectedCashier = null;
    couponQuantityControllers.forEach((key, controller) {
      controller.clear();
    });
    notifyListeners();
  }

  /// check the stock closed yesterday ...................

  Future<bool> checkYesterdayStockClosed(BuildContext context, String staffType,
      String? routeId, String? executiveId) async {
    try {
      DateTime today = DateTime.now();
      DateTime yesterday = today.subtract(Duration(days: 1));

      String yesterdayStart =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 00:00:00";
      String yesterdayEnd =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot? querySnapshot;

      if (staffType == 'Sales Executive' &&
          executiveId != null &&
          executiveId.isNotEmpty) {
        querySnapshot = await db
            .collection('DAILY_CLOSING')
            .where('ADDED_EXECUTIVE_ID', isEqualTo: executiveId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("Checking yesterday for Executive: $executiveId");
      } else if (routeId != null && routeId.isNotEmpty) {
        querySnapshot = await db
            .collection('DAILY_CLOSING')
            .where('ADDED_ROUTE_ID', isEqualTo: routeId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
            .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
            .orderBy('ADDED_DATE', descending: true)
            .limit(1)
            .get();

        print("Checking yesterday for Route: $routeId");
      } else {
        return false;
      }

      if (querySnapshot == null || querySnapshot.docs.isEmpty) {
        print(" No records for yesterday - First time loading, allowed");
        return true;
      }

      var latestDoc = querySnapshot.docs.first;
      String status = latestDoc.get('STATUS') ?? 'Pending';

      print("Latest yesterday document status: $status");

      if (status != 'Closed') {
        String errorMessage = staffType == 'Sales Executive'
            ? "Yesterday's Executive closing is pending!\n"
                "Please change the date and complete the closing."
            : "Yesterday's Route closing is pending!\n"
                "Please change the date and complete the closing.";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            duration: Duration(seconds: 5),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );

        print("Yesterday NOT closed. Document ID: ${latestDoc.id}");
        return false;
      }

      print("Yesterday is closed. Can proceed.");
      return true;
    } catch (e) {
      print("Error checking yesterday status: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Status check error: $e"),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 4),
        ),
      );
      return false;
    }
  }

  /// ADD SCRAP............
  final TextEditingController scrapDamageController = TextEditingController();

  Future<void> addScrapDamage(BuildContext context) async {
    try {
      setLoadingForStock(true);
      final prefs = await SharedPreferences.getInstance();
      final String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));
      final String? regionName = prefs.getString('staffRegionName');

      int scrapCount = int.tryParse(scrapDamageController.text.trim()) ?? 0;

      if (scrapCount == 0) return;

      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      await db.collection("SCRAP_DETAILS").doc(docId).set({
        "ID": docId,
        "REGION_ID": regionId ?? '',
        "REGION_NAME": regionName ?? '',
        "SCRAPPED_COUNT": scrapCount,
        "ADDED_DATE": Timestamp.now(),
      });

      scrapDamageController.clear();
      notifyListeners();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Scrap added successfully! Count: $scrapCount"),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
      setLoadingForStock(true);
      print(" Scrap added: $scrapCount");
    } catch (e) {
      setLoadingForStock(true);
      print(" Error adding scrap: $e");
    }
  }

  StreamSubscription? scrapStockSubscription;
  Future<void> fetchScrapStock() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? regionId = (selectedRegionId.isNotEmpty ? selectedRegionId : prefs.getString('staffRegionId'));

      scrapStockSubscription?.cancel();

      scrapStockSubscription = db
          .collection('SCRAP_DETAILS')
          .where('REGION_ID', isEqualTo: regionId)
          .snapshots()
          .listen((snapshot) {
        int totalScrapped = 0;
        for (final doc in snapshot.docs) {
          totalScrapped += (doc.data()['SCRAPPED_COUNT'] ?? 0) as int;
        }

        fiveGallonData['scrapped'] = totalScrapped;
        int damaged = fiveGallonData['damaged'] ?? 0;
        fiveGallonData['damageRemaining'] = damaged - totalScrapped;

        notifyListeners();
      });
    } catch (e) {
      print("Error fetching scrap: $e");
    }
  }

  bool isFetchingStaffCoupons = false;
  List<Map<String, dynamic>> selectedStaffCoupons = [];

  clearCashierSelection() {
    isFetchingStaffCoupons = false;
    selectedStaffCoupons.clear();
    selectedCashier = null;
    notifyListeners();
  }

  Future<void> fetchSelectedStaffCoupons(String staffId) async {
    if (isFetchingStaffCoupons) return;

    try {
      isFetchingStaffCoupons = true;
      selectedStaffCoupons.clear();
      notifyListeners();

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: staffId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Staff stock document not found");
        isFetchingStaffCoupons = false;
        notifyListeners();
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData = productDoc.data();
        String couponId = productData['COUPON_ID'] ?? '';
        if (couponId.isNotEmpty) {
          int stock = productData['STOCK'] ?? 0;
          selectedStaffCoupons.add({
            'name': productData['NAME'] ?? 'Unknown',
            'stock': stock,
          });
        }
      }

      print("Fetched ${selectedStaffCoupons.length} coupons for staff");
      isFetchingStaffCoupons = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching staff coupons: $e");
      isFetchingStaffCoupons = false;
      notifyListeners();
    }
  }

  ///coupon transfer report

  Map<String, TextEditingController> couponControllers = {};
  DateTime? selectedReportDate;
  DateTime? reportStartDate;
  DateTime? reportEndDate;
  String selectedReportCoupon = 'All';

  List<CouponModel> couponList = [];

  List<Map<String, dynamic>> reportCouponList = [];
  List<Map<String, dynamic>> allReportData = [];
  List<Map<String, dynamic>> filteredReportData = [];
  bool isLoadingReport = false;
  bool isGeneratingPdf = false;
  bool isGeneratingExcel = false;
  bool get isGeneratingExport => isGeneratingPdf || isGeneratingExcel;
  void selectReportDate(DateTime date) {
    selectedReportDate = date;
    notifyListeners();
  }

  void selectReportDateRange(DateTime start, DateTime end) {
    reportStartDate = start;
    reportEndDate = end;
    notifyListeners();
  }

  void selectReportCoupon(String couponId) {
    selectedReportCoupon = couponId;
    notifyListeners();
  }

  Future<void> fetchCoupons(String cashierId) async {
    if (isFetchingCoupons) return;

    try {
      isFetchingCoupons = true;
      notifyListeners();

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Cashier stock document not found");
        couponList.clear();
        isFetchingCoupons = false;
        notifyListeners();
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      couponList.clear();
      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData = productDoc.data();
        String couponId = productData['COUPON_ID'] ?? '';
        if (couponId.isNotEmpty) {
          CouponModel coupon = CouponModel.fromJson(productData);
          couponList.add(coupon);
        }
      }

      couponControllers.clear();

      /// ✅ CREATE TEXT CONTROLLERS
      for (var coupon in couponList) {
        if (!couponControllers.containsKey(coupon.couponId)) {
          couponControllers[coupon.couponId] = TextEditingController();
        }
      }
      initializeCouponFocus(couponList.length);

      print("Fetched ${couponList.length} coupons for cashier");
      isFetchingCoupons = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching coupons: $e");
      isFetchingCoupons = false;
      notifyListeners();
    }
  }

  void filterReportData() {
    // STEP 1: FILTER BY TAB, COUPON, AND CASHIER
    List<Map<String, dynamic>> tempFiltered = allReportData.where((data) {
      // 1. Tab Match (Type filter like 'Driver', 'Salesman', etc.)
      bool tabMatch = true;
      // If you use provider.selectedReportTab logic, add it here.

      // 2. Coupon Match
      bool couponMatch = selectedReportCoupon == 'All' ||
          data['couponId'] == selectedReportCoupon;

      // 3. Cashier Match (NEW)
      // If selectedCashier is null, we show all (true).
      // Otherwise, check if data['staffId'] matches the selected cashier's ID.
      bool cashierMatch = selectedCashier == null ||
          data['staffId'] == selectedCashier!.staffId;

      return tabMatch && couponMatch && cashierMatch;
    }).toList();

    // STEP 2: GROUP DATA (Grouping by Unique Transaction)
    // We include staffId in the key to ensure different cashiers aren't merged
    // if they happen to have the same timestamp.
    Map<String, Map<String, dynamic>> groupedMap = {};

    for (var item in tempFiltered) {
      // Unique key: Date + Time + Staff
      String key = "${item['date']}_${item['time']}_${item['staffId']}";

      if (!groupedMap.containsKey(key)) {
        groupedMap[key] = {
          'date': item['date'],
          'time': item['time'],
          'particular': item['particular'], // This is usually the Cashier Name
          'staffId': item['staffId'],
          'coupons': <String, dynamic>{},
          'bookRanges': <String, List<String>>{},
          'couponRanges': <String, List<String>>{},
          'bookDetails': <String, List<Map<String, dynamic>>>{},
        };
      }

      String couponId = (item['couponId'] ?? '').toString();
      int count = (item['count'] as num?)?.toInt() ?? 0;

      // Add the specific coupon count to the 'coupons' map inside this group
      // Key is the CouponID, Value is the Count
      groupedMap[key]!['coupons'][couponId] =
          (groupedMap[key]!['coupons'][couponId] ?? 0) + count;

      if (item['startBook'] != null && item['endBook'] != null) {
        String series = (item['seriesName'] ?? '').toString().trim();
        var sBook = item['startBook'];
        var eBook = item['endBook'];

        String bookRangeStr = series.isNotEmpty
            ? "Book: $series $sBook - $series $eBook"
            : "Book: $sBook - $eBook";

        groupedMap[key]!['bookRanges'] ??= <String, List<String>>{};
        groupedMap[key]!['bookRanges'][couponId] ??= <String>[];
        if (!groupedMap[key]!['bookRanges'][couponId]!.contains(bookRangeStr)) {
          groupedMap[key]!['bookRanges'][couponId]!.add(bookRangeStr);
        }

        // Coupon / Leaf Number Range
        String? couponRangeStr;
        if (item['firstLeaf'] != null &&
            item['lastLeaf'] != null &&
            item['firstLeaf'].toString().isNotEmpty &&
            item['lastLeaf'].toString().isNotEmpty) {
          couponRangeStr = "Leaf: ${item['firstLeaf']} - ${item['lastLeaf']}";
        } else {
          int? sb = int.tryParse(sBook.toString());
          int? eb = int.tryParse(eBook.toString());
          if (sb != null && eb != null) {
            int leafCount = 11;
            final matchCoupon = reportCouponList.firstWhere(
              (c) => c['couponId'] == couponId,
              orElse: () => {},
            );
            if (matchCoupon['leafCount'] != null) {
              leafCount =
                  int.tryParse(matchCoupon['leafCount'].toString()) ?? 11;
            }
            if (leafCount > 0) {
              int firstLeafNum = (sb * leafCount) - leafCount + 1;
              int lastLeafNum = eb * leafCount;
              couponRangeStr = series.isNotEmpty
                  ? "Leaf: $series$firstLeafNum - $series$lastLeafNum"
                  : "Leaf: $firstLeafNum - $lastLeafNum";
            }
          }
        }

        if (couponRangeStr != null) {
          groupedMap[key]!['couponRanges'] ??= <String, List<String>>{};
          groupedMap[key]!['couponRanges'][couponId] ??= <String>[];
          if (!groupedMap[key]!['couponRanges'][couponId]!
              .contains(couponRangeStr)) {
            groupedMap[key]!['couponRanges'][couponId]!.add(couponRangeStr);
          }
        }

        groupedMap[key]!['bookDetails'] ??= <String, List<Map<String, dynamic>>>{};
        groupedMap[key]!['bookDetails'][couponId] ??= <Map<String, dynamic>>[];
        groupedMap[key]!['bookDetails'][couponId]!.add({
          'startBook': sBook,
          'endBook': eBook,
          'seriesName': series,
          'firstLeaf': item['firstLeaf'],
          'lastLeaf': item['lastLeaf'],
          'count': count,
        });
      }
    }

    // STEP 3: ASSIGN GROUPED RESULT
    filteredReportData = groupedMap.values.toList();

    // Optional: Sort by date/time if needed before notifying
    // filteredReportData.sort((a, b) => b['date'].compareTo(a['date']));

    notifyListeners();
  }

  Future<void> fetchCouponTransferReport(String regionId) async {
    if (isLoadingReport) return;

    isLoadingReport = true;
    notifyListeners();

    try {
      DateTime targetStart = reportStartDate ?? DateTime.now();
      DateTime targetEnd = reportEndDate ?? targetStart;
      String startDate =
          "${targetStart.year}-${targetStart.month.toString().padLeft(2, '0')}-${targetStart.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${targetEnd.year}-${targetEnd.month.toString().padLeft(2, '0')}-${targetEnd.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      allReportData.clear();
      Set<String> couponIds = {};

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List coupons = data['COUPONS'] ?? [];

        Map<String, dynamic>? cbtData;
        bool checkedCbt = false;

        for (var coupon in coupons) {
          couponIds.add(coupon['couponId']);

          var startBook = coupon['START_BOOK'] ??
              coupon['startBookNumber'] ??
              coupon['startBook'] ??
              coupon['START_BOOK_NUMBER'] ??
              data['START_BOOK'] ??
              data['startBookNumber'] ??
              data['startBook'];
          var endBook = coupon['END_BOOK'] ??
              coupon['endBookNumber'] ??
              coupon['endBook'] ??
              coupon['END_BOOK_NUMBER'] ??
              data['END_BOOK'] ??
              data['endBookNumber'] ??
              data['endBook'];
          var seriesName = coupon['SERIES_NAME'] ??
              coupon['seriesName'] ??
              coupon['serialNumber'] ??
              coupon['SERIAL_NUMBER'] ??
              data['SERIES_NAME'] ??
              data['seriesName'] ??
              data['serialNumber'] ??
              '';
          var firstLeaf = coupon['FIRST_LEAF'] ??
              coupon['firstLeaf'] ??
              coupon['START_COUPON'] ??
              coupon['startCoupon'] ??
              coupon['firstLeafNumber'];
          var lastLeaf = coupon['LAST_LEAF'] ??
              coupon['lastLeaf'] ??
              coupon['END_COUPON'] ??
              coupon['endCoupon'] ??
              coupon['lastLeafNumber'];

          if ((startBook == null || endBook == null) && !checkedCbt) {
            checkedCbt = true;
            try {
              var cbtDoc = await db
                  .collection('COUPON_BOOK_TRANSFERS')
                  .doc(doc.id)
                  .get();
              if (!cbtDoc.exists &&
                  data['TRANSFER_ID'] != null &&
                  data['TRANSFER_ID'].toString().isNotEmpty) {
                cbtDoc = await db
                    .collection('COUPON_BOOK_TRANSFERS')
                    .doc(data['TRANSFER_ID'].toString())
                    .get();
              }
              if (!cbtDoc.exists &&
                  data['ID'] != null &&
                  data['ID'].toString().isNotEmpty) {
                cbtDoc = await db
                    .collection('COUPON_BOOK_TRANSFERS')
                    .doc(data['ID'].toString())
                    .get();
              }
              if (cbtDoc.exists) {
                cbtData = cbtDoc.data() as Map<String, dynamic>?;
              }
            } catch (e) {
              // ignore
            }
          }

          if (startBook == null && cbtData != null) {
            startBook = cbtData['startBook'] ??
                cbtData['startBookNumber'] ??
                cbtData['START_BOOK'] ??
                cbtData['START_BOOK_NUMBER'] ??
                (cbtData['transferDetails'] is Map
                    ? (cbtData['transferDetails']['startBook'] ??
                        cbtData['transferDetails']['startBookNumber'])
                    : null);
          }
          if (endBook == null && cbtData != null) {
            endBook = cbtData['endBook'] ??
                cbtData['endBookNumber'] ??
                cbtData['END_BOOK'] ??
                cbtData['END_BOOK_NUMBER'] ??
                (cbtData['transferDetails'] is Map
                    ? (cbtData['transferDetails']['endBook'] ??
                        cbtData['transferDetails']['endBookNumber'])
                    : null);
          }
          if ((seriesName == null || seriesName.isEmpty) && cbtData != null) {
            seriesName = cbtData['seriesName'] ??
                cbtData['SERIES_NAME'] ??
                (cbtData['transferDetails'] is Map
                    ? cbtData['transferDetails']['seriesName']
                    : '');
          }
          if (firstLeaf == null &&
              cbtData != null &&
              cbtData['transferDetails'] is Map) {
            firstLeaf = cbtData['transferDetails']['firstLeaf'];
          }
          if (lastLeaf == null &&
              cbtData != null &&
              cbtData['transferDetails'] is Map) {
            lastLeaf = cbtData['transferDetails']['lastLeaf'];
          }

          allReportData.add({
            'date': (data['ADDED_DATE']) ?? '',
            'time': (data['ADDED_DATE']) ?? '',
            'particular': data['TRANSFER_TO_CASHIER_NAME'] ??
                data['ADDED_BY_TYPE'] ??
                'Unknown',
            'jobRole': data['ADDED_BY_TYPE'] ?? '',
            'transferToStaffType': data['TRANSFER_TO_STAFF_TYPE'] ?? '',
            'staffId':
                data['TRANSFER_TO_STAFF_ID'] ?? data['TRANSFER_TO_CASHIER_ID'],
            'count': coupon['quantity'],
            'couponId': coupon['couponId'],
            'couponName': coupon['couponName'],
            'startBook': startBook,
            'endBook': endBook,
            'seriesName': seriesName,
            'firstLeaf': firstLeaf,
            'lastLeaf': lastLeaf,
          });
        }
      }

      reportCouponList.clear();

      if (couponIds.isNotEmpty) {
        List<String> couponIdsList = couponIds.toList();

        List<Future<DocumentSnapshot>> futures = [];
        for (String couponId in couponIdsList) {
          futures.add(db.collection('COUPONS').doc(couponId).get());
        }

        List<DocumentSnapshot> couponDocs = await Future.wait(futures);

        for (var couponDoc in couponDocs) {
          if (couponDoc.exists) {
            Map<String, dynamic> couponData =
                couponDoc.data() as Map<String, dynamic>;
            reportCouponList.add({
              'couponId': couponDoc.id,
              'name': couponData['NAME'] ?? '',
              'itemCode': couponData['ITEM_CODE'] ?? couponData['itemCode'] ?? '',
              'leafCount': couponData['LEAF_COUNT'] ?? couponData['leafCount'] ?? 11,
            });
          }
        }
      }

      filterReportData();
    } catch (e) {
      print('Error fetching Coupon report: $e');
    } finally {
      isLoadingReport = false;
      notifyListeners();
    }
  }

  String formatTimeStr(dynamic timestamp) {
    DateTime? date;

    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String && timestamp.isNotEmpty) {
      date = DateTime.tryParse(timestamp);
    }

    if (date != null) {
      return DateFormat('hh:mm a').format(date);
    }
    return 'No Time';
  }

  String formatDateStr(dynamic timestamp) {
    DateTime? date;

    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String && timestamp.isNotEmpty) {
      date = DateTime.tryParse(timestamp);
    }

    if (date != null) {
      return DateFormat('dd/MM/yy').format(date);
    }
    return 'No Date';
  }

  Future<List<Map<String, dynamic>>> _getCouponDistributionReportData(
      String regionId) async {
    DateTime startDate = reportStartDate ?? DateTime.now();
    DateTime endDate = reportEndDate ?? startDate;

    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    DateTime yesterdayStartDateTime =
    startDate.subtract(const Duration(days: 1));
    DateTime yesterdayEndDateTime = endDate.subtract(const Duration(days: 1));
    final yesterdayStart =
        "${yesterdayStartDateTime.year}-${yesterdayStartDateTime.month.toString().padLeft(2, '0')}-${yesterdayStartDateTime.day.toString().padLeft(2, '0')} 00:00:00";
    final yesterdayEnd =
        "${yesterdayEndDateTime.year}-${yesterdayEndDateTime.month.toString().padLeft(2, '0')}-${yesterdayEndDateTime.day.toString().padLeft(2, '0')} 23:59:59";


    // 1. Fetch Coupon IDs and Names
    Map<String, String> couponIdToName = {};
    Map<String, String> couponIdToItemCode = {};
    try {
      final couponsQuery =
      await FirebaseFirestore.instance.collection('COUPONS').get();
      for (var doc in couponsQuery.docs) {
        final data = doc.data();
        final name = data['NAME']?.toString() ??
            data['COUPON_NAME']?.toString() ??
            'Unknown';
        final itemCode = data['ITEM_CODE']?.toString() ?? data['itemCode']?.toString() ?? '';
        couponIdToName[doc.id] = name;
        couponIdToItemCode[doc.id] = itemCode;
      }
    } catch (e) {
      print("Error fetching COUPONS: $e");
    }

    // 2. Fetch Warehouse Products for Closing Stock
    Map<String, String> productToCouponId = {};
    Map<String, int> closingStock = {}; // couponId -> stock count
    try {
      final warehouseStockQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TYPE', isEqualTo: 'WAREHOUSE')

          .limit(1)
          .get();


      if (warehouseStockQuery.docs.isNotEmpty) {
        final productsSnapshot = await warehouseStockQuery.docs.first.reference
            .collection('PRODUCTS')
            .get();
        for (var doc in productsSnapshot.docs) {
          final data = doc.data();
          final couponId = data['COUPON_ID']?.toString() ?? '';
          if (couponId.isNotEmpty) {
            final productId = data['PRODUCT_ID']?.toString() ?? doc.id;
            productToCouponId[productId] = couponId;
            final name = data['NAME']?.toString() ??
                data['PRODUCT_NAME']?.toString() ??
                'Unknown';
            if (!couponIdToName.containsKey(couponId)) {
              final itemCode = data['ITEM_CODE']?.toString() ?? data['itemCode']?.toString() ?? '';
              couponIdToName[couponId] = name;
              couponIdToItemCode[couponId] = itemCode;
            }
            closingStock[couponId] = (data['STOCK'] as num?)?.toInt() ?? 0;
          }
        }
      }
    } catch (e) {
      print("Error fetching Warehouse stock: $e");
    }

    // 3. Fetch Route + Sales Executive Stocks (In Hand)
    Map<String, int> routeExeInHand = {}; // couponId -> stock count
    Map<String, int> cashierInHand = {}; // couponId -> stock count (filled from approved transfers)
    try {
      final routeExeStocksQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TYPE_NAME', whereIn: ['Sales Executive', 'Route'])
          .get();


      for (var stockDoc in routeExeStocksQuery.docs) {
        try {
          final prodSnapshot =
          await stockDoc.reference.collection('PRODUCTS').get();
          print("STEP 3 -> stockDoc ${stockDoc.id} PRODUCTS count: ${prodSnapshot.docs.length}");
          for (var pDoc in prodSnapshot.docs) {
            final pData = pDoc.data();
            final couponId = pData['COUPON_ID']?.toString() ?? '';
            if (couponId.isNotEmpty) {
              final stock = (pData['STOCK'] as num?)?.toInt() ?? 0;
              routeExeInHand[couponId] =
                  (routeExeInHand[couponId] ?? 0) + stock;
            }
          }
        } catch (pe) {
          print(
              "Error fetching sub-products for stock doc ${stockDoc.id}: $pe");
        }
      }
    } catch (e) {
      print("Error fetching Route/Exe stocks: $e");
    }

    // 4. Fetch Yesterday's Sold Quantity
    Map<String, int> soldQuantity = {}; // couponId -> quantity
    try {
      final billsSnapshot = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'COMPLETED')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: yesterdayStart)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: yesterdayEnd)
          .get();
      for (var doc in billsSnapshot.docs) {
        final couponData = doc.data()['COUPON_DATA'];
        if (couponData is Map) {
          couponData.forEach((key, val) {
            if (val is Map) {
              final name = val['NAME']?.toString() ?? '';
              final qty = (val['QUANTITY'] as num?)?.toInt() ?? 0;
              String? matchedCouponId;
              couponIdToName.forEach((cId, cName) {
                if (cName.toLowerCase().trim() == name.toLowerCase().trim()) {
                  matchedCouponId = cId;
                }
              });
              if (matchedCouponId != null) {
                soldQuantity[matchedCouponId!] =
                    (soldQuantity[matchedCouponId!] ?? 0) + qty;
              }
            }
          });
        }
        final couponDetails = doc.data()['COUPON_DETAILS'];
        if (couponDetails is List) {
          for (var entry in couponDetails) {
            if (entry is Map) {
              final name = entry['coupon_name']?.toString() ?? '';
              final qty = (entry['redeemed_count'] ?? 0) as num;
              String? matchedCouponId;
              couponIdToName.forEach((cId, cName) {
                if (cName.toLowerCase().trim() == name.toLowerCase().trim()) {
                  matchedCouponId = cId;
                }
              });
              if (matchedCouponId != null) {
                soldQuantity[matchedCouponId!] =
                    (soldQuantity[matchedCouponId!] ?? 0) + qty.toInt();
              }
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching Yesterday's bills/sales: $e");
    }

    // 5a. Opening Stock — pure Inventory In totals (warehouse receipts up to yesterday)
    Map<String, int> inventoryInMap = {};
    try {
      final inventoryInSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON')
          .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
          .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)
          .get();


      for (var doc in inventoryInSnapshot.docs) {
        final coupons = doc.data()['COUPONS'];
        if (coupons is List) {
          for (var coupon in coupons) {
            if (coupon is Map) {
              final couponId = coupon['couponId']?.toString() ?? '';
              final qty = (coupon['quantity'] as num?)?.toInt() ?? 0;
              if (couponId.isNotEmpty) {
                inventoryInMap[couponId] = (inventoryInMap[couponId] ?? 0) + qty;
              }
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching opening inventory in: $e");
    }

    // 5b. Cashier In-Hand — approved transfers that have TRANSFER_TO_CASHIER_ID field
    Map<String, int> cashierApprovedMap = {};
    try {
      final approvedTransfersSnapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TO_CASHIER_ID', isNotEqualTo: null)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayStart)
          .where('ADDED_DATE', isLessThanOrEqualTo: yesterdayEnd)

          .get();


      for (var doc in approvedTransfersSnapshot.docs) {
        final addedDate = doc.data()['ADDED_DATE']?.toString() ?? '';
        if (addedDate.isNotEmpty && addedDate.compareTo(yesterdayEnd) <= 0) {
          final coupons = doc.data()['COUPONS'];
          if (coupons is List) {
            for (var coupon in coupons) {
              if (coupon is Map) {
                final couponId = coupon['couponId']?.toString() ?? '';
                final qty = (coupon['quantity'] as num?)?.toInt() ?? 0;
                if (couponId.isNotEmpty) {
                  cashierApprovedMap[couponId] =
                      (cashierApprovedMap[couponId] ?? 0) + qty;
                }
              }
            }
          }
        } else {
        }
      }
    } catch (e) {
      print("Error fetching cashier approved transfers: $e");
    }

    // 5c. Compute openingStock (inventory - approved) and cashierInHand (approved)
    Map<String, int> openingStock = {};
    inventoryInMap.forEach((couponId, qty) {
      openingStock[couponId] = qty - (cashierApprovedMap[couponId] ?? 0);
    });
    cashierApprovedMap.forEach((couponId, qty) {
      if (!openingStock.containsKey(couponId)) {
        openingStock[couponId] = -qty;
      }
      cashierInHand[couponId] = qty;
    });

    // 6. Fetch Damage Quantity
    Map<String, int> damageQuantity = {}; // couponId -> quantity
    try {
      final damageSnapshot = await FirebaseFirestore.instance
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .get();


      for (var doc in damageSnapshot.docs) {
        final items = doc.data()['DAMAGE_ITEMS'];
        if (items is List) {
          for (var item in items) {
            if (item is Map) {
              final productId = item['productId']?.toString() ?? '';
              final qty = (item['quantity'] as num?)?.toInt() ?? 0;
              final couponId = productToCouponId[productId];
              if (couponId != null) {
                damageQuantity[couponId] =
                    (damageQuantity[couponId] ?? 0) + qty;
              }
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching damages: $e");
    }

    // 7. Filter and compile rows — group by coupon NAME so same-name coupons merge into one row
    List<String> displayCouponIds = [];
    if (selectedReportCoupon == 'All') {
      displayCouponIds = couponIdToName.keys.toList();
    } else {
      if (couponIdToName.containsKey(selectedReportCoupon)) {
        displayCouponIds = [selectedReportCoupon];
      } else {
        displayCouponIds = couponIdToName.keys.toList();
      }
    }

    // Group by name: merge multiple couponIds that share the same name into one row
    Map<String, Map<String, dynamic>> groupedByName = {};
    for (var couponId in displayCouponIds) {
      final name = (couponIdToName[couponId] ?? 'Unknown').trim();
      final itemCode = (couponIdToItemCode[couponId] ?? '').trim();
      if (groupedByName.containsKey(name)) {
        // Merge: add values for this couponId into the existing row
        groupedByName[name]!['openingStock'] += openingStock[couponId] ?? 0;
        groupedByName[name]!['soldQuantity'] += soldQuantity[couponId] ?? 0;
        groupedByName[name]!['inHandRouteExe'] += routeExeInHand[couponId] ?? 0;
        groupedByName[name]!['inHandCashier'] += cashierInHand[couponId] ?? 0;
        groupedByName[name]!['damageQuantity'] += damageQuantity[couponId] ?? 0;
        groupedByName[name]!['closingStock'] += closingStock[couponId] ?? 0;
      } else {
        groupedByName[name] = {
          'couponName': name,
          'itemCode': itemCode,
          'openingStock': openingStock[couponId] ?? 0,
          'soldQuantity': soldQuantity[couponId] ?? 0,
          'inHandRouteExe': routeExeInHand[couponId] ?? 0,
          'inHandCashier': cashierInHand[couponId] ?? 0,
          'damageQuantity': damageQuantity[couponId] ?? 0,
          'closingStock': closingStock[couponId] ?? 0,
        };
      }
    }

    // Sort by coupon name and return as list
    List<Map<String, dynamic>> rows = groupedByName.values.toList();
    rows.sort((a, b) =>
        (a['couponName'] as String).compareTo(b['couponName'] as String));


    return rows;
  }

  Future<void> generateCouponDistributionPDF(
    String regionId,
    String selectedReportDate,
  ) async {
    isGeneratingPdf = true;
    notifyListeners();
    try {
        final reportRows = await _getCouponDistributionReportData(regionId);

      // Calculate Column Sums
      int totalOpening = 0;
      int totalSold = 0;
      int totalRouteExe = 0;
      int totalCashier = 0;
      int totalDamage = 0;
      int totalClosing = 0;

      for (var row in reportRows) {
        totalOpening += (row['openingStock'] as int? ?? 0);
        totalSold += (row['soldQuantity'] as int? ?? 0);
        totalRouteExe += (row['inHandRouteExe'] as int? ?? 0);
        totalCashier += (row['inHandCashier'] as int? ?? 0);
        totalDamage += (row['damageQuantity'] as int? ?? 0);
        totalClosing += (row['closingStock'] as int? ?? 0);
      }

      final pdf = pw.Document();
      final boldFont = await PdfGoogleFonts.notoSansBold();
      final normalFont = await PdfGoogleFonts.notoSansRegular();

      PdfColor headerBlue = PdfColor.fromInt(0xffAFDDF3);

      pw.MemoryImage? logoImage;
      try {
        final logoBytes =
            (await rootBundle.load("assets/riviere.png")).buffer.asUint8List();
        logoImage = pw.MemoryImage(logoBytes);
      } catch (e) {
        print("[PDF] Logo load error (skipping logo): $e");
      }

      pw.Widget tableCell(String text, pw.Font font,
          {bool isHeader = false, bool alignLeft = false}) {
        return pw.Container(
          padding: const pw.EdgeInsets.all(6),
          alignment: alignLeft ? pw.Alignment.centerLeft : pw.Alignment.center,
          child: pw.Text(
            text,
            style: pw.TextStyle(
              font: font,
              fontSize: 8,
              fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        );
      }

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape.copyWith(
            marginLeft: 15,
            marginRight: 15,
            marginTop: 15,
            marginBottom: 15,
          ),
          build: (context) => [
            pw.Container(
              padding: const pw.EdgeInsets.all(10),
              decoration: pw.BoxDecoration(
                color: headerBlue,
                border: pw.Border.all(width: 1),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("Date: $selectedReportDate",
                      style: pw.TextStyle(font: normalFont, fontSize: 10)),
                  pw.SizedBox(height: 5),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text("Coupon Distribution Report",
                              style:
                                  pw.TextStyle(font: boldFont, fontSize: 16)),
                        ],
                      ),
                      if (logoImage != null)
                        pw.Container(
                            width: 80,
                            height: 40,
                            child: pw.Image(logoImage, fit: pw.BoxFit.contain)),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 25),
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: const pw.FlexColumnWidth(2), // Item Code
                1: const pw.FlexColumnWidth(3), // Item Description
                2: const pw.FlexColumnWidth(2), // Opening Stock
                3: const pw.FlexColumnWidth(2), // Sold Quantity
                4: const pw.FlexColumnWidth(2), // In Hand (Route & Exe)
                5: const pw.FlexColumnWidth(2), // In Hand (Cashier)
                6: const pw.FlexColumnWidth(2), // Damage Quantity
                7: const pw.FlexColumnWidth(2), // Closing Stock
              },
              children: [
                // Header Row
                pw.TableRow(
                  children: [
                    tableCell("Item Code", boldFont,
                        isHeader: true, alignLeft: true),
                    tableCell("Item Description", boldFont,
                        isHeader: true, alignLeft: true),
                    tableCell("Opening Stock", boldFont, isHeader: true),
                    tableCell("Sold Quantity", boldFont, isHeader: true),
                    tableCell("In Hand Quantity\n(ROUTE & Executive)", boldFont,
                        isHeader: true),
                    tableCell("In Hand Quantity\n(Cashier)", boldFont,
                        isHeader: true),
                    tableCell("Damage Quantity", boldFont, isHeader: true),
                    tableCell("Closing Stock", boldFont, isHeader: true),
                  ],
                ),
                // Data Rows
                ...reportRows.map((item) {
                  return pw.TableRow(
                    children: [
                      tableCell(
                          item['itemCode']?.toString() ?? '', normalFont,
                          alignLeft: true),
                      tableCell(
                          item['couponName']?.toString() ?? '', normalFont,
                          alignLeft: true),
                      tableCell(item['openingStock'].toString(), normalFont),
                      tableCell(item['soldQuantity'].toString(), normalFont),
                      tableCell(item['inHandRouteExe'].toString(), normalFont),
                      tableCell(item['inHandCashier'].toString(), normalFont),
                      tableCell(item['damageQuantity'].toString(), normalFont),
                      tableCell(item['closingStock'].toString(), normalFont),
                    ],
                  );
                }),
                // Total Row
                pw.TableRow(
                  children: [
                    tableCell("", boldFont, isHeader: true),
                    tableCell("Total", boldFont,
                        isHeader: true, alignLeft: true),
                    tableCell(totalOpening.toString(), boldFont,
                        isHeader: true),
                    tableCell(totalSold.toString(), boldFont, isHeader: true),
                    tableCell(totalRouteExe.toString(), boldFont,
                        isHeader: true),
                    tableCell(totalCashier.toString(), boldFont,
                        isHeader: true),
                    tableCell(totalDamage.toString(), boldFont, isHeader: true),
                    tableCell(totalClosing.toString(), boldFont,
                        isHeader: true),
                  ],
                ),
              ],
            ),
          ],
        ),
      );

      /// ================= SAVE PDF =================
      print("[PDF] Saving PDF bytes...");
      final Uint8List bytes = await pdf.save();
      final String fileName =
          "Coupon_Distribution_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";
      print("[PDF] Triggering download: $fileName");

      if (kIsWeb) {
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          bytes,
          name: fileName,
          mimeType: 'application/pdf',
        );
        await Share.shareXFiles([xFile]);
      }
      print("[PDF] Download triggered successfully.");
    } catch (e, stack) {
      print("[PDF] generateCouponDistributionPDF ERROR: $e");
      print(stack);
    } finally {
      isGeneratingPdf = false;
      notifyListeners();
    }
  }

  Future<String> fetchRegionName(String regionId) async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('REGIONS')
          .where('REGION_ID', isEqualTo: regionId)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return (snapshot.docs.first['REGION_NAME'] ?? regionId).toString();
      }
    } catch (e) {
      print("Region fetch error: $e");
    }

    return regionId; // fallback if not found
  }

  Future<void> generateCouponDistributionExcel(
      String regionId, String date) async {
    isGeneratingExcel = true;
    notifyListeners();
    try {
      print(
          "[Excel] Starting generateCouponDistributionExcel for region: $regionId");
      final reportRows = await _getCouponDistributionReportData(regionId);
      print("[Excel] Got ${reportRows.length} report rows");

      // Calculate Column Sums
      int totalOpening = 0;
      int totalSold = 0;
      int totalRouteExe = 0;
      int totalCashier = 0;
      int totalDamage = 0;
      int totalClosing = 0;

      for (var row in reportRows) {
        totalOpening += (row['openingStock'] as int? ?? 0);
        totalSold += (row['soldQuantity'] as int? ?? 0);
        totalRouteExe += (row['inHandRouteExe'] as int? ?? 0);
        totalCashier += (row['inHandCashier'] as int? ?? 0);
        totalDamage += (row['damageQuantity'] as int? ?? 0);
        totalClosing += (row['closingStock'] as int? ?? 0);
      }

      /// ================= CREATE EXCEL =================
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];

      int row = 1;

      /// ================= DATE =================
      sheet.getRangeByIndex(row, 1)
        ..setText("Date : $date")
        ..cellStyle.bold = true;

      row += 2;

      /// ================= MAIN HEADER =================
      int totalColumns = 8;

      final xlsio.Range headerRange =
          sheet.getRangeByIndex(row, 1, row, totalColumns);
      headerRange.merge();
      headerRange.setText("Coupon Distribution Report");
      headerRange.cellStyle.backColor = '#C5D9F1';
      headerRange.cellStyle.bold = true;
      headerRange.cellStyle.hAlign = xlsio.HAlignType.center;
      headerRange.cellStyle.vAlign = xlsio.VAlignType.center;
      headerRange.cellStyle.fontSize = 14;
      headerRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.medium;

      row += 2;
      int tableStartRow = row;

      /// ================= TABLE HEADER =================
      sheet.getRangeByIndex(row, 1).setText("Item Code");
      sheet.getRangeByIndex(row, 2).setText("Item Description");
      sheet.getRangeByIndex(row, 3).setText("Opening Stock");
      sheet.getRangeByIndex(row, 4).setText("Sold Quantity");
      sheet
          .getRangeByIndex(row, 5)
          .setText("In Hand Quantity (ROUTE & Executive)");
      sheet.getRangeByIndex(row, 6).setText("In Hand Quantity (Cashier)");
      sheet.getRangeByIndex(row, 7).setText("Damage Quantity");
      sheet.getRangeByIndex(row, 8).setText("Closing Stock");

      // Header Styling
      final xlsio.Range tableHeaderRange =
          sheet.getRangeByIndex(row, 1, row, totalColumns);
      tableHeaderRange.cellStyle.bold = true;
      tableHeaderRange.cellStyle.backColor = '#F2F2F2';
      tableHeaderRange.cellStyle.hAlign = xlsio.HAlignType.center;

      /// ================= DATA ROWS =================
      for (var item in reportRows) {
        row++;
        sheet.getRangeByIndex(row, 1).setText(item['itemCode']?.toString() ?? '');
        sheet.getRangeByIndex(row, 2).setText(item['couponName']?.toString() ?? '');
        sheet.getRangeByIndex(row, 3).setNumber(
            double.tryParse(item['openingStock']?.toString() ?? '0') ?? 0);
        sheet.getRangeByIndex(row, 4).setNumber(
            double.tryParse(item['soldQuantity']?.toString() ?? '0') ?? 0);
        sheet.getRangeByIndex(row, 5).setNumber(
            double.tryParse(item['inHandRouteExe']?.toString() ?? '0') ?? 0);
        sheet.getRangeByIndex(row, 6).setNumber(
            double.tryParse(item['inHandCashier']?.toString() ?? '0') ?? 0);
        sheet.getRangeByIndex(row, 7).setNumber(
            double.tryParse(item['damageQuantity']?.toString() ?? '0') ?? 0);
        sheet.getRangeByIndex(row, 8).setNumber(
            double.tryParse(item['closingStock']?.toString() ?? '0') ?? 0);
      }

      /// ================= TOTALS ROW =================
      row++;
      sheet.getRangeByIndex(row, 1).setText("");
      sheet.getRangeByIndex(row, 2).setText("Total");
      sheet.getRangeByIndex(row, 2).cellStyle.bold = true;
      sheet.getRangeByIndex(row, 3).setNumber(totalOpening.toDouble());
      sheet.getRangeByIndex(row, 3).cellStyle.bold = true;
      sheet.getRangeByIndex(row, 4).setNumber(totalSold.toDouble());
      sheet.getRangeByIndex(row, 4).cellStyle.bold = true;
      sheet.getRangeByIndex(row, 5).setNumber(totalRouteExe.toDouble());
      sheet.getRangeByIndex(row, 5).cellStyle.bold = true;
      sheet.getRangeByIndex(row, 6).setNumber(totalCashier.toDouble());
      sheet.getRangeByIndex(row, 6).cellStyle.bold = true;
      sheet.getRangeByIndex(row, 7).setNumber(totalDamage.toDouble());
      sheet.getRangeByIndex(row, 7).cellStyle.bold = true;
      row++;

      /// ================= BORDERS & STYLING =================
      final xlsio.Range fullTableRange =
          sheet.getRangeByIndex(tableStartRow, 1, row - 1, totalColumns);
      fullTableRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      /// ================= COLUMN WIDTHS =================
      sheet.getRangeByIndex(1, 1).columnWidth = 25;
      sheet.getRangeByIndex(1, 2).columnWidth = 15;
      sheet.getRangeByIndex(1, 3).columnWidth = 15;
      sheet.getRangeByIndex(1, 4).columnWidth = 30;
      sheet.getRangeByIndex(1, 5).columnWidth = 25;
      sheet.getRangeByIndex(1, 6).columnWidth = 15;
      sheet.getRangeByIndex(1, 7).columnWidth = 15;

      /// ================= SAVE FILE =================
      final List<int> excelBytes = workbook.saveAsStream();
      workbook.dispose();
      final String fileName =
          "Coupon_Distribution_Report_${date.replaceAll('-', '_')}.xlsx";
      final String mimeType =
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      print("[Excel] Triggering download: $fileName");

      if (kIsWeb) {
        final blob = html.Blob([excelBytes], mimeType);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          Uint8List.fromList(excelBytes),
          name: fileName,
          mimeType: mimeType,
        );
        await Share.shareXFiles([xFile]);
      }
      print("[Excel] Download triggered successfully.");
    } catch (e, stack) {
      print("[Excel] generateCouponDistributionExcel ERROR: $e");
      print(stack);
    } finally {
      isGeneratingExcel = false;
      notifyListeners();
    }
  }

  // ===================== COUPON INVENTORY BATCH & RANGE MANAGEMENT =====================

  List<CouponInventoryBatchModel> couponBatchesList = [];
  bool isLoadingCouponBatches = false;

  Future<void> fetchCouponInventoryBatches(String regionId) async {
    try {
      isLoadingCouponBatches = true;
      notifyListeners();

      final snapshot = await FirebaseFirestore.instance
          .collection('COUPON_INVENTORY_BATCHES')
          .where('regionId', isEqualTo: regionId)
          .orderBy('createdAt', descending: true)
          .get();

      couponBatchesList = snapshot.docs
          .map((doc) => CouponInventoryBatchModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      debugPrint("Error fetching coupon inventory batches: $e");
    } finally {
      isLoadingCouponBatches = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> checkCouponInventoryOverlap({
    required String seriesName,
    required int startBook,
    required int endBook,
    String? couponId,
    String? regionId,
    String? regionName,
  }) async {
    try {
      final targetSeries = seriesName.toUpperCase().trim();
      final targetCouponId = (couponId ?? '').trim();
      final targetRegionId = (regionId ?? '').trim();
      final targetRegionName = (regionName ?? '').trim();

      if (endBook < startBook) {
        return {
          'hasOverlap': true,
          'isInvalidRange': true,
          'seriesName': targetSeries,
          'regionName': targetRegionName,
          'startBook': startBook,
          'endBook': endBook,
          'message':
              'Start Book ($startBook) cannot be greater than End Book ($endBook).',
        };
      }

      final conflictQuery = await FirebaseFirestore.instance
          .collection('COUPON_INVENTORY_BATCHES')
          .get();

      for (var doc in conflictQuery.docs) {
        final existing = doc.data();

        // Coupon ID verification:
        // Only check conflicts if it's the SAME coupon!
        final docCouponId = (existing['couponId'] ??
                existing['COUPON_ID'] ??
                '')
            .toString()
            .trim();
        if (targetCouponId.isNotEmpty &&
            docCouponId.isNotEmpty &&
            docCouponId != targetCouponId) {
          continue;
        }

        final docSeries = (existing['seriesName'] ??
                existing['SERIES_NAME'] ??
                existing['series'] ??
                '')
            .toString()
            .toUpperCase()
            .trim();

        final batchId = doc.id.toUpperCase();
        final bool isSameSeries = (targetSeries.isNotEmpty &&
                docSeries == targetSeries) ||
            (targetSeries.isNotEmpty &&
                batchId.contains('_${targetSeries}_')) ||
            (targetSeries.isNotEmpty &&
                batchId.startsWith('BATCH_${targetSeries}_'));

        if (!isSameSeries && targetSeries.isNotEmpty && docSeries.isNotEmpty) {
          continue;
        }

        // Region verification
        final docRegionId = (existing['regionId'] ??
                existing['REGION_ID'] ??
                '')
            .toString()
            .trim();
        final docRegionName = (existing['regionName'] ??
                existing['REGION_NAME'] ??
                '')
            .toString()
            .trim();

        // If target region is specified, only check conflicts within the same region
        if (targetRegionId.isNotEmpty &&
            docRegionId.isNotEmpty &&
            docRegionId != targetRegionId) {
          continue;
        }

        final int existingStart = (existing['startBook'] ??
                existing['START_BOOK'] ??
                0) is int
            ? (existing['startBook'] ?? existing['START_BOOK'])
            : int.tryParse((existing['startBook'] ??
                        existing['START_BOOK'] ??
                        '0')
                    .toString()) ??
                0;
        final int existingEnd = (existing['endBook'] ??
                existing['END_BOOK'] ??
                0) is int
            ? (existing['endBook'] ?? existing['END_BOOK'])
            : int.tryParse((existing['endBook'] ??
                        existing['END_BOOK'] ??
                        '0')
                    .toString()) ??
                0;

        if (existingStart <= 0 || existingEnd <= 0) continue;

        if (existingStart <= endBook && existingEnd >= startBook) {
          final int overlapStart = math.max(existingStart, startBook);
          final int overlapEnd = math.min(existingEnd, endBook);
          final String resolvedRegion = docRegionName.isNotEmpty
              ? docRegionName
              : (targetRegionName.isNotEmpty ? targetRegionName : '');

          return {
            'hasOverlap': true,
            'isInvalidRange': false,
            'seriesName': targetSeries.isNotEmpty ? targetSeries : docSeries,
            'regionId': docRegionId.isNotEmpty ? docRegionId : targetRegionId,
            'regionName': resolvedRegion,
            'batchId': doc.id,
            'existingStart': existingStart,
            'existingEnd': existingEnd,
            'overlapStart': overlapStart,
            'overlapEnd': overlapEnd,
            'suggestedStart': existingEnd + 1,
            'message':
                'Series ${targetSeries.isNotEmpty ? targetSeries : docSeries} books [$overlapStart to $overlapEnd] already exist${resolvedRegion.isNotEmpty ? " in Region $resolvedRegion" : ""} (Batch: $existingStart to $existingEnd).',
          };
        }
      }
      return {'hasOverlap': false};
    } catch (e) {
      debugPrint('Error checking coupon inventory overlap: $e');
      return {'hasOverlap': false, 'error': e.toString()};
    }
  }

  Future<void> showCouponCollisionDialog(
    BuildContext context,
    Map<String, dynamic> result,
  ) async {
    final bool isInvalid = result['isInvalidRange'] == true;
    final int overlapStart = result['overlapStart'] ?? 0;
    final int overlapEnd = result['overlapEnd'] ?? 0;
    final int existingStart = result['existingStart'] ?? 0;
    final int existingEnd = result['existingEnd'] ?? 0;
    final int suggestedStart = result['suggestedStart'] ?? 0;
    final String message = result['message'] ?? 'Book range conflicts with existing inventory.';

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isInvalid ? Icons.error_outline : Icons.warning_amber_rounded,
                color: Colors.red.shade700,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isInvalid ? 'Invalid Range' : 'Coupon Range Conflict',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isInvalid
                        ? 'Check start and end book numbers'
                        : 'Books already registered in inventory',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isInvalid) ...[
              Text(
                message,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _buildCollisionRow(
                      'Conflicting Books',
                      'Book $overlapStart to $overlapEnd',
                      valueColor: Colors.red.shade700,
                      isBold: true,
                    ),
                    const Divider(height: 14),
                    _buildCollisionRow(
                      'Existing Batch',
                      'Book $existingStart to $existingEnd',
                      valueColor: Colors.grey.shade700,
                    ),
                  ],
                ),
              ),
              if (suggestedStart > 0) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.lightbulb_outline, size: 18, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Suggested Next Available: Book $suggestedStart',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => Navigator.pop(ctx),
              child: const Text(
                'Change Range',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollisionRow(
    String label,
    String value, {
    Color? valueColor,
    bool isBold = false,
    bool isBadge = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
        if (isBadge)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
              ),
            ),
          )
        else
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: valueColor ?? Colors.black87,
            ),
          ),
      ],
    );
  }

  Future<bool> addCouponInventoryBatch({
    required String seriesName,
    required String couponId,
    required String couponName,
    required int startBook,
    required int endBook,
    required int leafCount,
    required String regionId,
    required String regionName,
    required BuildContext context,
  }) async {
    try {
      final overlapResult = await checkCouponInventoryOverlap(
        seriesName: seriesName,
        couponId: couponId,
        startBook: startBook,
        endBook: endBook,
        regionId: regionId,
        regionName: regionName,
      );

      if (overlapResult['hasOverlap'] == true) {
        if (context.mounted) {
          await showCouponCollisionDialog(context, overlapResult);
        }
        return false;
      }

      final int firstLeafNumeric = (startBook * leafCount) - leafCount + 1;
      final int lastLeafNumeric = endBook * leafCount;
      final String firstLeafNumber =
          "${seriesName.toUpperCase().trim()}$firstLeafNumeric";
      final String lastLeafNumber =
          "${seriesName.toUpperCase().trim()}$lastLeafNumeric";
      final int totalBooks = endBook - startBook + 1;

      final String batchId =
          "BATCH_${couponId.isNotEmpty ? "${couponId}_" : ""}${seriesName.toUpperCase().trim()}_${startBook}_$endBook";
      final batchModel = CouponInventoryBatchModel(
        batchId: batchId,
        seriesName: seriesName.toUpperCase().trim(),
        couponId: couponId,
        couponName: couponName,
        startBook: startBook,
        endBook: endBook,
        totalBooks: totalBooks,
        availableStartBook: startBook,
        leafCount: leafCount,
        firstLeafNumber: firstLeafNumber,
        lastLeafNumber: lastLeafNumber,
        regionId: regionId,
        regionName: regionName,
        addedById: currentStaffDetails?.staffId ?? '',
        addedByName: currentStaffDetails?.staffName ?? '',
        createdAt: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection('COUPON_INVENTORY_BATCHES')
          .doc(batchId)
          .set(batchModel.toMap());

      await fetchCouponInventoryBatches(regionId);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                "Successfully added $totalBooks books ($firstLeafNumber to $lastLeafNumber) to inventory!"),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      debugPrint("Error in addCouponInventoryBatch: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
      return false;
    }
  }

  // Serialized Coupon Transfer State
  TextEditingController transferStartBookController = TextEditingController();
  TextEditingController transferEndBookController = TextEditingController();
  CouponModel? selectedTransferCoupon;
  List<SerializedTransferEntry> serializedTransferEntries = [];

  // Warehouse Serialized Coupon Transfer State
  bool isWarehouseSerializedTransfer = false;
  List<SerializedTransferEntry> warehouseSerializedTransferEntries = [];

  void setWarehouseSerializedTransfer(bool value) {
    isWarehouseSerializedTransfer = value;
    notifyListeners();
  }

  List<SerializedTransferEntry> getWarehouseSerializedTransferEntries() {
    if (warehouseSerializedTransferEntries.isEmpty) {
      warehouseSerializedTransferEntries = [
        SerializedTransferEntry(),
      ];
    }
    return warehouseSerializedTransferEntries;
  }

  void addWarehouseSerializedTransferEntry() {
    getWarehouseSerializedTransferEntries().add(SerializedTransferEntry());
    notifyListeners();
  }

  void removeWarehouseSerializedTransferEntry(int index) {
    if (warehouseSerializedTransferEntries.length > 1 &&
        index >= 0 &&
        index < warehouseSerializedTransferEntries.length) {
      final removed = warehouseSerializedTransferEntries.removeAt(index);
      removed.dispose();
      notifyListeners();
    }
  }

  void clearWarehouseSerializedTransferEntries() {
    for (var entry in warehouseSerializedTransferEntries) {
      entry.dispose();
    }
    warehouseSerializedTransferEntries.clear();
    isWarehouseSerializedTransfer = false;
    notifyListeners();
  }

  void notify() {
    notifyListeners();
  }

  List<SerializedTransferEntry> getSerializedTransferEntries() {
    if (serializedTransferEntries.isEmpty) {
      serializedTransferEntries = [
        SerializedTransferEntry(
          coupon: selectedTransferCoupon,
          startController: transferStartBookController,
          endController: transferEndBookController,
        ),
      ];
    }
    return serializedTransferEntries;
  }

  void addSerializedTransferEntry() {
    getSerializedTransferEntries().add(SerializedTransferEntry());
    notifyListeners();
  }

  void removeSerializedTransferEntry(int index) {
    if (serializedTransferEntries.length > 1 &&
        index >= 0 &&
        index < serializedTransferEntries.length) {
      final removed = serializedTransferEntries.removeAt(index);
      if (removed.startController != transferStartBookController) {
        removed.dispose();
      }
      notifyListeners();
    }
  }

  void clearSerializedTransferEntries() {
    if (serializedTransferEntries.isEmpty) {
      clearSerializedTransferFields();
      return;
    }
    for (int i = 1; i < serializedTransferEntries.length; i++) {
      serializedTransferEntries[i].dispose();
    }
    if (serializedTransferEntries.length > 1) {
      serializedTransferEntries.removeRange(1, serializedTransferEntries.length);
    }
    final first = serializedTransferEntries[0];
    for (int r = 1; r < first.ranges.length; r++) {
      first.ranges[r].dispose();
    }
    if (first.ranges.length > 1) {
      first.ranges.removeRange(1, first.ranges.length);
    }
    first.coupon = null;
    first.startController.clear();
    first.endController.clear();
    clearSerializedTransferFields();
    notifyListeners();
  }

  void selectTransferCoupon(CouponModel? coupon) {
    selectedTransferCoupon = coupon;
    if (serializedTransferEntries.isNotEmpty) {
      serializedTransferEntries[0].coupon = coupon;
    }
    notifyListeners();
  }

  void clearSerializedTransferFields() {
    transferStartBookController.clear();
    transferEndBookController.clear();
    selectedTransferCoupon = null;
    notifyListeners();
  }

  Future<void> showWarehouseValidationDialog({
    required BuildContext context,
    required String title,
    required String message,
    String? inventoryName,
    String? subDetail,
    required Color iconColor,
    required IconData icon,
    required Color iconBgColor,
  }) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: whiteFFFF,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.fromLTRB(24, 22, 24, 20),
        content: SizedBox(
          width: 460,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: iconBgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ),
                ],
              ),
              if (inventoryName != null && inventoryName.isNotEmpty) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: blueDBF3.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: blueADE6.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.inventory_2_outlined, size: 16, color: blue3F9D),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          inventoryName,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: blue3F9D,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Text(
                message,
                style: const TextStyle(
                  fontSize: 14,
                  color: black1111,
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                ),
              ),
              if (subDetail != null && subDetail.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: whiteF7F7,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: whiteE6E6),
                  ),
                  child: Text(
                    subDetail,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => Navigator.pop(ctx),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> submitSerializedCouponTransferToCashier(BuildContext context) async {
    try {
      if (selectedCashier == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a cashier"), backgroundColor: Colors.red),
        );
        return false;
      }

      final entries = getSerializedTransferEntries();
      if (entries.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please add at least one coupon transfer"), backgroundColor: Colors.red),
        );
        return false;
      }

      // 1. Validate all entries & ranges
      for (int i = 0; i < entries.length; i++) {
        final entry = entries[i];
        if (entry.coupon == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Please select a coupon series for item #${i + 1}"), backgroundColor: Colors.red),
          );
          return false;
        }

        for (int r = 0; r < entry.ranges.length; r++) {
          final range = entry.ranges[r];
          final s = int.tryParse(range.startController.text.trim());
          final e = int.tryParse(range.endController.text.trim());
          if (s == null || e == null || s <= 0 || e < s) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Please enter a valid start and end book range for ${entry.coupon!.name} (${entry.ranges.length > 1 ? "Range #${r + 1}" : "Item #${i + 1}"})"), backgroundColor: Colors.red),
            );
            return false;
          }

          final totalBooks = e - s + 1;
          if (totalBooks > 500) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Maximum 500 books per range can be transferred (${entry.coupon!.name}${entry.ranges.length > 1 ? ", Range #${r + 1}" : ""})"), backgroundColor: Colors.orange),
            );
            return false;
          }
        }

        // Check for overlapping ranges within the same series
        for (int r1 = 0; r1 < entry.ranges.length; r1++) {
          final s1 = int.parse(entry.ranges[r1].startController.text.trim());
          final e1 = int.parse(entry.ranges[r1].endController.text.trim());
          for (int r2 = r1 + 1; r2 < entry.ranges.length; r2++) {
            final s2 = int.parse(entry.ranges[r2].startController.text.trim());
            final e2 = int.parse(entry.ranges[r2].endController.text.trim());
            if (s1 <= e2 && s2 <= e1) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Overlapping ranges found in ${entry.coupon!.name} (Range #${r1 + 1} and Range #${r2 + 1})"),
                  backgroundColor: Colors.red,
                ),
              );
              return false;
            }
          }
        }
      }

      final regionId = currentStaffDetails?.staffRegionId ?? '';
      final regionName = currentStaffDetails?.staffRegion ?? '';

      // 2. Fetch warehouse inventory batches for validation
      QuerySnapshot inventorySnapshot;
      try {
        Query<Map<String, dynamic>> query = FirebaseFirestore.instance.collection('COUPON_INVENTORY_BATCHES');
        if (regionId.isNotEmpty) {
          query = query.where('regionId', isEqualTo: regionId);
        }
        inventorySnapshot = await query.get();
      } catch (e) {
        debugPrint("Error fetching warehouse inventory batches: $e");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error checking warehouse inventory: $e"), backgroundColor: Colors.red),
          );
        }
        return false;
      }

      // 3. Check warehouse inventory & already issued status for every entry and range
      final Set<String> occupiedDocIds = {};
      for (int i = 0; i < entries.length; i++) {
        final entry = entries[i];
        final coupon = entry.coupon!;
        final seriesName = coupon.serialNumber.trim().toUpperCase().isNotEmpty
            ? coupon.serialNumber.trim().toUpperCase()
            : coupon.name.split(' ').first.toUpperCase();

        // Warehouse matching batches
        final matchingBatches = inventorySnapshot.docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final docCouponId = (data['couponId'] ?? data['COUPON_ID'] ?? '').toString().trim();
          if (coupon.couponId.isNotEmpty && docCouponId.isNotEmpty && docCouponId != coupon.couponId) {
            return false;
          }

          final docSeries = (data['seriesName'] ?? data['SERIES_NAME'] ?? data['series'] ?? '')
              .toString()
              .toUpperCase()
              .trim();
          final batchId = doc.id.toUpperCase();
          final bool isSameSeries = (seriesName.isNotEmpty && docSeries == seriesName) ||
              (seriesName.isNotEmpty && batchId.contains('_${seriesName}_')) ||
              (seriesName.isNotEmpty && batchId.startsWith('BATCH_${seriesName}_'));
          if (!isSameSeries) return false;

          final docRegionId = (data['regionId'] ?? data['REGION_ID'] ?? '').toString().trim();
          if (regionId.isNotEmpty && docRegionId.isNotEmpty && docRegionId != regionId) {
            return false;
          }
          return true;
        }).toList();

        if (matchingBatches.isEmpty) {
          if (context.mounted) {
            await showWarehouseValidationDialog(
              context: context,
              title: 'No Warehouse Inventory',
              inventoryName: '${coupon.name} (Series: $seriesName)',
              message: 'There are NO inventory batches in warehouse inventory for this coupon series!',
              subDetail: 'Please inward/add stock for this coupon series under "Add Stock / Inward Stock" before transferring books to a cashier.',
              icon: Icons.inventory_2_outlined,
              iconColor: Colors.red,
              iconBgColor: const Color(0xFFFFEBEE),
            );
          }
          return false;
        }

        for (int r = 0; r < entry.ranges.length; r++) {
          final range = entry.ranges[r];
          final startBook = int.parse(range.startController.text.trim());
          final endBook = int.parse(range.endController.text.trim());

          // Check if every book in [startBook, endBook] is covered by at least one warehouse batch
          final List<int> missingBooks = [];
          for (int b = startBook; b <= endBook; b++) {
            final bool isCovered = matchingBatches.any((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final int batchStart = (data['startBook'] ?? data['START_BOOK'] ?? 0) is int
                  ? (data['startBook'] ?? data['START_BOOK'] ?? 0)
                  : int.tryParse((data['startBook'] ?? data['START_BOOK'] ?? '0').toString()) ?? 0;
              final int batchEnd = (data['endBook'] ?? data['END_BOOK'] ?? 0) is int
                  ? (data['endBook'] ?? data['END_BOOK'] ?? 0)
                  : int.tryParse((data['endBook'] ?? data['END_BOOK'] ?? '0').toString()) ?? 0;
              return b >= batchStart && b <= batchEnd;
            });
            if (!isCovered) {
              missingBooks.add(b);
            }
          }

          if (missingBooks.isNotEmpty) {
            if (context.mounted) {
              await showWarehouseValidationDialog(
                context: context,
                title: 'Books Not In Warehouse',
                inventoryName: '${coupon.name} (Series: $seriesName)',
                message: 'The requested range ($seriesName$startBook to $seriesName$endBook) contains books that do NOT exist in warehouse inventory!',
                subDetail: 'Missing ${missingBooks.length} book(s): e.g., Book $seriesName${missingBooks.first}${missingBooks.length > 1 ? " to $seriesName${missingBooks.last}" : ""}',
                icon: Icons.warning_amber_rounded,
                iconColor: const Color(0xFFE65100),
                iconBgColor: const Color(0xFFFFF3E0),
              );
            }
            return false;
          }

          // Check if any book in this range has already been transferred / created in COUPONBOOKS for THIS specific coupon
          final existingCheck = await FirebaseFirestore.instance
              .collection('COUPONBOOKS')
              .where('seriesname', isEqualTo: seriesName)
              .where('bookNumber', isGreaterThanOrEqualTo: startBook)
              .where('bookNumber', isLessThanOrEqualTo: endBook)
              .get();

          final currentCouponId = coupon.couponId.trim();
          final currentCouponName = coupon.name.trim().toLowerCase();

          final sameCouponMatches = existingCheck.docs.where((d) {
            final data = d.data();
            final docCouponId = (data['couponId'] ?? data['COUPON_ID'] ?? '').toString().trim();
            final docCouponName = (data['couponName'] ?? data['COUPON_NAME'] ?? '').toString().trim().toLowerCase();

            // 1. If document ID starts with this coupon's ID, it is definitely this coupon
            if (currentCouponId.isNotEmpty && d.id.startsWith("${currentCouponId}_")) {
              return true;
            }

            // 2. If docCouponId is explicitly populated and matches this coupon
            if (currentCouponId.isNotEmpty && docCouponId.isNotEmpty && docCouponId == currentCouponId) {
              return true;
            }

            // 3. If docCouponId belongs to another coupon, it is NOT this coupon
            if (docCouponId.isNotEmpty && currentCouponId.isNotEmpty && docCouponId != currentCouponId) {
              return false;
            }

            // 4. If docCouponName matches this coupon
            if (currentCouponName.isNotEmpty && docCouponName.isNotEmpty && docCouponName == currentCouponName) {
              return true;
            }

            // 5. If docCouponName belongs to another coupon, it is NOT this coupon
            if (docCouponName.isNotEmpty && currentCouponName.isNotEmpty && docCouponName != currentCouponName) {
              return false;
            }

            return false;
          }).toList();

          if (sameCouponMatches.isNotEmpty) {
            final existingDoc = sameCouponMatches.first.data();
            final conflictNum = existingDoc['bookNumber'] ?? startBook;
            final existingHolder = (existingDoc['currentHolderName'] ?? '').toString();

            final String conflictMessage =
                'Book $seriesName$conflictNum (in range $startBook - $endBook) has already been transferred to cashier $existingHolder!';

            final String subDetail =
                'Each coupon book for "${coupon.name}" can only be issued once. Please verify the book range and try again.';

            if (context.mounted) {
              await showWarehouseValidationDialog(
                context: context,
                title: 'Books Already Issued',
                inventoryName: '${coupon.name} (Series: $seriesName)',
                message: conflictMessage,
                subDetail: subDetail,
                icon: Icons.error_outline,
                iconColor: Colors.red,
                iconBgColor: const Color(0xFFFFEBEE),
              );
            }
            return false;
          }

          // Track existing doc IDs from other coupons so we do not overwrite them
          for (var d in existingCheck.docs) {
            final data = d.data();
            final docCouponId = (data['couponId'] ?? data['COUPON_ID'] ?? '').toString().trim();
            final docCouponName = (data['couponName'] ?? data['COUPON_NAME'] ?? '').toString().trim().toLowerCase();
            final bool isThisCoupon = (currentCouponId.isNotEmpty && docCouponId == currentCouponId) ||
                (currentCouponId.isNotEmpty && d.id.startsWith("${currentCouponId}_")) ||
                (currentCouponName.isNotEmpty && docCouponName == currentCouponName);
            if (!isThisCoupon) {
              occupiedDocIds.add(d.id);
              final bNum = data['bookNumber'];
              if (bNum != null) {
                occupiedDocIds.add("$seriesName$bNum");
              }
            }
          }
        }
      }

      // 4. All validations passed! Write all coupon books and transfers in Firestore batch
      setCouponTransferSubmitting(true);

      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final batch = FirebaseFirestore.instance.batch();
      final List<Map<String, dynamic>> stockTransferCoupons = [];
      int grandTotalBooks = 0;
      int subTransferIdx = 0;

      for (int i = 0; i < entries.length; i++) {
        final entry = entries[i];
        final coupon = entry.coupon!;
        final seriesName = coupon.serialNumber.trim().toUpperCase().isNotEmpty
            ? coupon.serialNumber.trim().toUpperCase()
            : coupon.name.split(' ').first.toUpperCase();
        final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;
        final couponBookPrice = coupon.couponPrice.toDouble();
        final leafPrice = leafCount > 0 ? (couponBookPrice / leafCount) : 0.0;

        for (int r = 0; r < entry.ranges.length; r++) {
          final range = entry.ranges[r];
          final startBook = int.parse(range.startController.text.trim());
          final endBook = int.parse(range.endController.text.trim());
          final totalBooks = endBook - startBook + 1;
          grandTotalBooks += totalBooks;

          final List<String> bookIds = [];
          for (int b = startBook; b <= endBook; b++) {
            final bookId = "$seriesName$b";
            // If another coupon already used docId "$seriesName$b", qualify docId with couponId to prevent collision
            final String docId = occupiedDocIds.contains(bookId) ? "${coupon.couponId}_$bookId" : bookId;
            bookIds.add(docId);

            final int firstLeafNumeric = (b * leafCount) - leafCount + 1;
            final int lastLeafNumeric = b * leafCount;
            final String firstLeafNumber = "$seriesName$firstLeafNumeric";
            final String lastLeafNumber = "$seriesName$lastLeafNumeric";
            final List<String> leafNumbers = List.generate(
              leafCount,
              (k) => "$seriesName${firstLeafNumeric + k}",
            );

            final bookDocRef = FirebaseFirestore.instance.collection('COUPONBOOKS').doc(docId);
            final bookModel = CouponBookModel(
              bookId: bookId,
              bookNumber: b,
              seriesName: seriesName,
              couponId: coupon.couponId,
              couponName: coupon.name,
              totalLeafCount: leafCount,
              useCount: 0,
              pendingCount: leafCount,
              useCompleted: false,
              leafNumbers: leafNumbers,
              firstLeafNumber: firstLeafNumber,
              lastLeafNumber: lastLeafNumber,
              regionId: regionId,
              regionName: regionName,
              couponBookPrice: couponBookPrice,
              leafPrice: leafPrice,
              salesStatus: false,
              currentHolderType: 'PENDING_CASHIER',
              currentHolderId: '',
              currentHolderName: selectedCashier!.staffName,
              createdAt: DateTime.now(),
            );

            batch.set(bookDocRef, bookModel.toMap());

            // History subcollection
            final String historyId = DateTime.now().millisecondsSinceEpoch.toString();
            final historyDocRef = bookDocRef.collection('history').doc(historyId);
            batch.set(historyDocRef, {
              'id': historyId,
              'transferId': transferId,
              'action': 'TRANSFER_REQUESTED_TO_CASHIER',
              'fromHolderType': 'WAREHOUSE',
              'fromHolderId': currentStaffDetails?.staffId ?? '',
              'fromHolderName': currentStaffDetails?.staffName ?? '',
              'toHolderType': 'CASHIER',
              'toHolderId': selectedCashier!.staffId,
              'toHolderName': selectedCashier!.staffName,
              'performedById': currentStaffDetails?.staffId ?? '',
              'performedByName': currentStaffDetails?.staffName ?? '',
              'timestamp': FieldValue.serverTimestamp(),
            });
          }

          // Sub-transfer model in COUPON_BOOK_TRANSFERS
          final subTransferId = "${transferId}_$subTransferIdx";
          subTransferIdx++;
          final transferDocRef = FirebaseFirestore.instance.collection('COUPON_BOOK_TRANSFERS').doc(subTransferId);
          final transferModel = CouponBookTransferModel(
            id: subTransferId,
            transferDetails: {
              'transferId': transferId,
              'seriesName': seriesName,
              'couponName': coupon.name,
              'startBook': startBook,
              'endBook': endBook,
              'totalBooks': totalBooks,
              'firstLeaf': "$seriesName${(startBook * leafCount) - leafCount + 1}",
              'lastLeaf': "$seriesName${endBook * leafCount}",
            },
            fromHolderType: 'WAREHOUSE',
            fromHolderId: currentStaffDetails?.staffId ?? '',
            toHolderType: 'CASHIER',
            toHolderId: selectedCashier!.staffId,
            seriesName: seriesName,
            couponId: coupon.couponId,
            startBook: startBook,
            endBook: endBook,
            totalBooks: totalBooks,
            bookIds: bookIds,
            status: 'Pending',
            createdAt: DateTime.now(),
          );
          batch.set(transferDocRef, transferModel.toMap());

          stockTransferCoupons.add({
            "couponId": coupon.couponId,
            "couponName": coupon.name,
            "quantity": totalBooks,
            "ITEM_CODE": coupon.itemCode,
            "START_BOOK": startBook,
            "END_BOOK": endBook,
            "SERIES_NAME": seriesName,
            "FIRST_LEAF": "$seriesName${(startBook * leafCount) - leafCount + 1}",
            "LAST_LEAF": "$seriesName${endBook * leafCount}",
          });
        }
      }

      // UAE Timestamp matching old flow
      final nowUtc = DateTime.now().toUtc();
      final uaeDate = DateTime(
        nowUtc.year,
        nowUtc.month,
        nowUtc.day,
        nowUtc.hour + 4,
        nowUtc.minute,
        nowUtc.second,
      );
      final String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      final int addedMillis = uaeDate.millisecondsSinceEpoch;

      final stockTransferData = {
        "ID": transferId,
        "ADDED_DATE": addedDate,
        "ADDED_DATE_MILLIS": addedMillis,
        "ADDED_BY": currentStaffDetails?.staffId,
        "ADDED_BY_NAME": currentStaffDetails?.staffName,
        "ADDED_BY_TYPE": currentStaffDetails?.staffJobRole,
        "TRANSFER_TYPE": "COUPON_TRANSFER",
        "APPROVED_BY": "",
        "APPROVED_DATE": "",
        "TRANSFER_STATUS": "Pending",
        "TRANSFER_TO_CASHIER_ID": selectedCashier!.staffId,
        "TRANSFER_TO_CASHIER_NAME": selectedCashier!.staffName,
        "REGION_ID": regionId,
        "REGION_NAME": regionName,
        "COUPONS": stockTransferCoupons,
      };

      // Set in top-level STOCK_TRANSFER for Cashier Pending view & reports
      final stockTransferRef = FirebaseFirestore.instance.collection('STOCK_TRANSFER').doc(transferId);
      batch.set(stockTransferRef, stockTransferData);

      // Also set in warehouse STOCKS/{warehouseId}/STOCK_TRANSFER subcollection
      try {
        final warehouseQuery = await FirebaseFirestore.instance
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "WAREHOUSE")
            .where("REGION_ID", isEqualTo: regionId)
            .limit(1)
            .get();

        if (warehouseQuery.docs.isNotEmpty) {
          final warehouseId = warehouseQuery.docs.first.id;
          final whStockTransferRef = FirebaseFirestore.instance
              .collection("STOCKS")
              .doc(warehouseId)
              .collection("STOCK_TRANSFER")
              .doc(transferId);
          batch.set(whStockTransferRef, stockTransferData);
        }
      } catch (e) {
        debugPrint("Error locating warehouse for subcollection copy: $e");
      }

      await batch.commit();

      clearSerializedTransferEntries();
      clearCashierSelection();
      setCouponTransferSubmitting(false);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Coupon transfer for $grandTotalBooks books (${entries.length} coupon ${entries.length == 1 ? "series" : "items"}) sent to Cashier (${selectedCashier?.staffName ?? ''}) successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      setCouponTransferSubmitting(false);
      debugPrint("Error in submitSerializedCouponTransferToCashier: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
      return false;
    }
  }
}


